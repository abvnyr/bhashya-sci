# Living Bhāṣya Engine — Engine A Academic Benchmark Release

Generated: 2026-12-25T20:09:57.566392+00:00

## Summary
- **Machine-Verified Lean 4 Derivations:** 10 (zero `sorry`, zero external axioms, Lean `v4.14.0`)
- **NASA JPL DE441 Historical Indian Eclipses Verified:** 12 (496 CE – 1868 CE)
- **Provenance Standard:** Every entry carries an immutable SHA-256 provenance chain and `SIDDHANTA` *Pūrvapakṣa* clearance.

## Reproduce Lean 4 Verification
```bash
cd lean4_project
lake build
```

## Included Derivations
- `a1_aryabhata_01_ap_sum` — **Āryabhaṭīya 2.19 — Arithmetic Progression Sum (Śreḍhī-phala)** (`AB_2.19`, digest `35859e43fd29...`)
- `a1_aryabhata_02_sankalita` — **Āryabhaṭīya 2.21a — Triangular Sum (Saṅkalita)** (`AB_2.21a`, digest `6ae44ee65930...`)
- `a1_aryabhata_03_citighana` — **Āryabhaṭīya 2.21b — Tetrahedral Sum (Citi-ghana) & Cube-Minus-Root Equivalence** (`AB_2.21b`, digest `878c666db691...`)
- `a1_aryabhata_04_vargacitighana` — **Āryabhaṭīya 2.22a — Sum of Squares (Varga-citi-ghana)** (`AB_2.22a`, digest `141eb3f1687a...`)
- `a1_aryabhata_05_ghanacitighana` — **Āryabhaṭīya 2.22b — Sum of Cubes Equals Square of Triangular Sum (Ghana-citi-ghana)** (`AB_2.22b`, digest `e99db7094098...`)
- `a1_aryabhata_06_polarization` — **Āryabhaṭīya 2.23 — Polarization Identity from Sum & Sum of Squares** (`AB_2.23`, digest `8b753f8b55e8...`)
- `a1_aryabhata_07_product_difference` — **Āryabhaṭīya 2.24 — Product-Difference Quadratic Recovery Identity** (`AB_2.24`, digest `182f559b034e...`)
- `a1_aryabhata_08_sarvadhana` — **Āryabhaṭīya 2.29 — Sarvadhana Linear System Identity** (`AB_2.29`, digest `94a76479f65b...`)
- `a1_brahmagupta_09_bhavana` — **Brāhmasphuṭasiddhānta 18.64–65 — Brahmagupta Bhāvanā Composition Law** (`BSS_18.64-65`, digest `53ae1f1ad322...`)
- `a1_kerala_10_yuktibhasa_geom_series` — **Kerala School (Nīlakaṇṭha / Yuktibhāṣā) — Finite Geometric Series Telescoping Lemma** (`Yuktibhāṣā Ch. 6 / Nīlakaṇṭha ABh 2.17`, digest `5e218af57700...`)

## Included JPL DE441 Eclipses
- `a2_eclipse_01_496ce_ujjain` — **496 CE Oct 22 — Āryabhaṭa/Varāhamihira Era Solar Eclipse at Ujjain** (sep=0.07367°, digest `b53b15902dda...`)
- `a2_eclipse_02_627ce_kurtakoti_grant` — **627 CE Apr 21 — Kurtakoti Grant Total Solar Eclipse (Pulakeśin II)** (sep=0.01057°, digest `b08e994ce05e...`)
- `a2_eclipse_03_754ce_badami` — **754 CE Jun 25 — Bādāmi Region Total Solar Eclipse** (sep=0.00397°, digest `b8f0538fa2ed...`)
- `a2_eclipse_04_993ce_karnataka` — **993 CE Aug 20 — Karnataka Epigraphic Total Solar Eclipse** (sep=0.01917°, digest `77749c9b1dab...`)
- `a2_eclipse_05_1134ce_deccan` — **1134 CE Jul 23 — Deccan Epigraphic Total Solar Eclipse** (sep=0.00762°, digest `7d53d4b1b22b...`)
- `a2_eclipse_06_1268ce_karnataka` — **1268 CE Nov 06 — Karnataka Epigraphic Total Solar Eclipse** (sep=0.01651°, digest `1456d36bbf0a...`)
- `a2_eclipse_07_1322ce_karnataka` — **1322 CE Dec 09 — South Indian Epigraphic Annular Solar Eclipse** (sep=0.01534°, digest `2b843f8da0de...`)
- `a2_eclipse_08_1367ce_ekanathakarana_lunar` — **1367 CE Jan 16 — Ekanāthakaraṇa Worked Total Lunar Eclipse** (sep=0.15116°, digest `2cf9b8f92b8c...`)
- `a2_eclipse_09_1369ce_ekanathakarana_solar` — **1369 CE Jun 05 — Ekanāthakaraṇa Worked Solar Eclipse** (sep=0.20103°, digest `b778d5dadf36...`)
- `a2_eclipse_10_1422ce_paramesvara_malabar` — **1422 CE Jan 23 — Parameśvara Malabar Solar Eclipse Observation (Alattur)** (sep=0.47094°, digest `25fba61c255a...`)
- `a2_eclipse_11_1580ce_ujjain_lunar` — **1580 CE Jan 31 (Julian) — Ujjain Total Lunar Eclipse** (sep=0.39455°, digest `f9d6cad9f452...`)
- `a2_eclipse_12_1868ce_guntur_helium` — **1868 CE Aug 18 — Great Indian Total Solar Eclipse at Guntur** (sep=0.00691°, digest `1075f7d56528...`)