# Lab Validation Dossier #77: Kāñcanāra Guggulu — High-Potency Isoflavone–FXR–Bioenhancer Endocrine/Lymphatic Core (Genistein ESR2 1.3 nM + Guggulsterone 2.4 nM + Kaempferol 25 nM + Piperine)

- **Claim ID:** `b1_dossier_76_kancanara_guggulu_thyroid_lymph` (`B1` / `MINIMAL_SYNERGISTIC_COCKTAIL`)
- **Formulation:** *kāñcanāra-guggulu* (Guggulu Vaṭī (Endocrine / Lymphatic Polyherbal Tablet))
- **Composite Discovery Score:** `0.8109`
- **Species Uncertainty Bounds:** `[0.22, 0.78]` (Entropies: `{'kāñcanāra': -0.0, 'guggulu': 0.7602, 'harītakī': -0.0, 'bibhītaka': -0.0, 'āmalakī': -0.0, 'śuṇṭhī': -0.0, 'marica': -0.0, 'pippalī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `520c9f11e22b8ad5654683f340aadd49d29712e49e2fea60a6ae5c32370ffe90`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0074-AHS, Kalpasiddhisthāna, 1-3609.conllu#11) & Śārṅgadhara Madhyama 7.95–100 (Kāñcanāra Guggulu — Bauhinia variegata + Commiphora wightii + Triphalā + Trikaṭu) (`Śārṅgadhara Madhyama 7.95 / AHS Kalpa 1 / Aṣṭāṅgahṛdayasaṃhitā-0074-AHS, Kalpasiddhisthāna, 1-3609.conllu#11`)
- **Source Text (IAST):** `tribhāgatriphalācūrṇaṃ kovidārādivāriṇā । kāñcanāra tvak guggulu harītakī bibhītaka āmalakī śuṇṭhī marica pippalī vaṭī gaṇḍamālā apacī granthi haraṃ`

## Mechanistic Synthesis
Models Śārṅgadhara's canonical 8-herb Kāñcanāra Guggulu (Bauhinia variegata bark, 2-taxon Guggulu, Triphalā, Trikaṭu). Live ChEMBL v37 anchors high-potency PAINS-clean scaffolds: genistein (CHEMBL44: 102 human hits, ESR2 IC50 1.3 nM / pChEMBL 8.89), guggulsterone (NR1I2/FXR 2.4 nM / pChEMBL 8.62), kaempferol (84 hits, CA7 25 nM / AHR 28 nM), beta-sitosterol (F2 267 nM), and piperine bioenhancer (CYP3A4/UGT1A1/ABCB1). Honest RDKit triage preserves PAINS catechol alerts on Triphalā gallic/ellagic acids while highlighting minimal-cocktail compression across the ESR2–EGFR–NFKB1–STAT3 STRING network.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (22):** ABCB1, AHR, CA7, CYP1B1, CYP3A4, EGFR, ESR1, ESR2, F2, GSTP1, IL6, LDLR, MAPK1, MAPK14, NFKB1, NR1H4, PTGS2, SOD1, STAT3, TNF, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 51
- **Mean RDKit QED:** 0.52
- **RDKit PAINS-Free Ratio:** `64%` (Clean Leads: `genistein, kaempferol, beta_sitosterol, guggulsterone, 6-gingerol, piperine, piperlongumine` | PAINS Watch: `chebulinic_acid_aglycone_gallic, ellagic_acid, gallic_acid, ethyl_gallate`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** genistein (`CHEMBL44`) — `pChEMBL 8.89` (IC50 ≈ 1.3 nM on Estrogen receptor beta (ESR2, IC50 1.3 nM), ESR1 & EGFR (100% PAINS-clean Padmaka / Kāñcanāra isoflavone))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Full 8-herb Kāñcanāra Guggulu vs minimal cocktail core (Kāñcanāra-Guggulu-Pippalī) ESR2/NR1H4/NFKB1 pathway assay
2. DTT-buffered counter-screen separating PAINS-clean genistein/kaempferol/guggulsterone from Triphalā gallates
