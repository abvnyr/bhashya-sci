"""Strict unit tests for Pydantic v2 epistemic & domain schemas (Invariants 1–5)."""

from __future__ import annotations

import pytest
from pydantic import ValidationError

from schemas import (
    CanonicalClaim,
    CommentaryLayer,
    EpistemicTag,
    MathematicalDerivation,
    ObjectionSeverity,
    ProcessOperation,
    ProtocolEdge,
    ProtocolGraph,
    ProtocolNode,
    ProvenanceChain,
    PurvapakshaObjection,
    PurvapakshaStatus,
    PurvapakshaVerdict,
    SpeciesCandidate,
    SpeciesResolution,
    TaggedClause,
    TextEncoding,
    VerifierArtifact,
    VerifierKind,
    VerifierStatus,
    VesselMaterial,
    sha256_canonical,
)


def _sample_artifact(
    verifier: VerifierKind = VerifierKind.LEAN4,
    status: VerifierStatus = VerifierStatus.PASSED,
) -> VerifierArtifact:
    h = sha256_canonical({"k": "v"})
    return VerifierArtifact(
        artifact_id="art-001",
        verifier=verifier,
        verifier_version="test-1.0",
        status=status,
        input_hash=h,
        output_hash=h,
        summary="Sample verification artifact.",
    )


def _sample_verdict(status: PurvapakshaStatus = PurvapakshaStatus.SIDDHANTA) -> PurvapakshaVerdict:
    if status == PurvapakshaStatus.SIDDHANTA:
        return PurvapakshaVerdict(
            verdict_id="pv-001",
            status=PurvapakshaStatus.SIDDHANTA,
            siddhanta_summary="Verified formal derivation surviving all adversarial checks.",
        )
    return PurvapakshaVerdict(
        verdict_id="pv-002",
        status=status,
        objections=(
            PurvapakshaObjection(
                code="CONCORDISM_LEAP",
                severity=ObjectionSeverity.CRITICAL,
                violated_invariant="Invariant 5",
                rationale="Anachronistic claim without derivation.",
            ),
        ),
    )


def test_provenance_chain_rejects_colonial_source_and_missing_commentary() -> None:
    clause = TaggedClause(
        clause_id="c1",
        raw_text="vyāsa paridhi",
        normalized_iast="vyāsa paridhi",
        epistemic_tag=EpistemicTag.FORMAL_DERIVATION,
    )
    # Blocked colonial primary source
    with pytest.raises(ValidationError, match="Blocked non-critical primary source"):
        ProvenanceChain(
            corpus_id="aryabhatiya_gretil",
            critical_edition="Griffith 1896 English Translation",
            verse_or_folio_ref="1.1",
            source_text="vyāsa paridhi",
            clauses=(clause,),
            primary_epistemic_tag=EpistemicTag.FORMAL_DERIVATION,
            commentary_lineage=(
                CommentaryLayer(
                    commentator="Bhāskara I",
                    title="Āryabhaṭīyabhāṣya",
                    folio_or_verse_ref="1.1",
                    text_span="vyāsa paridhi",
                ),
            ),
            verifier_artifacts=(_sample_artifact(),),
            purvapaksha_verdict=_sample_verdict(),
        )

    # Missing commentary without root_only_justification
    with pytest.raises(ValidationError, match="CommentaryLayer"):
        ProvenanceChain(
            corpus_id="aryabhatiya_gretil",
            critical_edition="Shukla & Sarma Critical Edition",
            verse_or_folio_ref="1.1",
            source_text="vyāsa paridhi",
            clauses=(clause,),
            primary_epistemic_tag=EpistemicTag.FORMAL_DERIVATION,
            commentary_lineage=(),
            verifier_artifacts=(_sample_artifact(),),
            purvapaksha_verdict=_sample_verdict(),
        )


def test_siddhanta_verdict_cannot_contain_critical_objection() -> None:
    with pytest.raises(ValidationError, match="CRITICAL objections"):
        PurvapakshaVerdict(
            verdict_id="pv-bad",
            status=PurvapakshaStatus.SIDDHANTA,
            siddhanta_summary="Attempt to bypass critical objection.",
            objections=(
                PurvapakshaObjection(
                    code="CRITICAL_BUG",
                    severity=ObjectionSeverity.CRITICAL,
                    violated_invariant="Invariant 5",
                    rationale="Critical objection must block SIDDHANTA.",
                ),
            ),
        )


def test_species_resolution_blocks_ambiguous_single_species_collapse() -> None:
    # Collapsing Brāhmī to single species must fail Invariant 3
    with pytest.raises(ValidationError, match="Species Collapse"):
        SpeciesResolution(
            classical_term_iast="brāhmī",
            candidates=(
                SpeciesCandidate(
                    scientific_name="Bacopa monnieri",
                    plant_part="whole_plant",
                    probability=1.0,
                    region="Pan-Indian",
                    nighantu_citations=("Bhāvaprakāśa Nighaṇṭu",),
                ),
            ),
        )

    # Multi-candidate distribution passes and computes positive entropy
    res = SpeciesResolution(
        classical_term_iast="brāhmī",
        candidates=(
            SpeciesCandidate(
                scientific_name="Bacopa monnieri",
                plant_part="whole_plant",
                probability=0.6,
                region="Kerala",
                nighantu_citations=("Bhāvaprakāśa Nighaṇṭu",),
            ),
            SpeciesCandidate(
                scientific_name="Centella asiatica",
                plant_part="whole_plant",
                probability=0.4,
                region="North India",
                nighantu_citations=("Rāja Nighaṇṭu",),
            ),
        ),
    )
    assert res.shannon_entropy_bits > 0.95


def test_protocol_graph_rejects_cycles_flat_bags_and_missing_shodhana() -> None:
    vatsanabha = SpeciesResolution(
        classical_term_iast="vatsanābha",
        candidates=(
            SpeciesCandidate(
                scientific_name="Aconitum ferox",
                plant_part="root",
                probability=0.7,
                region="Eastern Himalayas",
                nighantu_citations=("Rasaratnasamuccaya",),
            ),
            SpeciesCandidate(
                scientific_name="Aconitum chasmanthum",
                plant_part="root",
                probability=0.3,
                region="Western Himalayas",
                nighantu_citations=("Suśruta Kalpa",),
            ),
        ),
    )

    n1 = ProtocolNode(
        node_id="step1",
        operation=ProcessOperation.POWDERING_CURNA,
        description="Powder raw tubers.",
        input_materials=("vatsanābha",),
        vessel=VesselMaterial.STONE_KHALVA,
        output_state_label="raw_powder",
    )
    n2 = ProtocolNode(
        node_id="step2",
        operation=ProcessOperation.ADMINISTRATION,
        description="Direct administration without detoxification.",
        input_materials=("raw_powder",),
        vessel=VesselMaterial.CLAY_EARTHEN,
        output_state_label="dose",
    )

    # Toxic dravya without SHODHANA_* node must fail
    with pytest.raises(ValidationError, match="SHODHANA"):
        ProtocolGraph(
            protocol_id="proto-unsafe",
            formulation_name_iast="raw-vatsanābha",
            formulation_class="Cūrṇa",
            species_resolutions=(vatsanabha,),
            nodes=(n1, n2),
            edges=(ProtocolEdge(source_node_id="step1", target_node_id="step2", material_transferred="raw_powder"),),
            dosage_and_condition="unsafe raw dose",
        )

    # Cyclic protocol graph must fail
    haridra = SpeciesResolution(
        classical_term_iast="haridrā",
        candidates=(
            SpeciesCandidate(
                scientific_name="Curcuma longa",
                plant_part="rhizome",
                probability=1.0,
                region="Pan-Indian",
                nighantu_citations=("Bhāvaprakāśa Nighaṇṭu",),
            ),
        ),
    )
    with pytest.raises(ValidationError, match="cycle"):
        ProtocolGraph(
            protocol_id="proto-cycle",
            formulation_name_iast="haridrā-loop",
            formulation_class="Kvātha",
            species_resolutions=(haridra,),
            nodes=(n1, n2),
            edges=(
                ProtocolEdge(source_node_id="step1", target_node_id="step2", material_transferred="mat_a"),
                ProtocolEdge(source_node_id="step2", target_node_id="step1", material_transferred="mat_b"),
            ),
            dosage_and_condition="cycle test",
        )


def test_canonical_claim_and_math_derivation_validation() -> None:
    clause = TaggedClause(
        clause_id="c1",
        raw_text="ekottarādyupacitiḥ saṅkalitam",
        normalized_iast="ekottarādyupacitiḥ saṅkalitam",
        epistemic_tag=EpistemicTag.FORMAL_DERIVATION,
    )
    prov = ProvenanceChain(
        corpus_id="aryabhatiya_gretil",
        critical_edition="Shukla & Sarma (1976)",
        verse_or_folio_ref="Gaṇitapāda 21",
        source_text="ekottarādyupacitiḥ saṅkalitam",
        source_encoding=TextEncoding.IAST,
        commentary_lineage=(
            CommentaryLayer(
                commentator="Bhāskara I",
                title="Āryabhaṭīyabhāṣya",
                folio_or_verse_ref="2.21",
                text_span="saṅkalitam",
            ),
        ),
        clauses=(clause,),
        primary_epistemic_tag=EpistemicTag.FORMAL_DERIVATION,
        verifier_artifacts=(_sample_artifact(),),
        purvapaksha_verdict=_sample_verdict(),
    )
    claim = CanonicalClaim(
        claim_id="claim-a1-001",
        engine="A1",
        title="Triangular sum identity",
        synthesis_statement="Verified triangular sum identity from Āryabhaṭīya.",
        provenance=prov,
    )
    claim.assert_canonical_eligible()
    assert len(prov.chain_digest()) == 64

    with pytest.raises(ValidationError, match="lean4_source is required"):
        MathematicalDerivation(
            derivation_id="d-001",
            title="Missing Lean Source",
            tradition_lineage="Āryabhaṭa I",
            statement_modern="2 * S_n = n(n+1)",
            derivation_steps=("step 1",),
            lean4_artifact=_sample_artifact(VerifierKind.LEAN4),
        )
