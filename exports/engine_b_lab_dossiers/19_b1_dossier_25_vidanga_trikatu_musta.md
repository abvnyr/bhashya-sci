# Lab Validation Dossier #19: Viḍaṅga + Trikaṭu + Mustā — #1 Rogādhikāra Hit (q = 4.2e-12) & Embelin (GPR84/XIAP 23.4 nM) 5→3 Core

- **Claim ID:** `b1_dossier_25_vidanga_trikatu_musta` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *viḍaṅga-trikaṭu-mustā-cūrṇa* (Cūrṇa + Madhu Anupāna (Anthelmintic / Metabolic Minimal Triad))
- **Composite Discovery Score:** `0.8755`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'viḍaṅga': -0.0, 'pippalī': -0.0, 'marica': -0.0, 'śuṇṭhī': -0.0, 'mustā': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `d9b5cec542969d873f7b44d3f0fc968048a4e5d1f16ff7d673468688781dc82b`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0071-AHS, Cikitsitasthāna, 20-4537.conllu#25) & Caraka Kṛmi/Grahaṇī Rogādhikāra (`AHS Ci 20.25 / Aṣṭāṅgahṛdayasaṃhitā-0071-AHS, Cikitsitasthāna, 20-4537.conllu#25`)
- **Source Text (IAST):** `viḍaṅgakṛṣṇāmaricapippalīmūlaśigrubhiḥ । viḍaṅga pippalī marica śuṇṭhī mustā cūrṇaṃ mṛt pātre madhu anupānena`

## Mechanistic Synthesis
Backed by TWO independent BH-FDR corpus discoveries across 42,810 text units: #1 Rogādhikāra enrichment (vidanga → grahani_arsas_gi, n=33, PMI=2.29 bits, q=4.20e-12) and #4 herb pair (pippali + vidanga, n=33, PMI=4.56 bits, q=1.44e-33). Unites Embelia ribes embelin (live ChEMBL 251 human hits, GPR84 EC50 = 23.4 nM, pChEMBL 7.63; XIAP/ALOX5, flagged honestly with quinone PAINS-watch) with Cyperus rotundus nootkatone (CYP2C19/PRKAA1) and Trikaṭu piperine (CYP3A4/ABCB1), compressing 5→3 herbs (['vidanga', 'pippali', 'musta'], -40% cut, 93.8% target coverage, +12 PPI synergy lift across 24 STRING edges).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (16):** ABCB1, ALOX5, CYP2C19, CYP3A4, GPR84, GSTP1, IL6, MAPK14, NFKB1, PRKAA1, PTGS2, STAT3, TNF, TRPV1, UGT1A1, XIAP
- **High-Confidence PPI Edges:** 27
- **Mean RDKit QED:** 0.628
- **RDKit PAINS-Free Ratio:** `83%` (Clean Leads: `piperine, piperlongumine, 6-gingerol, nootkatone, alpha_cyperone` | PAINS Watch: `embelin`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** embelin (`CHEMBL221137`) — `pChEMBL 7.63` (EC50 ≈ 23.4 nM on G-protein coupled receptor 84 (GPR84) & XIAP)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Minimal 3-herb core ['vidanga', 'pippali', 'musta'] vs full 5-herb formulation on GPR84/XIAP/ALOX5/PRKAA1 panel
2. Orthogonal non-redox SPR/CETSA binding assay on embelin to distinguish genuine XIAP/GPR84 engagement from benzoquinone PAINS interference
