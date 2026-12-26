"""Master autonomous runner executing Phases 0–3 + Wave 2 Corpus Mining + Discovery & Value Ledger."""

from __future__ import annotations

import json
from pathlib import Path
from typing import Any

from evals import run_concordism_trap_eval
from graph import KnowledgeGraphStore
from ledger import build_and_persist_discovery_ledger
from pipelines.phase1_engine_a import run_phase1_pipeline
from pipelines.phase2_engine_b import run_phase2_pipeline
from pipelines.phase3_packaging import (
    EXPORTS_DIR,
    REPO_ROOT,
    UI_OUTPUT_PATH,
    build_ui_snapshot_data,
    export_engine_a_benchmark,
    export_engine_b_dossiers,
    run_live_watcher_sweep,
)
from pipelines.wave2_corpus_miner import run_corpus_mining_and_cocktail_optimization
from ui.build_explorer import build_explorer_html
from verifiers.chemo.shodhana_atlas import build_shodhana_chemistry_atlas

DEFAULT_DB_PATH = REPO_ROOT / "data" / "bhashya_sci.db"
LEDGER_DIR = REPO_ROOT / "ledger"


def run_all_phases(
    *,
    db_path: Path = DEFAULT_DB_PATH,
    allow_network: bool = True,
) -> dict[str, Any]:
    """Execute Phases 0–3 + Waves 2–14 continuously and persist graph, ledger, exports, atlas, and UI."""
    db_path.parent.mkdir(parents=True, exist_ok=True)
    if db_path.exists():
        db_path.unlink()

    with KnowledgeGraphStore(db_path) as store:
        phase0_traps = run_concordism_trap_eval()
        assert phase0_traps["rejection_rate"] == 1.0, "Phase 0 exit gate failed!"

        phase1 = run_phase1_pipeline(store)
        assert phase1["exit_gate_passed"], f"Phase 1 exit gate failed: {phase1}"

        phase2 = run_phase2_pipeline(store, allow_network_ppi=allow_network)
        assert phase2["exit_gate_passed"], f"Phase 2 exit gate failed: {phase2}"

        mining_report = run_corpus_mining_and_cocktail_optimization(EXPORTS_DIR / "corpus_mining")
        shodhana_atlas = build_shodhana_chemistry_atlas(EXPORTS_DIR / "shodhana_chemistry_atlas.json")
        delta_t_curve = phase1["delta_t_curve"]
        discovery_ledger = build_and_persist_discovery_ledger(
            store,
            ranked_dossiers=phase2["ranked_dossiers"],
            mining_report=mining_report,
            delta_t_curve=delta_t_curve,
            shodhana_atlas=shodhana_atlas,
            ledger_dir=LEDGER_DIR,
        )

        watcher_plans = run_live_watcher_sweep(store, allow_network=allow_network)
        bench_a = export_engine_a_benchmark(store, delta_t_curve=delta_t_curve)
        dossiers_b = export_engine_b_dossiers(store, phase2["ranked_dossiers"])
        ui_snapshot = build_ui_snapshot_data(
            store,
            phase2["ranked_dossiers"],
            watcher_plans,
            discovery_ledger=discovery_ledger,
            mining_report=mining_report,
            delta_t_curve=delta_t_curve,
            shodhana_atlas=shodhana_atlas,
        )

        snapshot_path = EXPORTS_DIR / "ui_snapshot.json"
        snapshot_path.parent.mkdir(parents=True, exist_ok=True)
        snapshot_path.write_text(
            json.dumps(ui_snapshot, indent=2, ensure_ascii=False), encoding="utf-8"
        )
        build_explorer_html(snapshot_path=snapshot_path, output_path=UI_OUTPUT_PATH)

        return {
            "db_path": str(db_path),
            "phase0_concordism_rejection_rate": phase0_traps["rejection_rate"],
            "phase0_traps_rejected": phase0_traps["rejected_count"],
            "phase1_lean4_admitted": phase1["lean4_derivations_admitted"],
            "phase1_de441_eclipses_admitted": phase1["de441_eclipses_admitted"],
            "phase1_delta_t_r_squared": delta_t_curve.get("r_squared"),
            "phase1_delta_t_c2_sec_per_cy2": (delta_t_curve.get("coefficients") or {}).get("c2_sec_per_cy2"),
            "phase2_formulations_admitted": phase2["formulations_admitted"],
            "phase2_top_dossier": phase2["ranked_dossiers"][0]["claim_id"] if phase2["ranked_dossiers"] else None,
            "shodhana_atlas_verified": shodhana_atlas["mechanisms_verified"],
            "shodhana_atlas_total": shodhana_atlas["mechanisms_total"],
            "corpus_units_mined": mining_report["corpus_mining"]["total_text_units_scanned"],
            "corpus_fdr_01_significant_pairs": mining_report["corpus_mining"]["fdr_01_significant_pairs"],
            "minimal_cocktails_computed": len(mining_report["minimal_synergistic_cocktails"]),
            "ledger_total_discoveries": discovery_ledger["total_discoveries"],
            "ledger_mean_cvi": discovery_ledger["mean_composite_value_index"],
            "ledger_top_discovery": discovery_ledger["discoveries"][0]["discovery_id"]
            if discovery_ledger["discoveries"]
            else None,
            "ledger_markdown_path": str(LEDGER_DIR / "DISCOVERY_LEDGER.md"),
            "phase3_watcher_alerts_processed": len(watcher_plans),
            "phase3_watcher_triggered_events": sum(1 for p in watcher_plans if p.matched_claim_ids),
            "phase3_engine_a_benchmark_proofs": bench_a["lean4_proof_count"],
            "phase3_engine_b_dossiers": dossiers_b["total_dossiers"],
            "analytics": store.analytics_summary(),
            "snapshot_path": str(snapshot_path),
            "ui_html_path": str(UI_OUTPUT_PATH),
        }


if __name__ == "__main__":
    summary = run_all_phases(allow_network=True)
    print(json.dumps(summary, indent=2, ensure_ascii=False))
