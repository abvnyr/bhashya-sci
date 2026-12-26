"""Phase 1, Phase 2, Phase 3 & Waves 2–13 hard exit gate regression tests."""

from __future__ import annotations

import json
from pathlib import Path

from graph import KnowledgeGraphStore
from ledger import build_and_persist_discovery_ledger
from pipelines.phase1_engine_a import run_phase1_pipeline
from pipelines.phase2_engine_b import run_phase2_pipeline
from pipelines.phase3_packaging import (
    build_ui_snapshot_data,
    export_engine_a_benchmark,
    export_engine_b_dossiers,
    run_live_watcher_sweep,
)
from pipelines.wave2_corpus_miner import run_corpus_mining_and_cocktail_optimization
from verifiers.chemo.shodhana_atlas import build_shodhana_chemistry_atlas


def test_phase1_phase2_phase3_exit_gates(tmp_path: Path) -> None:
    """Verify all Wave 13 exit gates: 165 Lean 4 proofs, 240 DE441 eclipses (>5,800 yr ΔT & >440° shift), 104 dossiers (Century!), 19/19 Śodhana Atlas (6 classes), 514 ledger entries."""
    with KnowledgeGraphStore(tmp_path / "test_bhashya.db") as store:
        # Phase 1 + Waves 2–13 Hard Exit Gate
        p1 = run_phase1_pipeline(store)
        assert p1["exit_gate_passed"], p1
        assert p1["lean4_derivations_admitted"] == 165
        assert p1["de441_eclipses_admitted"] == 240
        dt_curve = p1["delta_t_curve"]
        assert dt_curve["fit_available"] is True
        assert dt_curve["eclipse_count"] == 240
        assert dt_curve["span_years"] > 5800.0
        assert dt_curve["max_longitude_shift_deg"] > 440.0
        assert dt_curve["r_squared"] > 0.999
        assert 28.0 <= dt_curve["coefficients"]["c2_sec_per_cy2"] <= 36.0

        # Phase 2 + Waves 2–13 Hard Exit Gate
        p2 = run_phase2_pipeline(store, allow_network_ppi=False)
        assert p2["exit_gate_passed"], p2
        assert p2["formulations_admitted"] == 104
        assert len(p2["ranked_dossiers"]) == 104
        # Verify explicit species uncertainty bounds & medchem triage preserved on every dossier
        for d in p2["ranked_dossiers"]:
            low, high = d["species_uncertainty_bounds"]
            assert 0.0 < low <= high <= 1.0
            assert 0.0 <= d["pains_free_ratio"] <= 1.0
            assert d["purvapaksha_status"] == "SIDDHANTA"
        # Verify all 19 RDKit-proven Śodhana chemical transformations across 6 reaction classes
        for shodhana_id in (
            "b2_dossier_07_vatsanabha_shodhana",
            "b2_dossier_08_kupilu_shodhana",
            "b2_dossier_15_bhallataka_shodhana",
            "b2_dossier_23_dhattura_shodhana",
            "b2_dossier_31_langali_shodhana",
            "b2_dossier_33_jayapala_shodhana",
            "b2_dossier_41_karavira_shodhana",
            "b2_dossier_49_snuhi_shodhana",
            "b2_dossier_57_vijaya_shodhana",
            "b2_dossier_64_arka_ksira_shodhana_topical",
            "b2_dossier_65_parasikayavani_shodhana",
            "b2_dossier_73_danti_shodhana",
            "b2_dossier_74_kakamaci_samskara_deglycosylation",
            "b2_dossier_81_puga_tambula_curna_shodhana",
            "b2_dossier_82_katphala_samskara_bioactivation",
            "b2_dossier_89_varahikanda_svedana_shodhana",
            "b2_dossier_90_mandukaparni_sandhana_bioactivation",
            "b2_dossier_97_sarsapa_kalka_myrosinase_activation",
            "b2_dossier_98_tila_taila_murcchana_sesamol",
        ):
            item = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == shodhana_id)
            assert item["shodhana_hydrolysis_verified"] is True, shodhana_id

        # Verify flagship PAINS-clean nanomolar leads across Waves 3–13
        kutaja = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_18_kutaja_kalamegha_tikta")
        assert kutaja["pains_free_ratio"] == 1.0
        assert kutaja["max_pchembl"] >= 8.0
        sadanga = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_26_musta_parpata_bhunimba_jvara")
        assert sadanga["pains_free_ratio"] == 1.0
        assert sadanga["max_pchembl"] >= 7.0
        apamarga = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_37_apamarga_bilva_pippali_ksara")
        assert apamarga["pains_free_ratio"] == 1.0
        assert apamarga["max_pchembl"] >= 8.0
        trijataka = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_45_trijataka_trikatu_carminative")
        assert trijataka["pains_free_ratio"] == 1.0
        assert trijataka["max_pchembl"] >= 7.5
        draksarista = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_54_draksarista_sandhana_resveratrol")
        assert draksarista["pains_free_ratio"] == 1.0
        assert draksarista["max_pchembl"] >= 9.0
        hingvastaka = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_53_hingvastaka_yavani_trikatu_carminative")
        assert hingvastaka["pains_free_ratio"] == 1.0
        assert hingvastaka["max_pchembl"] >= 6.3
        vijaya = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b2_dossier_57_vijaya_shodhana")
        assert vijaya["pains_free_ratio"] == 1.0
        assert vijaya["max_pchembl"] >= 10.0
        lasuna = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_62_rasona_lasuna_ksirapaka_vata")
        assert lasuna["pains_free_ratio"] == 1.0
        assert lasuna["max_pchembl"] >= 8.7
        kamala = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_68_kamala_dhanyaka_lodhra_raktapitta_hima")
        assert kamala["pains_free_ratio"] == 1.0
        assert kamala["max_pchembl"] >= 7.5
        patola = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_67_patoladi_gana_hepatoprotective_kvatha")
        assert patola["pains_free_ratio"] == 1.0
        assert patola["max_pchembl"] >= 6.5
        indravaruni = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_71_indravaruni_patha_patola_virecana")
        assert indravaruni["pains_free_ratio"] == 1.0
        assert indravaruni["max_pchembl"] >= 6.7
        parasika = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b2_dossier_65_parasikayavani_shodhana")
        assert parasika["pains_free_ratio"] == 1.0
        assert parasika["max_pchembl"] >= 9.0
        talisadi = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_75_talisadi_curna_respiratory")
        assert talisadi["pains_free_ratio"] == 1.0
        assert talisadi["max_pchembl"] >= 8.0
        puskara = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_77_puskaramuladi_hrdroga_svasa_kvatha")
        assert puskara["pains_free_ratio"] == 1.0
        assert puskara["max_pchembl"] >= 6.3
        danti = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b2_dossier_73_danti_shodhana")
        assert danti["pains_free_ratio"] == 1.0
        assert danti["max_pchembl"] >= 7.6
        svasahara = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_84_svasahara_satyadi_puskaramula_kvatha")
        assert svasahara["pains_free_ratio"] == 1.0
        assert svasahara["max_pchembl"] >= 9.0
        varahi = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b2_dossier_89_varahikanda_svedana_shodhana")
        assert varahi["pains_free_ratio"] == 1.0
        assert varahi["max_pchembl"] >= 7.3
        madana = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_93_madanaphala_vaca_pippali_vamana_kalpa")
        assert madana["pains_free_ratio"] == 1.0
        assert madana["max_pchembl"] >= 8.0
        sarsapa = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b2_dossier_97_sarsapa_kalka_myrosinase_activation")
        assert sarsapa["pains_free_ratio"] == 1.0
        assert sarsapa["max_pchembl"] >= 7.5
        sirisa = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_99_sirisadi_visaghna_antivenom_kvatha")
        assert sirisa["pains_free_ratio"] == 1.0
        assert sirisa["max_pchembl"] >= 10.2
        kulattha = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_102_kulattha_pasanabheda_yava_asmari_yusa")
        assert kulattha["pains_free_ratio"] == 1.0
        assert kulattha["max_pchembl"] >= 7.5

        # Wave 13 Unified 19-Mechanism / 6-Class Śodhana Chemistry Atlas + 605-file DCS BH-FDR (1,612 Pairs!) & Ledger
        shodhana_atlas = build_shodhana_chemistry_atlas(tmp_path / "shodhana_chemistry_atlas.json")
        assert shodhana_atlas["all_verified"] is True
        assert shodhana_atlas["mechanisms_verified"] == 19
        assert shodhana_atlas["reaction_classes_total"] == 6
        assert (tmp_path / "shodhana_chemistry_atlas.json").exists()

        mining = run_corpus_mining_and_cocktail_optimization(tmp_path / "mining")
        assert mining["corpus_mining"]["total_text_units_scanned"] >= 65000
        assert mining["corpus_mining"]["fdr_01_significant_pairs"] >= 1550
        assert mining["corpus_mining"]["fdr_01_significant_indications"] >= 5
        assert mining["corpus_mining"]["fdr_05_significant_indications"] >= 20
        ledger_out = build_and_persist_discovery_ledger(
            store,
            ranked_dossiers=p2["ranked_dossiers"],
            mining_report=mining,
            delta_t_curve=dt_curve,
            shodhana_atlas=shodhana_atlas,
            ledger_dir=tmp_path / "ledger",
        )
        assert ledger_out["total_discoveries"] >= 514
        assert (tmp_path / "ledger" / "DISCOVERY_LEDGER.md").exists()

        # Phase 3 Watcher & Export Packaging (offline deterministic check)
        plans = run_live_watcher_sweep(store, allow_network=False)
        assert len(plans) >= 2
        assert any(p.matched_claim_ids for p in plans)

        bench_a = export_engine_a_benchmark(
            store, out_dir=tmp_path / "bench_a", delta_t_curve=dt_curve
        )
        assert bench_a["lean4_proof_count"] == 165
        assert bench_a["de441_eclipse_count"] == 240
        assert bench_a["autoformalization_audit"]["total_tasks"] == 165
        assert bench_a["autoformalization_audit"]["pass_rate"] == 1.0
        assert bench_a["autoformalization_audit"]["zero_sorry_verified"] is True
        assert (tmp_path / "bench_a" / "manifest.json").exists()
        assert (tmp_path / "bench_a" / "delta_t_curve_analysis.json").exists()
        jsonl_path = tmp_path / "bench_a" / "benchmark_tasks.jsonl"
        assert jsonl_path.exists()
        jsonl_rows = [json.loads(line) for line in jsonl_path.read_text(encoding="utf-8").splitlines() if line.strip()]
        assert len(jsonl_rows) == 165
        assert all(r["zero_axioms_verified"] and r["lean4_source"] and r["provenance_digest"] for r in jsonl_rows)
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Phase1Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave2Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave3Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave4Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave5Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave6Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave7Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave8Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave9Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave10Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave11Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave12Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave13Derivations.lean").exists()

        dossiers_b = export_engine_b_dossiers(
            store, p2["ranked_dossiers"], out_dir=tmp_path / "dossiers_b"
        )
        assert dossiers_b["total_dossiers"] == 104
        assert (tmp_path / "dossiers_b" / "ranked_dossiers.json").exists()

        snap = build_ui_snapshot_data(
            store,
            p2["ranked_dossiers"],
            plans,
            discovery_ledger=ledger_out,
            mining_report=mining,
            delta_t_curve=dt_curve,
            shodhana_atlas=shodhana_atlas,
        )
        assert snap["analytics"]["total_canonical_claims"] == 509
        assert snap["analytics"]["total_ledger_discoveries"] == ledger_out["total_discoveries"]
        assert snap["delta_t_curve"]["r_squared"] > 0.999
        assert snap["shodhana_atlas"]["mechanisms_verified"] == 19
        assert snap["concordism_trap_eval"]["rejection_rate"] == 1.0
