# Lab Validation Dossier #108: Arka / Arkakṣīra (Calotropis procera) Śodhana — 9th RDKit Transform & 4th Reaction Class (Calotropin → Calotropagenin Acetal Deglycosylation, ΔMW = -128.13 Da, NOTCH1 800 nM → 0 Hits)

- **Claim ID:** `b2_dossier_64_arka_ksira_shodhana_topical` (`B2` / `SHODHANA_DETOXIFICATION`)
- **Formulation:** *śuddha-arkakṣīra-mahāvajraka-taila* (Upaviṣa Śodhana (Cardenolide Glycosidic Acetal Deglycosylation for Strictly External Taila))
- **Composite Discovery Score:** `0.7505`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'arka': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `0d8ac3f5ab1a3c665306aaa22421b401f3f52dcb9bd12fe16156bf3e296635d2`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0070-AHS, Cikitsitasthāna, 19-4534.conllu#82) & Rasataraṅgiṇī Ch. 24.504–516 (Arkakṣīra / Calotropis procera Śodhana & Mahāvajraka Taila) (`AHS Ci 19 / RTar 24.504–516 / Aṣṭāṅgahṛdayasaṃhitā-0070-AHS, Cikitsitasthāna, 19-4534.conllu#82`)
- **Source Text (IAST):** `tulyasnugarkadugdhaṃ siddhaṃ tailaṃ smṛtaṃ mahāvajram । arkakṣīraṃ śodhanaṃ snehapāka taila bāhya pralepanam kuṣṭha nāśanam`

## Mechanistic Synthesis
9th RDKit-verified classical Śodhana mechanism and 4th distinct chemical reaction class (acetal_deglycosylation): Calotropis procera latex (Arkakṣīra, Upaviṣa) contains cardiotoxic doubly-linked 2-ketosugar cardenolides calotropin (live ChEMBL495949: NOTCH1 IC50 800 nM, pChEMBL 6.10, MW 532.63 Da, QED 0.2776, 1 Lipinski violation) and uscharidin (live ChEMBL449207: NOTCH1 2,400 nM). Acidic/aqueous maceration and thermal snehapāka boiling (AHS Ci. 19 Mahāvajraka Taila) drives cyclic-acetal glycoside cleavage (calotropin → calotropagenin, CHEMBL495033: 0 active binding hits, RDKit-confirmed acetal_deglycosylation ΔMW = -128.127 Da, -2 cyclic acetal linkages, -3 HBA, QED 0.2776 → 0.4786, Lipinski 1 → 0). Strictly external/analytical substrate ONLY due to residual cardenolide aglycone toxicity.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (4):** ATP1A1, NFKB1, NOTCH1, STAT3
- **High-Confidence PPI Edges:** 2
- **Mean RDKit QED:** 0.3566
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `calotropin, uscharidin, calotropagenin` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** calotropin (`CHEMBL495949`) — `pChEMBL 6.1` (IC50 ≈ 800.0 nM on Neurogenic locus notch homolog protein 1 (NOTCH1, IC50 800 nM; toxic Arka doubly-linked cardenolide glycoside pre-Śodhana))
- **RDKit Śodhana Chemical Detoxification Verified:** True

## Recommended Wet-Lab Ablation Controls
1. Raw vs acidic-thermal processed Calotropis procera latex LC-MS/MS ratio of calotropin (m/z 533.3) to calotropagenin (m/z 405.2)
2. Topical dermal irritation & Na⁺/K⁺-ATPase cardiotoxicity safety margin assay comparing raw latex vs Mahāvajraka Taila
