# Lab Validation Dossier #24: Haridrā + Trikaṭu + Ghṛta Anupāna — Dual CYP3A4/UGT1A1 & Lipid Bioavailability System

- **Claim ID:** `b1_dossier_01_haridra_trikatu_ghrta` (`B1` / `ANUPANA_BIOAVAILABILITY`)
- **Formulation:** *haridrā-trikaṭu-ghṛta* (Cūrṇa + Ghṛta Anupāna)
- **Composite Discovery Score:** `0.8947`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'haridrā': -0.0, 'pippalī': -0.0, 'marica': -0.0, 'śuṇṭhī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `13ac633e3f4c52054b68750d15bf1a06292ea49e65229ce5b2ab30ef9dd8b623`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Bhāvaprakāśa (Bhāvaprakāśa-0000-BhPr, 6, 2-1917.conllu#34) & Caraka Saṃhitā (`BhPr 6.2 / Bhāvaprakāśa-0000-BhPr, 6, 2-1917.conllu#34`)
- **Source Text (IAST):** `sindhūtthaśarkarāśuṇṭhīkaṇāmadhuguḍaiḥ kramāt । haridrā pippalī marica śuṇṭhī cūrṇaṃ mṛt pātre ghṛta anupānena`

## Mechanistic Synthesis
Piperine (Piper longum/P. nigrum) inhibits CYP3A4, UGT1A1, and ABCB1 efflux while clarified butter (ghṛta) micellar lipid carrier enhances lipophilic curcuminoid absorption, converging on NFKB1/PTGS2/TNF/STAT3/MAPK14 PPI inflammatory hubs.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (10):** ABCB1, CYP3A4, GSTP1, MAPK14, NFKB1, PTGS2, STAT3, TNF, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 12
- **Mean RDKit QED:** 0.6398
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `curcumin, demethoxycurcumin, piperine, piperlongumine, 6-gingerol` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** piperine (`CHEMBL43185`) — `pChEMBL 6.32` (IC50 ≈ 479.0 nM on Monoamine oxidase B (MAOB) & DHODH)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Curcuminoid alone (no piperine, no ghṛta lipid)
2. Curcuminoid + aqueous vehicle vs ghṛta lipid matrix
3. Piperine knockout arm testing CYP3A4/UGT1A1 hepatic clearance
