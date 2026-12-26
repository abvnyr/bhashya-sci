# Lab Validation Dossier #35: Complete 5/5 Pañcakola (with Cavya / Piper retrofractum) — 40% Compression (5→3) Retaining 100% Targets & +21 PPI Lift

- **Claim ID:** `b1_dossier_60_complete_panchakola_cavya_dipana` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *pañcakola-cūrṇa-kvātha* (Kvātha / Cūrṇa (Complete 5-Herb Hepatobiliary & Bioenhancing Pañcakola))
- **Composite Discovery Score:** `0.8699`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'pippalī': -0.0, 'cavya': -0.0, 'citraka': -0.0, 'śuṇṭhī': -0.0, 'marica': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `e867d9b8526917098967f4146d1ffb529a070c6fd421c3c2a2436b0975a67f27`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0005-AHS, Sū., 6-310.conllu#165) — Complete 5/5 Pañcakola (`AHS Sū 6.166 / Aṣṭāṅgahṛdayasaṃhitā-0005-AHS, Sū., 6-310.conllu#165`)
- **Source Text (IAST):** `cavikāpippalīmūlaṃ maricālpāntaraṃ guṇaiḥ । pippalī pippalīmūla cavya citraka nāgaraiḥ pañcakolaṃ pāṇḍu plīha gulma dīpanam`

## Mechanistic Synthesis
Completes the canonical Pañcakola digestive/hepatobiliary group grounded in our Wave 8 BH-FDR Rogādhikāra discovery (cavya → pāṇḍu/kāmalā/plīhā q = 0.0306 alongside citraka q = 1.33e-3 & pippalī q = 0.0231). Piper retrofractum (Cavya) supplies both piperine (CYP3A4/UGT1A1/ABCB1) and piperlongumine (live ChEMBL465843: TXNRD1 IC50 1,800 nM, STAT3 7,000 nM, MAPT). Minimal-cocktail ablation compresses 5→3 herbs (['cavya', 'citraka', 'sunthi'], -40.0%) while preserving 100.0% (15/15) targets & 28/28 STRING PPI edges (+21 synergy lift); plumbagin quinone PAINS watch flagged honestly.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (15):** ABCB1, AKT1, CASP3, CYBB, CYP3A4, GSTP1, MAPK14, MAPT, NFKB1, PTGS2, STAT3, TNF, TRPV1, TXNRD1, UGT1A1
- **High-Confidence PPI Edges:** 28
- **Mean RDKit QED:** 0.6908
- **RDKit PAINS-Free Ratio:** `75%` (Clean Leads: `piperine, piperlongumine, 6-gingerol` | PAINS Watch: `plumbagin`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** plumbagin (`CHEMBL295316`) — `pChEMBL 7.22` (IC50 ≈ 60.0 nM on TRPA1 & Thiosulfate sulfurtransferase)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Full 5-herb Pañcakola vs minimal 3-herb core (Cavya + Citraka + Śuṇṭhī) retaining 15/15 targets & 28/28 PPI edges
2. Piperlongumine (TXNRD1/GSTP1) + plumbagin (STAT3/CYBB) redox synergy vs single-herb Citraka arm
