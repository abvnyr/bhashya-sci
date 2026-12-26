# Lab Validation Dossier #20: Lavaṅgādi / Jātīphalādi Vaṭī (Lavaṅga + Jātīphala + Karpūra + Elā + Marica) — 100% PAINS-Clean CB2 (150 nM) & TRP Synergy

- **Claim ID:** `b1_dossier_63_lavangadi_jatiphala_karpura_kasa` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *lavaṅgādi-jātīphalādi-vaṭī* (Vaṭī (100% PAINS-Clean Volatile CB2 / TRP-Channel Respiratory & GI Lozenge))
- **Composite Discovery Score:** `0.8915`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'lavaṅga': -0.0, 'jātīphala': -0.0, 'karpūra': -0.0, 'elā': -0.0, 'marica': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `938de2128fe7f026de90ef924964b980da0e0cffc8f4cdaf03808fbd94878bc0`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0101-AHS, Utt., 22-4888.conllu#93) & Bhāvaprakāśa Karpūrādivarga (Lavaṅgādi / Jātīphalādi) (`AHS Utt 22 / BhPr Karpūrādivarga / Aṣṭāṅgahṛdayasaṃhitā-0101-AHS, Utt., 22-4888.conllu#93`)
- **Source Text (IAST):** `jātīpattrikāṃ sajātiphalāṃ sahalavaṅgakaṅkollakām । lavaṅga jātīphala karpūra elā marica vaṭī kāsa śvāsa grahaṇī hara`

## Mechanistic Synthesis
Classical Karpūrādivarga aromatic respiratory/GI lozenge combining Syzygium aromaticum (dietary CB2 agonist β-caryophyllene live ChEMBL445740: CNR2 Ki 150 nM, pChEMBL 6.82 + eugenol), Myristica fragrans (100% PAINS/Brenk-clean macelignan MAPT pChEMBL 6.00 + myristicin), Cinnamomum camphora (100% PAINS/Brenk-clean camphor MAPT pChEMBL 5.40 + borneol on TRPM8/TRPV1/TRPA1), Elā (eucalyptol MAPK1 31.6 nM), and Marica (piperine). Achieves 100% PAINS-clean medchem grade across all compounds while converging on MAPT/MAPK1/TRPM8/TRPV1/CNR2/PTGS2.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (16):** ABCB1, CNR2, CYP3A4, GABRA1, IL6, MAOA, MAPK1, MAPT, NFKB1, PPARG, PTGS2, TNF, TRPA1, TRPM8, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 22
- **Mean RDKit QED:** 0.6386
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `beta_caryophyllene, eugenol, macelignan, myristicin, camphor, borneol, eucalyptol, piperine` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** eucalyptol (`CHEMBL485259`) — `pChEMBL 7.5` (IC50 ≈ 31.6 nM on Mitogen-activated protein kinase 1 (MAPK1 / ERK2, IC50 31.6 nM; Elā 1,8-cineole))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Full 5-spice Lavaṅgādi Vaṭī vs clove-free control isolating β-caryophyllene CNR2 (150 nM) + eugenol TRPV1 contribution
2. Natural Bhīmasenī Karpūra (camphor/borneol) vs camphor-free control on TRPM8/TRPA1 airway-cooling response
