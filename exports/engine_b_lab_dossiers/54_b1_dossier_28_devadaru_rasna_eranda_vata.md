# Lab Validation Dossier #54: Devadāru + Rāsnā + Eraṇḍamūla + Guggulu — 3-Taxon Rāsnā Split + Root-Safe Ricinine Distinction (4→2 Core, -50%)

- **Claim ID:** `b1_dossier_28_devadaru_rasna_eranda_vata` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *devadāru-rāsnā-eraṇḍamūla-guggulu* (Kvātha + Guggulu Resin Infusion (Anti-Inflammatory Vātavyādhi Quartet))
- **Composite Discovery Score:** `0.7992`
- **Species Uncertainty Bounds:** `[0.15, 0.5]` (Entropies: `{'devadāru': -0.0, 'rāsnā': 1.4406, 'eraṇḍa': -0.0, 'guggulu': 0.7602}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `139dddd4e098e7675728a80805cfae34acb878a1c71c3b3cc74b91d97e73c2ba`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0077-AHS, Kalpasiddhisthāna, 4-3615.conllu#7) & Suśruta Vātavyādhi (Su Cik. 14.10) (`AHS Ka 4.7 / Aṣṭāṅgahṛdayasaṃhitā-0077-AHS, Kalpasiddhisthāna, 4-3615.conllu#7`)
- **Source Text (IAST):** `rāsnābalāchinnaruhāśvagandhāpunarnavāragvadhadevadāru । devadāru rāsnā eraṇḍa guggulu kvāthaḥ loha pātre eraṇḍa taila anupānena`

## Mechanistic Synthesis
Combines Cedrus deodara heartwood (100% PAINS-clean himachalol: PTGS2/NFKB1/MAPK14), 3-taxon Rāsnā (Pluchea/Alpinia/Vanda; galangin ChEMBL CYP1B1 IC50 = 3.0 nM), Ricinus communis root (explicitly enforcing Eraṇḍamūla root-only sourcing carrying small-molecule ricinine rather than lethal seed lectin ricin), and Guggulu (guggulsterone ChEMBL NR1I2 IC50 = 2.4 nM, pChEMBL 8.62). Compresses 4→2 minimal core (['rasna', 'guggulu'], -50% cut, 90% target coverage, 20/20 STRING PPI edges retained).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (10):** ACHE, AKT1, IL6, LDLR, MAPK14, NFKB1, NR1H4, PTGS2, STAT3, TNF
- **High-Confidence PPI Edges:** 20
- **Mean RDKit QED:** 0.5378
- **RDKit PAINS-Free Ratio:** `71%` (Clean Leads: `himachalol, beta_sitosterol, galangin, ricinine, guggulsterone` | PAINS Watch: `quercetin, luteolin`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** guggulsterone (`CHEMBL410683`) — `pChEMBL 8.62` (IC50 ≈ 2.4 nM on Nuclear receptor NR1I2 (PXR) & Mineralocorticoid receptor)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. LC-MS/ELISA verification confirming zero seed ricin lectin in Eraṇḍamūla root-only decoction while tracking ricinine marker
2. Minimal 2-herb core ['rasna', 'guggulu'] vs full 4-herb formulation across NFKB1/PTGS2/NR1H4/MAPK14/AKT1
