# Lab Validation Dossier #18: Aśvagandhāriṣṭa Sandhāna Fermentation — Self-Generated Hydro-Alcoholic Withanolide Extraction

- **Claim ID:** `b1_dossier_04_asvagandharista_sandhana` (`B1` / `SAMSKARA_BIOTRANSFORMATION`)
- **Formulation:** *aśvagandhāriṣṭa* (Ariṣṭa (Fermented Hydro-Alcoholic Decoction))
- **Composite Discovery Score:** `0.9133`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'aśvagandhā': -0.0, 'haridrā': -0.0, 'pippalī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `5739dfa87bde4e4069ca42ee24ba0cc84178148c273543f837fcc766f3221b85`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Śārṅgadharasaṃhitā (Śārṅgadharasaṃhitā-0001-ŚdhSaṃh, 2, 11-3358.conllu#38) & Madhyama Khaṇḍa Ch. 10 (`ŚdhSaṃh Madhyama 10 (Āsava-Ariṣṭa Sandhāna)`)
- **Source Text (IAST):** `aśvagandhā haridrā pippalī kvāthaḥ mṛt pātre sandhāna ariṣṭa pākaḥ`

## Mechanistic Synthesis
Sequential aqueous decoction followed by anaerobic clay-vessel fermentation (sandhāna, ~5–10% bio-ethanol) co-extracts mid-polar withaferin A, curcuminoids, and piperine, targeting NFKB1/HSP90AA1/STAT3/MAPK14 stress-response hubs.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (11):** ABCB1, CYP3A4, GSTP1, HSP90AA1, MAPK14, NFKB1, PTGS2, STAT3, TNF, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 13
- **Mean RDKit QED:** 0.6082
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `withaferin_a, curcumin, demethoxycurcumin, piperine, piperlongumine` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** withaferin_a (`CHEMBL223228`) — `pChEMBL 9.4` (EC50 ≈ 0.4 nM on HSP90/NF-κB pathway & HeLa antiproliferative)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Unfermented aqueous Aśvagandhā decoction vs 30-day fermented hydro-alcoholic Ariṣṭa
2. HPLC quantification of withaferin A solubility across 0% vs 8% ethanol fermentation gradient
