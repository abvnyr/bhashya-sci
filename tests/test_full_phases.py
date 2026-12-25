"""Phase 1, Phase 2, Phase 3 & Wave 2 hard exit gate regression tests."""

from __future__ import annotations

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
    """Verify all Wave 2 exit gates: 18 Lean 4 proofs, 24 DE441 eclipses, 16 dossiers, 62+ ledger entries."""
    with KnowledgeGraphStore(tmp_path / "test_bhashya.db") as store:
        # Phase 1 + Wave 2 Hard Exit Gate
        p1 = run_phase1_pipeline(store)
        assert p1["exit_gate_passed"], p1
        assert p1["lean4_derivations_admitted"] == 18
        assert p1["de441_eclipses_admitted"] == 24

        # Phase 2 + Wave 2 Hard Exit Gate
        p2 = run_phase2_pipeline(store, allow_network_ppi=False)
        assert p2["exit_gate_passed"], p2
        assert p2["formulations_admitted"] == 16
        assert len(p2["ranked_dossiers"]) == 16
        # Verify explicit species uncertainty bounds preserved on every dossier
        for d in p2["ranked_dossiers"]:
            low, high = d["species_uncertainty_bounds"]
            assert 0.0 < low <= high <= 1.0
            assert d["purvapaksha_status"] == "SIDDHANTA"
        # Verify both Vatsanābha (ester hydrolysis) & Bhallātaka (thermal decarboxylation) verified by RDKit
        vats = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b2_dossier_07_vatsanabha_shodhana")
        assert vats["shodhana_hydrolysis_verified"] is True
        bhal = next(d for d in p2["ranked_dossiers"] if d["claim_id"] == "b2_dossier_15_bhallataka_shodhana")
        assert bhal["shodhana_hydrolysis_verified"] is True

        # Wave 2 Corpus Mining + Discovery & Value Ledger
        mining = run_corpus_mining_and_cocktail_optimization(tmp_path / "mining")
        ledger_out = build_and_persist_discovery_ledger(
            store,
            ranked_dossiers=p2["ranked_dossiers"],
            mining_report=mining,
            ledger_dir=tmp_path / "ledger",
        )
        assert ledger_out["total_discoveries"] >= 60
        assert (tmp_path / "ledger" / "DISCOVERY_LEDGER.md").exists()

        # Phase 3 Watcher & Export Packaging (offline deterministic check)
        plans = run_live_watcher_sweep(store, allow_network=False)
        assert len(plans) >= 2
        assert any(p.matched_claim_ids for p in plans)

        bench_a = export_engine_a_benchmark(store, out_dir=tmp_path / "bench_a")
        assert bench_a["lean4_proof_count"] == 18
        assert bench_a["de441_eclipse_count"] == 24
        assert (tmp_path / "bench_a" / "manifest.json").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Phase1Derivations.lean").exists()
        assert (tmp_path / "bench_a" / "lean4_project" / "BhashyaSci" / "Wave2Derivations.lean").exists()

        dossiers_b = export_engine_b_dossiers(
            store, p2["ranked_dossiers"], out_dir=tmp_path / "dossiers_b"
        )
        assert dossiers_b["total_dossiers"] == 16
        assert (tmp_path / "dossiers_b" / "ranked_dossiers.json").exists()

        snap = build_ui_snapshot_data(
            store,
            p2["ranked_dossiers"],
            plans,
            discovery_ledger=ledger_out,
            mining_report=mining,
        )
        assert snap["analytics"]["total_canonical_claims"] == 58
        assert snap["analytics"]["total_ledger_discoveries"] == ledger_out["total_discoveries"]
        assert snap["concordism_trap_eval"]["rejection_rate"] == 1.0
