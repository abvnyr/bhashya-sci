# Lab Validation Dossier #24: Complete 7-Herb Hiṅgvaṣṭaka Cūrṇa — 42.9% Minimal Cocktail Compression (7→4) Integrating White/Black Cumin (Jīraka/Kṛṣṇajīraka) & Bioenhancer Trikaṭu

- **Claim ID:** `b1_dossier_66_complete_hingvastaka_7herb_carminative` (`B1` / `MINIMAL_SYNERGISTIC_COCKTAIL`)
- **Formulation:** *sampūrṇa-hiṅgvaṣṭaka-cūrṇa* (Cūrṇa + Ghṛta First-Bolus Anupāna (Complete 7-Herb Carminative))
- **Composite Discovery Score:** `0.8732`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'hiṅgu': -0.0, 'yavānī': -0.0, 'jīraka': -0.0, 'kṛṣṇajīraka': -0.0, 'pippalī': -0.0, 'marica': -0.0, 'śuṇṭhī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `4d90329602e136652dedc7f014697dea009cdf62cc041394ac67c6a25a21f4e4`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0013-AHS, Sū., 14-1234.conllu#25) & Bhaiṣajyaratnāvalī Agnimāndya (Complete 7-Botanical Hiṅgvaṣṭaka Cūrṇa) (`AHS Sū. 14 / Aṣṭāṅgahṛdayasaṃhitā-0013-AHS, Sū., 14-1234.conllu#25`)
- **Source Text (IAST):** `hiṅgusauvarcalājājīyavānīdhānyacitrakāḥ । jīraka kṛṣṇajīraka yavānī hiṅgu trikaṭu saindhavaṃ ghṛta anupānaṃ`

## Mechanistic Synthesis
Completes the canonical 7-botanical Hiṅgvaṣṭaka formula (Hiṅgu, Yavānī, Śvetajīraka, Kṛṣṇajīraka/Nigella sativa, Pippalī, Marica, Śuṇṭhī) in ghṛta first-bolus vehicle. Minimal cocktail ablation compresses 7→4 herbs (['hingu', 'yavani', 'krsnajiraka', 'pippali'], -42.9%) retaining 19/21 targets and 34/39 STRING v12.5 PPI edges (+19 synergy lift). Honest RDKit audit flags benzoquinone thymoquinone (PLK1 2.18 µM) as a PAINS watch alongside PAINS-clean ferulic acid, thymol, cuminaldehyde, piperine, and 6-gingerol.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (21):** ABCB1, CHRM1, CYP1B1, CYP3A4, GSTP1, IL6, KEAP1, MAPK14, NFE2L2, NFKB1, NQO1, PLK1, PTGS2, STAT3, TNF, TP53, TRPA1, TRPM8, TRPV1, TYR, UGT1A1
- **High-Confidence PPI Edges:** 44
- **Mean RDKit QED:** 0.6135
- **RDKit PAINS-Free Ratio:** `89%` (Clean Leads: `ferulic_acid, umbelliferone, thymol, cuminaldehyde, alpha_terpineol, piperine, piperlongumine, 6-gingerol` | PAINS Watch: `thymoquinone`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** umbelliferone (`CHEMBL6466`) — `pChEMBL 7.32` (Ki ≈ 47.86 nM on Carbonic anhydrase 14)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Complete 7-herb Hiṅgvaṣṭaka vs 4-herb minimal core (Hiṅgu-Yavānī-Kṛṣṇajīraka-Pippalī) TRPA1/TRPV1 motility & NF-κB assay
2. Thymoquinone PAINS/redox counter-screen in DTT-buffered vs unbuffered enzymatic PLK1/PTGS2 assays
