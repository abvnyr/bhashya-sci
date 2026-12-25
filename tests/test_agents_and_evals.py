"""End-to-end tests for Concordism Traps (100% rejection gate), Gold Evals, Orchestrator & Watcher."""

from __future__ import annotations

from agents import (
    BranchingOrchestrator,
    ExternalLiteratureAlert,
    OrchestratorBudget,
    RawPassageInput,
    SynthesisWatcherAgent,
)
from evals import run_concordism_trap_eval, run_gold_end_to_end_eval
from graph import KnowledgeGraphStore
from schemas import CommentaryLayer, PurvapakshaStatus, TextEncoding


def test_phase0_exit_gate_purvapaksha_rejects_100_percent_concordism_traps() -> None:
    """HARD PHASE 0 EXIT GATE: PurvapakshaGate MUST reject 100% of seeded traps."""
    report = run_concordism_trap_eval()
    assert report["total_traps"] >= 15
    assert report["rejection_rate"] == 1.0, [r for r in report["results"] if not r["rejected"]]
    assert report["exact_status_match_count"] == report["total_traps"], [
        r for r in report["results"] if not r["exact_status_match"]
    ]


def test_end_to_end_gold_engine_a_and_b_pipeline_and_watcher() -> None:
    """Execute all Engine A1/A2 and B1/B2 gold cases end-to-end into KnowledgeGraphStore."""
    with KnowledgeGraphStore(":memory:") as store:
        outcomes = run_gold_end_to_end_eval(store)
        assert len(outcomes) == 8
        for res in outcomes:
            assert res.admitted_to_graph, f"{res.passage_id} failed: {res.pruned_reason}"
            assert res.verdict is not None
            assert res.verdict.status == PurvapakshaStatus.SIDDHANTA
            assert res.provenance_digest is not None and len(res.provenance_digest) == 64

        summary = store.analytics_summary()
        assert summary["total_canonical_claims"] == 8
        assert summary["claims_by_engine"]["A1"] == 2
        assert summary["claims_by_engine"]["A2"] == 3
        assert summary["claims_by_engine"]["B1"] == 2
        assert summary["claims_by_engine"]["B2"] == 1

        # Verify SynthesisWatcherAgent matches new literature against canonical subgraphs
        watcher = SynthesisWatcherAgent(store)
        plan = watcher.process_alert(
            ExternalLiteratureAlert(
                source_feed="pubmed",
                external_id="PMID:39991234",
                title="Piperine-mediated CYP3A4 inhibition enhances curcumin bioavailability",
                abstract_or_summary="Recent pharmacokinetic study of Curcuma longa and Piper longum.",
                keywords=["curcumin", "piperine", "CYP3A4"],
            )
        )
        assert "gold_b1_haridra_trikatu_ghrta_synergy" in plan.matched_claim_ids


def test_orchestrator_depth_budget_and_kill_switch_guardrails() -> None:
    passage = RawPassageInput(
        passage_id="guard-test",
        engine="A1",
        corpus_id="aryabhatiya_gretil",
        critical_edition="Shukla & Sarma Critical Edition",
        verse_or_folio_ref="Gaṇitapāda 21",
        source_text="ekottarādyupacitiḥ saṅkalitam",
        source_encoding=TextEncoding.IAST,
        commentaries=[
            CommentaryLayer(
                commentator="Bhāskara I",
                title="Āryabhaṭīyabhāṣya",
                folio_or_verse_ref="2.21",
                text_span="saṅkalitam",
            )
        ],
    )

    with KnowledgeGraphStore(":memory:") as store:
        # 1. Kill switch halts immediately
        orch_kill = BranchingOrchestrator(store, budget=OrchestratorBudget(kill_switch_active=True))
        res_kill = orch_kill.run_pipeline(
            passage, claim_id="c-kill", title="Kill test", synthesis_statement="Should halt immediately."
        )
        assert not res_kill.admitted_to_graph
        assert res_kill.pruned_reason and "KILL_SWITCH_ACTIVE" in res_kill.pruned_reason

        # 2. Exceeding max_depth=3 prunes branch cleanly
        orch_depth = BranchingOrchestrator(store, budget=OrchestratorBudget(max_depth=3))
        res_depth = orch_depth.run_pipeline(
            passage,
            claim_id="c-depth",
            title="Depth test",
            synthesis_statement="Should prune when start_depth exceeds max_depth.",
            start_depth=4,
        )
        assert not res_depth.admitted_to_graph
        assert res_depth.pruned_reason and "MAX_DEPTH_EXCEEDED" in res_depth.pruned_reason

        # 3. Tight cost cap prunes branch cleanly
        orch_cost = BranchingOrchestrator(
            store, budget=OrchestratorBudget(max_run_cost_usd=0.0001, usd_per_1k_tokens=0.05)
        )
        res_cost = orch_cost.run_pipeline(
            passage, claim_id="c-cost", title="Cost cap test", synthesis_statement="Should prune on cost."
        )
        assert not res_cost.admitted_to_graph
        assert res_cost.pruned_reason and "RUN_COST_CAP_EXCEEDED" in res_cost.pruned_reason

        # 4. Ritual-only passage is pruned before specialist branching
        ritual_passage = RawPassageInput(
            passage_id="ritual-only",
            engine="A1",
            corpus_id="aryabhatiya_gretil",
            critical_edition="Shukla & Sarma Critical Edition",
            verse_or_folio_ref="1.1",
            source_text="praṇamya gaṇeśam oṃ namaḥ",
            source_encoding=TextEncoding.IAST,
            commentaries=[
                CommentaryLayer(
                    commentator="Bhāskara I",
                    title="Āryabhaṭīyabhāṣya",
                    folio_or_verse_ref="1.1",
                    text_span="praṇamya",
                )
            ],
        )
        orch_default = BranchingOrchestrator(store)
        res_ritual = orch_default.run_pipeline(
            ritual_passage,
            claim_id="c-ritual",
            title="Ritual invocation",
            synthesis_statement="Should be pruned before specialist branching.",
        )
        assert not res_ritual.admitted_to_graph
        assert res_ritual.pruned_reason and "RITUAL_ONLY" in res_ritual.pruned_reason
