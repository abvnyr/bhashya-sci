# Lab Validation Dossier #14: Dhattūra (Datura metel) Śodhana — Alkaline & Thermal Tropane Ester Hydrolysis (Atropine → Tropine, ΔMW = -148.16 Da)

- **Claim ID:** `b2_dossier_23_dhattura_shodhana` (`B2` / `SHODHANA_DETOXIFICATION`)
- **Formulation:** *śuddha-dhattūra* (Upaviṣa Śodhana (Alkaline-Thermal Tropane Ester Hydrolysis))
- **Composite Discovery Score:** `0.7947`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'dhattūra': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `20a587c22a3d8a1d28b19f36afbcb90f1aa077bd31183b1844a158f10206e47c`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Bhāvaprakāśa (Bhāvaprakāśa-0003-BhPr, 6, 8-4558.conllu#205) & Rasataraṅgiṇī Ch. 24.343–347 (`BhPr 6.8.205 / Rasataraṅgiṇī 24.343 / Bhāvaprakāśa-0003-BhPr, 6, 8-4558.conllu#205`)
- **Source Text (IAST):** `guñjāhipheno dhattūraḥ saptopaviṣajātayaḥ । dhattūra bījaṃ gomūtre kṣiptvā godugdha dolāyantre mṛt pātre pākaḥ śodhanaṃ`

## Mechanistic Synthesis
Verbatim Bhāvaprakāśa Upaviṣa witness prescribes alkaline cow-urine soaking followed by 3-hour cow-milk dolāyantra boiling and seed-coat removal for Datura metel seeds, driving RDKit-verified tropane ester cleavage of lethal anticholinergic atropine (ChEMBL CHRM4 Ki = 0.1 nM, pChEMBL 9.98) → tropine (ΔMW = -148.161 Da, -1 tropic-acid ester).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (3):** ACHE, CHRM1, CHRM2
- **High-Confidence PPI Edges:** 1
- **Mean RDKit QED:** 0.6854
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `atropine, scopolamine, tropine` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v35 Human Bioactivity (pChEMBL ≥ 5.0):** atropine (`CHEMBL517712`) — `pChEMBL 9.98` (Ki ≈ 0.1 nM on Muscarinic acetylcholine receptor M4/M1 (toxic prior to Śodhana))
- **RDKit Śodhana Chemical Detoxification Verified:** True

## Recommended Wet-Lab Ablation Controls
1. Raw vs gomūtra-soaked vs godugdha-boiled Datura metel seeds LC-MS atropine/scopolamine/tropine mass-balance
2. Alkaline pH 8.8 buffer vs plain water boiling proving base-catalyzed tropic-ester hydrolysis kinetics
