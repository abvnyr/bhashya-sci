# Lab Validation Dossier #50: Rāsnā-Guḍūcī-Śuṇṭhī-Guggulu Kvātha — 3-Taxon Regional Disambiguation Converging on Flavonoid NFKB1/PTGS2/MAPK14

- **Claim ID:** `b1_dossier_12_rasna_saptaka_kvatha` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *rāsnā-guḍūcī-guggulu-kvātha* (Kvātha (Anti-Inflammatory Decoction with Multi-Taxon Disambiguation))
- **Composite Discovery Score:** `0.8104`
- **Species Uncertainty Bounds:** `[0.15, 0.5]` (Entropies: `{'rāsnā': 1.4406, 'guḍūcī': -0.0, 'śuṇṭhī': -0.0, 'guggulu': 0.7602}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `6bc990983b24e47b6e6b74bfe3df3ad72098c6aa50dd7b8f4639733b5eaca15d`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Bhāvaprakāśa (Bhāvaprakāśa-0000-BhPr, 6, 2-1917.conllu#164) & Śārṅgadharasaṃhitā Madhyama 2 (`BhPr 6.2.164 / Bhāvaprakāśa-0000-BhPr, 6, 2-1917.conllu#164`)
- **Source Text (IAST):** `rāsnā yuktarasā rasyā suvahā rasanā rasā । rāsnā guḍūcī śuṇṭhī guggulu kvāthaḥ mṛt pātre caturthāvaśeṣaḥ`

## Mechanistic Synthesis
Preserves the famous 3-way pan-Indian Rāsnā species controversy (0.50 Pluchea lanceolata North / 0.35 Alpinia galanga Kerala / 0.15 Vanda tessellata East, H = 1.44 bits) alongside Guggulu (0.78/0.22), revealing chemotaxonomic convergence: quercetin, galangin, and luteolin across ALL three regional Rāsnā taxa target NFKB1/PTGS2/IL6/MAPK14.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (13):** ACHE, AKT1, IL6, LDLR, MAPK14, NFKB1, NR1H4, PRKAA1, PTGS2, SOD1, STAT3, TNF, TRPV1
- **High-Confidence PPI Edges:** 20
- **Mean RDKit QED:** 0.5852
- **RDKit PAINS-Free Ratio:** `75%` (Clean Leads: `beta_sitosterol, galangin, berberine, magnoflorine, 6-gingerol, guggulsterone` | PAINS Watch: `quercetin, luteolin`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** guggulsterone (`CHEMBL410683`) — `pChEMBL 8.62` (IC50 ≈ 2.4 nM on Nuclear receptor NR1I2 (PXR) & Mineralocorticoid receptor)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. 3-taxon Rāsnā head-to-head anti-inflammatory assay (Pluchea lanceolata vs Alpinia galanga vs Vanda tessellata)
2. Minimal 3-herb core ['rasna', 'guduci', 'guggulu'] retaining 92.3% target coverage & 23/23 PPI edges
