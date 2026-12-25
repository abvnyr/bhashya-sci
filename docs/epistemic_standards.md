# Epistemic Standards & Data Invariants (`docs/epistemic_standards.md`)

All code, schemas, agents, and CI pipelines in `bhashya-sci` MUST enforce five non-negotiable epistemic invariants before scaling corpus ingestion.

## Invariant 1 — Immutable Provenance Chain

Every canonical claim written to the knowledge graph MUST carry a complete, non-empty provenance chain:

```text
corpus_id
  → critical_edition
  → verse_or_folio_ref
  → commentary_lineage (>= 1 commentary or explicit root-only justification)
  → epistemic_tag
  → verifier_artifact (immutable content hash + exit status + verifier version)
  → purvapaksha_verdict (must be SIDDHANTA / ACCEPTED to enter canonical graph)
```

- Claims with missing, placeholder, or broken provenance links are rejected at schema validation time AND at database write time.
- Primary inputs MUST be original transliterated texts (`IAST`, `SLP1`, `Malayalam`, `Tamil`, `Devanagari`) from verified editions—never 19th-century colonial or pop-spiritual English translations.

## Invariant 2 — Clause-Level Epistemic Tagging

Non-modern context MUST NEVER be silently deleted. Harvesting times, seasonal cues, planetary hours, vessel metallurgy (*tāmra*, *loha*, *mṛt*), or ritual framing can encode circadian phytochemistry, trace-metal catalysis, or experimental controls.

Every extracted clause MUST be tagged with one of five mutually exclusive `EpistemicTag` values:

| Tag | Definition | Example |
| --- | --- | --- |
| `OBSERVABLE_VARIABLE` | Empirical, measurable physical parameter (time, temperature, vessel metal, weight, sky altitude, eclipse contact) | "Boil in cow's milk for 3 *yāma* (~9 hours) in an iron vessel" |
| `EMPIRICAL_HEURISTIC` | Reproducible practical rule or pharmacological observation without formal derivation | "Administer *Trikaṭu* with *madhu* (honey) or *ghṛta* (ghee) to enhance assimilation" |
| `FORMAL_DERIVATION` | Stepwise mathematical proof, algorithmic procedure, or geometric demonstration | *Yuktibhāṣā* proof of Mādhava's arctangent/π power series via repeated integration |
| `THEORETICAL_MODEL` | Classical explanatory framework (*doṣa*, *rasa-guṇa-vīrya-vipāka*, epicyclic planetary model) | Eccentric-epicycle planetary anomaly equation in *Tantrasaṅgraha* |
| `RITUAL_SYMBOLIC_FRAME` | Benedictions (*maṅgalācaraṇa*), cosmological/mythic framing, mantras, or poetic metaphor | Opening invocation to Gaṇeśa or metaphor comparing a planet to a celestial charioteer |

## Invariant 3 — Probability-Weighted Species Resolution (Engine B)

Sanskrit botanical and mineral names exhibit substantial regional and historical synonym drift (e.g., *Brāhmī* → *Bacopa monnieri* vs. *Centella asiatica*; *Śaṅkhapuṣpī* → *Convolvulus prostratus* vs. *Clitoria ternatea* vs. *Evolvulus alsinoides*; *Dāruharidrā* → *Berberis aristata* vs. *Coscinium fenestratum*).

- **Never collapse an ambiguous classical term to a single modern binomial with `p = 1.0`.**
- Store a ranked `SpeciesResolution` distribution grounded in at least one *Nighaṇṭu* citation, regional provenance, and normalized probabilities summing to `1.0` (`±1e-6`).
- Propagate species uncertainty into all downstream phytochemical and PPI network scores.

## Invariant 4 — Protocol-First Extraction (Engine B)

Classical pharmaceutic preparations depend critically on solvent polarity, fermentation (*sandhāna*), thermal transformation (*pāka*/*puṭa*), vessel catalysis, lipid/aqueous carriers (*anupāna*), and alkaloid detoxification (*śodhana*).

- Formulations MUST be represented as directed acyclic (or controlled state-transition) **Protocol Graphs** (`nodes: ProcessingStep | MaterialNode`, `edges: TransitionEdge`) capturing inputs, vessels, thermal regimes, durations, carriers, and resulting intermediate states.
- Flat ingredient bags without process topology are rejected by schema validation and by the *Pūrvapakṣa* gate.

## Invariant 5 — Anti-Concordism Gate (*Pūrvapakṣa → Khaṇḍana → Siddhānta*)

Modeled on classical Indian philosophical disputation (*vāda*):
1. **Pūrvapakṣa (Adversarial Challenge):** Independently tests every candidate synthesis against:
   - **Concordism / Anachronism:** Claiming equivalence between poetic/metaphysical/ritual verses and modern physics/biology (e.g., quantum mechanics, nuclear physics, stem cells, modern genetics) without an explicit step-by-step formal derivation and external verifier pass.
   - **Species Collapse:** Single-species hard mapping of known ambiguous *dravyas* without *Nighaṇṭu* disambiguation and uncertainty distribution.
   - **Missing Process / Ablation Variables:** Pharmacological claims omitting *śodhana*, vessel material, carrier (*anupāna*), or extraction polarity when present in the source text.
   - **Provenance & Source Integrity:** Missing critical edition, colonial/pop translation primary source, or unverified/failed external verifier artifact.
   - **Philological Drift / Unverified Leaps:** Equating polysemous Sanskrit technical terms without checking commentarial usage.
2. **Khaṇḍana (Refutation / Rebuttal):** Records explicit objections and severity codes; any critical objection automatically blocks canonical insertion.
3. **Siddhānta (Established Conclusion):** Only claims passing ALL mandatory checks and external verifiers receive `PurvapakshaStatus.SIDDHANTA` and enter the canonical knowledge graph.

## Explicit v1 Anti-Scope

1. **No raw palm-leaf OCR/HTR in v1** — ingest clean digitized critical corpora only.
2. **No colonial (19th-c.) or pop-spiritual English translations** as primary inputs.
3. **No speculative/devotional texts** as v1 excavation priorities.
