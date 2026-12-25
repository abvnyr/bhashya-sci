# Living Bhāṣya Engine (`bhashya-sci`) — System Architecture

## 1. Architectural Pattern: Budget-Bounded Scientific Excavation DAG

`bhashya-sci` operates as a durable, budget-bounded **Excavate → Branch → Verify → Challenge → Synthesize** directed acyclic graph (DAG) rather than a flat RAG pipeline.

```mermaid
flowchart LR
    C["Spine + Halo Corpus<br/>(IAST / SLP1 / Malayalam)"] --> E["Excavator Agent<br/>Sandhi/Samāsa + Epistemic Tags"]
    E --> B["Branching Orchestrator<br/>max_depth=3, Token/Cost Caps"]
    B --> F1["Philology & Lineage Fork<br/>Commentaries + Nighaṇṭu/Kośa"]
    B --> F2["Formalization & Protocol Fork<br/>Lean 4 / SymPy or Protocol Graph"]
    B --> F3["Modern Grounding Fork<br/>JPL DE441 / PubChem / ChEMBL / STRING"]
    F1 --> P["Pūrvapakṣa Gate<br/>Adversarial Skeptic & Anti-Concordism"]
    F2 --> P
    F3 --> P
    P -- "SIDDHANTA (Verified)" --> G["Provenance-Enforced<br/>Versioned Knowledge Graph"]
    P -- "PRUNED / REJECTED" --> A["Audit & Rejection Log"]
    W["Synthesis & Watcher Agent<br/>PubMed / arXiv / New Texts"] --> B
    G --> W
```

## 2. Dual-Engine Design

### Engine A — Mathematics & Astronomy (Calibration & Academic Prestige)
- **Track A1 (Gaṇita & Kerala School):** Extracts mathematical verses (*mūla*) and commentarial derivations (*bhāṣya*/*yukti*), decodes *Kaṭapayādi* and *Bhūtasaṅkhyā* numeric encodings, symbolically checks expressions in SymPy, and compiles formal proofs in an isolated **Lean 4** verifier sandbox (`verifiers/lean4/`).
- **Track A2 (Historical Ephemerides & Eclipses):** Parses eclipse/conjunction records from *Siddhāntas* and historical inscriptions, converts regional eras (*Śaka*, *Vikrama*, *Kaliyuga*, *Kollam*) to Julian Days / UTC, and validates solar/lunar syzygy geometry against **NASA JPL DE440/DE441** ephemerides (`verifiers/ephemeris/`).

### Engine B — Ethnopharmacology & Pharmaceutics (Scientific Discovery & Commercial IP)
- **Track B1 (Polyherbal Synergies & *Saṃskāra* Delivery):** Parses formulations as directed state-transition **Protocol Graphs** (`Inputs → Processing/Vessel/Thermal/Fermentation State → Carrier/Anupāna → Administration`), resolves ambiguous botanical names via *Nighaṇṭu*-grounded probability distributions (`SpeciesResolution`), and maps candidate phytochemicals onto molecular descriptors (RDKit), PubChem/ChEMBL bioactivity, and STRING PPI networks (`verifiers/chemo/`).
- **Track B2 (Alkaloid *Śodhana* & Toxicology):** Models classical purification transformations (e.g., thermal/aqueous/lipid hydrolysis of toxic diester diterpenoid alkaloids such as aconitine → benzoylaconine/aconine) and tracks chemical safety transformations via RDKit substructure & property checks.

## 3. Core Components & Invariant Enforcement

| Layer | Module | Responsibility |
| --- | --- | --- |
| Schemas | `schemas/provenance.py`, `schemas/math_astro.py`, `schemas/pharmacology.py` | Pydantic v2 strict models enforcing provenance chains, epistemic tags, species distributions, and protocol graphs |
| Ingestion | `corpora/ingest/` | IAST↔SLP1 normalization, *Kaṭapayādi* & *Bhūtasaṅkhyā* decoders, deterministic *sandhi*/compound helpers, license-gated registry loader |
| Verifiers | `verifiers/lean4/`, `verifiers/ephemeris/`, `verifiers/chemo/` | Isolated deterministic verification engines emitting immutable `VerifierArtifact` records with SHA-256 digests |
| Agents | `agents/orchestrator.py`, `agents/excavator.py`, `agents/forks/`, `agents/purvapaksha.py`, `agents/watcher.py` | Budget- and depth-capped branching DAG, specialist forks, mandatory adversarial *Pūrvapakṣa* gate, continuous watcher |
| Storage | `graph/store.py`, `graph/migrations/` | SQLite + DuckDB analytical/versioned knowledge graph enforcing write-time provenance & *Pūrvapakṣa* rejection triggers |
| Evals | `evals/concordism_traps/`, `evals/gold_math/`, `evals/gold_pharma/` | Automated regression suite guarding against concordism, species collapse, missing process variables, and mistranslations |

## 4. Guardrails & Governance

- **Depth & Budget Caps:** `agents/orchestrator.py` hard-caps fork recursion (`max_depth=3`), per-node token budgets, per-run cost caps, and kill-switch abort criteria. Every branch spawn, verifier run, prune reason, and verdict is written to the immutable audit log.
- **License Gate:** `corpora/registry.yaml` is enforced programmatically; blocked or unapproved corpora cannot be fetched by ingestion scripts.
- **Write-Time Integrity:** `graph/store.py` validates every write through both Pydantic v2 models AND SQLite `CHECK` constraints so no partial, unverified, or *Pūrvapakṣa*-rejected claim can enter canonical graph tables.
