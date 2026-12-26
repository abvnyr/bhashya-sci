# Lab Validation Dossier #72: Triphalā Guggulu — FXR (NR1H4) Antagonist + Piperine Bioenhancement & Polyphenol Synergy

- **Claim ID:** `b1_dossier_09_triphala_guggulu` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *triphalā-guggulu* (Guggulu Vaṭī (Decoction-Purified Oleo-Gum Resin Pill))
- **Composite Discovery Score:** `0.7928`
- **Species Uncertainty Bounds:** `[0.22, 0.78]` (Entropies: `{'guggulu': 0.7602, 'pippalī': -0.0, 'harītakī': -0.0, 'bibhītaka': -0.0, 'āmalakī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `f06e1b89da228c9a4f8cd1030e04ac8c823e26da50c5e810d8cbb381371bf439`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Bhāvaprakāśa (Bhāvaprakāśa-0001-BhPr, 6, Karpūrādivarga-1973.conllu#32) & Śārṅgadharasaṃhitā Madhyama 7.82–83 (`ŚdhSaṃh Madhyama 7.82 / Bhāvaprakāśa-0001-BhPr, 6, Karpūrādivarga-1973.conllu#32`)
- **Source Text (IAST):** `guggulur devadhūpaś ca jaṭāyuḥ kauśikaḥ puraḥ । triphalā pippalī guggulu śodhanaṃ triphalā kvāthe pākaḥ ghṛta mardanam`

## Mechanistic Synthesis
Triphalā-decoction-purified Guggulu (preserving 0.78 Commiphora wightii / 0.22 C. myrrha Nighaṇṭu distribution) delivers guggulsterone (FXR/NR1H4 antagonist, LDLR/STAT3) alongside Pippalī piperine (CYP3A4/ABCB1) and Triphalā ellagic/gallic acids; minimal-cocktail ablation shows ['pippali', 'guggulu'] retains 85.7% target coverage.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (14):** ABCB1, CYP3A4, GSTP1, IL6, LDLR, MAPK14, NFKB1, NR1H4, PTGS2, SOD1, STAT3, TNF, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 18
- **Mean RDKit QED:** 0.5222
- **RDKit PAINS-Free Ratio:** `50%` (Clean Leads: `guggulsterone, beta_sitosterol, piperine, piperlongumine` | PAINS Watch: `chebulinic_acid_aglycone_gallic, ellagic_acid, gallic_acid, ethyl_gallate`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** guggulsterone (`CHEMBL410683`) — `pChEMBL 8.62` (IC50 ≈ 2.4 nM on Nuclear receptor NR1I2 (PXR) & Mineralocorticoid receptor)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Minimal 2-herb core (Pippalī + Guggulu) vs full 5-herb Triphalā Guggulu on FXR/NR1H4 & NFKB1 reporter panel
2. Raw Commiphora wightii resin vs Triphalā-kvātha purified resin LC-MS Z/E-guggulsterone assay
