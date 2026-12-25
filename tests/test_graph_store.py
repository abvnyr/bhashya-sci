"""Tests for KnowledgeGraphStore write-time provenance enforcement & immutable audit logs."""

from __future__ import annotations

import sqlite3

import pytest

from graph import KnowledgeGraphStore, ProvenanceViolationError
from schemas import (
    CanonicalClaim,
    CommentaryLayer,
    EpistemicTag,
    ObjectionSeverity,
    ProvenanceChain,
    PurvapakshaObjection,
    PurvapakshaStatus,
    PurvapakshaVerdict,
    TaggedClause,
    VerifierArtifact,
    VerifierKind,
    VerifierStatus,
    sha256_canonical,
)


def _make_claim(
    *,
    claim_id: str = "claim-001",
    verifier_status: VerifierStatus = VerifierStatus.PASSED,
    verdict_status: PurvapakshaStatus = PurvapakshaStatus.SIDDHANTA,
    tag: EpistemicTag = EpistemicTag.FORMAL_DERIVATION,
) -> CanonicalClaim:
    h = sha256_canonical({"claim": claim_id})
    art = VerifierArtifact(
        artifact_id=f"art-{claim_id}",
        verifier=VerifierKind.LEAN4,
        verifier_version="v4.14.0",
        status=verifier_status,
        input_hash=h,
        output_hash=h,
        summary="Test artifact.",
    )
    if verdict_status == PurvapakshaStatus.SIDDHANTA:
        verdict = PurvapakshaVerdict(
            verdict_id=f"pv-{claim_id}",
            status=PurvapakshaStatus.SIDDHANTA,
            siddhanta_summary="Survived Pūrvapakṣa adversarial review.",
        )
    else:
        verdict = PurvapakshaVerdict(
            verdict_id=f"pv-{claim_id}",
            status=verdict_status,
            objections=(
                PurvapakshaObjection(
                    code="REJECTED",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 5",
                    rationale="Rejected by Pūrvapakṣa gate.",
                ),
            ),
        )
    prov = ProvenanceChain(
        corpus_id="aryabhatiya_gretil",
        critical_edition="Shukla & Sarma Critical Edition",
        verse_or_folio_ref="Gaṇitapāda 21",
        source_text="ekottarādyupacitiḥ saṅkalitam",
        commentary_lineage=(
            CommentaryLayer(
                commentator="Bhāskara I",
                title="Āryabhaṭīyabhāṣya",
                folio_or_verse_ref="2.21",
                text_span="ekottarādyupacitiḥ",
            ),
        ),
        clauses=(
            TaggedClause(
                clause_id="c1",
                raw_text="ekottarādyupacitiḥ saṅkalitam",
                normalized_iast="ekottarādyupacitiḥ saṅkalitam",
                epistemic_tag=tag,
            ),
        ),
        primary_epistemic_tag=tag,
        verifier_artifacts=(art,),
        purvapaksha_verdict=verdict,
    )
    return CanonicalClaim(
        claim_id=claim_id,
        engine="A1",
        title="Saṅkalita Identity",
        synthesis_statement="Verified triangular sum rule from Āryabhaṭīya.",
        provenance=prov,
    )


def test_store_rejects_unverified_and_pruned_claims_while_logging_audit() -> None:
    with KnowledgeGraphStore(":memory:") as store:
        # 1. Failed verifier rejected
        bad_ver = _make_claim(claim_id="bad-ver", verifier_status=VerifierStatus.FAILED)
        with pytest.raises(ProvenanceViolationError, match="PASSED verifier"):
            store.write_claim(bad_ver)

        # 2. Non-SIDDHANTA verdict rejected
        bad_pv = _make_claim(claim_id="bad-pv", verdict_status=PurvapakshaStatus.PRUNED_CONCORDISM)
        with pytest.raises(ProvenanceViolationError, match="SIDDHANTA"):
            store.write_claim(bad_pv)

        # 3. Ritual-frame claim rejected
        bad_ritual = _make_claim(claim_id="bad-ritual", tag=EpistemicTag.RITUAL_SYMBOLIC_FRAME)
        with pytest.raises(ProvenanceViolationError, match="RITUAL_SYMBOLIC_FRAME"):
            store.write_claim(bad_ritual)

        # Canonical graph remains empty, while all 3 rejection attempts are recorded in audit log
        assert store.list_claims() == []
        audits = store.get_audit_history()
        assert len(audits) == 3


def test_sqlite_constraints_block_raw_bypass_and_audit_tampering() -> None:
    with KnowledgeGraphStore(":memory:") as store:
        # Raw SQL write bypassing Python with PRUNED_CONCORDISM MUST fail SQLite CHECK constraint
        with pytest.raises(sqlite3.IntegrityError):
            store._conn.execute(
                """
                INSERT INTO canonical_claims VALUES (
                    'bypass-1', 1, 'A1', 'Bypass title', 'Bypass synthesis statement',
                    'corp', 'edition', '1.1', 'FORMAL_DERIVATION',
                    'art-1', 'PASSED', 'pv-1', 'PRUNED_CONCORDISM',
                    '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef',
                    '{"provenance":"mock_json_payload"}', '{}', '2026-12-25', '2026-12-25'
                )
                """
            )

        # Insert valid claim and confirm audit log cannot be modified or deleted
        good = _make_claim(claim_id="good-001")
        digest = store.write_claim(good)
        assert len(digest) == 64

        with pytest.raises(sqlite3.IntegrityError, match="append-only"):
            store._conn.execute("DELETE FROM purvapaksha_audit_log")

        with pytest.raises(sqlite3.IntegrityError, match="append-only"):
            store._conn.execute("UPDATE purvapaksha_audit_log SET status = 'SIDDHANTA'")


def test_store_versioning_edges_and_duckdb_analytics() -> None:
    with KnowledgeGraphStore(":memory:") as store:
        c1 = _make_claim(claim_id="claim-root")
        c2 = _make_claim(claim_id="claim-child")
        store.write_claim(c1)
        store.write_claim(c1)  # second write increments version to 2
        store.write_claim(c2)

        store.add_edge("edge-1", "claim-child", "claim-root", "DERIVES_FROM", weight=0.95)
        fetched = store.get_claim("claim-root")
        assert fetched is not None
        assert len(store.get_edges("claim-root")) == 1

        summary = store.analytics_summary()
        assert summary["total_canonical_claims"] == 2
        assert summary["claims_by_engine"]["A1"] == 2
        assert summary["audits_by_status"]["SIDDHANTA"] == 3
