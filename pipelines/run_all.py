"""Master autonomous runner executing Phase 0 + Phase 1 + Phase 2 + Phase 3 end-to-end."""

from __future__ import annotations

import json
from pathlib import Path
from typing import Any

from evals import run_concordism_trap_eval
from graph import KnowledgeGraphStore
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
from ui.build_explorer import build_explorer_html

DEFAULT_DB_PATH = REPO_ROOT / "data" / "bhashya_sci.db"


def run_all_phases(
    *,
    db_path: Path = DEFAULT_DB_PATH,
    allow_network: bool = True,
) -> dict[str, Any]:
    """Execute Phases 0–3 continuously and persist canonical graph, exports, and UI snapshot."""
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

        watcher_plans = run_live_watcher_sweep(store, allow_network=allow_network)
        bench_a = export_engine_a_benchmark(store)
        dossiers_b = export_engine_b_dossiers(store, phase2["ranked_dossiers"])
        ui_snapshot = build_ui_snapshot_data(store, phase2["ranked_dossiers"], watcher_plans)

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
            "phase2_formulations_admitted": phase2["formulations_admitted"],
            "phase2_top_dossier": phase2["ranked_dossiers"][0]["claim_id"] if phase2["ranked_dossiers"] else None,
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
