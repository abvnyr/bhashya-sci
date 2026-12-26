# Lab Validation Dossier #104: Vatsanābha Śodhana — Alkaline & Thermal Ester Hydrolysis of Cardiotoxic Aconitine

- **Claim ID:** `b2_dossier_07_vatsanabha_shodhana` (`B2` / `SHODHANA_DETOXIFICATION`)
- **Formulation:** *śuddha-vatsanābha* (Viṣa Śodhana (Alkaloid Ester Hydrolysis))
- **Composite Discovery Score:** `0.6735`
- **Species Uncertainty Bounds:** `[0.15, 0.6]` (Entropies: `{'vatsanābha': 1.3527}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `814695f9bd4dd7875952c924731f38b7290ded6816ee221615e951686451fa94`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Rasaratnasamuccaya & Carakasaṃhitā (Carakasaṃhitā-0000-Ca, Sū., 1-289.conllu#93) (`RRS Ch. 28 Viṣa-Śodhana`)
- **Source Text (IAST):** `avimūtramajāmūtraṃ gomūtraṃ māhiṣaṃ ca yat । vatsanābhaṃ gomūtre kṣiptvā godugdha dolāyantre mṛt pātre pākaḥ śodhanaṃ`

## Mechanistic Synthesis
Two-stage alkaline cow-urine soaking followed by thermal cow-milk boiling (dolāyantra, clay vessel) hydrolyzes toxic diester diterpenoid alkaloid aconitine (SCN5A blocker) into monoester benzoylaconine (RDKit verified: ΔMW = -42.04 Da, -1 ester) and aconine across all 3 candidate Aconitum species.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (4):** PTGS2, SCN2A, SCN5A, TNF
- **High-Confidence PPI Edges:** 2
- **Mean RDKit QED:** 0.4437
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `aconitine, benzoylaconine, aconine` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** No curated ChEMBL Homo sapiens pChEMBL >= 5.0 hit mapped yet
- **RDKit Śodhana Chemical Detoxification Verified:** True

## Recommended Wet-Lab Ablation Controls
1. Raw vs gomūtra-soaked vs gomūtra+godugdha boiled Aconitum ferox HPLC-MS aconitine/benzoylaconine ratio
2. pH-matched alkaline buffer (pH 8.5) vs cow urine vs plain water control
