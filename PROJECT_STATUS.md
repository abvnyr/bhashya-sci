# Living Bhāṣya Engine (`bhashya-sci`) — Project Status

**Last Updated:** 2026-12-26  
**Current Status:** **WAVE 4 COMPLETE — 128 CANONICAL `SIDDHANTA` CLAIMS · 132 VALUED DISCOVERIES · 36 ZERO-AXIOM LEAN 4 PROOFS (+ JSONL BENCHMARK) · 60 DE441 ECLIPSES (190 BCE – 1898 CE) · 42,810 SANSKRIT UNITS & ROGĀDHIKĀRA BH-FDR · 32 ENGINE B DOSSIERS (4 RDKIT ŚODHANA PROOFS)**  
**Repository:** https://github.com/abvnyr/bhashya-sci  
**Living Discovery & Value Ledger:** [`ledger/DISCOVERY_LEDGER.md`](ledger/DISCOVERY_LEDGER.md) (`ledger/discoveries.json`, SQLite `discovery_ledger`)

---

## 1. End-to-End Roadmap & Wave 4 Exit Gate Scoreboard

| Phase / Wave | Target / Hard Exit Gate | Achieved Result | Status |
| --- | --- | --- | --- |
| **Phase 0: Foundation** | All verifier harnesses pass; CI enforces provenance; `purvapaksha` rejects 100% of concordism traps | Lean 4.14.0 + SymPy + JPL DE440/DE441 + RDKit (`rdkit-chemo-0.3.0`, PAINS/Brenk/NIH) + ChEMBL v35 + STRING v12 verified; SQLite `CHECK` & immutable audit triggers active; **18 / 18 (100%)** concordism traps pruned | **PASSED** |
| **Phase 1 + Waves 2–4: Engine A** | Formal Lean 4 derivations (≥ 36 zero-axiom) + auto-formalization JSONL + historical Indian eclipses on JPL DE441 (≥ 58) + empirical $\Delta T(t)$ fit | **36 / 36 non-trivial Lean 4 proofs** (0 `sorry`, 0 external axioms) + 36-task `benchmark_tasks.jsonl` + **60 / 60 strictly above-horizon Indian eclipses (190 BCE – 1898 CE, 2,086.9 yrs)** on **NASA JPL DE441**; empirical secular fit $c_2 = 33.881\text{ s/cy}^2$ (converging on MSH-2016 $32.0$), $R^2 = 0.998546$, $\text{RMS} = 142.80\text{ s}$ | **PASSED** |
| **Phase 2 + Waves 2–4: Engine B** | Directed Protocol Graphs (≥ 30) + Rogādhikāra BH-FDR mining + RDKit PAINS/ChEMBL triage + *Śodhana* chemistry | **32 / 32 directed Protocol Graphs** grounded in **356 DCS CoNLL-U files (42,810 parsed Sanskrit units; 21,493 independent śloka windows)** & GRETIL texts; **294 / 313 herb pairs at BH-FDR $q < 0.01$**; **8 Rogādhikāra herb × disease enrichments ($q < 0.05$, 3 at $q < 0.01$)**; **45 *Nighaṇṭu* *dravyas* (59 species, 88 compounds, 87 STRING edges)**; **16 minimal cocktails**; **4 RDKit-verified *Śodhana* transforms** (aconitine ester hydrolysis, anacardic-acid decarboxylation, atropine tropane ester hydrolysis, and **colchicine → colchiceine enol-ether O-demethylation**) | **PASSED** |
| **Phase 3 + Waves 2–4: Ledger & Organism** | Permanent Discovery & Value Ledger + live PubMed/arXiv watcher + standalone exports & interactive UI | **132 valued discoveries** (`mean CVI 78.08/100`; 21 Tier-1 High Commercial IP, 13 Tier-2 Translational Biotech, 37 Tier-3 Academic Benchmark, 61 Tier-4 Archaeoastronomy); **8 / 8 (100%)** live PubMed/arXiv triggers matched; updated `ui/provenance_explorer.html` (`v0.4`) | **PASSED** |

---

## 2. Live Quantitative Metrics (`data/bhashya_sci.db`)

### (1) Corpora Ingested & Empirically Mined (BH-FDR & Rogādhikāra)
- **Digital Corpus of Sanskrit (DCS CoNLL-U, 356 chapters across 13 classical treatises, 42,810 mined text units / 21,493 independent ślokas):** *Aṣṭāṅgahṛdayasaṃhitā* (**120/120 complete**), *Suśrutasaṃhitā* (108/186), *Carakasaṃhitā* (**82/82 complete**), *Rasaratnasamuccaya* (18/18 complete), *Bhāvaprakāśa* (5/5 complete), *Śārṅgadharasaṃhitādīpikā* (5), *Dhanvantarinighaṇṭu* (4), *Rājanighaṇṭu* (4), *Madanapālanighaṇṭu* (3), *Śārṅgadharasaṃhitā* (3/3 complete), *Sūryasiddhānta* (2), *Kaiyadevanighaṇṭu* (1), *Yogaratnākara* (1).
- **GRETIL Critical HTML/TEI:** *Āryabhaṭīya*, *Āryabhaṭīyabhāṣya* (Bhāskara I & Someśvara), *Sūryasiddhānta*, *Caraka Saṃhitā*, *Rasahṛdayatantra*, *Rasaratnākara*.
- **Statistical Mining Results:** **294 / 313** co-occurring classical *dravya* pairs ($n \ge 3$) are enriched at exact Fisher + BH-FDR $q < 0.01$ (`pippali+sunthi` $q=5.79\times 10^{-57}$, `kalamegha+nimba` $q=2.51\times 10^{-39}$, `citraka+pippali` $q=6.00\times 10^{-38}$, `pippali+vidanga` $q=1.44\times 10^{-33}$, `haridra+manjistha` $q=1.62\times 10^{-28}$, `pippali+vaca` $q=2.98\times 10^{-26}$). Unsupervised **Rogādhikāra** mining across 21,493 independent 2-hemistich śloka windows recovers **8 significant herb × disease enrichments ($q < 0.05$; 3 at $q < 0.01$)**: `vidanga → grahani_arsas_gi` ($q=4.20\times 10^{-12}$), `brahmi → unmada_neurology` (PMI 4.13 bits, $q=9.98\times 10^{-6}$), and `citraka → pandu_kamala_hepatology` ($q=1.00\times 10^{-3}$).
- **NASA JPL SPK Ephemeris Kernels:** `de441_part-1.bsp` (1.6 GB, −13200 to +1969 CE), `de440.bsp` (115 MB), `de440s.bsp` (32 MB).

### (2) Engine A1 Lean 4 Formalizations (36 Admitted, `SIDDHANTA`, Zero `sorry`/Axioms)
- **Waves 1–3 (1–26):** *Āryabhaṭīya* (AP/Saṅkalita/Citi-ghana/squares/cubes/polarization/Kuṭṭaka/Śara-saṃvarga/Savarṇatva/Gulikā-mūlya/sine Wronskian), *Brāhmasphuṭasiddhānta* (Bhāvanā, Antarabhāvanā, Pell doubling, Pythagorean triples, two-squares, cyclic quad area), Bhāskara II (*Cakravāla* step + minimal Pell $N=61$ & $N=67$), Piṅgala *Meru-prastāra* row-sum $= 2^n$, and Kerala School (*Yuktibhāṣā* geometric/alternating series, Discrete FTC, Mādhava 2nd-order *Antya-saṃskāra* $-8$ cancellation).
- **Wave 4 (27–36):** Piṅgala *Chandaḥśāstra* 8.28–31 (c. 300 BCE) ***varga-guṇa* $O(\log n)$ binary exponentiation**, Virahāṅka (c. 600 CE) / Hemacandra **Fibonacci Cassini determinant & meter-splitting addition theorems**, **Mādhava 3rd-order *Antya-saṃskāra* exact $+72$ sextic-to-constant cancellation ($O(p^{-7})$ $\pi$ acceleration)**, Mahāvīra *Gaṇitasārasaṅgraha* (850 CE) unit-fraction telescoping, Nārāyaṇa Paṇḍita (1356 CE) 4th-order *vāra-saṅkalita* pentatope sum, Brahmagupta rational cyclic quadrilateral Ptolemy diagonal product, Bhāskara II *Bījagaṇita* §88 ***Cakravāla* $N=103$** ($227528^2 - 103\cdot 22419^2 = 1$) & *Līlāvatī* §148 broken bamboo, and Nīlakaṇṭha *Tantrasaṅgraha* 2.20 *Jīve-paraspara-nyāya* radius conservation.
- **Auto-Formalization Benchmark:** Exported as 36 structured JSONL tasks at [`exports/engine_a_lean4_benchmark/benchmark_tasks.jsonl`](exports/engine_a_lean4_benchmark/benchmark_tasks.jsonl).

### (3) Engine A2 NASA JPL DE441 Indian Eclipses & Empirical $\Delta T(t)$ Curve (60 Admitted, 190 BCE – 1898 CE)
- **Secular Earth-Rotation Fit (`exports/engine_a_lean4_benchmark/delta_t_curve_analysis.json`):** Across **60 strictly above-horizon Indian eclipses** spanning **2,086.9 years** (190 BCE Śuṅga/Mauryan Ujjain to 1898 CE Varanasi), $\Delta T(u) = -0.49 + 42.58\,u + 33.881\,u^2$ converges tightly onto Morrison–Stephenson–Hohenkerk (2016) $32.0\text{ s/cy}^2$ with **$R^2 = 0.998546$**, $\text{RMS} = 142.80\text{ s}$, $\Delta T \in [12631.2\text{ s}, -3.8\text{ s}]$ (up to **$52.63^\circ$** terrestrial longitude shift).
- **Key Observational Anchors:** BCE Ujjain/Pāṭaliputra (190, 188 near-zenith `alt=86.0°`, 168 Pydna-night lunar synchronism, 136, 63 BCE), Sātavāhana/Kuṣāṇa/Gupta (69, 118, 218, 306, 346, 393 CE), Āryabhaṭa–Varāhamihira–Harṣa–Rāṣṭrakūṭa–Chola–Bhāskara II (496–1176 CE), **Mādhava & Parameśvara's Kerala series (1361, 1408–1432 CE)**, Akbar/Kamalākara/Delhi/Jaipur Jantar Mantar (1567–1760 CE), and 1857–1898 CE colonial expedition eclipses.

### (4) Engine B Ranked Lab Dossiers (32 Admitted), PAINS/ChEMBL Triage & Minimal-Cocktail IP
- **Top Flagship Discovery Value Index (CVI) Leads:**
  1. **Lāṅgalī (*Gloriosa superba*) *Śodhana*** (`CVI 94.94`, Tier 1, Wave 4) — 4th RDKit-verified chemical *Śodhana*: tropolone C-10 methyl enol-ether O-demethylation of lethal `colchicine` (`CHEMBL107`, 1,004 human hits, `pChEMBL 10.01`, `IC50 ≈ 0.10 nM`) → `colchiceine` (`CHEMBL142588`, `TUBB1 pChEMBL 5.54`, `IC50 ≈ 2,884 nM`, RDKit $\Delta\text{MW} = -14.027\text{ Da}$, `-1 -OCH₃`, `+1 -OH`) — **~30,000× tubulin cytotoxicity reduction**.
  2. **Kālamegha + Kuṭaja (*Bhūnimba-Vatsaka*)** (`CVI 94.35`, Tier 1, Wave 3) — **100% PAINS-clean** dyad uniting `conessine` (`HRH3 Ki = 3.5 nM`, `pChEMBL 8.46`) + `andrographolide` (`FABP4 pChEMBL 6.05`).
  3. **Minimal Synergistic Cocktail Compression** (`CVI 93.25`, Tier 1, Wave 4) — 16 portfolios compressed up to **66.7%** (*Ārogyavardhinī* 6→2, *Khadirāriṣṭa* 5→2 `-60.0%` 28/28 PPI edges, *Gokṣurādi Guggulu* 7→3 `-57.1%` `+24` lift, *Ṣaḍaṅga Jvara* proving 0% redundancy at `+15` lift).
  4. **Ṣaḍaṅga Jvara Core (*Mustā + Parpaṭa + Bhūnimba + Śuṇṭhī*)** (`CVI 93.06`, Tier 1, Wave 4) — **100% PAINS-clean** antipyretic quartet (`protopine` `CYP2D6 Ki = 77.6 nM`, `pChEMBL 7.11` + `nootkatone` + `andrographolide` + `6-gingerol`).
  5. **BH-FDR Botanical & *Rogādhikāra* Atlas** (`CVI 92.13`, Tier 2, Wave 4) — 42,810 text units (21,493 ślokas), **294 / 313** pairs $q < 0.01$, **8** *Rogādhikāra* disease enrichments ($q < 0.05$).
  6. **Viḍaṅga + Trikaṭu + Mustā** (`CVI 91.58`, Tier 1, Wave 4) — #1 *Rogādhikāra* hit (`q = 4.20e-12`) + `embelin` (`251` ChEMBL hits, `GPR84 EC50 = 23.4 nM`, honest PAINS-watch) in a 5→3 core (`+12` lift).
  7. **Dhattūra *Śodhana*** (`CVI 91.58`, Tier 1, Wave 3) & **Ārogyavardhinī** (`CVI 90.88`, Tier 1) & **Khadirāriṣṭa Core** (`CVI 90.68`, Tier 1, Wave 4) & **Bhallātaka *Śodhana*** (`CVI 90.68`, Tier 1).
