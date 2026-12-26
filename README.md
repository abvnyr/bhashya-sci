# Living Bhāṣya Engine (`bhashya-sci`)

A self-branching, adversarially verified multi-agent research platform that treats ancient Indian scientific corpora as structured, interlinked knowledge graphs rather than flat documents.

## Dual-Engine Architecture

- **Engine A — Mathematics & Astronomy (Calibration & Academic Prestige Engine):** Auto-formalizes Sanskrit and Malayalam mathematical derivations (*Baudhāyana Śulbasūtra*, *Bakhshālī Manuscript*, *Āryabhaṭīya*, *Brāhmasphuṭasiddhānta*, *Līlāvatī*, *Tantrasaṅgraha*, *Yuktibhāṣā*, *Kriyākramakarī*) into zero-axiom **Lean 4** / **SymPy** proofs (**150 theorems — Sesquicentennial Milestone!**), and cross-correlates historical Indian solar and total lunar eclipse records against **NASA JPL DE440/DE441** ephemerides to reconstruct secular Earth-rotation $\Delta T(t)$ across **5,393 years** (`3497 BCE – 1898 CE`, `220` records, max shift `381.94°` > 1 full Earth rotation, $R^2 = 0.999971$, $c_2 = 32.999\text{ s/cy}^2$).
- **Engine B — Ethnopharmacology & Pharmaceutics (Scientific Discovery & Commercial IP Engine):** Parses classical pharmaceutic and toxicological texts (*Caraka Saṃhitā*, *Suśruta Saṃhitā*, *Aṣṭāṅgahṛdaya*, *Śārṅgadhara Saṃhitā*, *Rasataraṅgiṇī*, *Rasaratnasamuccaya*) into directed **state-transition Protocol Graphs** (**96 dossiers**, **125 *dravyas***, **1,340** BH-FDR herb pairs), preserves probability-weighted botanical species distributions via *Nighaṇṭus*, and maps formulations onto modern chemoinformatics and PPI networks (RDKit PAINS/Brenk/SMARTS, PubChem, ChEMBL v37, STRING v12.5).

## Non-Negotiable Epistemic Invariants

1. **Immutable Provenance Chain:** `corpus_id → critical_edition → verse_or_folio_ref → commentary_lineage → epistemic_tag → verifier_artifact → purvapaksha_verdict`.
2. **Clause-Level Epistemic Tagging:** Every extracted clause is tagged as `OBSERVABLE_VARIABLE`, `EMPIRICAL_HEURISTIC`, `FORMAL_DERIVATION`, `THEORETICAL_MODEL`, or `RITUAL_SYMBOLIC_FRAME` — never silently deleted.
3. **Probability-Weighted Species Resolution:** Ambiguous Sanskrit botanical/mineral terms are stored as ranked, *Nighaṇṭu*-grounded probability distributions rather than collapsed to one species.
4. **Protocol-First Extraction:** Formulations are directed state-transition graphs (capturing fermentation, calcination, *Śodhana*, vessels, carriers, and timing), never flat ingredient lists.
5. **Anti-Concordism Gate (*Pūrvapakṣa*):** No node enters the canonical knowledge graph without surviving adversarial *Pūrvapakṣa → Khaṇḍana → Siddhānta* review (18/18 seeded concordism traps rejected).

## Quickstart

```bash
uv sync --extra dev
uv run python -m pipelines.run_all
uv run pytest -v
```

## Documentation & Living Outputs

- [Discovery & Value Ledger](ledger/DISCOVERY_LEDGER.md) (`ledger/discoveries.json` — 471 scored discoveries across 4 value tiers, mean CVI 80.90/100)
- [Project Status & Wave 12 Scoreboard](PROJECT_STATUS.md)
- [Lean 4 Auto-Formalization Benchmark](exports/engine_a_lean4_benchmark/benchmark_tasks.jsonl) (150 zero-axiom Sanskrit-to-Lean4 tasks + automated verifier audit harness [`evals/lean4_benchmark_eval.py`](evals/lean4_benchmark_eval.py))
- [Unified 17-Mechanism / 5-Class Śodhana Chemistry Atlas](exports/shodhana_chemistry_atlas.json) (RDKit SMARTS/topology + ChEMBL v37 detoxification, isomerization & triple bio-activation proofs across 17 classical *Saṃskāra*/*Śodhana* protocols)
- [Interactive Provenance Explorer v1.2](ui/provenance_explorer.html)
- [Architecture](docs/architecture.md)
- [Epistemic Standards](docs/epistemic_standards.md)
- [Corpus Licenses & Audit](docs/corpus_licenses.md)
