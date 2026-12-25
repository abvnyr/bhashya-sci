"""Modern Grounding Fork: executes scoped deterministic verifiers for Engine A and Engine B."""

from __future__ import annotations

from pydantic import BaseModel, ConfigDict, Field

from agents.forks.formalizer import FormalizationBundle
from schemas.provenance import VerifierArtifact
from verifiers.chemo.runner import ChemoVerifier
from verifiers.ephemeris.runner import EphemerisVerifier
from verifiers.lean4.runner import Lean4Verifier, SymPyVerifier


class GroundingResult(BaseModel):
    """Collection of deterministic external VerifierArtifacts returned by ModernGroundingFork."""

    model_config = ConfigDict(extra="forbid")

    passage_id: str
    artifacts: list[VerifierArtifact] = Field(default_factory=list)
    tokens_estimated: int = 0


class ModernGroundingFork:
    """Runs strictly scoped scientific verifiers (Lean 4, SymPy, JPL DE440/DE441, RDKit/PPI)."""

    def __init__(
        self,
        lean_verifier: Lean4Verifier | None = None,
        sympy_verifier: SymPyVerifier | None = None,
        ephemeris_verifier: EphemerisVerifier | None = None,
        chemo_verifier: ChemoVerifier | None = None,
    ) -> None:
        self.lean_verifier = lean_verifier or Lean4Verifier()
        self.sympy_verifier = sympy_verifier or SymPyVerifier()
        self.ephemeris_verifier = ephemeris_verifier or EphemerisVerifier()
        self.chemo_verifier = chemo_verifier or ChemoVerifier()

    def ground(
        self,
        bundle: FormalizationBundle,
        *,
        use_docker_lean: bool = False,
        allow_network_ppi: bool = False,
    ) -> GroundingResult:
        artifacts: list[VerifierArtifact] = []

        if bundle.derivation is not None:
            d = bundle.derivation
            if d.sympy_expression and "==" in d.sympy_expression:
                lhs, rhs = d.sympy_expression.split("==", 1)
                artifacts.append(self.sympy_verifier.verify_identity(lhs.strip(), rhs.strip()))
            if d.lean4_source:
                artifacts.append(
                    self.lean_verifier.verify_source(
                        d.lean4_source,
                        module_name=d.lean4_module_name or "Candidate",
                        use_docker=use_docker_lean,
                    )
                )

        if bundle.eclipse_record is not None:
            rec = bundle.eclipse_record
            artifacts.append(
                self.ephemeris_verifier.verify_eclipse(
                    target_jd=rec.resolved_julian_day,
                    kind=rec.kind,
                    observer=rec.observer,
                    kernel=rec.ephemeris_kernel,
                )
            )

        if bundle.protocol_graph is not None:
            artifacts.append(
                self.chemo_verifier.verify_protocol_network(
                    bundle.protocol_graph,
                    allow_network_ppi=allow_network_ppi,
                )
            )

        if bundle.shodhana_hydrolysis_pair is not None:
            p_name, p_smiles, prod_name, prod_smiles = bundle.shodhana_hydrolysis_pair
            artifacts.append(
                self.chemo_verifier.verify_shodhana_hydrolysis(
                    parent_name=p_name,
                    parent_smiles=p_smiles,
                    product_name=prod_name,
                    product_smiles=prod_smiles,
                )
            )

        return GroundingResult(
            passage_id=bundle.passage_id,
            artifacts=artifacts,
            tokens_estimated=150 * max(1, len(artifacts)),
        )
