# Lab Validation Dossier #40: Kupīlu (Strychnos nux-vomica) Śodhana — Milk Leaching & Iron-Pan Ghṛta Thermal Depletion

- **Claim ID:** `b2_dossier_08_kupilu_shodhana` (`B2` / `SHODHANA_DETOXIFICATION`)
- **Formulation:** *śuddha-kupīlu* (Viṣa Śodhana (Milk Boiling + Ghṛta Roasting))
- **Composite Discovery Score:** `0.5652`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'kupīlu': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `68d857563bfc102f291b8e2a08fb5f25e090e04f6333daffb4e407b1710123ea`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Rasataraṅgiṇī Ch. 24 & Suśruta Saṃhitā Kalpasthāna (`Rasataraṅgiṇī 24.131–137 (Kupīlu Śodhana)`)
- **Source Text (IAST):** `kupīlu bījaṃ godugdha dolāyantre pākaḥ ghṛta bharjanaṃ loha pātre śodhanaṃ`

## Mechanistic Synthesis
Boiling Strychnos nux-vomica seeds in cow milk followed by seed-coat/embryo removal and ghṛta roasting in an iron pan reduces neurotoxic strychnine/brucine (GLRA1 antagonists) via leaching and thermal degradation/isomerization.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (3):** GLRA1, PTGS2, TNF
- **High-Confidence PPI Edges:** 1
- **Mean RDKit QED:** 0.7004
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `strychnine, brucine` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v35 Human Bioactivity (pChEMBL ≥ 5.0):** strychnine (`CHEMBL14998`) — `pChEMBL 7.21` (Ki ≈ 62.0 nM on Glycine receptor GLRA1 & Dopamine D2 receptor)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Raw seed vs milk-boiled seed vs milk-boiled + ghṛta-roasted seed LC-MS strychnine/brucine/isostrychnine profile
2. Embryo/testa removal ablation confirming physical localization of alkaloid load
