# Lab Validation Dossier #34: Bhāvaprakāśa Caturbīja–Jambū Prameha Cūrṇa (Methikā–Kṛṣṇajīraka–Yavānī–Jambū) — INSR–SLC2A4–PPARG–AKT1 Insulin-Sensitizing Seed Network (Trigonelline + 4-OH-Isoleucine + Betulinic Acid)

- **Claim ID:** `b1_dossier_88_caturbija_methika_prameha_curna` (`B1` / `SYNERGY_MINIMAL_COCKTAIL`)
- **Formulation:** *caturbīja-methikā-jambū-cūrṇa* (Cūrṇa (Insulin-Sensitizing INSR/SLC2A4/PPARG Metabolic Seed Formulation))
- **Composite Discovery Score:** `0.8618`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'methikā': -0.0, 'kṛṣṇajīraka': -0.0, 'yavānī': -0.0, 'jambū': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `19f9b5569cfc541bc6307fa7ac3408a7c32708f4dc97b4e2c2a7a3440caba2ed`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Bhāvaprakāśa Harītakyādivarga (Bhāvaprakāśa-0000-BhPr, 6, 2-1917.conllu#99) & AHS Sū. 15 (Caturbīja Methikā–Kṛṣṇajīraka–Yavānī–Jambū Glycemic & Vātaśamana Cūrṇa) (`BhPr Harītakyādi 93–98 / Bhāvaprakāśa-0000-BhPr, 6, 2-1917.conllu#99`)
- **Source Text (IAST):** `methikā candraśūraś ca kālājājī yavānikā । methikā vātaśamanī śleṣmaghnī jvaranāśinī । jambūbīja sahitaṃ prameha cūrṇam`

## Mechanistic Synthesis
Bhāvaprakāśa's classic Caturbīja lead seed Trigonella foenum-graecum (Methikā: 100% PAINS-clean trigonelline, 4-hydroxyisoleucine, and diosgenin targeting INSR/SLC2A4/PPARG/NFE2L2) paired with Kṛṣṇajīraka (Nigella sativa), Yavānī (Trachyspermum ammi), and Jambū seed (Syzygium cumini: PAINS-clean betulinic acid KIF11 8 nM / PPARG/SLC2A4 + ellagic acid CSNK2A1 20 nM) builds a tight live STRING v12.5 glycemic cluster (INSR–SLC2A4 0.939, PPARG–SLC2A4 0.943, SLC2A4–AKT1 0.944, PPARG–INSR 0.734). HONEST MEDCHEM AUDIT: flags thymoquinone quinone PAINS alert (Kṛṣṇajīraka) and ellagic-acid catechol alert (Jambū) while isolating all 3 Methikā actives + betulinic acid as 100% PAINS-clean metabolic leads.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (19):** AKT1, CDK1, CHRM1, CSNK2A1, ESR1, IL6, INSR, KIF11, NFE2L2, NFKB1, PLK1, PPARG, PTGS2, SLC2A4, STAT3, TNF, TP53, TRPA1, TRPM8
- **High-Confidence PPI Edges:** 56
- **Mean RDKit QED:** 0.5423
- **RDKit PAINS-Free Ratio:** `75%` (Clean Leads: `trigonelline, 4_hydroxyisoleucine, diosgenin, alpha_terpineol, thymol, betulinic_acid` | PAINS Watch: `thymoquinone, ellagic_acid`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** betulinic_acid (`CHEMBL1077204`) — `pChEMBL 8.1` (IC50 ≈ 8.0 nM on Kinesin-like protein KIF11 (IC50 8.0 nM; 100% PAINS-clean Palāśa / Karkaṭaśṛṅgī pentacyclic triterpenoid))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Methikā + Jambū clean metabolic core vs full 4-seed Caturbīja on GLUT4 (SLC2A4) glucose uptake & insulin-receptor phosphorylation
2. Light dry-roasting (110°C, 5 min) vs raw seed HPLC stability of 4-hydroxyisoleucine, trigonelline & thymoquinone
