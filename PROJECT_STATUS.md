# Living Bhāṣya Engine (`bhashya-sci`) — Project Status

**Last Updated:** 2026-12-25  
**Current Status:** **WAVE 2 COMPLETE — ALL PHASES (0–3) + DEEP EXCAVATION + DISCOVERY & VALUE LEDGER LIVE**  
**Repository:** https://github.com/abvnyr/bhashya-sci  
**Living Discovery & Value Ledger:** [`ledger/DISCOVERY_LEDGER.md`](ledger/DISCOVERY_LEDGER.md) (`ledger/discoveries.json`, SQLite `discovery_ledger`)

---

## 1. End-to-End Roadmap & Wave 2 Exit Gate Scoreboard

| Phase / Wave | Target / Hard Exit Gate | Achieved Result | Status |
| --- | --- | --- | --- |
| **Phase 0: Foundation** | All verifier harnesses pass; CI enforces provenance; `purvapaksha` rejects 100% of concordism traps | Lean 4.14.0 + SymPy + JPL DE440/DE441 + RDKit + STRING v12 + PubChem/ChEMBL verified; SQLite `CHECK` & immutable audit triggers active; **18 / 18 (100%)** concordism traps pruned | **PASSED** |
| **Phase 1 + Wave 2: Engine A** | Formal Lean 4 derivations (≥ 18 zero-axiom) + historical Indian eclipses validated on JPL DE441 (≥ 20 with $\Delta T$) | **18 / 18 non-trivial Lean 4 proofs** (0 `sorry`, 0 external axioms) + **24 / 24 historical Indian eclipses (496 CE – 1898 CE)** verified on **NASA JPL DE441** with Morrison–Stephenson $\Delta T$ diagnostics | **PASSED** |
| **Phase 2 + Wave 2: Engine B** | Directed Protocol Graphs + empirical DCS/GRETIL co-occurrence mining + minimal cocktail ablation + RDKit/STRING dossiers (≥ 14) | **16 / 16 directed Protocol Graphs** grounded in **65 DCS CoNLL-U files (11,039 parsed Sanskrit units)** & GRETIL texts; **26 *Nighaṇṭu* *dravyas***; **8 minimal synergistic cocktail ablations**; **2 RDKit-verified *Śodhana* transforms** (ester hydrolysis + thermal decarboxylation) | **PASSED** |
| **Phase 3 + Wave 2: Ledger & Organism** | Permanent Discovery & Value Ledger + live PubMed/arXiv watcher + standalone exports & interactive UI | **62 valued discoveries** (`mean CVI 77.67/100`; 8 Tier-1 High Commercial IP, 10 Tier-2 Translational Biotech, 19 Tier-3 Academic Benchmark, 25 Tier-4 Archaeoastronomy); **6 / 6** live PubMed/arXiv triggers; updated `ui/provenance_explorer.html` with Discovery & Value Ledger tab | **PASSED** |

---

## 2. Live Quantitative Metrics (`data/bhashya_sci.db`)

### (1) Corpora Ingested & Empirically Mined
- **Digital Corpus of Sanskrit (DCS CoNLL-U, 65 chapters across 13 classical treatises, 11,039 mined text units):** *Rasaratnasamuccaya* (15), *Suśrutasaṃhitā* (12), *Carakasaṃhitā* (8), *Śārṅgadharasaṃhitādīpikā* (5), *Bhāvaprakāśa* (4), *Dhanvantarinighaṇṭu* (4), *Rājanighaṇṭu* (4), *Aṣṭāṅgahṛdayasaṃhitā* (3), *Madanapālanighaṇṭu* (3), *Śārṅgadharasaṃhitā* (3), *Sūryasiddhānta* (2), *Kaiyadevanighaṇṭu* (1), *Yogaratnākara* (1).
- **GRETIL Critical HTML/TEI:** *Āryabhaṭīya*, *Āryabhaṭīyabhāṣya* (Bhāskara I & Someśvara), *Sūryasiddhānta*, *Caraka Saṃhitā*, *Rasahṛdayatantra*, *Rasaratnākara*.
- **NASA JPL SPK Ephemeris Kernels:** `de441_part-1.bsp` (1.6 GB, −13200 to +1969 CE), `de440.bsp` (115 MB), `de440s.bsp` (32 MB).

### (2) Engine A1 Lean 4 Formalizations (18 Admitted, `SIDDHANTA`, Zero `sorry`/Axioms)
- **Wave 1 (1–10):** *Āryabhaṭīya* 2.19 (AP sum), 2.21a (*Saṅkalita*), 2.21b (*Citi-ghana* tetrahedral & cube-minus-root), 2.22a (sum of squares), 2.22b (sum of cubes), 2.23 (polarization), 2.24 (product-difference recovery), 2.29 (*Sarvadhana*), *Brāhmasphuṭasiddhānta* 18.64–65 (Brahmagupta *Bhāvanā*), Kerala *Yuktibhāṣā* finite geometric telescoping lemma + *Kaṭapayādi*/*Bhūtasaṅkhyā* $\pi$ decoding.
- **Wave 2 (11–18):** *Āryabhaṭīya* 2.17 (*Śara-saṃvarga* sagitta–chord), 2.27 (*Savarṇatva* cross-multiplication rational equivalence), 2.30 (*Gulikā-mūlya* linear balance & uniqueness), 2.32–33 (***Kuṭṭaka* Euclidean pulverizer lifting invariant**), *Brāhmasphuṭasiddhānta* 18.64–65 (*Antarabhāvanā* & Pell solution doubling), 12.33 (parametric Pythagorean triple generator), Kerala *Yuktibhāṣā* Ch. 6 (Mādhava alternating series identity for $1/(1+t^2)$), and *Yuktibhāṣā* Ch. 7 (Discrete Fundamental Theorem of Calculus).

### (3) Engine A2 NASA JPL DE441 Indian Eclipses & $\Delta T$ Atlas (24 Admitted, 496–1898 CE)
- **Ancient & Medieval Epigraphy / Siddhāntas:** 496 CE Ujjain ($\Delta T = 5616.5\text{ s}$), 627 CE Pulakeśin II Kurtakoti Grant, 754 CE Bādāmi, 761 CE Pallava/Early Chola Thanjavur, 817 CE Ujjain lunar, 993 CE Karnataka, 1134 CE Deccan, 1268 CE Karnataka, 1322 CE Karnataka annular, 1367 & 1369 CE *Ekanāthakaraṇa*, 1502 CE Vijayanagara Hampi, 1580 CE Ujjain lunar.
- **Parameśvara Malabar Observational Series (Alattur, Kerala, 1408–1432 CE):** 6 verified eclipses (solar: 1408, 1422, 1432 CE; lunar: 1414, 1418, 1425 CE; $\Delta T \approx 408\text{–}466\text{ s}$) anchoring his *Dṛggaṇita* (1431 CE) astronomical reform.
- **Early Modern & Colonial Observatory Anchors:** Sawai Jai Singh II Jaipur Jantar Mantar (1734, 1748 CE; $\Delta T \approx 13.6\text{ s}$), 1868 CE Great Indian Guntur total solar, 1871 CE Nilgiri/Ooty total solar, 1898 CE Varanasi total solar.

### (4) Engine B Ranked Lab Dossiers (16 Admitted) & Minimal-Cocktail Breakthroughs
- **Top 5 Flagship Discovery Value Index (CVI) Engine B & Mining Leads:**
  1. **Minimal Synergistic Cocktail Compression** (`CVI 91.80`, Tier 1) — 50–67% herb reduction retaining 85–100% PPI coverage across 8 formulations.
  2. **Ārogyavardhinī Core Botanicals** (`CVI 90.88`, Tier 1) — 6 → 2 herb minimal core (`kaṭukī + āmalakī`, NOX2/`CYBB` + `NFKB1`/`STAT3`, 100% of 32 PPI edges, +18 synergy lift).
  3. **Bhallātaka (*Semecarpus anacardium*) *Śodhana*** (`CVI 90.68`, Tier 1) — RDKit-verified exact thermal decarboxylation (`anacardic_acid → 3-pentadecylphenol`, $\Delta\text{MW} = -44.009\text{ Da}$, $-1\text{ COOH}$).
  4. **Vāsā + Tulasī + Pippalī + Madhu** (`CVI 88.31`, Tier 1) — Quinazoline (`vasicine`, lead scaffold of bromhexine/ambroxol) + `eugenol`/`ursolic acid` + `piperine` (26 PPI edges).
  5. **Pañcakola Core (*Citraka* + *Pippalī* + *Śuṇṭhī*)** (`CVI 87.71`, Tier 2) — Empirically mined #3 highest-PMI pair (`4.76 bits`) across 11,039 DCS sentences.
- **Additional Wave 2 Dossiers:** *Triphalā Guggulu* (FXR/`NR1H4` + piperine; 5→2 minimal core), *Punarnavādi Maṇḍūra* (17 targets, 37 PPI edges, dual-species uncertainty), *Rāsnā-Guḍūcī-Guggulu* (3-taxon regional *Rāsnā* convergence, $H=1.44\text{ bits}$), *Guñjā* (*Abrus precatorius*) *Śodhana* (thermal denaturation of lethal lectin abrin).
