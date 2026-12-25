"""Versioned, provenance-enforced Knowledge Graph store (SQLite core + DuckDB analytics)."""

from __future__ import annotations

import json
import sqlite3
from datetime import UTC, datetime
from pathlib import Path
from typing import Any

import duckdb

from schemas.provenance import (
    CanonicalClaim,
    ObjectionSeverity,
    PurvapakshaVerdict,
    VerifierStatus,
)

MIGRATIONS_DIR = Path(__file__).parent / "migrations"


class ProvenanceViolationError(ValueError):
    """Raised when an attempted knowledge graph write violates epistemic invariants."""


class KnowledgeGraphStore:
    """Provenance-backed knowledge graph persistence and query API.

    Enforces Invariant 1 (Immutable Provenance Chain) and Invariant 5 (Mandatory
    Pūrvapakṣa Gate) both in Python validation and via SQLite CHECK constraints.
    Supports DuckDB read-only analytical queries over stored claims and audit logs.
    """

    def __init__(self, db_path: str | Path = ":memory:") -> None:
        self.db_path = str(db_path)
        self._conn = sqlite3.connect(self.db_path)
        self._conn.row_factory = sqlite3.Row
        self._conn.execute("PRAGMA foreign_keys = ON;")
        self._apply_migrations()

    def _apply_migrations(self) -> None:
        migration_files = sorted(MIGRATIONS_DIR.glob("*.sql"))
        for sql_file in migration_files:
            migration_id = sql_file.name
            self._conn.executescript(sql_file.read_text(encoding="utf-8"))
            self._conn.execute(
                """
                INSERT OR IGNORE INTO schema_migrations (migration_id, applied_at)
                VALUES (?, ?)
                """,
                (migration_id, datetime.now(UTC).isoformat()),
            )
        self._conn.commit()

    def close(self) -> None:
        """Close the underlying SQLite connection."""
        self._conn.close()

    def __enter__(self) -> KnowledgeGraphStore:
        return self

    def __exit__(self, exc_type: Any, exc: Any, tb: Any) -> None:
        self.close()

    def record_purvapaksha_audit(
        self,
        claim_id: str,
        engine: str,
        verdict: PurvapakshaVerdict,
        provenance_digest: str | None = None,
    ) -> int:
        """Append a Pūrvapakṣa evaluation verdict to the immutable audit log."""
        critical_count = sum(
            1 for obj in verdict.objections if obj.severity == ObjectionSeverity.CRITICAL
        )
        cur = self._conn.execute(
            """
            INSERT INTO purvapaksha_audit_log (
                verdict_id, claim_id, engine, status,
                objection_count, critical_objection_count,
                provenance_digest, verdict_json, recorded_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
            """,
            (
                verdict.verdict_id,
                claim_id,
                engine,
                verdict.status.value,
                len(verdict.objections),
                critical_count,
                provenance_digest,
                verdict.model_dump_json(),
                datetime.now(UTC).isoformat(),
            ),
        )
        self._conn.commit()
        return int(cur.lastrowid or 0)

    def record_branch_event(
        self,
        run_id: str,
        branch_id: str,
        agent_role: str,
        depth: int,
        status: str,
        tokens_used: int = 0,
        cost_usd: float = 0.0,
        parent_branch_id: str | None = None,
        prune_reason: str | None = None,
        metadata: dict[str, Any] | None = None,
    ) -> int:
        """Persist an orchestrator branch spawn/completion/prune event."""
        cur = self._conn.execute(
            """
            INSERT INTO branch_execution_log (
                run_id, branch_id, parent_branch_id, agent_role, depth,
                status, tokens_used, cost_usd, prune_reason, metadata_json, recorded_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """,
            (
                run_id,
                branch_id,
                parent_branch_id,
                agent_role,
                depth,
                status,
                tokens_used,
                cost_usd,
                prune_reason,
                json.dumps(metadata or {}, sort_keys=True),
                datetime.now(UTC).isoformat(),
            ),
        )
        self._conn.commit()
        return int(cur.lastrowid or 0)

    def write_claim(self, claim: CanonicalClaim) -> str:
        """Validate and persist a canonical claim; rejects incomplete or unverified claims.

        Returns the deterministic SHA-256 provenance digest of the stored claim.
        """
        if not isinstance(claim, CanonicalClaim):
            raise ProvenanceViolationError(
                "Graph writes require a validated CanonicalClaim Pydantic model."
            )

        digest = claim.provenance.chain_digest()
        # Always log the Pūrvapakṣa verdict to the immutable audit trail first
        self.record_purvapaksha_audit(
            claim_id=claim.claim_id,
            engine=claim.engine,
            verdict=claim.provenance.purvapaksha_verdict,
            provenance_digest=digest,
        )

        try:
            claim.assert_canonical_eligible()
        except ValueError as exc:
            raise ProvenanceViolationError(str(exc)) from exc

        passing_artifact = next(
            (a for a in claim.provenance.verifier_artifacts if a.status == VerifierStatus.PASSED),
            None,
        )
        if passing_artifact is None:
            raise ProvenanceViolationError(
                f"Claim '{claim.claim_id}' lacks a PASSED verifier artifact."
            )

        now = datetime.now(UTC).isoformat()
        existing = self._conn.execute(
            "SELECT version FROM canonical_claims WHERE claim_id = ?",
            (claim.claim_id,),
        ).fetchone()
        next_version = (int(existing["version"]) + 1) if existing else claim.version

        self._conn.execute(
            """
            INSERT INTO canonical_claims (
                claim_id, version, engine, title, synthesis_statement,
                corpus_id, critical_edition, verse_or_folio_ref,
                primary_epistemic_tag, verifier_artifact_id, verifier_status,
                purvapaksha_verdict_id, purvapaksha_status,
                provenance_digest, provenance_json, domain_payload_json,
                created_at, updated_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            ON CONFLICT(claim_id) DO UPDATE SET
                version = excluded.version,
                title = excluded.title,
                synthesis_statement = excluded.synthesis_statement,
                corpus_id = excluded.corpus_id,
                critical_edition = excluded.critical_edition,
                verse_or_folio_ref = excluded.verse_or_folio_ref,
                primary_epistemic_tag = excluded.primary_epistemic_tag,
                verifier_artifact_id = excluded.verifier_artifact_id,
                verifier_status = excluded.verifier_status,
                purvapaksha_verdict_id = excluded.purvapaksha_verdict_id,
                purvapaksha_status = excluded.purvapaksha_status,
                provenance_digest = excluded.provenance_digest,
                provenance_json = excluded.provenance_json,
                domain_payload_json = excluded.domain_payload_json,
                updated_at = excluded.updated_at
            """,
            (
                claim.claim_id,
                next_version,
                claim.engine,
                claim.title,
                claim.synthesis_statement,
                claim.provenance.corpus_id,
                claim.provenance.critical_edition,
                claim.provenance.verse_or_folio_ref,
                claim.provenance.primary_epistemic_tag.value,
                passing_artifact.artifact_id,
                passing_artifact.status.value,
                claim.provenance.purvapaksha_verdict.verdict_id,
                claim.provenance.purvapaksha_verdict.status.value,
                digest,
                claim.provenance.model_dump_json(),
                json.dumps(claim.domain_payload, sort_keys=True, ensure_ascii=False, default=str),
                claim.created_at.isoformat(),
                now,
            ),
        )

        self._conn.execute(
            """
            INSERT INTO claim_versions (claim_id, version, provenance_digest, claim_json, recorded_at)
            VALUES (?, ?, ?, ?, ?)
            """,
            (claim.claim_id, next_version, digest, claim.model_dump_json(), now),
        )
        self._conn.commit()
        return digest

    def add_edge(
        self,
        edge_id: str,
        source_claim_id: str,
        target_claim_id: str,
        relation_type: str,
        weight: float = 1.0,
        metadata: dict[str, Any] | None = None,
    ) -> None:
        """Create a typed directed edge between two canonical claims."""
        self._conn.execute(
            """
            INSERT OR REPLACE INTO graph_edges (
                edge_id, source_claim_id, target_claim_id,
                relation_type, weight, metadata_json, created_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?)
            """,
            (
                edge_id,
                source_claim_id,
                target_claim_id,
                relation_type,
                weight,
                json.dumps(metadata or {}, sort_keys=True),
                datetime.now(UTC).isoformat(),
            ),
        )
        self._conn.commit()

    def get_claim(self, claim_id: str) -> CanonicalClaim | None:
        """Fetch the latest version of a canonical claim by ID."""
        row = self._conn.execute(
            """
            SELECT cv.claim_json
            FROM canonical_claims cc
            JOIN claim_versions cv
              ON cc.claim_id = cv.claim_id AND cc.version = cv.version
            WHERE cc.claim_id = ?
            """,
            (claim_id,),
        ).fetchone()
        if row is None:
            return None
        return CanonicalClaim.model_validate_json(row["claim_json"])

    def list_claims(
        self,
        engine: str | None = None,
        corpus_id: str | None = None,
    ) -> list[dict[str, Any]]:
        """Query canonical claim summaries with optional engine/corpus filtering."""
        query = (
            "SELECT claim_id, version, engine, title, corpus_id, verse_or_folio_ref, "
            "primary_epistemic_tag, verifier_status, purvapaksha_status, provenance_digest "
            "FROM canonical_claims WHERE 1=1"
        )
        params: list[Any] = []
        if engine:
            query += " AND engine = ?"
            params.append(engine)
        if corpus_id:
            query += " AND corpus_id = ?"
            params.append(corpus_id)
        query += " ORDER BY updated_at DESC"
        rows = self._conn.execute(query, params).fetchall()
        return [dict(r) for r in rows]

    def get_edges(self, claim_id: str) -> list[dict[str, Any]]:
        """Return all incoming and outgoing edges for a canonical claim."""
        rows = self._conn.execute(
            """
            SELECT * FROM graph_edges
            WHERE source_claim_id = ? OR target_claim_id = ?
            """,
            (claim_id, claim_id),
        ).fetchall()
        return [dict(r) for r in rows]

    def get_audit_history(self, claim_id: str | None = None) -> list[dict[str, Any]]:
        """Retrieve append-only Pūrvapakṣa audit log entries."""
        if claim_id:
            rows = self._conn.execute(
                "SELECT * FROM purvapaksha_audit_log WHERE claim_id = ? ORDER BY audit_id ASC",
                (claim_id,),
            ).fetchall()
        else:
            rows = self._conn.execute(
                "SELECT * FROM purvapaksha_audit_log ORDER BY audit_id ASC"
            ).fetchall()
        return [dict(r) for r in rows]

    def record_watcher_event(
        self,
        event_id: str,
        source_feed: str,
        external_id: str,
        title: str,
        matched_claim_ids: list[str],
    ) -> None:
        """Record a Synthesis & Watcher event triggering subgraph re-evaluation."""
        self._conn.execute(
            """
            INSERT OR REPLACE INTO watcher_events (
                event_id, source_feed, external_id, title,
                matched_claim_ids_json, triggered_at
            ) VALUES (?, ?, ?, ?, ?, ?)
            """,
            (
                event_id,
                source_feed,
                external_id,
                title,
                json.dumps(matched_claim_ids),
                datetime.now(UTC).isoformat(),
            ),
        )
        self._conn.commit()

    def upsert_discovery_ledger_entry(self, entry: dict[str, Any]) -> None:
        """Persist or update a provenance-backed Discovery & Value Ledger entry."""
        self._conn.execute(
            """
            INSERT INTO discovery_ledger (
                discovery_id, claim_id, wave, engine, title, value_tier,
                academic_prestige_score, scientific_novelty_score,
                commercial_ip_score, epistemic_confidence, composite_value_index,
                value_thesis, monetization_or_publication_path,
                next_validation_milestone, evidence_summary, metadata_json,
                provenance_digest, recorded_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            ON CONFLICT(discovery_id) DO UPDATE SET
                claim_id = excluded.claim_id,
                wave = excluded.wave,
                engine = excluded.engine,
                title = excluded.title,
                value_tier = excluded.value_tier,
                academic_prestige_score = excluded.academic_prestige_score,
                scientific_novelty_score = excluded.scientific_novelty_score,
                commercial_ip_score = excluded.commercial_ip_score,
                epistemic_confidence = excluded.epistemic_confidence,
                composite_value_index = excluded.composite_value_index,
                value_thesis = excluded.value_thesis,
                monetization_or_publication_path = excluded.monetization_or_publication_path,
                next_validation_milestone = excluded.next_validation_milestone,
                evidence_summary = excluded.evidence_summary,
                metadata_json = excluded.metadata_json,
                provenance_digest = excluded.provenance_digest,
                recorded_at = excluded.recorded_at
            """,
            (
                entry["discovery_id"],
                entry.get("claim_id"),
                entry["wave"],
                entry["engine"],
                entry["title"],
                entry["value_tier"],
                float(entry["academic_prestige_score"]),
                float(entry["scientific_novelty_score"]),
                float(entry["commercial_ip_score"]),
                float(entry["epistemic_confidence"]),
                float(entry["composite_value_index"]),
                entry["value_thesis"],
                entry["monetization_or_publication_path"],
                entry["next_validation_milestone"],
                entry["evidence_summary"],
                json.dumps(entry.get("metadata", {}), sort_keys=True, ensure_ascii=False),
                entry["provenance_digest"],
                entry.get("recorded_at") or datetime.now(UTC).isoformat(),
            ),
        )
        self._conn.commit()

    def list_discovery_ledger(
        self,
        *,
        value_tier: str | None = None,
        engine: str | None = None,
    ) -> list[dict[str, Any]]:
        """Query Discovery & Value Ledger entries sorted by composite value index descending."""
        query = "SELECT * FROM discovery_ledger WHERE 1=1"
        params: list[Any] = []
        if value_tier:
            query += " AND value_tier = ?"
            params.append(value_tier)
        if engine:
            query += " AND engine = ?"
            params.append(engine)
        query += " ORDER BY composite_value_index DESC, discovery_id ASC"
        rows = self._conn.execute(query, params).fetchall()
        results: list[dict[str, Any]] = []
        for r in rows:
            item = dict(r)
            item["metadata"] = json.loads(item.pop("metadata_json", "{}"))
            results.append(item)
        return results

    def analytics_summary(self) -> dict[str, Any]:
        """Compute aggregate graph, audit & discovery ledger statistics using DuckDB."""
        claims = self.list_claims()
        audits = self.get_audit_history()
        ledger = self.list_discovery_ledger()

        con = duckdb.connect(":memory:")
        try:
            con.execute(
                "CREATE TABLE claims (claim_id VARCHAR, engine VARCHAR, corpus_id VARCHAR, tag VARCHAR)"
            )
            if claims:
                con.executemany(
                    "INSERT INTO claims VALUES (?, ?, ?, ?)",
                    [
                        (c["claim_id"], c["engine"], c["corpus_id"], c["primary_epistemic_tag"])
                        for c in claims
                    ],
                )
            con.execute("CREATE TABLE audits (status VARCHAR, critical_count INTEGER)")
            if audits:
                con.executemany(
                    "INSERT INTO audits VALUES (?, ?)",
                    [(a["status"], a["critical_objection_count"]) for a in audits],
                )

            by_engine = dict(
                con.execute("SELECT engine, COUNT(*) FROM claims GROUP BY engine").fetchall()
            )
            by_verdict = dict(
                con.execute("SELECT status, COUNT(*) FROM audits GROUP BY status").fetchall()
            )
            by_tier: dict[str, int] = {}
            for item in ledger:
                t = item["value_tier"]
                by_tier[t] = by_tier.get(t, 0) + 1
            return {
                "total_canonical_claims": len(claims),
                "claims_by_engine": by_engine,
                "total_purvapaksha_audits": len(audits),
                "audits_by_status": by_verdict,
                "total_ledger_discoveries": len(ledger),
                "ledger_by_tier": by_tier,
            }
        finally:
            con.close()
