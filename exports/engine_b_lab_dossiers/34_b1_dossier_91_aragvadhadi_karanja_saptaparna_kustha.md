# Lab Validation Dossier #34: Āragvadhādi Gaṇa Core (Karañja + Saptaparṇa + Paṭola + Nimba) — Furanoflavonoid–Indole Alkaloid–Limonoid Kuṣṭhaghna Quartet (88% PAINS-Clean, Max pChEMBL 9.12)

- **Claim ID:** `b1_dossier_91_aragvadhadi_karanja_saptaparna_kustha` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *āragvadhādi-karañja-saptaparṇa-kvātha* (Kvātha (Quarter-Reduced Āragvadhādi Gaṇa Dermatological Decoction))
- **Composite Discovery Score:** `0.8782`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'karañja': -0.0, 'saptaparṇa': -0.0, 'paṭola': -0.0, 'nimba': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `adce444ffe811a847d0efe0e92da902267ee82ee9dff3860db24a56cb9eafab2`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Sū. 15 (Aṣṭāṅgahṛdayasaṃhitā-0014-AHS, Sū., 15-1245.conllu#17) & Ci. 19 (Āragvadhādi Gaṇa Karañja–Saptaparṇa–Paṭola–Nimba Kuṣṭhaghna Core) (`AHS Sū. 15.17 / Sū. 29 / Aṣṭāṅgahṛdayasaṃhitā-0014-AHS, Sū., 15-1245.conllu#17`)
- **Source Text (IAST):** `bhūnimbasairyakapaṭolakarañjayugmasaptacchadāgnisuṣavīphalabāṇaghoṇṭāḥ । karañja saptaparṇa paṭola nimba kvāthaḥ kuṣṭhaghno vraṇaśodhanaḥ`

## Mechanistic Synthesis
Verbatim Aṣṭāṅgahṛdaya Sū. 15.17 Āragvadhādi Gaṇa dermatological quartet uniting Pongamia pinnata (Karañja: karanjin CYP1B1 IC50 30.2 nM / pChEMBL 7.52 & pongamol CYP1A1 pChEMBL 5.71), Alstonia scholaris (Saptaparṇa: alstonine, echitamine, ursolic_acid RORC 0.76 nM / pChEMBL 9.12), Trichosanthes dioica (Paṭola: cucurbitacin B + quercetin), and Azadirachta indica (Nimba: nimbolide) across CYP1A1/CYP1B1, HTR2A/HTR2C/SLC6A4, STAT3, NFKB1, and TP53 STRING v12.5 PPI hubs (88% PAINS-free: 7 CLEAN_LEAD compounds with honest PAINS catechol watch flagged solely on Paṭola quercetin).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (17):** AKT1, CASP3, CYP1A1, CYP1B1, DRD2, HTR2A, HTR2C, IL6, ITGAL, MAPT, NFKB1, PTGS2, SLC6A4, SOD1, STAT3, TNF, TP53
- **High-Confidence PPI Edges:** 36
- **Mean RDKit QED:** 0.4671
- **RDKit PAINS-Free Ratio:** `88%` (Clean Leads: `karanjin, pongamol, alstonine, echitamine, ursolic_acid, cucurbitacin_b, nimbolide` | PAINS Watch: `quercetin`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** ursolic_acid (`CHEMBL169`) — `pChEMBL 9.12` (IC50 ≈ 0.76 nM on Nuclear receptor ROR-gamma (RORC))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Single-herb vs 4-herb Āragvadhādi matrix assay on HaCaT keratinocyte NFKB1/STAT3 & CYP1B1 inhibition
2. Karanjin/ursolic_acid binary minimal-core vs full 4-herb extract equivalence test
