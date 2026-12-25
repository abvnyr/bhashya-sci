# Living Bhāṣya Engine — Engine A Academic Benchmark Release

Generated: 2026-12-25T20:37:38.748210+00:00

## Summary
- **Machine-Verified Lean 4 Derivations:** 18 (zero `sorry`, zero external axioms, Lean `v4.14.0`)
- **NASA JPL DE441 Historical Indian Eclipses Verified:** 24 (496 CE – 1898 CE, with Morrison–Stephenson ΔT diagnostics)
- **Provenance Standard:** Every entry carries an immutable SHA-256 provenance chain and `SIDDHANTA` *Pūrvapakṣa* clearance.

## Reproduce Lean 4 Verification
```bash
cd lean4_project
lake build
```

## Included Derivations
- `a1_aryabhata_01_ap_sum` — **Āryabhaṭīya 2.19 — Arithmetic Progression Sum (Śreḍhī-phala)** (`AB_2.19`, digest `2dd69f8df218...`)
- `a1_aryabhata_02_sankalita` — **Āryabhaṭīya 2.21a — Triangular Sum (Saṅkalita)** (`AB_2.21a`, digest `3000e326051b...`)
- `a1_aryabhata_03_citighana` — **Āryabhaṭīya 2.21b — Tetrahedral Sum (Citi-ghana) & Cube-Minus-Root Equivalence** (`AB_2.21b`, digest `1b277e6a2b99...`)
- `a1_aryabhata_04_vargacitighana` — **Āryabhaṭīya 2.22a — Sum of Squares (Varga-citi-ghana)** (`AB_2.22a`, digest `ebb257c31f48...`)
- `a1_aryabhata_05_ghanacitighana` — **Āryabhaṭīya 2.22b — Sum of Cubes Equals Square of Triangular Sum (Ghana-citi-ghana)** (`AB_2.22b`, digest `9e35f2cbb9b2...`)
- `a1_aryabhata_06_polarization` — **Āryabhaṭīya 2.23 — Polarization Identity from Sum & Sum of Squares** (`AB_2.23`, digest `0f51173e1dfd...`)
- `a1_aryabhata_07_product_difference` — **Āryabhaṭīya 2.24 — Product-Difference Quadratic Recovery Identity** (`AB_2.24`, digest `f60fdd945ca4...`)
- `a1_aryabhata_08_sarvadhana` — **Āryabhaṭīya 2.29 — Sarvadhana Linear System Identity** (`AB_2.29`, digest `df26d65c3cbb...`)
- `a1_aryabhata_11_sarasamvarga` — **Āryabhaṭīya 2.17 — Śara-saṃvarga (Sagitta–Chord & Pythagorean Theorem)** (`AB_2.17`, digest `fb2ca837bef2...`)
- `a1_aryabhata_12_savarnatva` — **Āryabhaṭīya 2.27 — Savarṇatva (Rational Cross-Multiplication Equivalence)** (`AB_2.27`, digest `709d729cc2bf...`)
- `a1_aryabhata_13_gulika_mulya` — **Āryabhaṭīya 2.30 — Gulikā-mūlya (Linear Equation Solution & Uniqueness)** (`AB_2.30`, digest `44c1a1adfd2f...`)
- `a1_aryabhata_14_kuttaka_step` — **Āryabhaṭīya 2.32–33 — Kuṭṭaka (Euclidean Pulverizer Lifting Invariant)** (`AB_2.32-33`, digest `cf1da0a5a8f3...`)
- `a1_brahmagupta_09_bhavana` — **Brāhmasphuṭasiddhānta 18.64–65 — Brahmagupta Bhāvanā Composition Law** (`BSS_18.64-65`, digest `83c62221a090...`)
- `a1_brahmagupta_15_antarabhavana_pell` — **Brāhmasphuṭasiddhānta 18.64–65 — Antarabhāvanā & Pell Solution Doubling** (`BSS_18.64-65 (Antarabhāvanā)`, digest `0cf1704147f9...`)
- `a1_brahmagupta_16_pythagorean_triple` — **Brāhmasphuṭasiddhānta 12.33 — Parametric Pythagorean Triple Generator (Jātya-tribhuja)** (`BSS_12.33`, digest `5e28a68e231b...`)
- `a1_kerala_10_yuktibhasa_geom_series` — **Kerala School (Nīlakaṇṭha / Yuktibhāṣā) — Finite Geometric Series Telescoping Lemma** (`Yuktibhāṣā Ch. 6 / Nīlakaṇṭha ABh 2.17`, digest `7e9c55c291d9...`)
- `a1_kerala_17_alternating_series` — **Kerala School (Yuktibhāṣā Ch. 6) — Alternating Series Identity for Mādhava–Leibniz arctan** (`Yuktibhāṣā Ch. 6 §6.4 (Alternating Expansion of 1/(1+t²))`, digest `0ed28c59f959...`)
- `a1_kerala_18_discrete_ftc` — **Kerala School (Yuktibhāṣā Ch. 7) — Discrete Fundamental Theorem of Calculus (Telescoping Differences)** (`Yuktibhāṣā Ch. 7 §7.4 (Khaṇḍajyā Telescoping Summation)`, digest `7a85b857f63e...`)

## Included JPL DE441 Eclipses
- `a2_eclipse_01_496ce_ujjain` — **496 CE Oct 22 — Āryabhaṭa/Varāhamihira Era Solar Eclipse at Ujjain** (sep=0.07367°, ΔT=5616.5s, digest `94323c0baf23...`)
- `a2_eclipse_02_627ce_kurtakoti_grant` — **627 CE Apr 21 — Kurtakoti Grant Total Solar Eclipse (Pulakeśin II)** (sep=0.01057°, ΔT=4402.4s, digest `1eed6f87e9e1...`)
- `a2_eclipse_03_754ce_badami` — **754 CE Jun 25 — Bādāmi Region Total Solar Eclipse** (sep=0.00397°, ΔT=3303.7s, digest `cfa21a29e802...`)
- `a2_eclipse_04_993ce_karnataka` — **993 CE Aug 20 — Karnataka Epigraphic Total Solar Eclipse** (sep=0.01917°, ΔT=1682.5s, digest `adf578d3ed42...`)
- `a2_eclipse_05_1134ce_deccan` — **1134 CE Jul 23 — Deccan Epigraphic Total Solar Eclipse** (sep=0.00762°, ΔT=1105.0s, digest `8451e521cdc5...`)
- `a2_eclipse_06_1268ce_karnataka` — **1268 CE Nov 06 — Karnataka Epigraphic Total Solar Eclipse** (sep=0.01651°, ΔT=748.4s, digest `6728a954de41...`)
- `a2_eclipse_07_1322ce_karnataka` — **1322 CE Dec 09 — South Indian Epigraphic Annular Solar Eclipse** (sep=0.01534°, ΔT=633.5s, digest `620c7b136a60...`)
- `a2_eclipse_08_1367ce_ekanathakarana_lunar` — **1367 CE Jan 16 — Ekanāthakaraṇa Worked Total Lunar Eclipse** (sep=0.15116°, ΔT=545.7s, digest `6d52a9782a30...`)
- `a2_eclipse_09_1369ce_ekanathakarana_solar` — **1369 CE Jun 05 — Ekanāthakaraṇa Worked Solar Eclipse** (sep=0.20103°, ΔT=541.1s, digest `43feedb9c31e...`)
- `a2_eclipse_10_1422ce_paramesvara_malabar` — **1422 CE Jan 23 — Parameśvara Malabar Solar Eclipse Observation (Alattur)** (sep=0.47094°, ΔT=440.3s, digest `69ee65be88bc...`)
- `a2_eclipse_11_1580ce_ujjain_lunar` — **1580 CE Jan 31 (Julian) — Ujjain Total Lunar Eclipse** (sep=0.39455°, ΔT=142.0s, digest `2382f07d116e...`)
- `a2_eclipse_12_1868ce_guntur_helium` — **1868 CE Aug 18 — Great Indian Total Solar Eclipse at Guntur** (sep=0.00691°, ΔT=4.1s, digest `7638db133639...`)
- `a2_eclipse_13_761ce_thanjavur` — **761 CE Aug 05 — Pallava/Early Chola Solar Eclipse at Thanjavur** (sep=0.42148°, ΔT=3246.0s, digest `4f48ce6d7f22...`)
- `a2_eclipse_14_817ce_ujjain_lunar` — **817 CE Feb 05 — Ujjain Prime Meridian Total Lunar Eclipse** (sep=0.18381°, ΔT=2812.6s, digest `aef4f36d6865...`)
- `a2_eclipse_15_1408ce_paramesvara_solar` — **1408 CE Oct 19 — Parameśvara Malabar Solar Eclipse Observation (Alattur)** (sep=0.24079°, ΔT=465.5s, digest `0679b60c7651...`)
- `a2_eclipse_16_1414ce_paramesvara_lunar` — **1414 CE Dec 26 — Parameśvara Malabar Total Lunar Eclipse (Alattur)** (sep=0.38464°, ΔT=453.7s, digest `4742f794bc82...`)
- `a2_eclipse_17_1418ce_paramesvara_lunar` — **1418 CE Apr 21 — Parameśvara Malabar Total Lunar Eclipse (Alattur)** (sep=0.30067°, ΔT=447.4s, digest `97f674b93846...`)
- `a2_eclipse_18_1425ce_paramesvara_lunar` — **1425 CE Nov 25 — Parameśvara Malabar Total Lunar Eclipse (Alattur)** (sep=0.3617°, ΔT=433.1s, digest `555393c37e95...`)
- `a2_eclipse_19_1432ce_paramesvara_solar` — **1432 CE Feb 02 — Parameśvara Post-Dṛggaṇita Solar Eclipse (Alattur)** (sep=0.50596°, ΔT=421.4s, digest `fd8fcade390e...`)
- `a2_eclipse_20_1502ce_vijayanagara_hampi` — **1502 CE Oct 01 — Vijayanagara Empire Near-Central Solar Eclipse at Hampi** (sep=0.08801°, ΔT=287.0s, digest `07e4254ac1ae...`)
- `a2_eclipse_21_1734ce_jaipur_jantar_mantar` — **1734 CE May 03 — Sawai Jai Singh II Jaipur Jantar Mantar Solar Eclipse** (sep=0.13593°, ΔT=13.6s, digest `bfcdc5e25572...`)
- `a2_eclipse_22_1748ce_jaipur_observatory` — **1748 CE Jul 25 — Jaipur Observatory Solar Eclipse Calibration** (sep=0.14127°, ΔT=16.6s, digest `d3ec132520af...`)
- `a2_eclipse_23_1871ce_ooty_nilgiri` — **1871 CE Dec 12 — Great Nilgiri/Malabar Total Solar Eclipse (Ooty)** (sep=0.02006°, ΔT=0.6s, digest `f0b603af7218...`)
- `a2_eclipse_24_1898ce_varanasi` — **1898 CE Jan 22 — Great Indian Total Solar Eclipse at Varanasi** (sep=0.00938°, ΔT=-3.8s, digest `5428b395d0f6...`)