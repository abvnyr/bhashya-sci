# Living Bhāṣya Engine (`bhashya-sci`) — Project Status

**Last Updated:** 2026-12-26  
**Current Status:** **WAVE 3 COMPLETE — ALL PHASES (0–3) + BH-FDR CORPUS MINING + PAINS/ChEMBL MEDCHEM TRIAGE + EMPIRICAL ΔT(t) FIT + DISCOVERY & VALUE LEDGER LIVE**  
**Repository:** https://github.com/abvnyr/bhashya-sci  
**Living Discovery & Value Ledger:** [`ledger/DISCOVERY_LEDGER.md`](ledger/DISCOVERY_LEDGER.md) (`ledger/discoveries.json`, SQLite `discovery_ledger`)

---

## 1. End-to-End Roadmap & Wave 3 Exit Gate Scoreboard

| Phase / Wave | Target / Hard Exit Gate | Achieved Result | Status |
| --- | --- | --- | --- |
| **Phase 0: Foundation** | All verifier harnesses pass; CI enforces provenance; `purvapaksha` rejects 100% of concordism traps | Lean 4.14.0 + SymPy + JPL DE440/DE441 + RDKit (PAINS/Brenk/NIH) + ChEMBL v35 + STRING v12 verified; SQLite `CHECK` & immutable audit triggers active; **18 / 18 (100%)** concordism traps pruned | **PASSED** |
| **Phase 1 + Waves 2–3: Engine A** | Formal Lean 4 derivations (≥ 26 zero-axiom) + historical Indian eclipses on JPL DE441 (≥ 38) + empirical $\Delta T(t)$ fit | **26 / 26 non-trivial Lean 4 proofs** (0 `sorry`, 0 external axioms) + **40 / 40 historical Indian eclipses (346 CE – 1898 CE, 1,551.6 yrs)** on **NASA JPL DE441**; empirical secular fit $c_2 = 37.402\text{ s/cy}^2$, $R^2 = 0.996766$, $\text{RMS} = 112.73\text{ s}$ | **PASSED** |
| **Phase 2 + Waves 2–3: Engine B** | Directed Protocol Graphs (≥ 22) + BH-FDR corpus mining + RDKit PAINS/ChEMBL medchem triage + *Śodhana* chemistry | **24 / 24 directed Protocol Graphs** grounded in **169 DCS CoNLL-U files (20,340 parsed Sanskrit units)** & GRETIL texts; **62 / 65 herb pairs significant at BH-FDR $q < 0.01$**; **35 *Nighaṇṭu* *dravyas***; **12 minimal synergistic cocktail ablations**; **3 RDKit-verified *Śodhana* transforms** (aconitine ester hydrolysis, anacardic-acid decarboxylation, atropine tropane ester hydrolysis) | **PASSED** |
| **Phase 3 + Waves 2–3: Ledger & Organism** | Permanent Discovery & Value Ledger + live PubMed/arXiv watcher + standalone exports & interactive UI | **94 valued discoveries** (`mean CVI 77.90/100`; 14 Tier-1 High Commercial IP, 12 Tier-2 Translational Biotech, 27 Tier-3 Academic Benchmark, 41 Tier-4 Archaeoastronomy); **5 / 5 (100%)** live PubMed/arXiv triggers matched; updated `ui/provenance_explorer.html` (`v0.3`) | **PASSED** |

---

## 2. Live Quantitative Metrics (`data/bhashya_sci.db`)

### (1) Corpora Ingested & Empirically Mined (BH-FDR $q < 0.01$)
- **Digital Corpus of Sanskrit (DCS CoNLL-U, 169 chapters across 13 classical treatises, 20,340 mined text units):** *Suśrutasaṃhitā* (48), *Carakasaṃhitā* (45), *Aṣṭāṅgahṛdayasaṃhitā* (30), *Rasaratnasamuccaya* (18/18 complete), *Bhāvaprakāśa* (5/5 complete), *Śārṅgadharasaṃhitādīpikā* (5), *Dhanvantarinighaṇṭu* (4), *Rājanighaṇṭu* (4), *Madanapālanighaṇṭu* (3), *Śārṅgadharasaṃhitā* (3/3 complete), *Sūryasiddhānta* (2), *Kaiyadevanighaṇṭu* (1), *Yogaratnākara* (1).
- **GRETIL Critical HTML/TEI:** *Āryabhaṭīya*, *Āryabhaṭīyabhāṣya* (Bhāskara I & Someśvara), *Sūryasiddhānta*, *Caraka Saṃhitā*, *Rasahṛdayatantra*, *Rasaratnākara*.
- **Statistical Mining Result:** **62 / 65** co-occurring classical *dravya* pairs ($n \ge 3$) are statistically enriched at exact Fisher + Benjamini–Hochberg FDR $q < 0.01$, including `marica+pippali` ($q = 1.65\times 10^{-21}$), `daruharidra+haridra` ($q = 9.76\times 10^{-15}$), `citraka+pippali` ($q = 5.84\times 10^{-13}$), `amalaki+goksura` ($q = 1.79\times 10^{-8}$), and verbatim *Aṣṭāṅgahṛdaya* Sū 10.28 **`kalamegha+kutaja` (PMI 7.57 bits, $q = 4.08\times 10^{-8}$)**.
- **NASA JPL SPK Ephemeris Kernels:** `de441_part-1.bsp` (1.6 GB, −13200 to +1969 CE), `de440.bsp` (115 MB), `de440s.bsp` (32 MB).

### (2) Engine A1 Lean 4 Formalizations (26 Admitted, `SIDDHANTA`, Zero `sorry`/Axioms)
- **Wave 1 (1–10):** *Āryabhaṭīya* 2.19 (AP sum), 2.21a (*Saṅkalita*), 2.21b (*Citi-ghana* tetrahedral & cube-minus-root), 2.22a (sum of squares), 2.22b (sum of cubes), 2.23 (polarization), 2.24 (product-difference recovery), 2.29 (*Sarvadhana*), *Brāhmasphuṭasiddhānta* 18.64–65 (Brahmagupta *Bhāvanā*), Kerala *Yuktibhāṣā* finite geometric telescoping lemma + *Kaṭapayādi*/*Bhūtasaṅkhyā* $\pi$ decoding.
- **Wave 2 (11–18):** *Āryabhaṭīya* 2.17 (*Śara-saṃvarga* sagitta–chord), 2.27 (*Savarṇatva* cross-multiplication rational equivalence), 2.30 (*Gulikā-mūlya* linear balance & uniqueness), 2.32–33 (*Kuṭṭaka* Euclidean pulverizer lifting invariant), *Brāhmasphuṭasiddhānta* 18.64–65 (*Antarabhāvanā* & Pell doubling), 12.33 (parametric Pythagorean triple generator), Kerala *Yuktibhāṣā* Ch. 6 (Mādhava alternating series identity), and *Yuktibhāṣā* Ch. 7 (Discrete Fundamental Theorem of Calculus).
- **Wave 3 (19–26):** Bhāskara II *Bījagaṇita* (1150 CE) ***Cakravāla* cyclic-step norm identity**, celebrated minimal Pell solution **$1766319049^2 - 61 \cdot 226153980^2 = 1$** (500 yrs before Fermat) & **$48842^2 - 67 \cdot 5967^2 = 1$**, Brahmagupta–Fibonacci two-square identity (*BSS* 18.64), Brahmagupta 4-variable cyclic quadrilateral area polynomial (*BSS* 12.21), **Mādhava *Antya-saṃskāra* exact $-8$ cancellation** proving $O(p^{-5})$ $\pi$-series acceleration, Āryabhaṭa *AB* 2.12 discrete sine Wronskian conservation, and Piṅgala/Halāyudha *Meru-prastāra* Pascal row-sum $= 2^n$.

### (3) Engine A2 NASA JPL DE441 Indian Eclipses & Empirical $\Delta T(t)$ Curve (40 Admitted, 346–1898 CE)
- **Secular Earth-Rotation Fit (`exports/engine_a_lean4_benchmark/delta_t_curve_analysis.json`):** Across 40 visible Indian eclipses spanning **1,551.6 years** (346 CE Gupta Pāṭaliputra to 1898 CE Varanasi), $\Delta T(u) = 58.51 + 83.29\,u + 37.402\,u^2$ achieves **$R^2 = 0.996766$**, $\text{RMS} = 112.73\text{ s}$, $\Delta T \in [7039.4\text{ s}, -3.8\text{ s}]$ (up to $29.33^\circ$ longitude shift).
- **Key Observational Anchors:** Gupta era (346, 393 CE), Āryabhaṭa/Varāhamihira/Brahmagupta eras (496, 512, 566, 627, 661 CE), Bādāmi/Pallava/Chola/Rāṣṭrakūṭa/Bhāskara II epigraphic & Ujjain eclipses (754–1369 CE), **Parameśvara's 7-eclipse Malabar series (1408–1432 CE)**, Vijayanagara/Mughal (1502–1689 CE), **Jaipur Jantar Mantar (1727, 1734, 1748, 1760 CE)**, and 1857–1898 CE colonial expedition eclipses.

### (4) Engine B Ranked Lab Dossiers (24 Admitted), PAINS/ChEMBL Triage & Minimal-Cocktail IP
- **Top Flagship Discovery Value Index (CVI) Leads:**
  1. **Kālamegha + Kuṭaja (*Bhūnimba-Vatsaka*)** (`CVI 94.35`, Tier 1, Wave 3) — FDR-mined #1 PMI pair (`7.57 bits`, $q = 4.08\times 10^{-8}$, verbatim AHS Sū 10.28): **100% PAINS-clean** dyad uniting `conessine` (live ChEMBL `HRH3 Ki = 3.5 nM`, `pChEMBL 8.46`, BBB-permeant) + `andrographolide` (`FABP4 pChEMBL 6.05`).
  2. **Minimal Synergistic Cocktail Compression** (`CVI 92.72`, Tier 1, Wave 3) — 12 multi-herb portfolios compressed by up to **66.7%** (*Ārogyavardhinī* 6→2, *Gokṣurādi Guggulu* 7→3 `-57.1%` `+24` lift, *Śatāvarī-Vidārī-Balā* 4→3 `100%` of 41 PPI edges `+33` lift).
  3. **Dhattūra (*Datura metel*) *Śodhana*** (`CVI 91.58`, Tier 1, Wave 3) — RDKit-verified tropane ester hydrolysis (`atropine → tropine`, $\Delta\text{MW} = -148.161\text{ Da}$, esters `1 → 0`, ChEMBL `CHRM4 Ki = 0.1 nM`).
  4. **BH-FDR Sanskrit Co-Occurrence Atlas** (`CVI 90.92`, Tier 2, Wave 3) — 20,340 units, **62 / 65** pairs $q < 0.01$.
  5. **Ārogyavardhinī Core Botanicals** (`CVI 90.88`, Tier 1) & **Bhallātaka *Śodhana*** (`CVI 90.68`, Tier 1, $\Delta\text{MW} = -44.009\text{ Da}$) & **Aṣṭāṅgahṛdaya Tikta Quartet** (`CVI 90.58`, Tier 1, `nimbolide` E3 ligase `RNF114` PROTAC glue `pChEMBL 6.14`).
- **Additional Wave 3 Dossiers:** *Arjuna Kṣīrapāka* (1:8:32 milk micellar arjunolic acid), *Gokṣurādi Guggulu* (`guggulsterone` `NR1I2 IC50 = 2.4 nM`, 41 PPI edges), *Śatāvarī-Aśvagandhā-Vidārī-Balā Rasāyana* (100% PAINS-clean, 41 PPI edges, dual-ambiguity *Vidārī* + *Balā*), *Śigru-Haridrā-Marica-Āmalakī* (myrosinase-activated Nrf2/`NFE2L2` `pChEMBL 6.24`), and *Balā Taila* (3-taxon *Sida* disambiguation $H=1.40\text{ bits}$).
