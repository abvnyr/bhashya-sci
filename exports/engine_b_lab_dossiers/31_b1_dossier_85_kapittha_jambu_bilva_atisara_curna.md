# Lab Validation Dossier #31: Kapittha–Jambū–Bilva–Yavānī–Dāḍima Atīsāra Cūrṇa — GI Mucosal Astringent & CYP1A1/CSNK2A1 Polyphenol–Coumarin Network (Bergapten 60 nM + Ellagic Acid 20 nM + Betulinic Acid 8 nM)

- **Claim ID:** `b1_dossier_85_kapittha_jambu_bilva_atisara_curna` (`B1` / `SYNERGY_MINIMAL_COCKTAIL`)
- **Formulation:** *kapittha-jambū-bilvādi-cūrṇa* (Cūrṇa (GI Astringent, Antidiarrheal & Glycemic Polyphenol Blend))
- **Composite Discovery Score:** `0.8748`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'kapittha': -0.0, 'jambū': -0.0, 'bilva': -0.0, 'yavānī': -0.0, 'dāḍima': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `e8a845c51f8def0ae0607a74537b011584813baeac2f78b127a8f58842f1f776`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Cikitsā 9 (Aṣṭāṅgahṛdayasaṃhitā-0060-AHS, Cikitsitasthāna, 9-4254.conllu#27) (Kapittha–Jambū–Bilva–Yavānī–Dāḍima Atīsāra & Grahaṇī Astringent Cūrṇa) (`AHS Ci. 9 / Aṣṭāṅgahṛdayasaṃhitā-0060-AHS, Cikitsitasthāna, 9-4254.conllu#27`)
- **Source Text (IAST):** `yāvaśūkaṃ kapitthāmrajambūmadhyaṃ sadīpyakam । tadvad dadhitthabilvāmrajambūmadhyaiḥ prakalpayet atīsāra grahaṇī cūrṇam`

## Mechanistic Synthesis
Aṣṭāṅgahṛdaya Ci. 9 combines Limonia acidissima (Kapittha: 100% PAINS-clean bergapten live ChEMBL CYP1A1 Ki 60.0 nM / pChEMBL 7.22 + marmesin QED 0.780), Syzygium cumini (Jambū: ellagic acid live ChEMBL CSNK2A1 Ki 20.0 nM / 80 hits + PAINS-clean betulinic acid KIF11 8 nM / SLC2A4), Bilva, Yavānī, and Dāḍima, linking CYP1A1–UGT1A1–CSNK2A1–TP53–KIF11–PPARG–SLC2A4 PPI hubs. HONEST SAFETY/MEDCHEM AUDIT: flags both bergapten furanocoumarin phototoxicity/CYP1A1 mechanism-based inhibition and PAINS catechol alerts on ellagic acid / punicalagin polyphenols.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (20):** ACHE, AKT1, CDK1, CHRM1, CSNK2A1, CYP1A1, CYP2A6, CYP3A4, ESR1, IL6, KIF11, NFKB1, PPARG, PTGS2, SLC2A4, STAT3, TNF, TP53, TRPA1, TRPM8
- **High-Confidence PPI Edges:** 48
- **Mean RDKit QED:** 0.5344
- **RDKit PAINS-Free Ratio:** `86%` (Clean Leads: `bergapten, marmesin, betulinic_acid, imperatorin, thymol` | PAINS Watch: `ellagic_acid`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** punicic_acid (`CHEMBL5205249`) — `pChEMBL 8.3` (IC50 ≈ 5.01 nM on Conjugated linolenic acid PPARγ/antiproliferative ligand (Dāḍima Punica granatum))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Kapittha + Jambū + Bilva minimal subset vs full 5-herb powder on intestinal motility & gut barrier integrity
2. CYP1A1/CYP3A4 drug-drug interaction panel quantifying bergapten furanocoumarin exposure
