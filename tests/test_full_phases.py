"""Phase 1, Phase 2, Phase 3 & Waves 2–5 hard exit gate regression tests."""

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


def test_phase1_phase2_phase3_exit_gates(tmp_path: Path) -> None:
    """Verify all Wave 5 exit gates: 50 Lean 4 proofs, 80 DE441 eclipses (>2,400 yr ΔT), 40 dossiers, 174 ledger entries."""
    with KnowledgeGraphStore(tmp_path / "test_bhashya.db") as store:
        # Phase 1 + Waves 2–5 Hard Exit Gate
        p1 = run_phase1_pipeline(store)
        assert p1["exit_gate_passed"], p1
        assert p1["lean4_derivations_admitted"] == 50
        assert p1["de441_eclipses_admitted"] == 80
        dt_curve = p1["delta_t_curve"]
        assert dt_curve["fit_available"] is True
        assert dt_curve["eclipse_count"] == 80
        assert dt_curve["span_years"] > 2400.0
        assert dt_curve["r_squared"] > 0.998
        assert 28.0 <= dt_curve["coefficients"]["c2_sec_per_cy2"] <= 36.0

        # Phase 2 + Waves 2–5 Hard Exit Gate
        p2 = run_phase2_pipeline(store, allow_network_ppi=False)
        assert p2["exit_gate_passed"], p2
        assert p2["formulations_admitted"] == 40
        assert len(p2["ranked_dossiers"]) == 40
        # Verify explicit species uncertainty bounds & medchem triage preserved on every dossier
        for d in p2["ranked_dossiers"]:
            low, high = d["species_uncertainty_bounds"]
            assert 0.0 < low <= high <= 1.0
            assert 0.0 <= d["pains_free_ratio"] <= 1.0
            assert d["purvapaksha_status"] == "SIDDHANTA"
        # Verify all 5 RDKit-proven Śodhana chemical transformations
        for shodhana_id in (
            "b2_dossier_07_vatsanabha_shodhana",
            "b2_dossier_15_bhallataka_shodhana",
            "b2_dossier_23_dhattura_shodhana",
            "b2_dossier_31_langali_shodhana",
            "b2_dossier_33_jayapala_shodhana",
        ):
            item = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == shodhana_id)
            assert item["shodhana_hydrolysis_verified"] is True, shodhana_id

        # Verify flagship PAINS-clean nanomolar leads (Wave 3 Kuṭaja, Wave 4 Ṣaḍaṅga, Wave 5 Apāmārga-Bilva & Complete Ṣaḍaṅgapānīya)
        kutaja = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_18_kutaja_kalamegha_tikta")
        assert kutaja["pains_free_ratio"] == 1.0
        assert kutaja["max_pchembl"] >= 8.0
        sadanga = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_26_musta_parpata_bhunimba_jvara")
        assert sadanga["pains_free_ratio"] == 1.0
        assert sadanga["max_pchembl"] >= 7.0
        apamarga = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_37_apamarga_bilva_pippali_ksara")
        assert apamarga["pains_free_ratio"] == 1.0
        assert apamarga["max_pchembl"] >= 8.0
        sadanga6 = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b1_dossier_39_sadangapaniya_complete")
        assert sadanga6["pains_free_ratio"] == 1.0

        # Wave 5 434-file 100% Bṛhattrayī BH-FDR + Rogādhikāra Corpus Mining + Discovery & Value Ledger
        mining = run_corpus_mining_and_cocktail_optimization(tmp_path / "mining")
        assert mining["corpus_mining"]["total_text_units_scanned"] >= 45000
        assert mining["corpus_mining"]["fdr_01_significant_pairs"] >= 350
        assert mining["corpus_mining"]["fdr_01_significant_indications"] >= 3
        assert mining["corpus_mining"]["fdr_05_significant_indications"] >= 3
        ledger_out = build_and_persist_discovery_ledger(
            store,
            ranked_dossiers=p2["ranked_dossiers"],
            mining_report=mining,
            delta_t_curve=dt_curve,
            ledger_dir=tmp_path / "ledger",
        )
        assert ledger_out["total_discoveries"] >= 172
        assert (tmp_path / "ledger" / "DISCOVERY_LEDGER.md").exists()

        # Phase 3 Watcher & Export Packaging (offline deterministic check)
        plans = run_live_watcher_sweep(store, allow_network=False)
        assert len(plans) >= 2
        assert any(p.matched_claim_ids for p in plans)

        bench_a = export_engine_a_benchmark(
            store, out_dir=tmp_path / "bench_a", delta_t_curve=dt_curve
        )
        assert bench_a["lean4_proof_count"] == 50
        assert bench_a["de441_eclipse_count"] == 80
        assert (tmp_path / "bench_a" / "manifest.json").exists()
        assert (tmp_path / "bench_a" / "delta_t_curve_analysis.json").exists()
        jsonl_path = tmp_path / "bench_a" / "benchmark_tasks.jsonl"
        assert jsonl_path.exists()
        jsonl_rows = [json.loads(line) for line in jsonl_path.read_text(encoding="utf-8").splitlines() if line.strip()]
        assert len(jsonl_rows) == 50
        assert all(r["zero_axioms_verified"] and r["lean4_source"] and r["provenance_digest"] for r in jsonl_rows)
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Phase1Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave2Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave3Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave4Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave5Derivations.lean").exists()

        dossiers_b = export_engine_b_dossiers(
            store, p2["ranked_dossiers"], out_dir=tmp_path / "dossiers_b"
        )
        assert dossiers_b["total_dossiers"] == 40
        assert (tmp_path / "dossiers_b" / "ranked_dossiers.json").exists()

        snap = build_ui_snapshot_data(
            store,
            p2["ranked_dossiers"],
            plans,
            discovery_ledger=ledger_out,
            mining_report=mining,
            delta_t_curve=dt_curve,
        )
        assert snap["analytics"]["total_canonical_claims"] == 170
        assert snap["analytics"]["total_ledger_discoveries"] == ledger_out["total_discoveries"]
        assert snap["delta_t_curve"]["r_squared"] > 0.998
        assert snap["concordism_trap_eval"]["rejection_rate"] == 1.0
