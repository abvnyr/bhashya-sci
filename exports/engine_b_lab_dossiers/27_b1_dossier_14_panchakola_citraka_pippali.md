# Lab Validation Dossier #27: Pañcakola Core (Citraka + Pippalī + Śuṇṭhī) — Corpus-Mined High-PMI (4.76 bits) Plumbagin + Piperine Synergy

- **Claim ID:** `b1_dossier_14_panchakola_citraka_pippali` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *pañcakola-citraka-pippalī-cūrṇa* (Cūrṇa (Empirically Mined High-PMI Bioenhanced Triad))
- **Composite Discovery Score:** `0.8687`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'citraka': -0.0, 'pippalī': -0.0, 'śuṇṭhī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `e8866a032177ee0fd7e3900059d25dabf74c3ac605acc3149c67fdb7295b348e`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Bhāvaprakāśa (Bhāvaprakāśa-0000-BhPr, 6, 2-1917.conllu#73) & Madanapālanighaṇṭu (Madanapālanighaṇṭu-0000-MPālNigh, Abhayādivarga-2430.conllu#235) (`BhPr 6.2.73 / Bhāvaprakāśa-0000-BhPr, 6, 2-1917.conllu#73`)
- **Source Text (IAST):** `pippalī pippalīmūlaṃ cavyacitrakanāgaraiḥ । citraka pippalī śuṇṭhī cūrṇaṃ mṛt pātre uṣṇodaka madhu anupānena`

## Mechanistic Synthesis
Empirically discovered as the #3 highest-PMI botanical pair across 11,039 DCS/GRETIL sentences (citraka + pippali PMI = 4.76 bits; citraka + sunthi PMI = 4.30 bits), pairing Plumbago zeylanica (plumbagin: STAT3/NFKB1/AKT1/CASP3/CYBB) with Piper longum (piperine: CYP3A4/ABCB1/UGT1A1) and Zingiber officinale (6-gingerol: PTGS2/TRPV1/MAPK14).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (13):** ABCB1, AKT1, CASP3, CYBB, CYP3A4, GSTP1, MAPK14, NFKB1, PTGS2, STAT3, TNF, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 26
- **Mean RDKit QED:** 0.6836
- **RDKit PAINS-Free Ratio:** `75%` (Clean Leads: `piperine, piperlongumine, 6-gingerol` | PAINS Watch: `plumbagin`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** plumbagin (`CHEMBL295316`) — `pChEMBL 7.22` (IC50 ≈ 60.0 nM on TRPA1 & Thiosulfate sulfurtransferase)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Plumbagin pharmacokinetic AUC with vs without piperine CYP3A4/UGT1A1 co-administration
2. Raw vs lime-water (cūrṇodaka) washed Plumbago zeylanica root plumbagin standardization QC
