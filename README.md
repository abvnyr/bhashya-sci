# Living Bhāṣya Engine (`bhashya-sci`)

A self-branching, adversarially verified multi-agent research platform that treats ancient Indian scientific corpora as structured, interlinked knowledge graphs rather than flat documents.

## Dual-Engine Architecture

- **Engine A — Mathematics & Astronomy (Calibration & Academic Prestige Engine):** Auto-formalizes Sanskrit and Malayalam mathematical derivations (*Āryabhaṭīya*, *Brāhmasphuṭasiddhānta*, *Tantrasaṅgraha*, *Yuktibhāṣā*, *Kriyākramakarī*) into machine-verified **Lean 4** / **SymPy** proofs, and cross-correlates historical eclipse and conjunction records against **NASA JPL DE440/DE441** ephemerides.
- **Engine B — Ethnopharmacology & Pharmaceutics (Scientific Discovery & Commercial IP Engine):** Parses classical pharmaceutic and toxicological texts (*Śārṅgadhara Saṃhitā*, *Caraka Saṃhitā*, *Suśruta Saṃhitā*, *Aṣṭāṅgahṛdaya*) into directed **state-transition Protocol Graphs**, preserves probability-weighted botanical species distributions via *Nighaṇṭus*, and maps formulations onto modern chemoinformatics and PPI networks (IMPPAT 2.0/3.0, PubChem, ChEMBL, STRING).

## Non-Negotiable Epistemic Invariants

1. **Immutable Provenance Chain:** `corpus_id → critical_edition → verse_or_folio_ref → commentary_lineage → epistemic_tag → verifier_artifact → purvapaksha_verdict`.
2. **Clause-Level Epistemic Tagging:** Every extracted clause is tagged as `OBSERVABLE_VARIABLE`, `EMPIRICAL_HEURISTIC`, `FORMAL_DERIVATION`, `THEORETICAL_MODEL`, or `RITUAL_SYMBOLIC_FRAME` — never silently deleted.
3. **Probability-Weighted Species Resolution:** Ambiguous Sanskrit botanical/mineral terms are stored as ranked, *Nighaṇṭu*-grounded probability distributions rather than collapsed to one species.
4. **Protocol-First Extraction:** Formulations are directed state-transition graphs (capturing fermentation, calcination, vessels, carriers, and timing), never flat ingredient lists.
5. **Anti-Concordism Gate (*Pūrvapakṣa*):** No node enters the canonical knowledge graph without surviving adversarial *Pūrvapakṣa → Khaṇḍana → Siddhānta* review.

## Quickstart

```bash
uv sync --extra dev
uv run python -m pipelines.run_all
uv run pytest -v
```

## Documentation & Living Outputs

- [Discovery & Value Ledger](ledger/DISCOVERY_LEDGER.md) (`ledger/discoveries.json` — 259 scored discoveries across 4 value tiers, mean CVI 79.65/100)
- [Project Status & Wave 7 Scoreboard](PROJECT_STATUS.md)
- [Lean 4 Auto-Formalization Benchmark](exports/engine_a_lean4_benchmark/benchmark_tasks.jsonl) (78 zero-axiom Sanskrit-to-Lean4 tasks + automated verifier audit harness [`evals/lean4_benchmark_eval.py`](evals/lean4_benchmark_eval.py))
- [Unified 7-Mechanism Śodhana Chemistry Atlas](exports/shodhana_chemistry_atlas.json) (RDKit SMARTS + ChEMBL v37 bioactivity attenuation across 7 classical Upaviṣa detoxification protocols)
- [Interactive Provenance Explorer v0.7](ui/provenance_explorer.html)
- [Architecture](docs/architecture.md)
- [Epistemic Standards](docs/epistemic_standards.md)
- [Corpus Licenses & Audit](docs/corpus_licenses.md)
