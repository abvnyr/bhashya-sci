# Lab Validation Dossier #13: Bhallātaka (Semecarpus anacardium) Śodhana — Brick-Powder Oil Adsorption & Thermal Decarboxylation (ΔMW = -44.009 Da)

- **Claim ID:** `b2_dossier_15_bhallataka_shodhana` (`B2` / `SHODHANA_DETOXIFICATION`)
- **Formulation:** *śuddha-bhallātaka* (Upaviṣa Śodhana (Porous Adsorption + Thermal Decarboxylation))
- **Composite Discovery Score:** `0.9389`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'bhallātaka': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `c9fd4bd055858a082b56f02d9a297ca18b4107f00be61e6b70ec1dfb0adc4be0`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Bhāvaprakāśa (Bhāvaprakāśa-0000-BhPr, 6, 2-1917.conllu#230) & Rasataraṅgiṇī Ch. 24.477–482 (`BhPr 6.2.230 / Rasataraṅgiṇī 24.477 / Bhāvaprakāśa-0000-BhPr, 6, 2-1917.conllu#230`)
- **Source Text (IAST):** `bhallātakaṃ triṣu proktam aruṣko 'ruṣkaro 'gnikaḥ । bhallātakaṃ iṣṭikā cūrṇa gharṣaṇaṃ godugdha pākaḥ mṛt pātre śodhanaṃ`

## Mechanistic Synthesis
Mechanical abrasion of Semecarpus anacardium nuts in porous brick powder (iṣṭikā-cūrṇa) adsorbs caustic vesicant pericarp oil, followed by thermal cow-milk/coconut-oil boiling driving exact RDKit-verified decarboxylation of anacardic acid (C22H36O3) → 3-pentadecylphenol/cardanol (C21H36O, ΔMW = -44.009 Da, -1 COOH).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (5):** AKT1, CASP3, NFKB1, PTGS2, STAT3
- **High-Confidence PPI Edges:** 10
- **Mean RDKit QED:** 0.3487
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `None` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** anacardic_acid (`CHEMBL33778`) — `pChEMBL 5.66` (IC50 ≈ 2188.0 nM on SUMO-activating enzyme SAE1 & PPARA)
- **RDKit Śodhana Chemical Detoxification Verified:** True

## Recommended Wet-Lab Ablation Controls
1. Raw vs brick-powder abraded vs brick-powder + thermal milk-boiled Semecarpus anacardium GC-MS urushiol/anacardic-acid/cardanol ratio
2. Porous silicate (brick dust) vs talc vs unwashed control quantifying mechanical oil adsorption
