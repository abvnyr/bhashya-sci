# Living Bhāṣya Engine (`bhashya-sci`) — Project Status

**Last Updated:** 2026-12-25  
**Current Status:** **ALL PHASES (0, 1, 2, 3) EXECUTED & EXIT GATES PASSED**  
**Repository:** https://github.com/abvnyr/bhashya-sci

---

## 1. End-to-End Roadmap Exit Gate Scoreboard

| Phase | Hard Exit Gate | Achieved Result | Status |
| --- | --- | --- | --- |
| **Phase 0: Foundation** | All verifier harnesses pass smoke tests; CI rejects broken provenance; `purvapaksha` rejects 100% of concordism traps | Lean 4 + SymPy + JPL DE440/DE441 + RDKit/NetworkX + live PubChem/ChEMBL/STRING verified; SQLite `CHECK` & immutable audit triggers active; **18 / 18 (100%)** concordism traps pruned | **PASSED** |
| **Phase 1: Engine A Calibration** | ≥ 5 non-trivial derivations formally compiled in Lean 4 and ≥ 10 historical eclipse records validated against JPL DE441 with full provenance | **10 / 10 non-trivial Lean 4 proofs** (zero `sorry`/axioms) + **12 / 12 historical Indian eclipses (496 CE–1868 CE)** verified on **NASA JPL DE441** (`de441_part-1.bsp`) | **PASSED** |
| **Phase 2: Engine B Discovery** | Structured protocol graph live; top ranked minimal-synergy and *Śodhana*/*Anupāna* dossiers cleared by *Pūrvapakṣa* with explicit species-uncertainty bounds | **8 / 8 directed Protocol Graphs** grounded in DCS CoNLL-U Sanskrit texts, verified with RDKit + live STRING v12 PPI networks, ranked into wet-lab dossiers with explicit species entropy & uncertainty bounds | **PASSED** |
| **Phase 3: Continuous Organism & Packaging** | End-to-end watcher re-triggers subgraphs on new papers; exportable academic benchmark repo & structured lab dossiers + provenance explorer UI | Live PubMed & arXiv watcher triggered **5 / 5** relevant literature alerts; Engine A Lean 4 benchmark (`exports/engine_a_lean4_benchmark/`), Engine B dossiers (`exports/engine_b_lab_dossiers/`), and interactive UI (`ui/provenance_explorer.html`) generated | **PASSED** |

---

## 2. Live Quantitative Metrics (`data/bhashya_sci.db`)

### (1) Corpora Ingested & Parsed
- **GRETIL Critical HTML/TEI:** *Āryabhaṭīya* (`aryabhatiya.htm`), *Āryabhaṭīya + Bhāskara I / Someśvara Commentary* (`aryabhatiya_comm.htm`), *Sūryasiddhānta* (`suryasiddhanta.htm`), *Caraka Saṃhitā* (`caraka.htm`), *Rasahṛdayatantra* (`rasahrdayatantra.htm`), *Rasaratnākara* (`rasaratnakara.htm`).
- **Digital Corpus of Sanskrit (DCS CoNLL-U, 35 chapters / 4,760+ parsed sentences):** *Śārṅgadharasaṃhitā*, *Śārṅgadharasaṃhitādīpikā*, *Rasaratnasamuccaya*, *Bhāvaprakāśa*, *Rājanighaṇṭu*, *Suśrutasaṃhitā*, *Carakasaṃhitā*, *Aṣṭāṅgahṛdayasaṃhitā*, *Sūryasiddhānta*.
- **NASA JPL SPK Ephemeris Kernels Live:** `de441_part-1.bsp` (1.6 GB, −13200 to +1969 CE), `de440.bsp` (115 MB), `de440s.bsp` (32 MB).

### (2) Engine A1 Lean 4 Formalizations (10 Admitted, `SIDDHANTA`)
1. `a1_aryabhata_01_ap_sum` — *Āryabhaṭīya* 2.19 Arithmetic Progression Sum
2. `a1_aryabhata_02_sankalita` — *Āryabhaṭīya* 2.21a Triangular Sum ($2 \sum k = n(n+1)$)
3. `a1_aryabhata_03_citighana` — *Āryabhaṭīya* 2.21b Tetrahedral Sum ($6 \sum T_k = n(n+1)(n+2) = (n+1)^3 - (n+1)$)
4. `a1_aryabhata_04_vargacitighana` — *Āryabhaṭīya* 2.22a Sum of Squares ($6 \sum k^2 = n(n+1)(2n+1)$)
5. `a1_aryabhata_05_ghanacitighana` — *Āryabhaṭīya* 2.22b Sum of Cubes ($\sum k^3 = (\sum k)^2$)
6. `a1_aryabhata_06_polarization` — *Āryabhaṭīya* 2.23 Polarization Identity
7. `a1_aryabhata_07_product_difference` — *Āryabhaṭīya* 2.24 Product-Difference Recovery
8. `a1_aryabhata_08_sarvadhana` — *Āryabhaṭīya* 2.29 *Sarvadhana* Pairwise-Omitted Sum Identity
9. `a1_brahmagupta_09_bhavana` — *Brāhmasphuṭasiddhānta* 18.64–65 Brahmagupta *Bhāvanā* Composition Law
10. `a1_kerala_10_yuktibhasa_geom_series` — Kerala School (*Yuktibhāṣā* / Nīlakaṇṭha) Finite Geometric Series Telescoping Identity + *Kaṭapayādi*/*Bhūtasaṅkhyā* $\pi$ control decoding

### (3) Engine A2 Historical Indian Eclipses Verified on NASA JPL DE441 (12 Admitted)
- 496 CE Oct 22 (Ujjain, sep 0.073°), 627 CE Apr 21 (Pulakeśin II Kurtakoti Grant, sep 0.017°), 754 CE Jun 25 (Bādāmi, sep 0.004°), 993 CE Aug 20 (Karnataka, sep 0.018°), 1134 CE Jul 23 (Deccan, sep 0.006°), 1268 CE Nov 06 (Karnataka, sep 0.015°), 1322 CE Dec 09 (Karnataka annular, sep 0.015°), 1367 CE Jan 16 (*Ekanāthakaraṇa* lunar, sep 0.151°), 1369 CE Jun 05 (*Ekanāthakaraṇa* solar, sep 0.201°), 1422 CE Jan 23 (Parameśvara Malabar *Siddhāntadīpikā*, sep 0.471°), 1580 CE Jan 31 (Ujjain lunar, sep 0.395°), 1868 CE Aug 18 (Great Indian Guntur solar, sep 0.00058°).

### (4) Engine B Ranked Hypothesis Dossiers (8 Admitted, Live STRING v12 PPI + RDKit)
1. **#1 `b1_dossier_01_haridra_trikatu_ghrta`** (Score `0.9280`, 10 targets, 12 PPI edges) — Dual CYP3A4/UGT1A1 + lipid *ghṛta* curcuminoid bioavailability
2. **#2 `b1_dossier_04_asvagandharista_sandhana`** (Score `0.8916`, 11 targets, 13 PPI edges) — *Sandhāna* hydro-alcoholic withaferin A + piperine fermentation
3. **#3 `b1_dossier_02_nisamalaki_daruharidra_berberine`** (Score `0.8007`, bounds `[0.35, 0.65]`) — Chemotaxonomic convergence of *Berberis aristata* and *Coscinium fenestratum* on berberine/PRKAA1
4. **#4 `b1_dossier_05_brahmi_ghrta_snehapaka`** (Score `0.7889`, bounds `[0.40, 0.60]`) — *Bacopa monnieri* / *Centella asiatica* neurotrophic lipid extraction
5. **#5 `b1_dossier_03_triphala_kvatha_polyphenol`** (Score `0.7716`, 6 targets, 9 PPI edges) — Iron-vessel *Triphalā* polyphenol-tannin synergy
6. **#6 `b1_dossier_06_medhya_rasayana_quartet`** (Score `0.7310`, bounds `[0.20, 0.50]`) — 3-taxon *Śaṅkhapuṣpī* + 2-taxon *Brāhmī* uncertainty propagation
7. **#7 `b2_dossier_07_vatsanabha_shodhana`** (Score `0.6575`, bounds `[0.15, 0.60]`, **RDKit Ester Hydrolysis Verified**) — Aconitine → benzoylaconine (ΔMW = -42.04 Da, -1 ester)
8. **#8 `b2_dossier_08_kupilu_shodhana`** (Score `0.5338`) — *Strychnos nux-vomica* milk boiling + iron-vessel *ghṛta* roasting

### (5) Live Watcher Triggers & Adversarial Prunes
- **Live PubMed & arXiv Watcher Hits:** `PMID:42964084` (piperine bioenhancer), `PMID:40213934` (herbal bioenhancers), `arXiv:1002.3409v1` (*Aryabhata's Mathematics*), `arXiv:0110029v1` (*On Aryabhata's Planetary Constants*), `arXiv:2201.07743v4` (*Brahmagupta*).
- **Adversarial Traps Pruned:** 18 / 18 (8 concordism, 3 botanical species collapse, 4 missing process variables, 3 broken provenance/failed verifier).
