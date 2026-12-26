# Lab Validation Dossier #13: Vāsā + Tulasī + Pippalī + Madhu — Quinazoline (Vasicine) Bronchodilator & Piperine/Eugenol Airway Synergy

- **Claim ID:** `b1_dossier_13_vasa_tulasi_pippali_kvatha` (`B1` / `ANUPANA_BIOAVAILABILITY`)
- **Formulation:** *vāsā-tulasī-pippalī-svarasa* (Puṭapāka Svarasa + Madhu Anupāna)
- **Composite Discovery Score:** `0.9432`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'vāsā': -0.0, 'tulasī': -0.0, 'pippalī': -0.0, 'yaṣṭimadhu': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `eba2a3f9c6fe9531333e8f9ed9bef788283aa0a706ffdf6e9348e6b250b3721e`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Śārṅgadharasaṃhitā Madhyama 1.7–9 (Vāsā Puṭapāka / Svarasa) & Bhāvaprakāśa (`ŚdhSaṃh Madhyama 1.7–9 (Vāsā Svarasa + Madhu + Pippalī)`)
- **Source Text (IAST):** `vāsā tulasī patra svarasaṃ pippalī cūrṇaṃ madhu anupānena mṛt pātre pākaḥ`

## Mechanistic Synthesis
Steamed leaf extraction (puṭapāka/svarasa) of Justicia adhatoda delivers vasicine/vasicinone (the historical lead scaffold for bromhexine & ambroxol; ADRB2/ACHE) combined with Ocimum tenuiflorum (eugenol/ursolic acid; TRPV1/STAT3) and Pippalī piperine (CYP3A4/ABCB1) in honey anupāna (26 verified STRING PPI edges).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (16):** ABCB1, ACHE, ADRB2, AKT1, CASP3, CYP3A4, GSTP1, IL6, NFKB1, PTGS2, SOD1, STAT3, TNF, TRPV1, TYR, UGT1A1
- **High-Confidence PPI Edges:** 26
- **Mean RDKit QED:** 0.6453
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `vasicine, vasicinone, eugenol, ursolic_acid, piperine, piperlongumine, glabridin` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** ursolic_acid (`CHEMBL169`) — `pChEMBL 9.12` (IC50 ≈ 0.76 nM on Nuclear receptor ROR-gamma (RORC))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Cold-pressed raw Vāsā leaf vs classical puṭapāka steamed leaf HPLC vasicine/vasicinone extraction yield
2. Minimal 3-herb core ['vasa', 'tulasi', 'pippali'] retaining 93.3% target coverage (25/26 PPI edges)
