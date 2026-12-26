# Lab Validation Dossier #49: Laghu Pañcamūla (Śālaparṇī-Pṛśniparṇī-Bṛhatī-Kaṇṭakārī-Gokṣura) — 60% Minimal-Cocktail Compression (+25 Synergy Lift) & Kaṇṭakārī Respiratory FDR Signal

- **Claim ID:** `b1_dossier_51_laghu_pancamula_sotha_kasa` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *laghu-pañcamūla-kvātha* (Laghu Pañcamūla Kvātha (Aqueous Decoction))
- **Composite Discovery Score:** `0.8239`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'śālaparṇī': -0.0, 'pṛśniparṇī': -0.0, 'bṛhatī': -0.0, 'kaṇṭakārī': -0.0, 'gokṣura': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `5a863f831d75547380a872ae191a6940a10351bc774e3990aa0c5e44d825ce0a`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Sū. 6 (Aṣṭāṅgahṛdayasaṃhitā-0005-AHS, Sū., 6-310.conllu#168) — Laghu Pañcamūla (Śālaparṇī, Pṛśniparṇī, Bṛhatī, Kaṇṭakārī, Gokṣura) (`AHS Sū 6.168 / Aṣṭāṅgahṛdayasaṃhitā-0005-AHS, Sū., 6-310.conllu#168`)
- **Source Text (IAST):** `hrasvaṃ bṛhatyaṃśumatīdvayagokṣurakaiḥ smṛtam । śālaparṇī pṛśniparṇī bṛhatī kaṇṭakārī gokṣura kvāthaḥ śotha kāsa śvāsa haraḥ`

## Mechanistic Synthesis
Pairs the five classical Laghu Pañcamūla herbaceous roots directly anchored by AHS Sū. 6 and our strict corpus BH-FDR respiratory enrichment (kaṇṭakārī → śvāsa/kāsa, n = 14, PMI 2.06 bits, q = 4.14e-4). Combines Desmodium gangeticum (gangetin, chlorogenic acid — PTPN1 IC50 100 nM; honest PAINS catechol watch), Uraria picta (rhoifolin, lupeol), Solanum anguivi (solamargine pChEMBL 5.68, solasodine), Solanum virginianum, and Tribulus terrestris (diosgenin). STRING v12.5 ablation compresses 5 roots → 2 (Bṛhatī + Gokṣura; 60% reduction) retaining 85.7% targets (12/14) and 46/53 PPI edges (+25 synergy edge lift).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (14):** AKT1, BCL2, CASP3, ESR1, IL6, NFE2L2, NFKB1, NOS3, PPARG, PTGS2, PTPN1, STAT3, TNF, TP53
- **High-Confidence PPI Edges:** 67
- **Mean RDKit QED:** 0.3609
- **RDKit PAINS-Free Ratio:** `86%` (Clean Leads: `gangetin, lupeol, solasodine, diosgenin` | PAINS Watch: `chlorogenic_acid`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** chlorogenic_acid (`CHEMBL284616`) — `pChEMBL 7.0` (IC50 ≈ 100.0 nM on Protein-tyrosine phosphatase 1B (PTPN1, IC50 100 nM) & AKR1B1 (PAINS catechol watch))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. 5-herb Laghu Pañcamūla vs 2-herb minimal STRING core (Bṛhatī + Gokṣura) on CASP3/BCL2/STAT3/NFKB1/TP53 edges
2. Solanum-pair (Bṛhatī + Kaṇṭakārī) steroidal glycoalkaloid arm vs Desmodium/Uraria (Śālaparṇī + Pṛśniparṇī) flavonoid/pterocarpan arm
