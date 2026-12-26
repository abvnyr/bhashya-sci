# Lab Validation Dossier #72: Āmrāsthi–Badara–Dhātakī–Bilva Atisāra Kvātha — Betulinic Acid (PTPN1)–Maslinic Acid (AKR1B10)–Kaempferol–Mangiferin (MMP9) GI Mucosal Quartet

- **Claim ID:** `b1_dossier_95_amra_badara_dhataki_atisara_kvatha` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *āmrāsthi-badara-dhātakī-bilva-kvātha* (Kvātha (Gastrointestinal Mucosal-Astringent Decoction))
- **Composite Discovery Score:** `0.8099`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'āmra': -0.0, 'badara': -0.0, 'dhātakī': -0.0, 'bilva': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `71776afd341a8bba549f904f49f1ed6a3c4a373dd117c32e27494d5f9055c43b`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Ci. 9 & Utt. 34 (Aṣṭāṅgahṛdayasaṃhitā-0113-AHS, Utt., 34-4984.conllu#55) (Āmrāsthi–Badara–Dhātakī–Bilva Atisāra / Grahaṇī Mucosal Astringent Quartet) (`AHS Ci. 9 / Utt. 34.55 / Aṣṭāṅgahṛdayasaṃhitā-0113-AHS, Utt., 34-4984.conllu#55`)
- **Source Text (IAST):** `kāsīsaṃ triphalā kāṅkṣī sāmrajambvasthi dhātakī । āmrāsthi badara dhātakī bilva kvāthaḥ atīsāragrahaṇīharaḥ`

## Mechanistic Synthesis
Classical Aṣṭāṅgahṛdaya Ci. 9 / Utt. 34 gastrointestinal astringent quartet combining Mangifera indica (Āmrāsthi: mangiferin MMP9 IC50 251 nM / pChEMBL 6.60 + gallic acid), Ziziphus jujuba (Badara: 100% PAINS-clean betulinic_acid 62 human hits / pChEMBL 7.58 & maslinic_acid AKR1B10 pChEMBL 6.22), Woodfordia fruticosa (Dhātakī: 100% PAINS-clean kaempferol 84 hits / pChEMBL 7.60 + ellagic acid CSNK2A1 20 nM), and Aegle marmelos (Bilva) converging across MMP9/NFKB1/PTPN1/AKR1B10/PPARG mucosal barrier hubs (honest PAINS catechol/pyrogallol watch retained on mangiferin, gallic_acid & ellagic_acid).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (21):** ACHE, AHR, AKR1B10, AKR1C3, AKT1, BCL2, CDK2, CSNK2A1, CYP1B1, CYP2A6, CYP2C9, MMP9, NFE2L2, NFKB1, PPARG, PTGS2, PTPN1, SOD1, TNF, TOP2A, TP53
- **High-Confidence PPI Edges:** 49
- **Mean RDKit QED:** 0.3744
- **RDKit PAINS-Free Ratio:** `57%` (Clean Leads: `betulinic_acid, maslinic_acid, kaempferol, imperatorin` | PAINS Watch: `mangiferin, gallic_acid, ellagic_acid`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** ellagic_acid (`CHEMBL6246`) — `pChEMBL 7.7` (Ki ≈ 20.0 nM on Casein kinase II subunit alpha (CSNK2A1, Ki 20.0 nM; Jambū / Triphalā dilactone polyphenol; PAINS catechol watch))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. PAINS-free triterpene-flavonol arm (betulinic_acid + maslinic_acid + kaempferol + marmelosin) vs polyphenol tannin fraction
2. Caco-2 tight-junction TEER & MMP9 inhibition assay under inflammatory TNF/IL1B challenge
