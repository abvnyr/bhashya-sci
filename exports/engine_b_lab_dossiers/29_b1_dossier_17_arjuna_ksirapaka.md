# Lab Validation Dossier #29: Arjuna Kṣīrapāka (Terminalia arjuna Milk Decoction) — PAINS-Clean Arjunolic Acid + PPARG/NOS3 Cardioprotection

- **Claim ID:** `b1_dossier_17_arjuna_ksirapaka` (`B1` / `ANUPANA_BIOAVAILABILITY`)
- **Formulation:** *arjuna-kṣīrapāka* (Kṣīrapāka (Milk-Water Co-Extraction Decoction))
- **Composite Discovery Score:** `0.7265`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'arjuna': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `470acea5b532c41f3825a11277b1a90ef52221d484f12fff17967bbd7e13ac4a`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Rasaratnasamuccaya (Rasaratnasamuccaya:curated) & Cakradatta Hṛdroga Kṣīrapāka (`Cakradatta Hṛdroga / Rasaratnasamuccaya:curated`)
- **Source Text (IAST):** `arjunasyākṣavṛkṣasya mahārājagirerapi । arjuna tvak cūrṇaṃ godugdha kṣīrapākaḥ mṛt pātre madhu anupānena`

## Mechanistic Synthesis
Classical 1:8:32 cow-milk aqueous co-decoction (Kṣīrapāka) simultaneously extracts lipophilic arjunolic acid (PAINS-clean triterpene, ChEMBL PTPN1 Ki verified) into casein/lipid micelles and water-soluble ellagic tannins, converging on NOS3/PPARG/AKT1/SOD1 cardioprotective signaling.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (6):** AKT1, NFKB1, NOS3, PPARG, SOD1, STAT3
- **High-Confidence PPI Edges:** 7
- **Mean RDKit QED:** 0.309
- **RDKit PAINS-Free Ratio:** `50%` (Clean Leads: `arjunolic_acid` | PAINS Watch: `ellagic_acid`)
- **ChEMBL v35 Human Bioactivity (pChEMBL ≥ 5.0):** ellagic_acid (`CHEMBL6246`) — `pChEMBL 7.85` (Potency ≈ 14.13 nM on DNA repair nuclease/redox regulator APEX1)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Plain aqueous decoction vs 1:8:32 cow-milk Kṣīrapāka LC-MS recovery of arjunolic acid & arjunic acid
2. Cardiomyocyte oxidative stress & eNOS (NOS3) phosphorylation assay comparing milk-micellar vs aqueous extract
