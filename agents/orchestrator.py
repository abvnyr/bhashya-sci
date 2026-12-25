"""Branching Orchestrator: Durable, budget-bounded Excavate -> Branch -> Verify -> Challenge -> Synthesize DAG."""

from __future__ import annotations

import uuid
from typing import Any

from pydantic import BaseModel, ConfigDict, Field

from agents.excavator import ExcavatedPassage, ExcavatorAgent, RawPassageInput
from agents.forks.formalizer import FormalizerProtocolFork
from agents.forks.grounding import ModernGroundingFork
from agents.forks.philology import PhilologyLineageFork
from agents.purvapaksha import CandidateSynthesis, PurvapakshaGate
from graph.store import KnowledgeGraphStore
from schemas.math_astro import EclipseRecord, MathematicalDerivation
from schemas.pharmacology import ProtocolGraph
from schemas.provenance import (
    CanonicalClaim,
    ProvenanceChain,
    PurvapakshaStatus,
    PurvapakshaVerdict,
)


class OrchestratorBudget(BaseModel):
    """Hard depth, token, and compute/cost caps enforced on every DAG execution."""

    model_config = ConfigDict(extra="forbid")

    max_depth: int = Field(default=3, ge=1, le=5)
    max_tokens_per_node: int = Field(default=8_000, ge=100)
    max_run_cost_usd: float = Field(default=1.00, gt=0.0)
    usd_per_1k_tokens: float = Field(default=0.005, ge=0.0)
    kill_switch_active: bool = False


class BranchExecutionRecord(BaseModel):
    """Structured telemetry record for a single spawned DAG branch."""

    branch_id: str
    parent_branch_id: str | None = None
    agent_role: str
    depth: int
    status: str
    tokens_used: int = 0
    cost_usd: float = 0.0
    prune_reason: str | None = None


class OrchestratorRunResult(BaseModel):
    """Complete output of an end-to-end Living Bhāṣya Engine pipeline run."""

    run_id: str
    passage_id: str
    admitted_to_graph: bool
    claim_id: str | None = None
    provenance_digest: str | None = None
    verdict: PurvapakshaVerdict | None = None
    pruned_reason: str | None = None
    total_tokens_used: int = 0
    total_cost_usd: float = 0.0
    branches: list[BranchExecutionRecord] = Field(default_factory=list)


class BranchingOrchestrator:
    """Executes the Excavate -> Branch -> Verify -> Challenge -> Synthesize DAG with hard guardrails."""

    def __init__(
        self,
        store: KnowledgeGraphStore,
        *,
        budget: OrchestratorBudget | None = None,
        excavator: ExcavatorAgent | None = None,
        philology_fork: PhilologyLineageFork | None = None,
        formalizer_fork: FormalizerProtocolFork | None = None,
        grounding_fork: ModernGroundingFork | None = None,
        purvapaksha_gate: PurvapakshaGate | None = None,
    ) -> None:
        self.store = store
        self.budget = budget or OrchestratorBudget()
        self.excavator = excavator or ExcavatorAgent()
        self.philology_fork = philology_fork or PhilologyLineageFork()
        self.formalizer_fork = formalizer_fork or FormalizerProtocolFork()
        self.grounding_fork = grounding_fork or ModernGroundingFork()
        self.purvapaksha_gate = purvapaksha_gate or PurvapakshaGate()

    def _check_guardrails(
        self,
        *,
        run_id: str,
        depth: int,
        branch_role: str,
        parent_branch_id: str | None,
        tokens_spent: int,
        cost_spent: float,
        node_tokens: int,
        branches: list[BranchExecutionRecord],
    ) -> str | None:
        if self.budget.kill_switch_active:
            reason = "KILL_SWITCH_ACTIVE: orchestrator halted execution."
        elif depth > self.budget.max_depth:
            reason = f"MAX_DEPTH_EXCEEDED: depth {depth} exceeds max_depth={self.budget.max_depth}."
        elif node_tokens > self.budget.max_tokens_per_node:
            reason = (
                f"NODE_TOKEN_BUDGET_EXCEEDED: {node_tokens} > {self.budget.max_tokens_per_node}."
            )
        elif (
            cost_spent + (node_tokens / 1000.0) * self.budget.usd_per_1k_tokens
            > self.budget.max_run_cost_usd
        ):
            reason = (
                f"RUN_COST_CAP_EXCEEDED: projected cost exceeds ${self.budget.max_run_cost_usd:.4f}."
            )
        else:
            return None

        branch_id = f"br-{uuid.uuid4().hex[:8]}"
        rec = BranchExecutionRecord(
            branch_id=branch_id,
            parent_branch_id=parent_branch_id,
            agent_role=branch_role,
            depth=depth,
            status="PRUNED",
            tokens_used=0,
            cost_usd=0.0,
            prune_reason=reason,
        )
        branches.append(rec)
        self.store.record_branch_event(
            run_id=run_id,
            branch_id=branch_id,
            parent_branch_id=parent_branch_id,
            agent_role=branch_role,
            depth=depth,
            status="PRUNED",
            prune_reason=reason,
        )
        return reason

    def _log_branch(
        self,
        *,
        run_id: str,
        agent_role: str,
        depth: int,
        status: str,
        tokens: int,
        parent_branch_id: str | None,
        branches: list[BranchExecutionRecord],
        prune_reason: str | None = None,
        metadata: dict[str, Any] | None = None,
    ) -> tuple[str, float]:
        branch_id = f"br-{uuid.uuid4().hex[:8]}"
        cost = round((tokens / 1000.0) * self.budget.usd_per_1k_tokens, 6)
        rec = BranchExecutionRecord(
            branch_id=branch_id,
            parent_branch_id=parent_branch_id,
            agent_role=agent_role,
            depth=depth,
            status=status,
            tokens_used=tokens,
            cost_usd=cost,
            prune_reason=prune_reason,
        )
        branches.append(rec)
        self.store.record_branch_event(
            run_id=run_id,
            branch_id=branch_id,
            parent_branch_id=parent_branch_id,
            agent_role=agent_role,
            depth=depth,
            status=status,
            tokens_used=tokens,
            cost_usd=cost,
            prune_reason=prune_reason,
            metadata=metadata,
        )
        return branch_id, cost

    def run_pipeline(
        self,
        passage: RawPassageInput,
        *,
        claim_id: str,
        title: str,
        synthesis_statement: str,
        derivation: MathematicalDerivation | None = None,
        eclipse_record: EclipseRecord | None = None,
        protocol_graph: ProtocolGraph | None = None,
        shodhana_hydrolysis_pair: tuple[str, str, str, str] | None = None,
        katapayadi_phrases: list[str] | None = None,
        bhutasankhya_token_groups: list[list[str]] | None = None,
        botanical_terms: list[str] | None = None,
        start_depth: int = 0,
        use_docker_lean: bool = False,
        allow_network_ppi: bool = False,
    ) -> OrchestratorRunResult:
        """Execute full DAG for one passage, enforcing depth/cost caps and Pūrvapakṣa admission."""
        run_id = f"run-{uuid.uuid4().hex[:10]}"
        branches: list[BranchExecutionRecord] = []
        total_tokens = 0
        total_cost = 0.0

        # Depth 0: Excavate
        guard_err = self._check_guardrails(
            run_id=run_id,
            depth=start_depth,
            branch_role="ExcavatorAgent",
            parent_branch_id=None,
            tokens_spent=total_tokens,
            cost_spent=total_cost,
            node_tokens=200,
            branches=branches,
        )
        if guard_err:
            return OrchestratorRunResult(
                run_id=run_id,
                passage_id=passage.passage_id,
                admitted_to_graph=False,
                pruned_reason=guard_err,
                branches=branches,
            )

        excavated: ExcavatedPassage = self.excavator.excavate(passage)
        exc_tokens = max(100, len(passage.source_text.split()) * 4)
        root_branch_id, exc_cost = self._log_branch(
            run_id=run_id,
            agent_role="ExcavatorAgent",
            depth=start_depth,
            status="COMPLETED",
            tokens=exc_tokens,
            parent_branch_id=None,
            branches=branches,
            metadata={"density": excavated.scientific_density_score, "should_branch": excavated.should_branch},
        )
        total_tokens += exc_tokens
        total_cost += exc_cost

        if not excavated.should_branch:
            reason = (
                f"LOW_SCIENTIFIC_DENSITY_OR_RITUAL_ONLY: primary={excavated.primary_epistemic_tag.value}, "
                f"density={excavated.scientific_density_score}"
            )
            self._log_branch(
                run_id=run_id,
                agent_role="BranchingOrchestrator",
                depth=start_depth + 1,
                status="PRUNED",
                tokens=0,
                parent_branch_id=root_branch_id,
                branches=branches,
                prune_reason=reason,
            )
            return OrchestratorRunResult(
                run_id=run_id,
                passage_id=passage.passage_id,
                admitted_to_graph=False,
                pruned_reason=reason,
                total_tokens_used=total_tokens,
                total_cost_usd=round(total_cost, 6),
                branches=branches,
            )

        # Depth + 1: Fork 1 (Philology & Lineage)
        fork_depth = start_depth + 1
        guard_err = self._check_guardrails(
            run_id=run_id,
            depth=fork_depth,
            branch_role="PhilologyLineageFork",
            parent_branch_id=root_branch_id,
            tokens_spent=total_tokens,
            cost_spent=total_cost,
            node_tokens=300,
            branches=branches,
        )
        if guard_err:
            return OrchestratorRunResult(
                run_id=run_id,
                passage_id=passage.passage_id,
                admitted_to_graph=False,
                pruned_reason=guard_err,
                total_tokens_used=total_tokens,
                total_cost_usd=round(total_cost, 6),
                branches=branches,
            )

        philology = self.philology_fork.analyze(
            excavated,
            katapayadi_phrases=katapayadi_phrases,
            bhutasankhya_token_groups=bhutasankhya_token_groups,
            botanical_terms=botanical_terms,
        )
        phil_branch_id, phil_cost = self._log_branch(
            run_id=run_id,
            agent_role="PhilologyLineageFork",
            depth=fork_depth,
            status="COMPLETED",
            tokens=philology.tokens_estimated,
            parent_branch_id=root_branch_id,
            branches=branches,
        )
        total_tokens += philology.tokens_estimated
        total_cost += phil_cost

        # Depth + 2: Fork 2 (Formalization & Protocol)
        form_depth = start_depth + 2
        guard_err = self._check_guardrails(
            run_id=run_id,
            depth=form_depth,
            branch_role="FormalizerProtocolFork",
            parent_branch_id=phil_branch_id,
            tokens_spent=total_tokens,
            cost_spent=total_cost,
            node_tokens=400,
            branches=branches,
        )
        if guard_err:
            return OrchestratorRunResult(
                run_id=run_id,
                passage_id=passage.passage_id,
                admitted_to_graph=False,
                pruned_reason=guard_err,
                total_tokens_used=total_tokens,
                total_cost_usd=round(total_cost, 6),
                branches=branches,
            )

        bundle = self.formalizer_fork.formalize(
            excavated,
            derivation=derivation,
            eclipse_record=eclipse_record,
            protocol_graph=protocol_graph,
            shodhana_hydrolysis_pair=shodhana_hydrolysis_pair,
        )
        form_branch_id, form_cost = self._log_branch(
            run_id=run_id,
            agent_role="FormalizerProtocolFork",
            depth=form_depth,
            status="COMPLETED",
            tokens=bundle.tokens_estimated,
            parent_branch_id=phil_branch_id,
            branches=branches,
        )
        total_tokens += bundle.tokens_estimated
        total_cost += form_cost

        # Depth + 3: Fork 3 (Modern Grounding Verifiers)
        ground_depth = start_depth + 3
        guard_err = self._check_guardrails(
            run_id=run_id,
            depth=ground_depth,
            branch_role="ModernGroundingFork",
            parent_branch_id=form_branch_id,
            tokens_spent=total_tokens,
            cost_spent=total_cost,
            node_tokens=300,
            branches=branches,
        )
        if guard_err:
            return OrchestratorRunResult(
                run_id=run_id,
                passage_id=passage.passage_id,
                admitted_to_graph=False,
                pruned_reason=guard_err,
                total_tokens_used=total_tokens,
                total_cost_usd=round(total_cost, 6),
                branches=branches,
            )

        grounding = self.grounding_fork.ground(
            bundle,
            use_docker_lean=use_docker_lean,
            allow_network_ppi=allow_network_ppi,
        )
        ground_branch_id, ground_cost = self._log_branch(
            run_id=run_id,
            agent_role="ModernGroundingFork",
            depth=ground_depth,
            status="COMPLETED",
            tokens=grounding.tokens_estimated,
            parent_branch_id=form_branch_id,
            branches=branches,
            metadata={"artifacts": [a.artifact_id for a in grounding.artifacts]},
        )
        total_tokens += grounding.tokens_estimated
        total_cost += ground_cost

        # Mandatory Pūrvapakṣa Gate (Adversarial Skeptic)
        candidate = CandidateSynthesis(
            claim_id=claim_id,
            engine=passage.engine,
            title=title,
            synthesis_statement=synthesis_statement,
            corpus_id=passage.corpus_id,
            critical_edition=passage.critical_edition,
            verse_or_folio_ref=passage.verse_or_folio_ref,
            source_text=excavated.normalized_iast,
            source_encoding=passage.source_encoding,
            commentary_lineage=passage.commentaries,
            root_only_justification=passage.root_only_justification,
            clauses=excavated.clauses,
            primary_epistemic_tag=excavated.primary_epistemic_tag,
            verifier_artifacts=grounding.artifacts,
            derivation_steps=list(derivation.derivation_steps) if derivation else [],
            protocol_graph=protocol_graph,
            species_resolutions=philology.species_resolutions,
            philology_drift_warnings=philology.drift_warnings,
        )
        verdict = self.purvapaksha_gate.evaluate(candidate)
        self._log_branch(
            run_id=run_id,
            agent_role="PurvapakshaGate",
            depth=ground_depth,
            status=verdict.status.value,
            tokens=150,
            parent_branch_id=ground_branch_id,
            branches=branches,
            prune_reason=verdict.khandana_rebuttal if verdict.status != PurvapakshaStatus.SIDDHANTA else None,
        )
        total_tokens += 150
        total_cost += round((150 / 1000.0) * self.budget.usd_per_1k_tokens, 6)

        if verdict.status != PurvapakshaStatus.SIDDHANTA:
            self.store.record_purvapaksha_audit(
                claim_id=claim_id,
                engine=passage.engine,
                verdict=verdict,
                provenance_digest=None,
            )
            return OrchestratorRunResult(
                run_id=run_id,
                passage_id=passage.passage_id,
                admitted_to_graph=False,
                claim_id=claim_id,
                verdict=verdict,
                pruned_reason=verdict.khandana_rebuttal,
                total_tokens_used=total_tokens,
                total_cost_usd=round(total_cost, 6),
                branches=branches,
            )

        # Synthesize & write to provenance-enforced KnowledgeGraphStore
        provenance = ProvenanceChain(
            corpus_id=passage.corpus_id,
            critical_edition=passage.critical_edition,
            verse_or_folio_ref=passage.verse_or_folio_ref,
            source_text=excavated.normalized_iast,
            source_encoding=passage.source_encoding,
            commentary_lineage=tuple(passage.commentaries),
            root_only_justification=passage.root_only_justification,
            clauses=tuple(excavated.clauses),
            primary_epistemic_tag=excavated.primary_epistemic_tag,
            verifier_artifacts=tuple(grounding.artifacts),
            purvapaksha_verdict=verdict,
        )
        domain_payload: dict[str, Any] = {
            "decoded_quantities": [q.model_dump(mode="json") for q in philology.decoded_quantities],
            "derivation": derivation.model_dump(mode="json") if derivation else None,
            "eclipse_record": eclipse_record.model_dump(mode="json") if eclipse_record else None,
            "protocol_graph": protocol_graph.model_dump(mode="json") if protocol_graph else None,
        }
        canonical = CanonicalClaim(
            claim_id=claim_id,
            engine=passage.engine,
            title=title,
            synthesis_statement=synthesis_statement,
            provenance=provenance,
            domain_payload=domain_payload,
        )
        digest = self.store.write_claim(canonical)
        return OrchestratorRunResult(
            run_id=run_id,
            passage_id=passage.passage_id,
            admitted_to_graph=True,
            claim_id=claim_id,
            provenance_digest=digest,
            verdict=verdict,
            total_tokens_used=total_tokens,
            total_cost_usd=round(total_cost, 6),
            branches=branches,
        )
