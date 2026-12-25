"""Tests for Wave 2 corpus miner, minimal cocktail optimizer, and Discovery & Value Ledger."""

from __future__ import annotations

import json
import sqlite3
from pathlib import Path

import pytest

from graph import KnowledgeGraphStore
from ledger import (
    DiscoveryValueTier,
    build_and_persist_discovery_ledger,
    compute_composite_value_index,
)
from pipelines.phase2_engine_b import run_phase2_pipeline
from pipelines.wave2_corpus_miner import (
    optimize_minimal_cocktail,
    run_corpus_mining_and_cocktail_optimization,
)


def test_composite_value_index_bounds_and_monotonicity() -> None:
    low = compute_composite_value_index(5.0, 5.0, 5.0, 0.5)
    high = compute_composite_value_index(9.5, 9.5, 9.5, 1.0)
    assert 0.0 <= low < high <= 100.0
    assert compute_composite_value_index(10.0, 10.0, 10.0, 1.0) == 100.0


def test_minimal_cocktail_optimizer_compresses_arogyavardhini() -> None:
    res = optimize_minimal_cocktail(
        "Ārogyavardhinī Core Botanicals",
        ["katuki", "nimba", "haritaki", "bibhitaka", "amalaki", "citraka"],
        coverage_threshold=0.85,
    )
    assert len(res["minimal_cocktail"]) <= 3
    assert res["target_coverage_ratio"] >= 0.85
    assert res["herb_reduction_pct"] >= 50.0
    assert res["cross_herb_synergy_edge_lift"] > 0


def test_corpus_miner_and_ledger_persistence(tmp_path: Path) -> None:
    mining = run_corpus_mining_and_cocktail_optimization(tmp_path / "mining")
    assert (tmp_path / "mining" / "wave2_mining_report.json").exists()
    assert len(mining["minimal_synergistic_cocktails"]) >= 6

    db_path = tmp_path / "ledger_test.db"
    with KnowledgeGraphStore(db_path) as store:
        p2 = run_phase2_pipeline(store, allow_network_ppi=False)
        assert p2["formulations_admitted"] == 16
        assert p2["exit_gate_passed"] is True

        ledger_out = build_and_persist_discovery_ledger(
            store,
            ranked_dossiers=p2["ranked_dossiers"],
            mining_report=mining,
            ledger_dir=tmp_path / "ledger",
        )
        assert ledger_out["total_discoveries"] >= 18
        assert (tmp_path / "ledger" / "DISCOVERY_LEDGER.md").exists()
        assert (tmp_path / "ledger" / "discoveries.json").exists()

        # Verify SQLite persistence and tier filtering
        stored = store.list_discovery_ledger()
        assert len(stored) == ledger_out["total_discoveries"]
        tier1 = store.list_discovery_ledger(
            value_tier=DiscoveryValueTier.TIER_1_HIGH_COMMERCIAL_IP.value
        )
        assert len(tier1) >= 4
        assert stored[0]["composite_value_index"] >= stored[-1]["composite_value_index"]

        # Verify SQLite CHECK constraint rejects invalid value_tier
        with pytest.raises(sqlite3.IntegrityError):
            store.upsert_discovery_ledger_entry(
                {
                    "discovery_id": "bad_tier_entry",
                    "claim_id": None,
                    "wave": "Wave 2",
                    "engine": "B1",
                    "title": "Invalid tier test",
                    "value_tier": "INVALID_TIER",
                    "academic_prestige_score": 5.0,
                    "scientific_novelty_score": 5.0,
                    "commercial_ip_score": 5.0,
                    "epistemic_confidence": 0.5,
                    "composite_value_index": 50.0,
                    "value_thesis": "This should fail SQLite CHECK constraint.",
                    "monetization_or_publication_path": "None.",
                    "next_validation_milestone": "None.",
                    "evidence_summary": "None.",
                    "provenance_digest": "a" * 64,
                }
            )

        parsed_json = json.loads((tmp_path / "ledger" / "discoveries.json").read_text(encoding="utf-8"))
        assert parsed_json["total_discoveries"] == ledger_out["total_discoveries"]
