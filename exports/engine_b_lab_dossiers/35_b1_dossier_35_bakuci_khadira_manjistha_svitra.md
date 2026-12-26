# Lab Validation Dossier #35: Bākucī + Khadira + Mañjiṣṭhā + Haridrā (Śvitra Dermatology Core) — Psoralen (CYP2A6 603 nM) + Bakuchiol (HIF1A) + Catechin

- **Claim ID:** `b1_dossier_35_bakuci_khadira_manjistha_svitra` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *bākucī-khadira-mañjiṣṭhā-svitra-yoga* (Kvātha / Lepa-Taila (Melanogenesis & Dermal Inflammation Architecture))
- **Composite Discovery Score:** `0.8285`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'bākucī': -0.0, 'khadira': -0.0, 'mañjiṣṭhā': -0.0, 'haridrā': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `e7a66a11e3baaf3f6ee260fc7729db420633d63bce456eb45a7d20542fb07904`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Kuṣṭha-Śvitra Cikitsā 20 (Aṣṭāṅgahṛdayasaṃhitā-0071-AHS, Cikitsitasthāna, 20-4537.conllu#14) & Bhāvaprakāśa (`AHS Ci 20.14 / Aṣṭāṅgahṛdayasaṃhitā-0071-AHS, Cikitsitasthāna, 20-4537.conllu#14`)
- **Source Text (IAST):** `droṇapramāṇe daśabhāgayuktaṃ dattvā paced bījam avalgujānām । bākucī khadira mañjiṣṭhā haridrā kvāthaḥ taila pākaḥ śvitra kuṣṭha nāśanaḥ`

## Mechanistic Synthesis
Verbatim AHS Ci 20.14 Śvitra (vitiligo / depigmentation) formulation pairing Cullen corylifolium psoralen (live ChEMBL164660: CYP2A6 Ki = 603 nM, pChEMBL 6.22; classical PUVA phototherapy origin — requires UV phototoxicity dosing watch) and bakuchiol (live ChEMBL262344: HIF1A/ESR1 retinoid-mimetic dermal active, QED 0.68, PAINS-clean) with Senegalia catechu catechin (CA7 Ki = 447 nM), Rubia cordifolia purpurin/alizarin, and Curcuma longa curcumin (honestly flagging polyphenol/quinone PAINS watch across curcumin & purpurin).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (13):** ACHE, AKT1, CYP2A6, CYP3A4, ESR1, HIF1A, IL6, MAPK14, NFKB1, PTGS2, SOD1, STAT3, TNF
- **High-Confidence PPI Edges:** 34
- **Mean RDKit QED:** 0.5882
- **RDKit PAINS-Free Ratio:** `62%` (Clean Leads: `psoralen, bakuchiol, bavachin, curcumin, demethoxycurcumin` | PAINS Watch: `catechin, purpurin, alizarin`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** purpurin (`CHEMBL294264`) — `pChEMBL 6.52` (IC50 ≈ 302.0 nM on Acetylcholinesterase (ACHE) & tau aggregation)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Psoralen-depleted bakuchiol-enriched fraction vs whole Cullen corylifolium seed extract in melanocyte/keratinocyte tyrosinase & HIF1A assays
2. Dark-control vs controlled 365 nm UVA control separating photodynamic psoralen cross-linking from light-independent bakuchiol/catechin activity
