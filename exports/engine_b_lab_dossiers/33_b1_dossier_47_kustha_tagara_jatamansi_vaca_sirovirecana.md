# Lab Validation Dossier #33: Kuṣṭha + Tagara + Jaṭāmāṃsī + Vacā (Elādi / Śirovirecana Taila) — Costunolide (PKM) + 2-Taxon Tagara + Honest Electrophile & β-Asarone QC

- **Claim ID:** `b1_dossier_47_kustha_tagara_jatamansi_vaca_sirovirecana` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *kuṣṭha-tagara-māṃsī-vacā-taila* (Aromatic Snehapāka Taila (Sesquiterpene Lactone / GABA-A / PKM Matrix))
- **Composite Discovery Score:** `0.8220`
- **Species Uncertainty Bounds:** `[0.35, 0.65]` (Entropies: `{'kuṣṭha': -0.0, 'tagara': 0.9341, 'vacā': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `5e72ece25a9e60f4094ec40d1e0602d8dee06c62a43711212478fc7d0f9e44c3`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Śārīrasthāna 2.49 (Aṣṭāṅgahṛdayasaṃhitā-0031-AHS, Śār., 2-3942.conllu#49) & Sūtrasthāna 15.43 (Elādi Gaṇa Aromatic-Nervine Group) (`AHS Śār 2.49 & Sū 15.43 / Aṣṭāṅgahṛdayasaṃhitā-0031-AHS, Śār., 2-3942.conllu#49`)
- **Source Text (IAST):** `śārivākuṣṭhatagarajīvakarṣabhasaindhavaiḥ । kuṣṭha tagara jaṭāmāṃsī vacā taila pākaḥ mṛt pātre śiroroga vāta praśamanaḥ`

## Mechanistic Synthesis
Verbatim AHS Śār. 2.49 & Sū. 15.43 Himalayan aromatic-root taila uniting Kashmir Dolomiaea costus costunolide (live ChEMBL86416: PKM pChEMBL 5.82) and dehydrocostus lactone (live ChEMBL88985: pChEMBL 5.28) with 2-taxon Tagara (0.65 Valeriana jatamansi valerenic acid / 0.35 Tabernaemontana divaricata tabernaemontanine), Nardostachys jatamansone, and Acorus calamus (diploid low-β-asarone chemotype QC required). Upholds strict anti-concordism honesty by flagging exocyclic α-methylene-γ-lactone Brenk covalent alerts on costunolide/dehydrocostus lactone, indol_3yl_alk(461) PAINS alert on tabernaemontanine, and β-asarone genotoxicity threshold.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (12):** ACHE, BDNF, CASP3, GABRA1, HIF1A, HMGCR, MAOA, NFKB1, PKM, RXRB, STAT3, TNF
- **High-Confidence PPI Edges:** 18
- **Mean RDKit QED:** 0.6278
- **RDKit PAINS-Free Ratio:** `83%` (Clean Leads: `costunolide, dehydrocostus_lactone, valerenic_acid, coronaridine, beta_asarone` | PAINS Watch: `tabernaemontanine`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** beta_asarone (`CHEMBL333306`) — `pChEMBL 7.44` (IC50 ≈ 36.3 nM on HMG-CoA reductase (HMGCR; carries genotoxicity watch))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. GSH-trapping & orthogonal non-covalent control separating Michael-acceptor costunolide/dehydrocostus-lactone PKM/NFKB1 binding from nonspecific thiol alkylation
2. Diploid (<0.5% β-asarone) vs triploid Vacā and Valeriana vs Tabernaemontana Tagara head-to-head
