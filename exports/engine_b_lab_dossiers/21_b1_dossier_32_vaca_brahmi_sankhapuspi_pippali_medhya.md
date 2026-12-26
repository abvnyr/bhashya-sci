# Lab Validation Dossier #21: Vacā + Brāhmī + Śaṅkhapuṣpī + Pippalī Medhya Ghṛta — #2 Rogādhikāra (q=9.9e-6) + #6 FDR Pair (pippali+vaca) & β-Asarone QC

- **Claim ID:** `b1_dossier_32_vaca_brahmi_sankhapuspi_pippali_medhya` (`B1` / `ANUPANA_BIOAVAILABILITY`)
- **Formulation:** *vacā-brāhmī-śaṅkhapuṣpī-medhya-ghṛta* (Ghṛta Snehapāka + Madhu (Neurotrophic / Cholinergic Lipid Carrier))
- **Composite Discovery Score:** `0.8724`
- **Species Uncertainty Bounds:** `[0.2, 0.5]` (Entropies: `{'vacā': -0.0, 'brāhmī': 0.971, 'śaṅkhapuṣpī': 1.4855, 'pippalī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `11f9382d21f8d0b0bd5c90ba33f86fd4ca794a0a4f679e5b7edfb23eec1b06ad`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Uttarasthāna (Aṣṭāṅgahṛdayasaṃhitā-0080-AHS, Utt., 1-4574.conllu#9) & Rogādhikāra Unmāda/Medhya (`AHS Utt 1.9 / Aṣṭāṅgahṛdayasaṃhitā-0080-AHS, Utt., 1-4574.conllu#9`)
- **Source Text (IAST):** `aindrībrāhmīvacāśaṅkhapuṣpīkalkaṃ ghṛtaṃ madhu । vacā brāhmī śaṅkhapuṣpī pippalī kalkaḥ ghṛta pākaḥ madhu anupānena`

## Mechanistic Synthesis
Anchored in verbatim AHS Utt 1.9, #2 Rogādhikāra enrichment (brahmi → unmada_neurology, PMI=4.13 bits, q=9.98e-6), and #6 corpus-mined pair (pippali + vaca, n=35, PMI=3.67 bits, q=2.98e-26). Propagates simultaneous species uncertainty across Brāhmī (2-taxon) and Śaṅkhapuṣpī (3-taxon) alongside Acorus calamus (β-asarone: live ChEMBL333306 HMGCR pChEMBL 7.44, BBB-permeant — explicitly coupled with mandatory diploid low-β-asarone genotoxicity QC / classical Vacā Śodhana) and piperine across 14 CNS/metabolic targets (BDNF/GRIN1/ACHE/MAOB/HMGCR/CYP3A4).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (14):** ABCB1, ACHE, BDNF, COL1A1, CYP3A4, GRIN1, GSTP1, HMGCR, MAOB, NFKB1, SOD1, STAT3, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 8
- **Mean RDKit QED:** 0.6196
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `beta_asarone, bacoside_a3_aglycone_jujubogenin, asiatic_acid, scopoletin, kaempferol, umbelliferone, piperine, piperlongumine` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** kaempferol (`CHEMBL150`) — `pChEMBL 8.9` (AC50 ≈ 1.26 nM on Cytochrome P450 2C9)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Diploid low-β-asarone vs tetraploid high-β-asarone Acorus calamus chemotype Ames/micronucleus safety & ACHE/BDNF efficacy screen
2. Minimal 2-herb core ['brahmi', 'pippali'] (-50% cut, 85.7% targets) vs full 4-herb Medhya Ghṛta in BDNF/GRIN1/ACHE CNS models
