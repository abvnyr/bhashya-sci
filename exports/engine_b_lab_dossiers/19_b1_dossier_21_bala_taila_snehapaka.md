# Lab Validation Dossier #19: Balā Taila Snehapāka — 3-Taxon Sida Disambiguation (H=1.40 bits) & PAINS-Clean Transdermal Alkaloid Oil

- **Claim ID:** `b1_dossier_21_bala_taila_snehapaka` (`B1` / `ANUPANA_BIOAVAILABILITY`)
- **Formulation:** *balā-taila* (Taila (Milk-Sesame Oil Snehapāka Lipid Extraction))
- **Composite Discovery Score:** `0.8316`
- **Species Uncertainty Bounds:** `[0.15, 0.55]` (Entropies: `{'balā': 1.406, 'gokṣura': -0.0, 'punarnavā': 0.9341}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `b8238dba90936e521b1a9d21c4b45f346f6c830deb0c020ed85ec0790031d624`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Carakasaṃhitā (Carakasaṃhitā-0001-Ca, Sū., 2-3424.conllu#12) & Aṣṭāṅgahṛdaya Vātavyādhi (Balā Taila) (`CS Sū 2.12 / AH Ci 21 / Carakasaṃhitā-0001-Ca, Sū., 2-3424.conllu#12`)
- **Source Text (IAST):** `balāṃ śvadaṃṣṭrāṃ bṛhatīmeraṇḍaṃ sapunarnavam । balā mūla kvāthaḥ godugdha tila taila snehapākaḥ mṛdu agninā loha pātre`

## Mechanistic Synthesis
Preserves the 3-taxon regional Balā distribution (0.55 Sida cordifolia API / 0.30 Sida rhombifolia Kerala Kurunthotti / 0.15 Sida acuta, H = 1.40 bits) across milk-sesame-oil Snehapāka, mapping 100% PAINS-clean BBB-permeant alkaloids (ephedrine, vasicine, cryptolepine — ChEMBL pChEMBL 6.20) onto ADRB2/ACHE/NFKB1/AKT1.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (13):** ABCB1, ACHE, ADRB2, AKT1, ESR1, IL6, MAOB, NFKB1, NOS3, PPARG, PTGS2, SOD1, TNF
- **High-Confidence PPI Edges:** 25
- **Mean RDKit QED:** 0.5633
- **RDKit PAINS-Free Ratio:** `86%` (Clean Leads: `ephedrine, vasicine, cryptolepine, diosgenin, boeravinone_b, eupalitin` | PAINS Watch: `quercetin`)
- **ChEMBL v35 Human Bioactivity (pChEMBL ≥ 5.0):** quercetin (`CHEMBL50`) — `pChEMBL 7.92` (IC50 ≈ 12.02 nM on Aromatase)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. 3-species Sida comparative LC-MS alkaloid profiling (ephedrine/vasicine vs cryptolepine content across S. cordifolia, S. rhombifolia, S. acuta)
2. Sesame oil + cow milk Snehapāka vs cold oil maceration transdermal Franz-cell permeability
