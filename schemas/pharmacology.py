"""Engine B schemas: Probability-weighted botanical resolution & directed Protocol Graphs."""

from __future__ import annotations

import math
import re
import unicodedata
from enum import StrEnum
from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator, model_validator

from schemas.provenance import EpistemicTag, VerifierArtifact

# Canonical ambiguous Sanskrit botanical / dravya terms exhibiting regional synonym drift.
# Invariant 3 forbids collapsing any of these to a single modern species with p = 1.0.
KNOWN_AMBIGUOUS_DRAVYAS: frozenset[str] = frozenset(
    {
        "brahmi",
        "sankhapuspi",
        "shankhapushpi",
        "daruharidra",
        "pasanabheda",
        "pashanabheda",
        "rasna",
        "vidari",
        "jivanti",
        "murva",
        "bala",
        "punarnava",
        "vatsanabha",
        "guggulu",
        "agnimantha",
        "prasarini",
        "trivrta",
        "trivrt",
        "nagakesara",
        "talisapatra",
        "tagara",
        "sariva",
        "satapuspa",
        "sahacara",
        "sarsapa",
        "bhumyamalaki",
        "karpasa",
        "plaksa",
    }
)

TOXIC_DRAVYAS_REQUIRING_SHODHANA: frozenset[str] = frozenset(
    {
        "vatsanabha",
        "kupeelu",
        "kupilu",
        "bhallataka",
        "gunja",
        "dhattura",
        "karavira",
        "jayapala",
        "langali",
        "snuhi",
        "arkaksira",
        "arka",
        "vijaya",
        "parasikayavani",
        "danti",
        "puga",
        "varahi",
        "parada",
        "haritala",
        "manahsila",
    }
)

_BINOMIAL_RE = re.compile(r"^[A-Z][a-z]+ [a-z][a-z\-]+(?:\s+(?:var\.|subsp\.|ssp\.)\s+[a-z\-]+)?$")


def normalize_sanskrit_key(term: str) -> str:
    """Fold diacritics and non-alpha chars for canonical Sanskrit term lookup."""
    decomposed = unicodedata.normalize("NFKD", term.lower())
    ascii_only = "".join(ch for ch in decomposed if not unicodedata.combining(ch))
    return re.sub(r"[^a-z]", "", ascii_only)


class SpeciesCandidate(BaseModel):
    """Single candidate modern taxon inside a Nighaṇṭu-grounded species distribution."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    scientific_name: str = Field(min_length=5)
    plant_part: str = Field(min_length=2)
    probability: float = Field(gt=0.0, le=1.0)
    region: str = Field(min_length=2)
    nighantu_citations: tuple[str, ...] = Field(min_length=1)
    taxon_or_db_id: str | None = None

    @field_validator("scientific_name")
    @classmethod
    def _validate_binomial(cls, value: str) -> str:
        stripped = value.strip()
        if not _BINOMIAL_RE.match(stripped):
            raise ValueError(
                f"scientific_name '{value}' must be a valid Latin binomial (e.g., 'Bacopa monnieri')."
            )
        return stripped


class SpeciesResolution(BaseModel):
    """Invariant 3: Probability-weighted botanical/mineral species distribution.

    Never collapses an ambiguous Sanskrit term to a single species.
    """

    model_config = ConfigDict(frozen=True, extra="forbid")

    classical_term_iast: str = Field(min_length=2)
    classical_term_slp1: str | None = None
    is_known_ambiguous: bool = False
    candidates: tuple[SpeciesCandidate, ...] = Field(min_length=1)

    @model_validator(mode="after")
    def _validate_distribution(self) -> SpeciesResolution:
        probs = [c.probability for c in self.candidates]
        total = sum(probs)
        if not math.isclose(total, 1.0, abs_tol=1e-3):
            raise ValueError(
                f"SpeciesResolution probabilities for '{self.classical_term_iast}' must sum to 1.0 "
                f"(got {total:.6f})."
            )
        for earlier, later in zip(probs, probs[1:], strict=False):
            if earlier < later - 1e-9:
                raise ValueError(
                    f"SpeciesResolution candidates for '{self.classical_term_iast}' must be sorted "
                    "in descending order of probability."
                )

        names = [c.scientific_name for c in self.candidates]
        if len(set(names)) != len(names):
            raise ValueError(
                f"Duplicate scientific_name entries in SpeciesResolution for '{self.classical_term_iast}'."
            )

        norm_key = normalize_sanskrit_key(self.classical_term_iast)
        ambiguous = self.is_known_ambiguous or (norm_key in KNOWN_AMBIGUOUS_DRAVYAS)
        if ambiguous and (len(self.candidates) < 2 or self.candidates[0].probability >= 0.99):
            raise ValueError(
                f"Invariant 3 violation (Species Collapse): ambiguous term '{self.classical_term_iast}' "
                "must retain >= 2 Nighaṇṭu-grounded candidate species with top probability < 0.99."
            )
        return self

    @property
    def shannon_entropy_bits(self) -> float:
        """Shannon entropy H(X) in bits measuring botanical identification uncertainty."""
        return -sum(c.probability * math.log2(c.probability) for c in self.candidates if c.probability > 0)


class ProcessOperation(StrEnum):
    """Classical pharmaceutic unit operations (*Saṃskāra* / *Kalpanā* / *Śodhana*)."""

    HARVEST = "HARVEST"
    CLEAN_SORT = "CLEAN_SORT"
    SHODHANA_BOIL = "SHODHANA_BOIL"
    SHODHANA_SOAK = "SHODHANA_SOAK"
    SHODHANA_ROAST = "SHODHANA_ROAST"
    DECOCTION_KVATHA = "DECOCTION_KVATHA"
    INFUSION_PHANTA = "INFUSION_PHANTA"
    COLD_MACERATION_HIMA = "COLD_MACERATION_HIMA"
    FERMENTATION_SANDHANA = "FERMENTATION_SANDHANA"
    LIPID_INFUSION_SNEHAPAKA = "LIPID_INFUSION_SNEHAPAKA"
    CALCINATION_PUTA = "CALCINATION_PUTA"
    TRITURATION_BHAVANA = "TRITURATION_BHAVANA"
    POWDERING_CURNA = "POWDERING_CURNA"
    CARRIER_MIX_ANUPANA = "CARRIER_MIX_ANUPANA"
    ADMINISTRATION = "ADMINISTRATION"


SHODHANA_OPERATIONS: frozenset[ProcessOperation] = frozenset(
    {
        ProcessOperation.SHODHANA_BOIL,
        ProcessOperation.SHODHANA_SOAK,
        ProcessOperation.SHODHANA_ROAST,
    }
)


class VesselMaterial(StrEnum):
    """Vessel composition, preserved as an observable catalytic/leaching variable."""

    CLAY_EARTHEN = "CLAY_EARTHEN"
    IRON_LOHA = "IRON_LOHA"
    COPPER_TAMRA = "COPPER_TAMRA"
    BRONZE_KAMSYA = "BRONZE_KAMSYA"
    STONE_KHALVA = "STONE_KHALVA"
    GLASS_OR_INERT = "GLASS_OR_INERT"
    GOLD_OR_SILVER = "GOLD_OR_SILVER"
    UNSPECIFIED = "UNSPECIFIED"


class ThermalRegime(BaseModel):
    """Thermal and temporal parameters of a pharmaceutic processing step."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    intensity: Literal[
        "ambient",
        "solar_drying",
        "mild_mridu",
        "moderate_madhyama",
        "intense_tivra",
        "calcination_puta",
    ]
    estimated_temp_c_range: tuple[float, float] | None = None
    duration_text: str | None = None
    duration_hours: float | None = Field(default=None, gt=0.0)
    reduction_ratio: str | None = None

    @model_validator(mode="after")
    def _validate_temp_range(self) -> ThermalRegime:
        if self.estimated_temp_c_range is not None:
            low, high = self.estimated_temp_c_range
            if low > high:
                raise ValueError("estimated_temp_c_range lower bound must not exceed upper bound.")
        return self


class ProtocolNode(BaseModel):
    """One state-transition node inside an executable pharmaceutic Protocol Graph."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    node_id: str = Field(min_length=2)
    operation: ProcessOperation
    description: str = Field(min_length=5)
    input_materials: tuple[str, ...] = Field(min_length=1)
    solvent_or_medium: str | None = None
    vessel: VesselMaterial = VesselMaterial.UNSPECIFIED
    thermal: ThermalRegime | None = None
    carrier_anupana: str | None = None
    epistemic_tag: EpistemicTag = EpistemicTag.OBSERVABLE_VARIABLE
    output_state_label: str = Field(min_length=2)


class ProtocolEdge(BaseModel):
    """Directed material/state transition edge between two ProtocolNodes."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    source_node_id: str = Field(min_length=2)
    target_node_id: str = Field(min_length=2)
    material_transferred: str = Field(min_length=2)
    condition: str | None = None

    @model_validator(mode="after")
    def _no_self_loop(self) -> ProtocolEdge:
        if self.source_node_id == self.target_node_id:
            raise ValueError("ProtocolEdge cannot form a self-loop.")
        return self


class ProtocolGraph(BaseModel):
    """Invariant 4: Directed state-transition graph for a classical formulation.

    Flat ingredient lists are rejected: every protocol must define >= 2 nodes
    connected by >= 1 directed transition edge forming an acyclic graph (DAG).
    """

    model_config = ConfigDict(frozen=True, extra="forbid")

    protocol_id: str = Field(min_length=3)
    formulation_name_iast: str = Field(min_length=2)
    formulation_class: str = Field(min_length=2)
    species_resolutions: tuple[SpeciesResolution, ...] = Field(min_length=1)
    nodes: tuple[ProtocolNode, ...] = Field(min_length=2)
    edges: tuple[ProtocolEdge, ...] = Field(min_length=1)
    requires_shodhana: bool = False
    dosage_and_condition: str = Field(min_length=4)

    @model_validator(mode="after")
    def _validate_protocol_topology(self) -> ProtocolGraph:
        node_ids = [n.node_id for n in self.nodes]
        if len(set(node_ids)) != len(node_ids):
            raise ValueError("Duplicate node_id detected in ProtocolGraph.")
        node_id_set = set(node_ids)

        adjacency: dict[str, list[str]] = {nid: [] for nid in node_ids}
        indegree: dict[str, int] = {nid: 0 for nid in node_ids}
        for edge in self.edges:
            if edge.source_node_id not in node_id_set:
                raise ValueError(f"ProtocolEdge source_node_id '{edge.source_node_id}' not found.")
            if edge.target_node_id not in node_id_set:
                raise ValueError(f"ProtocolEdge target_node_id '{edge.target_node_id}' not found.")
            adjacency[edge.source_node_id].append(edge.target_node_id)
            indegree[edge.target_node_id] += 1

        # Kahn's topological sort to verify acyclicity
        queue = [nid for nid, deg in indegree.items() if deg == 0]
        visited = 0
        while queue:
            curr = queue.pop()
            visited += 1
            for nxt in adjacency[curr]:
                indegree[nxt] -= 1
                if indegree[nxt] == 0:
                    queue.append(nxt)
        if visited != len(node_ids):
            raise ValueError("ProtocolGraph contains a cycle; preparation pipelines must be a DAG.")

        # Detect toxic dravyas requiring mandatory Śodhana steps
        contains_toxic = any(
            normalize_sanskrit_key(sr.classical_term_iast) in TOXIC_DRAVYAS_REQUIRING_SHODHANA
            for sr in self.species_resolutions
        )
        if self.requires_shodhana or contains_toxic:
            has_shodhana_step = any(n.operation in SHODHANA_OPERATIONS for n in self.nodes)
            if not has_shodhana_step:
                raise ValueError(
                    f"Protocol '{self.protocol_id}' includes a toxic dravya or sets "
                    "requires_shodhana=True, yet omits any SHODHANA_* processing node."
                )

        return self


class PhytochemicalLink(BaseModel):
    """Phytochemical mapped from a species candidate with propagated botanical uncertainty."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    compound_name: str = Field(min_length=2)
    smiles: str = Field(min_length=2)
    pubchem_cid: int | None = Field(default=None, gt=0)
    chembl_id: str | None = None
    source_species: str = Field(min_length=5)
    propagated_species_probability: float = Field(gt=0.0, le=1.0)
    targets: tuple[str, ...] = ()
    expected_bioavailability_effect: str | None = None


class PharmacologyHypothesis(BaseModel):
    """Engine B mechanistic hypothesis dossier linking a ProtocolGraph to chemo/PPI evidence."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    hypothesis_id: str = Field(min_length=3)
    hypothesis_type: Literal[
        "MINIMAL_SYNERGY",
        "ANUPANA_BIOAVAILABILITY",
        "SHODHANA_DETOXIFICATION",
        "SAMSKARA_BIOTRANSFORMATION",
    ]
    protocol: ProtocolGraph
    phytochemicals: tuple[PhytochemicalLink, ...] = Field(min_length=1)
    ppi_pathway_summary: str = Field(min_length=10)
    uncertainty_bounds: tuple[float, float]
    chemo_artifacts: tuple[VerifierArtifact, ...] = Field(min_length=1)

    @model_validator(mode="after")
    def _validate_bounds(self) -> PharmacologyHypothesis:
        low, high = self.uncertainty_bounds
        if not (0.0 <= low <= high <= 1.0):
            raise ValueError(
                f"uncertainty_bounds must satisfy 0.0 <= low <= high <= 1.0 (got {self.uncertainty_bounds})."
            )
        return self
