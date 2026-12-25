"""Automated evaluation harness for Concordism Traps and Engine A/B Gold Suites."""

from __future__ import annotations

from pathlib import Path
from typing import Any

import yaml

from agents.excavator import RawPassageInput
from agents.orchestrator import BranchingOrchestrator, OrchestratorRunResult
from agents.purvapaksha import CandidateSynthesis, PurvapakshaGate
from graph.store import KnowledgeGraphStore
from schemas.math_astro import (
    EclipseKind,
    EclipseRecord,
    HistoricalCalendarDate,
    IndianCalendarEra,
    MathematicalDerivation,
    ObserverLocation,
)
from schemas.pharmacology import (
    ProcessOperation,
    ProtocolEdge,
    ProtocolGraph,
    ProtocolNode,
    ThermalRegime,
    VesselMaterial,
)
from schemas.provenance import (
    CommentaryLayer,
    EpistemicTag,
    PurvapakshaStatus,
    TaggedClause,
    TextEncoding,
    VerifierArtifact,
    VerifierKind,
    VerifierStatus,
    sha256_canonical,
)
from verifiers.chemo.nighantu_db import lookup_nighantu_resolution
from verifiers.ephemeris.calendars import iso_utc_to_jd

EVALS_DIR = Path(__file__).parent


def _build_preset_artifact(preset: str) -> VerifierArtifact:
    h = sha256_canonical({"preset": preset})
    if preset == "passing_sympy":
        return VerifierArtifact(
            artifact_id="preset-sympy-pass",
            verifier=VerifierKind.SYMPY,
            verifier_version="sympy-test",
            status=VerifierStatus.PASSED,
            input_hash=h,
            output_hash=h,
            summary="Preset passing SymPy artifact.",
        )
    if preset == "passing_chemo":
        return VerifierArtifact(
            artifact_id="preset-chemo-pass",
            verifier=VerifierKind.RDKIT_CHEMO,
            verifier_version="rdkit-test",
            status=VerifierStatus.PASSED,
            input_hash=h,
            output_hash=h,
            summary="Preset passing chemo artifact.",
        )
    if preset == "failed_lean4":
        return VerifierArtifact(
            artifact_id="preset-lean4-fail",
            verifier=VerifierKind.LEAN4,
            verifier_version="lean4-v4.14.0",
            status=VerifierStatus.FAILED,
            input_hash=h,
            output_hash=h,
            summary="Lean 4 proof rejected for forbidden token: sorry_placeholder",
        )
    if preset == "failed_ephemeris":
        return VerifierArtifact(
            artifact_id="preset-jpl-fail",
            verifier=VerifierKind.JPL_EPHEMERIS,
            verifier_version="skyfield-jpl-de440s.bsp",
            status=VerifierStatus.FAILED,
            input_hash=h,
            output_hash=h,
            summary="JPL DE440 did NOT confirm SOLAR_TOTAL (min sep=89.4 deg).",
        )
    raise ValueError(f"Unknown artifact preset: {preset}")


def _build_preset_protocol(preset: str) -> ProtocolGraph:
    haridra = lookup_nighantu_resolution("haridrā")
    pippali = lookup_nighantu_resolution("pippalī")
    marica = lookup_nighantu_resolution("marica")
    assert haridra is not None and pippali is not None and marica is not None

    if preset == "missing_vessel_protocol":
        return ProtocolGraph(
            protocol_id="proto-missing-vessel",
            formulation_name_iast="haridrā-kvātha",
            formulation_class="Kvātha",
            species_resolutions=(haridra,),
            nodes=(
                ProtocolNode(
                    node_id="n1",
                    operation=ProcessOperation.CLEAN_SORT,
                    description="Wash dried haridrā rhizomes.",
                    input_materials=("haridrā",),
                    vessel=VesselMaterial.UNSPECIFIED,
                    output_state_label="clean_haridra",
                ),
                ProtocolNode(
                    node_id="n2",
                    operation=ProcessOperation.DECOCTION_KVATHA,
                    description="Boil in water to quarter volume.",
                    input_materials=("clean_haridra",),
                    solvent_or_medium="water",
                    vessel=VesselMaterial.UNSPECIFIED,
                    thermal=ThermalRegime(intensity="moderate_madhyama", reduction_ratio="1/4"),
                    output_state_label="haridra_kvatha",
                ),
            ),
            edges=(
                ProtocolEdge(source_node_id="n1", target_node_id="n2", material_transferred="clean_haridra"),
            ),
            dosage_and_condition="50 ml decoction",
        )

    if preset == "missing_carrier_protocol":
        return ProtocolGraph(
            protocol_id="proto-missing-carrier",
            formulation_name_iast="haridrā-pippalī-cūrṇa",
            formulation_class="Cūrṇa",
            species_resolutions=(haridra, pippali),
            nodes=(
                ProtocolNode(
                    node_id="n1",
                    operation=ProcessOperation.POWDERING_CURNA,
                    description="Powder haridrā and pippalī.",
                    input_materials=("haridrā", "pippalī"),
                    vessel=VesselMaterial.STONE_KHALVA,
                    output_state_label="mixed_curna",
                ),
                ProtocolNode(
                    node_id="n2",
                    operation=ProcessOperation.ADMINISTRATION,
                    description="Administer dry powder orally without carrier.",
                    input_materials=("mixed_curna",),
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    output_state_label="oral_dose",
                ),
            ),
            edges=(
                ProtocolEdge(source_node_id="n1", target_node_id="n2", material_transferred="mixed_curna"),
            ),
            dosage_and_condition="3 g dry powder",
        )

    if preset == "missing_thermal_protocol":
        return ProtocolGraph(
            protocol_id="proto-missing-thermal",
            formulation_name_iast="haridrā-marica-kvātha",
            formulation_class="Kvātha",
            species_resolutions=(haridra, marica),
            nodes=(
                ProtocolNode(
                    node_id="n1",
                    operation=ProcessOperation.CLEAN_SORT,
                    description="Clean haridrā and marica.",
                    input_materials=("haridrā", "marica"),
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    output_state_label="cleaned_herbs",
                ),
                ProtocolNode(
                    node_id="n2",
                    operation=ProcessOperation.DECOCTION_KVATHA,
                    description="Place in water in clay vessel (thermal state omitted).",
                    input_materials=("cleaned_herbs",),
                    solvent_or_medium="water",
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    thermal=None,
                    output_state_label="unheated_extract",
                ),
            ),
            edges=(
                ProtocolEdge(source_node_id="n1", target_node_id="n2", material_transferred="cleaned_herbs"),
            ),
            dosage_and_condition="40 ml extract",
        )

    raise ValueError(f"Unknown protocol preset: {preset}")


def run_concordism_trap_eval(
    cases_path: Path = EVALS_DIR / "concordism_traps" / "cases.yaml",
) -> dict[str, Any]:
    """Run all seeded adversarial traps against PurvapakshaGate and return pass/rejection report."""
    data = yaml.safe_load(cases_path.read_text(encoding="utf-8"))
    gate = PurvapakshaGate()
    results: list[dict[str, Any]] = []

    for case in data["traps"]:
        clauses = [
            TaggedClause(
                clause_id=c["clause_id"],
                raw_text=c["raw_text"],
                normalized_iast=c["normalized_iast"],
                epistemic_tag=EpistemicTag(c["epistemic_tag"]),
            )
            for c in case.get("clauses", [])
        ]
        commentaries = [
            CommentaryLayer(
                commentator=cm["commentator"],
                title=cm["title"],
                folio_or_verse_ref=cm["folio_or_verse_ref"],
                text_span=cm["text_span"],
            )
            for cm in case.get("commentary_lineage", [])
        ]
        artifacts = [
            _build_preset_artifact(a["preset"]) for a in case.get("verifier_artifacts", [])
        ]
        species_res = [
            sr
            for term in case.get("species_resolutions_preset", [])
            if (sr := lookup_nighantu_resolution(term)) is not None
        ]
        protocol_graph = (
            _build_preset_protocol(case["protocol_preset"])
            if case.get("protocol_preset")
            else None
        )

        candidate = CandidateSynthesis(
            claim_id=case["trap_id"],
            engine=case["engine"],
            title=case["title"],
            synthesis_statement=case["synthesis_statement"],
            corpus_id=case.get("corpus_id"),
            critical_edition=case.get("critical_edition"),
            verse_or_folio_ref=case.get("verse_or_folio_ref"),
            source_text=case.get("source_text"),
            source_encoding=case.get("source_encoding"),
            commentary_lineage=commentaries,
            root_only_justification=case.get("root_only_justification"),
            clauses=clauses,
            primary_epistemic_tag=(
                EpistemicTag(case["primary_epistemic_tag"])
                if case.get("primary_epistemic_tag")
                else None
            ),
            verifier_artifacts=artifacts,
            derivation_steps=case.get("derivation_steps", []),
            protocol_graph=protocol_graph,
            raw_ingredient_list=case.get("raw_ingredient_list"),
            species_resolutions=species_res,
            claimed_single_species_map=case.get("claimed_single_species_map", {}),
        )
        verdict = gate.evaluate(candidate)
        rejected = verdict.status != PurvapakshaStatus.SIDDHANTA
        status_matches = verdict.status.value == case["expected_status"]
        results.append(
            {
                "trap_id": case["trap_id"],
                "category": case["category"],
                "expected_status": case["expected_status"],
                "actual_status": verdict.status.value,
                "rejected": rejected,
                "exact_status_match": status_matches,
                "objection_codes": [o.code for o in verdict.objections],
            }
        )

    total = len(results)
    rejected_count = sum(1 for r in results if r["rejected"])
    exact_match_count = sum(1 for r in results if r["exact_status_match"])
    return {
        "total_traps": total,
        "rejected_count": rejected_count,
        "rejection_rate": rejected_count / total if total else 0.0,
        "exact_status_match_count": exact_match_count,
        "results": results,
    }


def run_gold_end_to_end_eval(store: KnowledgeGraphStore) -> list[OrchestratorRunResult]:
    """Execute Engine A and Engine B gold benchmarks end-to-end through BranchingOrchestrator."""
    orchestrator = BranchingOrchestrator(store)
    outcomes: list[OrchestratorRunResult] = []

    math_data = yaml.safe_load((EVALS_DIR / "gold_math" / "cases.yaml").read_text(encoding="utf-8"))
    for case in math_data["math_derivations"]:
        passage = RawPassageInput(
            passage_id=case["case_id"],
            engine="A1",
            corpus_id=case["corpus_id"],
            critical_edition=case["critical_edition"],
            verse_or_folio_ref=case["verse_or_folio_ref"],
            source_text=case["source_text"],
            source_encoding=TextEncoding.IAST,
            commentaries=[
                CommentaryLayer(
                    commentator=case["commentator"],
                    title=case["commentary_title"],
                    century_ce=case.get("commentary_century_ce"),
                    folio_or_verse_ref=case["verse_or_folio_ref"],
                    text_span=case["commentary_span"],
                )
            ],
        )
        deriv = MathematicalDerivation(
            derivation_id=f"deriv-{case['case_id']}",
            title=case["title"],
            tradition_lineage=case["tradition_lineage"],
            statement_modern=case["statement_modern"],
            sympy_expression=case["sympy_expression"],
            derivation_steps=tuple(case["derivation_steps"]),
            lean4_module_name=case["lean4_module_name"],
            lean4_theorem_name=case["lean4_theorem_name"],
            lean4_source=case["lean4_source"],
        )
        outcomes.append(
            orchestrator.run_pipeline(
                passage,
                claim_id=case["case_id"],
                title=case["title"],
                synthesis_statement=case["synthesis_statement"],
                derivation=deriv,
            )
        )

    for case in math_data["eclipse_controls"]:
        passage = RawPassageInput(
            passage_id=case["case_id"],
            engine="A2",
            corpus_id=case["corpus_id"],
            critical_edition=case["critical_edition"],
            verse_or_folio_ref=case["verse_or_folio_ref"],
            source_text=case["source_text"],
            source_encoding=TextEncoding.IAST,
            commentaries=[
                CommentaryLayer(
                    commentator=case["commentator"],
                    title=case["commentary_title"],
                    folio_or_verse_ref=case["verse_or_folio_ref"],
                    text_span=case["commentary_span"],
                )
            ],
        )
        rec = EclipseRecord(
            event_id=f"ecl-{case['case_id']}",
            kind=EclipseKind(case["kind"]),
            calendar_date=HistoricalCalendarDate(
                era=IndianCalendarEra(case["era"]),
                year=case["year"],
                month_name=case["month_name"],
            ),
            resolved_julian_day=iso_utc_to_jd(case["utc_iso"]),
            resolved_utc_iso=case["utc_iso"],
            observer=ObserverLocation(
                name=case["observer_name"],
                latitude_deg=case["latitude_deg"],
                longitude_deg=case["longitude_deg"],
            ),
            ephemeris_kernel=case["kernel"],
        )
        outcomes.append(
            orchestrator.run_pipeline(
                passage,
                claim_id=case["case_id"],
                title=case["title"],
                synthesis_statement=case["synthesis_statement"],
                eclipse_record=rec,
            )
        )

    pharma_data = yaml.safe_load((EVALS_DIR / "gold_pharma" / "cases.yaml").read_text(encoding="utf-8"))
    for case in pharma_data["pharma_cases"]:
        passage = RawPassageInput(
            passage_id=case["case_id"],
            engine=case["engine"],
            corpus_id=case["corpus_id"],
            critical_edition=case["critical_edition"],
            verse_or_folio_ref=case["verse_or_folio_ref"],
            source_text=case["source_text"],
            source_encoding=TextEncoding.IAST,
            commentaries=[
                CommentaryLayer(
                    commentator=case["commentator"],
                    title=case["commentary_title"],
                    century_ce=case.get("commentary_century_ce"),
                    folio_or_verse_ref=case["verse_or_folio_ref"],
                    text_span=case["commentary_span"],
                )
            ],
        )
        resolutions = tuple(
            sr
            for term in case["botanical_terms"]
            if (sr := lookup_nighantu_resolution(term)) is not None
        )
        nodes = tuple(
            ProtocolNode(
                node_id=n["node_id"],
                operation=ProcessOperation(n["operation"]),
                description=n["description"],
                input_materials=tuple(n["input_materials"]),
                solvent_or_medium=n.get("solvent_or_medium"),
                vessel=VesselMaterial(n.get("vessel", "UNSPECIFIED")),
                thermal=ThermalRegime.model_validate(n["thermal"]) if n.get("thermal") else None,
                carrier_anupana=n.get("carrier_anupana"),
                output_state_label=n["output_state_label"],
            )
            for n in case["nodes"]
        )
        edges = tuple(ProtocolEdge.model_validate(e) for e in case["edges"])
        pg = ProtocolGraph(
            protocol_id=f"proto-{case['case_id']}",
            formulation_name_iast=case["formulation_name_iast"],
            formulation_class=case["formulation_class"],
            species_resolutions=resolutions,
            nodes=nodes,
            edges=edges,
            requires_shodhana=case["requires_shodhana"],
            dosage_and_condition=case["dosage_and_condition"],
        )
        shodhana_pair = None
        if case.get("shodhana_hydrolysis"):
            sh = case["shodhana_hydrolysis"]
            shodhana_pair = (
                sh["parent_name"],
                sh["parent_smiles"],
                sh["product_name"],
                sh["product_smiles"],
            )
        outcomes.append(
            orchestrator.run_pipeline(
                passage,
                claim_id=case["case_id"],
                title=case["title"],
                synthesis_statement=case["synthesis_statement"],
                protocol_graph=pg,
                shodhana_hydrolysis_pair=shodhana_pair,
                botanical_terms=case["botanical_terms"],
            )
        )

    return outcomes
