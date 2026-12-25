"""Immutable provenance, epistemic tagging, and Pūrvapakṣa verdict schemas."""

from __future__ import annotations

import hashlib
import json
from datetime import UTC, datetime
from enum import StrEnum
from typing import Any, Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator, model_validator

BLOCKED_PRIMARY_SOURCE_MARKERS: tuple[str, ...] = (
    "griffith 1896",
    "wilson 1850",
    "max muller translation",
    "max müller translation",
    "pop-spiritual",
    "new age translation",
    "quantum vedas",
    "ancient aliens",
    "whatsapp forward",
    "blog paraphrase",
)


class EpistemicTag(StrEnum):
    """Clause-level epistemic classification (Invariant 2).

    Non-modern context must never be silently deleted; every clause is tagged
    explicitly so circadian, metallurgical, or ritual cues remain auditable.
    """

    OBSERVABLE_VARIABLE = "OBSERVABLE_VARIABLE"
    EMPIRICAL_HEURISTIC = "EMPIRICAL_HEURISTIC"
    FORMAL_DERIVATION = "FORMAL_DERIVATION"
    THEORETICAL_MODEL = "THEORETICAL_MODEL"
    RITUAL_SYMBOLIC_FRAME = "RITUAL_SYMBOLIC_FRAME"


class TextEncoding(StrEnum):
    """Permitted primary source text encodings (no colonial English primary inputs)."""

    IAST = "IAST"
    SLP1 = "SLP1"
    DEVANAGARI = "DEVANAGARI"
    MALAYALAM = "MALAYALAM"
    TAMIL = "TAMIL"
    TEI_XML_IAST = "TEI_XML_IAST"


class SourceRole(StrEnum):
    """Role of a textual layer in a Spine + Halo bundle."""

    MULA = "MULA"
    BHASYA = "BHASYA"
    TIKA = "TIKA"
    VYAKHYA = "VYAKHYA"
    NIGHANTU = "NIGHANTU"
    KOSA = "KOSA"
    INSCRIPTION = "INSCRIPTION"


class VerifierKind(StrEnum):
    """Scoped external deterministic verifiers."""

    LEAN4 = "LEAN4"
    SYMPY = "SYMPY"
    JPL_EPHEMERIS = "JPL_EPHEMERIS"
    RDKIT_CHEMO = "RDKIT_CHEMO"
    PUBCHEM = "PUBCHEM"
    CHEMBL = "CHEMBL"
    STRING_PPI = "STRING_PPI"
    IMPPAT = "IMPPAT"


class VerifierStatus(StrEnum):
    """Execution outcome of an external verifier run."""

    PASSED = "PASSED"
    FAILED = "FAILED"
    INCONCLUSIVE = "INCONCLUSIVE"
    ERROR = "ERROR"


class PurvapakshaStatus(StrEnum):
    """Outcome of adversarial Pūrvapakṣa → Khaṇḍana → Siddhānta review."""

    SIDDHANTA = "SIDDHANTA"
    PRUNED_CONCORDISM = "PRUNED_CONCORDISM"
    PRUNED_SPECIES_COLLAPSE = "PRUNED_SPECIES_COLLAPSE"
    PRUNED_MISSING_VARIABLES = "PRUNED_MISSING_VARIABLES"
    PRUNED_BROKEN_PROVENANCE = "PRUNED_BROKEN_PROVENANCE"
    PRUNED_PHILOLOGY_MISMATCH = "PRUNED_PHILOLOGY_MISMATCH"
    PRUNED_UNVERIFIED = "PRUNED_UNVERIFIED"
    NEEDS_REVISION = "NEEDS_REVISION"


class ObjectionSeverity(StrEnum):
    """Severity level of a Pūrvapakṣa objection."""

    CRITICAL = "CRITICAL"
    MAJOR = "MAJOR"
    MINOR = "MINOR"


def sha256_canonical(obj: Any) -> str:
    """Compute a deterministic SHA-256 hex digest for JSON-serializable objects."""
    serialized = json.dumps(obj, sort_keys=True, ensure_ascii=False, default=str)
    return hashlib.sha256(serialized.encode("utf-8")).hexdigest()


class CommentaryLayer(BaseModel):
    """A commentarial witness (*bhāṣya* / *ṭīkā* / *vyākhyā*) linked to a root verse."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    commentator: str = Field(min_length=2)
    title: str = Field(min_length=2)
    role: SourceRole = SourceRole.BHASYA
    century_ce: int | None = Field(default=None, ge=-1500, le=2000)
    folio_or_verse_ref: str = Field(min_length=1)
    text_span: str = Field(min_length=3)
    encoding: TextEncoding = TextEncoding.IAST
    semantic_notes: str | None = None

    @field_validator("commentator", "title", "folio_or_verse_ref", "text_span")
    @classmethod
    def _must_not_be_blank(cls, value: str) -> str:
        stripped = value.strip()
        if not stripped:
            raise ValueError("Commentary field must not be blank.")
        return stripped


class TaggedClause(BaseModel):
    """Single clause extracted from primary/commentarial text with an epistemic tag."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    clause_id: str = Field(min_length=1)
    raw_text: str = Field(min_length=2)
    normalized_iast: str = Field(min_length=2)
    epistemic_tag: EpistemicTag
    english_gloss: str | None = None
    preserved_context_note: str | None = None

    @field_validator("clause_id", "raw_text", "normalized_iast")
    @classmethod
    def _strip_non_empty(cls, value: str) -> str:
        stripped = value.strip()
        if not stripped:
            raise ValueError("Clause field must not be empty.")
        return stripped


class VerifierArtifact(BaseModel):
    """Immutable record emitted by a deterministic external verifier sandbox."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    artifact_id: str = Field(min_length=3)
    verifier: VerifierKind
    verifier_version: str = Field(min_length=1)
    status: VerifierStatus
    input_hash: str = Field(pattern=r"^[0-9a-f]{64}$")
    output_hash: str = Field(pattern=r"^[0-9a-f]{64}$")
    summary: str = Field(min_length=3)
    payload: dict[str, Any] = Field(default_factory=dict)
    executed_at: datetime = Field(default_factory=lambda: datetime.now(UTC))


class PurvapakshaObjection(BaseModel):
    """Structured adversarial objection raised during Pūrvapakṣa review."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    code: str = Field(min_length=3)
    severity: ObjectionSeverity
    violated_invariant: str = Field(min_length=3)
    rationale: str = Field(min_length=10)


class PurvapakshaVerdict(BaseModel):
    """Mandatory adversarial review verdict guarding canonical graph admission."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    verdict_id: str = Field(min_length=3)
    status: PurvapakshaStatus
    objections: tuple[PurvapakshaObjection, ...] = ()
    khandana_rebuttal: str | None = None
    siddhanta_summary: str | None = None
    reviewer_version: str = Field(default="purvapaksha-0.1.0", min_length=3)
    reviewed_at: datetime = Field(default_factory=lambda: datetime.now(UTC))

    @model_validator(mode="after")
    def _validate_verdict_consistency(self) -> PurvapakshaVerdict:
        critical = [o for o in self.objections if o.severity == ObjectionSeverity.CRITICAL]
        if self.status == PurvapakshaStatus.SIDDHANTA:
            if critical:
                raise ValueError(
                    "PurvapakshaVerdict cannot be SIDDHANTA while CRITICAL objections exist."
                )
            if not self.siddhanta_summary or len(self.siddhanta_summary.strip()) < 10:
                raise ValueError(
                    "SIDDHANTA verdict requires a substantive siddhanta_summary (>= 10 chars)."
                )
        else:
            if not self.objections:
                raise ValueError(
                    f"Non-SIDDHANTA verdict ({self.status.value}) must document at least one objection."
                )
        return self


class ProvenanceChain(BaseModel):
    """Non-negotiable Invariant 1 immutable pointer chain.

    corpus_id -> critical_edition -> verse_or_folio_ref -> commentary_lineage
    -> epistemic_tag -> verifier_artifact -> purvapaksha_verdict
    """

    model_config = ConfigDict(frozen=True, extra="forbid")

    corpus_id: str = Field(min_length=2)
    critical_edition: str = Field(min_length=4)
    verse_or_folio_ref: str = Field(min_length=1)
    source_text: str = Field(min_length=3)
    source_encoding: TextEncoding = TextEncoding.IAST
    commentary_lineage: tuple[CommentaryLayer, ...] = ()
    root_only_justification: str | None = None
    clauses: tuple[TaggedClause, ...] = Field(min_length=1)
    primary_epistemic_tag: EpistemicTag
    verifier_artifacts: tuple[VerifierArtifact, ...] = Field(min_length=1)
    purvapaksha_verdict: PurvapakshaVerdict

    @field_validator("corpus_id", "critical_edition", "verse_or_folio_ref", "source_text")
    @classmethod
    def _non_blank(cls, value: str) -> str:
        stripped = value.strip()
        if not stripped:
            raise ValueError("Provenance pointer fields must not be blank.")
        return stripped

    @field_validator("critical_edition")
    @classmethod
    def _reject_colonial_or_pop_sources(cls, value: str) -> str:
        lowered = value.lower()
        for marker in BLOCKED_PRIMARY_SOURCE_MARKERS:
            if marker in lowered:
                raise ValueError(
                    f"Blocked non-critical primary source detected in critical_edition: '{marker}'"
                )
        return value

    @model_validator(mode="after")
    def _validate_invariants(self) -> ProvenanceChain:
        if not self.commentary_lineage and (
            not self.root_only_justification or len(self.root_only_justification.strip()) < 15
        ):
            raise ValueError(
                "ProvenanceChain must include at least one CommentaryLayer or a substantive "
                "root_only_justification (>= 15 chars)."
            )
        clause_tags = {c.epistemic_tag for c in self.clauses}
        if self.primary_epistemic_tag not in clause_tags:
            raise ValueError(
                f"primary_epistemic_tag ({self.primary_epistemic_tag.value}) must be represented "
                "in at least one TaggedClause."
            )
        return self

    def has_passing_verifier(self) -> bool:
        """Return True iff at least one verifier artifact has status PASSED."""
        return any(a.status == VerifierStatus.PASSED for a in self.verifier_artifacts)

    def chain_digest(self) -> str:
        """Deterministic SHA-256 fingerprint of this immutable provenance chain."""
        return sha256_canonical(self.model_dump(mode="json"))


class CanonicalClaim(BaseModel):
    """A candidate or verified knowledge graph node carrying immutable provenance."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    claim_id: str = Field(min_length=3)
    engine: Literal["A1", "A2", "B1", "B2"]
    title: str = Field(min_length=4)
    synthesis_statement: str = Field(min_length=10)
    provenance: ProvenanceChain
    domain_payload: dict[str, Any] = Field(default_factory=dict)
    version: int = Field(default=1, ge=1)
    created_at: datetime = Field(default_factory=lambda: datetime.now(UTC))

    def assert_canonical_eligible(self) -> None:
        """Raise ValueError if this claim cannot enter the canonical knowledge graph."""
        if not self.provenance.has_passing_verifier():
            raise ValueError(
                f"Claim '{self.claim_id}' cannot enter canonical graph without a PASSED verifier artifact."
            )
        if self.provenance.purvapaksha_verdict.status != PurvapakshaStatus.SIDDHANTA:
            raise ValueError(
                f"Claim '{self.claim_id}' rejected: Pūrvapakṣa status is "
                f"{self.provenance.purvapaksha_verdict.status.value}, not SIDDHANTA."
            )
        if self.provenance.primary_epistemic_tag == EpistemicTag.RITUAL_SYMBOLIC_FRAME:
            raise ValueError(
                f"Claim '{self.claim_id}' has primary_epistemic_tag=RITUAL_SYMBOLIC_FRAME and "
                "cannot be promoted as a verified scientific claim without a mechanistic derivation."
            )
