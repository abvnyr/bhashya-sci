# Lab Validation Dossier #29: Complete Bṛhat Pañcamūla (Bilva-Śyonāka-Gambhārī-Pāṭalā-Agnimantha) — Furofuran Lignan, Coumarin & Flavone Synergy (2-Taxon Agnimantha Preserved)

- **Claim ID:** `b1_dossier_52_brhat_pancamula_gambhari_patala` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *bṛhat-pañcamūla-kvātha* (Bṛhat Pañcamūla Kvātha (Woody Root-Bark Decoction))
- **Composite Discovery Score:** `0.8288`
- **Species Uncertainty Bounds:** `[0.4, 0.6]` (Entropies: `{'bilva': -0.0, 'śyonāka': -0.0, 'gambhārī': -0.0, 'pāṭalā': -0.0, 'agnimantha': 0.971}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `9848858633084d704ac6f8edce703e6be96f5414b7a72c0c3575f49c2c1f438d`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Sū. 6 (Aṣṭāṅgahṛdayasaṃhitā-0005-AHS, Sū., 6-310.conllu#167) — Complete Bṛhat Pañcamūla (Bilva, Śyonāka, Gambhārī, Pāṭalā, Agnimantha) (`AHS Sū 6.167 / Aṣṭāṅgahṛdayasaṃhitā-0005-AHS, Sū., 6-310.conllu#167`)
- **Source Text (IAST):** `bilvakāśmaryatarkārīpāṭalīṭuṇṭukair mahat । bilva kāśmarya agnimantha pāṭalā śyonāka bṛhat pañcamūla kvāthaḥ śotha kapha vāta haraḥ`

## Mechanistic Synthesis
Completes the classical five-tree-root Bṛhat Pañcamūla (Mahat Pañcamūla) verbatim from AHS Sū. 6 by uniting Wave 7 Gambhārī (Gmelina arborea: PAINS/Brenk-clean furofuran lignan gmelinol + vanillic acid pChEMBL 5.40) and Pāṭalā (Stereospermum chelonoides: lapachol DHODH IC50 100 nM / pChEMBL 7.00, honestly flagged PAINS_WATCH quinone) with Bilva (imperatorin 200 nM), Śyonāka (baicalein 263 nM PAINS watch + clean oroxylin A), and 2-taxon Agnimantha (Premna integrifolia 0.60 / Clerodendrum phlomidis 0.40, H = 0.971 bits; apigenin 12.0 nM).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (18):** ACHE, AKT1, ALOX5, CASP3, CES1, CYP1B1, CYP2A6, ESR1, FLT3, IL6, MAPK1, NFE2L2, NFKB1, PKM, PTGS2, SOD1, STAT3, TNF
- **High-Confidence PPI Edges:** 48
- **Mean RDKit QED:** 0.6686
- **RDKit PAINS-Free Ratio:** `75%` (Clean Leads: `imperatorin, oroxylin_a, gmelinol, vanillic_acid, apigenin, lupeol` | PAINS Watch: `baicalein, lapachol`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** apigenin (`CHEMBL28`) — `pChEMBL 7.92` (IC50 ≈ 12.0 nM on Acetylcholinesterase (ACHE, IC50 12.0 nM) & CYP1B1/ESR1 (Agnimantha flavone))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Premna integrifolia vs Clerodendrum phlomidis (Agnimantha) regional substitution check
2. Lapachol/baicalein redox-watch arm vs PAINS-clean gmelinol + apigenin + imperatorin + oroxylin A arm on PTGS2/ALOX5/NFKB1
