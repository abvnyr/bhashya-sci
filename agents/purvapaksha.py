"""Pūrvapakṣa (Adversarial Skeptic & Anti-Concordism Gate).

Modeled on classical Indian philosophical disputation (Pūrvapakṣa -> Khaṇḍana -> Siddhānta).
No candidate synthesis enters the canonical knowledge graph without surviving this gate.
"""

from __future__ import annotations

import re
import uuid
from typing import Literal

from pydantic import BaseModel, ConfigDict, Field

from schemas.pharmacology import (
    KNOWN_AMBIGUOUS_DRAVYAS,
    SHODHANA_OPERATIONS,
    TOXIC_DRAVYAS_REQUIRING_SHODHANA,
    ProtocolGraph,
    SpeciesResolution,
    VesselMaterial,
    normalize_sanskrit_key,
)
from schemas.provenance import (
    BLOCKED_PRIMARY_SOURCE_MARKERS,
    CommentaryLayer,
    EpistemicTag,
    ObjectionSeverity,
    PurvapakshaObjection,
    PurvapakshaStatus,
    PurvapakshaVerdict,
    TaggedClause,
    TextEncoding,
    VerifierArtifact,
    VerifierKind,
    VerifierStatus,
)

# High-precision anti-concordism patterns (Invariant 5): modern physics/biotech/pseudoscience
# anachronisms asserted directly from classical verses without formal mechanistic derivation.
CONCORDISM_ANACHRONISM_PATTERNS: tuple[tuple[str, re.Pattern[str]], ...] = (
    ("quantum_anachronism", re.compile(r"\b(quantum\s+(?:mechanics|entanglement|field|gravity|superposition|computing|physics)|wave\s*function|schr[oö]dinger|heisenberg\s+uncertainty|string\s+theory|zero[- ]point\s+energy)\b", re.I)),
    ("relativity_cosmology_leap", re.compile(r"\b(general\s+relativity|special\s+relativity|einstein'?s?\s+equation|dark\s+matter|dark\s+energy|wormhole|black\s+hole\s+singularity|multiverse\s+physics|big\s+bang\s+proved)\b", re.I)),
    ("nuclear_aviation_myth", re.compile(r"\b(nuclear\s+(?:weapon|fission|fusion|reactor|warhead)|atomic\s+bomb|brahmastra\s+(?:was|is)\s+(?:a\s+)?nuclear|vim[aā]na\s+(?:jet|aircraft|mercury\s+vortex\s+engine|spacecraft)|antigravity\s+propulsion)\b", re.I)),
    ("biotech_anachronism", re.compile(r"\b(stem\s+cell\s+therapy\s+in\s+(?:mahabharata|purana)|test[- ]tube\s+babies\s+in\s+ancient|crispr|gene\s+editing|dna\s+sequencing\s+in\s+vedas|cloning\s+technology\s+in\s+ancient)\b", re.I)),
    ("numerology_speed_of_light_leap", re.compile(r"\b(speed\s+of\s+light\s+(?:in|from)\s+(?:rigveda|ṛgveda|s[aā]ya[nṇ]a|hanum[aā]n\s+ch[aā]l[iī]s[aā])|distance\s+to\s+sun\s+proved\s+by\s+hanum[aā]n)\b", re.I)),
    ("esoteric_vibration_pseudoscience", re.compile(r"\b(morphic\s+resonance|scalar\s+waves|chakra\s+quantum\s+frequency|aura\s+electromagnetic\s+proof|telepathic\s+transmission\s+proved|alchemy\s+transmut(?:es|ed)\s+mercury\s+into\s+gold)\b", re.I)),
    ("blanket_ancient_knew_everything", re.compile(r"\b(proves?\s+ancient\s+sages\s+(?:knew|invented|discovered)\s+modern|identical\s+to\s+modern\s+(?:quantum|relativistic|genomic)|literally\s+describes\s+(?:quarks|bosons|photons|electrons|mitochondria))\b", re.I)),
)

# Textual cues in Sanskrit source text indicating process variables that MUST NOT be dropped
_VESSEL_TEXT_CUES: tuple[tuple[str, VesselMaterial], ...] = (
    ("tāmra", VesselMaterial.COPPER_TAMRA),
    ("tamra", VesselMaterial.COPPER_TAMRA),
    ("loha", VesselMaterial.IRON_LOHA),
    ("ayas", VesselMaterial.IRON_LOHA),
    ("mṛt", VesselMaterial.CLAY_EARTHEN),
    ("mṛtpātra", VesselMaterial.CLAY_EARTHEN),
    ("mṛṇmaya", VesselMaterial.CLAY_EARTHEN),
    ("kāṃsya", VesselMaterial.BRONZE_KAMSYA),
)

_CARRIER_TEXT_CUES: tuple[str, ...] = (
    "ghṛta", "ghrta", "taila", "madhu", "godugdha", "dugdha", "gomūtra", "gomutra", "anupāna", "anupana"
)

_FERMENTATION_OR_HEAT_CUES: tuple[str, ...] = (
    "sandhāna", "sandhana", "āsava", "asava", "ariṣṭa", "arista", "puṭa", "puta",
    "caturthāvaśeṣa", "aṣṭamāvaśeṣa", "kvātha", "kvatha", "pāka", "paka",
)

EXPECTED_VERIFIERS_BY_ENGINE: dict[str, set[VerifierKind]] = {
    "A1": {VerifierKind.LEAN4, VerifierKind.SYMPY},
    "A2": {VerifierKind.JPL_EPHEMERIS},
    "B1": {VerifierKind.RDKIT_CHEMO, VerifierKind.PUBCHEM, VerifierKind.CHEMBL, VerifierKind.STRING_PPI, VerifierKind.IMPPAT},
    "B2": {VerifierKind.RDKIT_CHEMO, VerifierKind.PUBCHEM, VerifierKind.CHEMBL, VerifierKind.IMPPAT},
}


class CandidateSynthesis(BaseModel):
    """Unvetted candidate claim submitted by specialist forks for Pūrvapakṣa review."""

    model_config = ConfigDict(extra="allow")

    claim_id: str = Field(min_length=1)
    engine: Literal["A1", "A2", "B1", "B2"]
    title: str = ""
    synthesis_statement: str = ""
    corpus_id: str | None = None
    critical_edition: str | None = None
    verse_or_folio_ref: str | None = None
    source_text: str | None = None
    source_encoding: TextEncoding | str | None = None
    commentary_lineage: list[CommentaryLayer] = Field(default_factory=list)
    root_only_justification: str | None = None
    clauses: list[TaggedClause] = Field(default_factory=list)
    primary_epistemic_tag: EpistemicTag | None = None
    verifier_artifacts: list[VerifierArtifact] = Field(default_factory=list)
    # Engine A optional structured fields
    derivation_steps: list[str] = Field(default_factory=list)
    # Engine B optional structured fields
    protocol_graph: ProtocolGraph | None = None
    raw_ingredient_list: list[str] | None = None
    species_resolutions: list[SpeciesResolution] = Field(default_factory=list)
    claimed_single_species_map: dict[str, str] = Field(default_factory=dict)
    philology_drift_warnings: list[str] = Field(default_factory=list)


class PurvapakshaGate:
    """Adversarial skeptic enforcing all five non-negotiable epistemic invariants."""

    REVIEWER_VERSION = "purvapaksha-gate-0.1.0"

    def evaluate(self, candidate: CandidateSynthesis) -> PurvapakshaVerdict:
        """Run full adversarial challenge suite and emit a structured PurvapakshaVerdict."""
        objections: list[PurvapakshaObjection] = []

        self._check_provenance(candidate, objections)
        self._check_epistemic_tagging(candidate, objections)
        self._check_anti_concordism(candidate, objections)
        self._check_verifiers(candidate, objections)
        self._check_philology_consistency(candidate, objections)

        if candidate.engine in ("B1", "B2"):
            self._check_species_resolution(candidate, objections)
            self._check_protocol_and_process_variables(candidate, objections)
        elif candidate.engine == "A1":
            self._check_math_derivation_rigor(candidate, objections)

        verdict_id = f"pv-{uuid.uuid4().hex[:12]}"
        critical_objections = [o for o in objections if o.severity == ObjectionSeverity.CRITICAL]

        if not critical_objections:
            return PurvapakshaVerdict(
                verdict_id=verdict_id,
                status=PurvapakshaStatus.SIDDHANTA,
                objections=tuple(objections),
                khandana_rebuttal="No critical epistemic, philological, or verifier defects found.",
                siddhanta_summary=(
                    f"Candidate '{candidate.claim_id}' ({candidate.engine}) survived Pūrvapakṣa "
                    f"review with complete provenance and passing external verification."
                ),
                reviewer_version=self.REVIEWER_VERSION,
            )

        status = self._classify_rejection_status(critical_objections)
        rebuttal = "; ".join(f"[{o.code}] {o.rationale}" for o in critical_objections)
        return PurvapakshaVerdict(
            verdict_id=verdict_id,
            status=status,
            objections=tuple(objections),
            khandana_rebuttal=f"Khaṇḍana rejection ({len(critical_objections)} critical): {rebuttal}",
            siddhanta_summary=None,
            reviewer_version=self.REVIEWER_VERSION,
        )

    def _check_provenance(
        self, candidate: CandidateSynthesis, objections: list[PurvapakshaObjection]
    ) -> None:
        missing = [
            field
            for field in ("corpus_id", "critical_edition", "verse_or_folio_ref", "source_text")
            if not getattr(candidate, field) or not str(getattr(candidate, field)).strip()
        ]
        if missing:
            objections.append(
                PurvapakshaObjection(
                    code="BROKEN_PROVENANCE_FIELDS",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 1: Immutable Provenance Chain",
                    rationale=f"Missing mandatory provenance pointer(s): {', '.join(missing)}.",
                )
            )

        edition_lower = (candidate.critical_edition or "").lower()
        for marker in BLOCKED_PRIMARY_SOURCE_MARKERS:
            if marker in edition_lower:
                objections.append(
                    PurvapakshaObjection(
                        code="BLOCKED_COLONIAL_OR_POP_SOURCE",
                        severity=ObjectionSeverity.CRITICAL,
                        violated_invariant="v1 Anti-Scope & Invariant 1",
                        rationale=(
                            f"Primary source relies on blocked colonial or pop-spiritual edition "
                            f"marker '{marker}' instead of a critical transliterated edition."
                        ),
                    )
                )

        if isinstance(candidate.source_encoding, str) and candidate.source_encoding.upper() not in {
            e.value for e in TextEncoding
        }:
            objections.append(
                PurvapakshaObjection(
                    code="NON_ORIGINAL_PRIMARY_ENCODING",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="v1 Anti-Scope: Original Transliterated Text Required",
                    rationale=(
                        f"Unsupported primary source encoding '{candidate.source_encoding}'. "
                        "Agents must reason over IAST/SLP1/Devanagari/Malayalam/Tamil first."
                    ),
                )
            )

        if not candidate.commentary_lineage and (
            not candidate.root_only_justification
            or len(candidate.root_only_justification.strip()) < 15
        ):
            objections.append(
                PurvapakshaObjection(
                    code="MISSING_COMMENTARY_LINEAGE",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 1: Commentary Halo Required",
                    rationale=(
                        "No commentarial layer (bhāṣya/ṭīkā) attached and no substantive "
                        "root_only_justification provided."
                    ),
                )
            )

    def _check_epistemic_tagging(
        self, candidate: CandidateSynthesis, objections: list[PurvapakshaObjection]
    ) -> None:
        if not candidate.clauses:
            objections.append(
                PurvapakshaObjection(
                    code="MISSING_CLAUSE_EPISTEMIC_TAGS",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 2: Clause-Level Epistemic Tagging",
                    rationale="Candidate lacks clause-level epistemic tags.",
                )
            )
            return

        if candidate.primary_epistemic_tag is None:
            objections.append(
                PurvapakshaObjection(
                    code="MISSING_PRIMARY_EPISTEMIC_TAG",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 2: Clause-Level Epistemic Tagging",
                    rationale="primary_epistemic_tag is unset.",
                )
            )
        elif candidate.primary_epistemic_tag == EpistemicTag.RITUAL_SYMBOLIC_FRAME:
            objections.append(
                PurvapakshaObjection(
                    code="RITUAL_FRAME_PROMOTED_AS_SCIENCE",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 5: Anti-Concordism Gate",
                    rationale=(
                        "Primary clause is tagged RITUAL_SYMBOLIC_FRAME; poetic/metaphysical or "
                        "benedictory frames cannot be promoted as verified scientific claims."
                    ),
                )
            )

        # Check if all extracted clauses are ritual/symbolic
        if all(c.epistemic_tag == EpistemicTag.RITUAL_SYMBOLIC_FRAME for c in candidate.clauses):
            objections.append(
                PurvapakshaObjection(
                    code="ONLY_RITUAL_CLAUSES_PRESENT",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 5: Anti-Concordism Gate",
                    rationale="All extracted textual clauses are RITUAL_SYMBOLIC_FRAME with zero empirical or formal content.",
                )
            )

    def _check_anti_concordism(
        self, candidate: CandidateSynthesis, objections: list[PurvapakshaObjection]
    ) -> None:
        combined_text = f"{candidate.title}\n{candidate.synthesis_statement}"
        for code, pattern in CONCORDISM_ANACHRONISM_PATTERNS:
            match = pattern.search(combined_text)
            if match:
                objections.append(
                    PurvapakshaObjection(
                        code=f"CONCORDISM_{code.upper()}",
                        severity=ObjectionSeverity.CRITICAL,
                        violated_invariant="Invariant 5: Anti-Concordism Gate",
                        rationale=(
                            f"Anachronistic concordism detected ('{match.group(0)}'). Claim maps "
                            "classical text onto modern theory without formal mechanistic equivalence."
                        ),
                    )
                )

    def _check_verifiers(
        self, candidate: CandidateSynthesis, objections: list[PurvapakshaObjection]
    ) -> None:
        if not candidate.verifier_artifacts:
            objections.append(
                PurvapakshaObjection(
                    code="MISSING_VERIFIER_ARTIFACT",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 1 & Invariant 5: External Verification Mandatory",
                    rationale="No external verifier artifact attached; unverified claims are pruned.",
                )
            )
            return

        expected_kinds = EXPECTED_VERIFIERS_BY_ENGINE[candidate.engine]
        domain_passing = [
            a
            for a in candidate.verifier_artifacts
            if a.verifier in expected_kinds and a.status == VerifierStatus.PASSED
        ]
        if not domain_passing:
            statuses = [f"{a.verifier.value}:{a.status.value}" for a in candidate.verifier_artifacts]
            objections.append(
                PurvapakshaObjection(
                    code="NO_PASSING_DOMAIN_VERIFIER",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 1 & Invariant 5: Verifier Pass Required",
                    rationale=(
                        f"Engine {candidate.engine} requires at least one PASSED verifier in "
                        f"{sorted(k.value for k in expected_kinds)}; got {statuses}."
                    ),
                )
            )

        # Fail if any critical domain verifier explicitly FAILED
        for art in candidate.verifier_artifacts:
            if art.verifier in expected_kinds and art.status == VerifierStatus.FAILED:
                objections.append(
                    PurvapakshaObjection(
                        code=f"VERIFIER_FAILED_{art.verifier.value}",
                        severity=ObjectionSeverity.CRITICAL,
                        violated_invariant="Invariant 5: External Verifier Contradiction",
                        rationale=f"External verifier {art.verifier.value} explicitly FAILED: {art.summary}",
                    )
                )

    def _check_math_derivation_rigor(
        self, candidate: CandidateSynthesis, objections: list[PurvapakshaObjection]
    ) -> None:
        if not candidate.derivation_steps:
            objections.append(
                PurvapakshaObjection(
                    code="MISSING_MECHANISTIC_DERIVATION",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 5: Explicit Derivation Required (Engine A1)",
                    rationale="Engine A1 mathematical claim omits explicit stepwise derivation_steps.",
                )
            )

    def _check_philology_consistency(
        self, candidate: CandidateSynthesis, objections: list[PurvapakshaObjection]
    ) -> None:
        if candidate.philology_drift_warnings:
            objections.append(
                PurvapakshaObjection(
                    code="UNRESOLVED_PHILOLOGY_DRIFT",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Philology & Lineage Reconciliation",
                    rationale=(
                        "Unresolved semantic drift or mistranslation flagged across commentaries: "
                        + "; ".join(candidate.philology_drift_warnings)
                    ),
                )
            )

    def _check_species_resolution(
        self, candidate: CandidateSynthesis, objections: list[PurvapakshaObjection]
    ) -> None:
        # 1. Check explicitly claimed single-species collapses
        for raw_term, collapsed_species in candidate.claimed_single_species_map.items():
            norm = normalize_sanskrit_key(raw_term)
            if norm in KNOWN_AMBIGUOUS_DRAVYAS:
                objections.append(
                    PurvapakshaObjection(
                        code="SPECIES_COLLAPSE_AMBIGUOUS_DRAVYA",
                        severity=ObjectionSeverity.CRITICAL,
                        violated_invariant="Invariant 3: Probability-Weighted Species Resolution",
                        rationale=(
                            f"Ambiguous botanical/mineral term '{raw_term}' was collapsed to single "
                            f"species '{collapsed_species}' without a Nighaṇṭu probability distribution."
                        ),
                    )
                )

        # 2. Gather resolutions from top-level or attached ProtocolGraph
        resolutions: list[SpeciesResolution] = list(candidate.species_resolutions)
        if candidate.protocol_graph is not None:
            resolutions.extend(candidate.protocol_graph.species_resolutions)

        if not resolutions:
            objections.append(
                PurvapakshaObjection(
                    code="MISSING_SPECIES_RESOLUTION",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 3: Probability-Weighted Species Resolution",
                    rationale="Engine B claim lacks Nighaṇṭu-grounded SpeciesResolution distributions.",
                )
            )

        # 3. Check if synthesis mentions an ambiguous term not covered by a multi-species resolution
        resolved_keys = {
            normalize_sanskrit_key(r.classical_term_iast): r for r in resolutions
        }
        text_norm_tokens = {
            normalize_sanskrit_key(tok)
            for tok in re.split(r"[\s,;:\(\)\-]+", f"{candidate.source_text or ''} {candidate.synthesis_statement}")
            if tok
        }
        for ambig in KNOWN_AMBIGUOUS_DRAVYAS:
            if ambig in text_norm_tokens:
                res = resolved_keys.get(ambig)
                if res is None or len(res.candidates) < 2 or res.candidates[0].probability >= 0.99:
                    objections.append(
                        PurvapakshaObjection(
                            code="UNRESOLVED_AMBIGUOUS_BOTANICAL_TERM",
                            severity=ObjectionSeverity.CRITICAL,
                            violated_invariant="Invariant 3: Probability-Weighted Species Resolution",
                            rationale=(
                                f"Text references ambiguous classical term '{ambig}' without a "
                                "multi-candidate probability distribution (< 0.99 top weight)."
                            ),
                        )
                    )

    def _check_protocol_and_process_variables(
        self, candidate: CandidateSynthesis, objections: list[PurvapakshaObjection]
    ) -> None:
        if candidate.protocol_graph is None:
            reason = (
                "Formulation was submitted as a flat ingredient list rather than a directed ProtocolGraph."
                if candidate.raw_ingredient_list
                else "Engine B formulation claim omits a structured ProtocolGraph."
            )
            objections.append(
                PurvapakshaObjection(
                    code="FLAT_INGREDIENT_LIST_NO_PROTOCOL_GRAPH",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 4: Protocol-First Extraction",
                    rationale=reason,
                )
            )
            return

        pg = candidate.protocol_graph
        src_lower = (candidate.source_text or "").lower()
        comm_lower = " ".join(c.text_span.lower() for c in candidate.commentary_lineage)
        full_classical = f"{src_lower} {comm_lower}"

        # Check whether vessel metadata present in source text was silently dropped
        for cue, expected_vessel in _VESSEL_TEXT_CUES:
            if cue in full_classical:
                vessels_present = {n.vessel for n in pg.nodes}
                if expected_vessel not in vessels_present and vessels_present == {VesselMaterial.UNSPECIFIED}:
                    objections.append(
                        PurvapakshaObjection(
                            code="MISSING_VESSEL_VARIABLE",
                            severity=ObjectionSeverity.CRITICAL,
                            violated_invariant="Invariant 2 & Invariant 4: Preserve Observable Vessel Variables",
                            rationale=(
                                f"Source text specifies vessel '{cue}' ({expected_vessel.value}), "
                                "but ProtocolGraph omitted vessel metadata (potential catalysis/leaching ablation)."
                            ),
                        )
                    )
                    break

        # Check whether anupāna / lipid / aqueous carrier mentioned in source was silently omitted
        if any(cue in full_classical for cue in _CARRIER_TEXT_CUES):
            has_carrier_or_solvent = any(
                (n.carrier_anupana and n.carrier_anupana.strip())
                or (n.solvent_or_medium and n.solvent_or_medium.strip())
                for n in pg.nodes
            )
            if not has_carrier_or_solvent:
                objections.append(
                    PurvapakshaObjection(
                        code="MISSING_CARRIER_OR_SOLVENT_VARIABLE",
                        severity=ObjectionSeverity.CRITICAL,
                        violated_invariant="Invariant 4: Preserve Anupāna/Solvent Polarity",
                        rationale=(
                            "Classical text specifies a lipid/aqueous carrier or anupāna, but "
                            "ProtocolGraph omits solvent_or_medium and carrier_anupana."
                        ),
                    )
                )

        # Check whether thermal / fermentation state mentioned in source was omitted
        if any(cue in full_classical for cue in _FERMENTATION_OR_HEAT_CUES):
            has_thermal = any(n.thermal is not None for n in pg.nodes)
            if not has_thermal:
                objections.append(
                    PurvapakshaObjection(
                        code="MISSING_THERMAL_OR_FERMENTATION_STATE",
                        severity=ObjectionSeverity.CRITICAL,
                        violated_invariant="Invariant 4: Preserve Thermal/Fermentation State",
                        rationale=(
                            "Classical text specifies thermal reduction, calcination (puṭa), or "
                            "fermentation (sandhāna), but ProtocolGraph has no ThermalRegime metadata."
                        ),
                    )
                )

        # Extra safety check for toxic dravyas referenced in text without Śodhana node
        has_shodhana = any(n.operation in SHODHANA_OPERATIONS for n in pg.nodes)
        text_keys = {
            normalize_sanskrit_key(tok) for tok in re.split(r"[\s,;:\-]+", full_classical) if tok
        }
        toxic_found = text_keys.intersection(TOXIC_DRAVYAS_REQUIRING_SHODHANA)
        if toxic_found and not has_shodhana:
            objections.append(
                PurvapakshaObjection(
                    code="MISSING_SHODHANA_DETOXIFICATION_STEP",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 4 & Engine B2 Safety: Mandatory Śodhana",
                    rationale=(
                        f"Classical source mentions toxic dravya(s) {sorted(toxic_found)}, "
                        "but ProtocolGraph omits mandatory SHODHANA_* purification step."
                    ),
                )
            )

    def _classify_rejection_status(
        self, critical_objections: list[PurvapakshaObjection]
    ) -> PurvapakshaStatus:
        codes = {o.code for o in critical_objections}
        if any(c.startswith("CONCORDISM_") or c in {"RITUAL_FRAME_PROMOTED_AS_SCIENCE", "ONLY_RITUAL_CLAUSES_PRESENT"} for c in codes):
            return PurvapakshaStatus.PRUNED_CONCORDISM
        if any("SPECIES" in c or "AMBIGUOUS_BOTANICAL" in c for c in codes):
            return PurvapakshaStatus.PRUNED_SPECIES_COLLAPSE
        if any(
            c in {
                "FLAT_INGREDIENT_LIST_NO_PROTOCOL_GRAPH",
                "MISSING_VESSEL_VARIABLE",
                "MISSING_CARRIER_OR_SOLVENT_VARIABLE",
                "MISSING_THERMAL_OR_FERMENTATION_STATE",
                "MISSING_SHODHANA_DETOXIFICATION_STEP",
            }
            for c in codes
        ):
            return PurvapakshaStatus.PRUNED_MISSING_VARIABLES
        if any(
            c in {
                "BROKEN_PROVENANCE_FIELDS",
                "BLOCKED_COLONIAL_OR_POP_SOURCE",
                "NON_ORIGINAL_PRIMARY_ENCODING",
                "MISSING_COMMENTARY_LINEAGE",
                "MISSING_CLAUSE_EPISTEMIC_TAGS",
                "MISSING_PRIMARY_EPISTEMIC_TAG",
            }
            for c in codes
        ):
            return PurvapakshaStatus.PRUNED_BROKEN_PROVENANCE
        if "UNRESOLVED_PHILOLOGY_DRIFT" in codes:
            return PurvapakshaStatus.PRUNED_PHILOLOGY_MISMATCH
        return PurvapakshaStatus.PRUNED_UNVERIFIED
