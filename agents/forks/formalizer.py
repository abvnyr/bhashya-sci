"""Formalization & Protocol Fork: prepares Lean 4/SymPy derivations and Protocol Graphs."""

from __future__ import annotations

from pydantic import BaseModel, ConfigDict

from agents.excavator import ExcavatedPassage
from schemas.math_astro import EclipseRecord, MathematicalDerivation
from schemas.pharmacology import ProtocolGraph


class FormalizationBundle(BaseModel):
    """Structured formalization artifact handed from FormalizerProtocolFork to ModernGroundingFork."""

    model_config = ConfigDict(extra="forbid")

    passage_id: str
    derivation: MathematicalDerivation | None = None
    eclipse_record: EclipseRecord | None = None
    protocol_graph: ProtocolGraph | None = None
    shodhana_hydrolysis_pair: tuple[str, str, str, str] | None = None
    tokens_estimated: int = 0


class FormalizerProtocolFork:
    """Validates and structures Engine A derivations/eclipses and Engine B Protocol Graphs."""

    def formalize(
        self,
        excavated: ExcavatedPassage,
        *,
        derivation: MathematicalDerivation | None = None,
        eclipse_record: EclipseRecord | None = None,
        protocol_graph: ProtocolGraph | None = None,
        shodhana_hydrolysis_pair: tuple[str, str, str, str] | None = None,
    ) -> FormalizationBundle:
        engine = excavated.raw.engine
        if engine == "A1" and derivation is None:
            raise ValueError("Engine A1 formalization requires a MathematicalDerivation payload.")
        if engine == "A2" and eclipse_record is None:
            raise ValueError("Engine A2 formalization requires an EclipseRecord payload.")
        if engine in ("B1", "B2") and protocol_graph is None:
            raise ValueError(f"Engine {engine} formalization requires a directed ProtocolGraph.")

        est_tokens = 250
        if derivation and derivation.lean4_source:
            est_tokens += len(derivation.lean4_source.split()) * 2
        if protocol_graph:
            est_tokens += len(protocol_graph.nodes) * 60

        return FormalizationBundle(
            passage_id=excavated.raw.passage_id,
            derivation=derivation,
            eclipse_record=eclipse_record,
            protocol_graph=protocol_graph,
            shodhana_hydrolysis_pair=shodhana_hydrolysis_pair,
            tokens_estimated=est_tokens,
        )
