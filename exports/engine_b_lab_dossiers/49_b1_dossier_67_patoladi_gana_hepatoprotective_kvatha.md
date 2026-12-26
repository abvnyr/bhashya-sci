# Lab Validation Dossier #49: Paṭolādi Gaṇa Kvātha (Paṭola–Kaṭukī–Candana–Pāṭhā–Guḍūcī) — 100% PAINS-Clean ITGAL/STAT3/NR3C1 Hepatoprotective Pentad (5→3 Cut Retaining 30/31 PPI Edges)

- **Claim ID:** `b1_dossier_67_patoladi_gana_hepatoprotective_kvatha` (`B1` / `MINIMAL_SYNERGISTIC_COCKTAIL`)
- **Formulation:** *paṭolādi-gaṇa-kvātha* (Kvātha (Bitter Hepatobiliary & Anti-Febrile Decoction))
- **Composite Discovery Score:** `0.8319`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'paṭola': -0.0, 'kaṭukī': -0.0, 'candana': -0.0, 'pāṭhā': -0.0, 'guḍūcī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `7e7e46d26050ea972cbdf6e42ba17f43b0e58f63c8f5ba226819cffb51219373`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0005-AHS, Sū., 6-310.conllu#75) & Aṣṭāṅgahṛdaya Sū. 15.15 (Paṭolādi Gaṇa Hepatoprotective & Anti-Inflammatory Kvātha) (`AHS Sū. 15.15 / Aṣṭāṅgahṛdayasaṃhitā-0005-AHS, Sū., 6-310.conllu#75`)
- **Source Text (IAST):** `paṭolasaptalāriṣṭaśārṅgaṣṭāvalgujāmṛtāḥ । paṭolakaṭurohiṇīcandanaṃ pāṭhā guḍūcī kvāthaḥ kāmalājvarakuṣṭhajit`

## Mechanistic Synthesis
Grounded in Aṣṭāṅgahṛdaya Sū. 15.15 (Paṭola: 150 DCS mentions; Pāṭhā: 64 mentions): combines Trichosanthes dioica cucurbitacin B (live ChEMBL507237: ITGAL IC50 300 nM / pChEMBL 6.52, STAT3 3 µM), Cissampelos pareira tetrandrine (ADORA3 4.8 µM, glucocorticoid receptor NR3C1 6.5 µM), Picrorhiza kurroa picroside II, Santalum album α-santalol, and Tinospora cordifolia tinosporaside. Minimal cocktail ablation compresses 5→3 herbs (['patola', 'katuki', 'patha'], -40.0%) while preserving 30/31 STRING v12.5 PPI edges (+16 lift) with 100% PAINS-clean small-molecule chemistry.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (15):** ACHE, ADORA3, AKT1, CASP3, CYBB, IL6, ITGAL, MAPT, NFKB1, NR3C1, PRKAA1, PTGS2, SOD1, STAT3, TNF
- **High-Confidence PPI Edges:** 30
- **Mean RDKit QED:** 0.3747
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `cucurbitacin_b, apocynin, alpha_santalol, berberine, magnoflorine` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** cucurbitacin_b (`CHEMBL507237`) — `pChEMBL 6.52` (IC50 ≈ 300.0 nM on Integrin alpha-L (ITGAL, IC50 300 nM) & STAT3 (IC50 3,000 nM; 100% PAINS-clean Paṭola / Indravāruṇī cucurbitacin))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Full 5-herb Paṭolādi Gaṇa vs 3-herb minimal triad (Paṭola-Kaṭukī-Pāṭhā) STAT3/NR3C1/ITGAL hepatocyte cytokine panel
2. Individual cucurbitacin B vs tetrandrine Bliss-independence synergy matrix in LPS-stimulated human hepatocytes
