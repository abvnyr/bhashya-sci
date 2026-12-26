# Lab Validation Dossier #26: Dāḍimāṣṭaka GI Core (Dāḍima + Tvak-Elā + Śuṇṭhī-Pippalī) — Punicic Acid (pChEMBL 8.30) PPARγ + Eucalyptol (31.6 nM MAPK1) Mucosal Synergy

- **Claim ID:** `b1_dossier_55_dadimastaka_gi_mucosal` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *dāḍimāṣṭaka-gi-cūrṇa* (Astringent-Aromatic GI Cūrṇa)
- **Composite Discovery Score:** `0.8677`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'dāḍima': -0.0, 'tvak': -0.0, 'elā': -0.0, 'śuṇṭhī': -0.0, 'pippalī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `e777b811a3f06bc1a75898bc86420c845592497a2a25458feb3605d391ab7b71`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Ci. 6 (Aṣṭāṅgahṛdayasaṃhitā-0057-AHS, Cikitsitasthāna, 6-4232.conllu#9) & Cakradatta Atisāra (Dāḍimāṣṭaka Cūrṇa Core) (`AHS Ci 6 / Cakradatta Atisāra / Aṣṭāṅgahṛdayasaṃhitā-0057-AHS, Cikitsitasthāna, 6-4232.conllu#9`)
- **Source Text (IAST):** `snigdhaṃ ca bhojanaṃ śuṇṭhīdadhidāḍimasādhitam । dāḍima tvak elā śuṇṭhī pippalī cūrṇaṃ grahaṇī atisāra śamanaṃ`

## Mechanistic Synthesis
Unites Punica granatum (Dāḍima: PAINS-clean conjugated linolenic acid punicic acid pChEMBL 8.30 PPARγ agonist + honestly flagged ellagic acid catechol PAINS watch) with Trijātaka aromatics (Tvak cinnamaldehyde/eugenol + Elā eucalyptol MAPK1 IC50 31.6 nM) and Śuṇṭhī–Pippalī (6-gingerol + piperine). Converges on the PPARG–NFKB1–PTGS2–MAPK1–IL6 mucosal inflammatory network while honestly tracking ellagic acid's catechol alert across the remaining clean lead scaffolds.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (14):** ABCB1, CYP3A4, GSTP1, IL6, MAPK1, MAPK14, NFKB1, PPARG, PTGS2, STAT3, TNF, TRPA1, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 30
- **Mean RDKit QED:** 0.4788
- **RDKit PAINS-Free Ratio:** `88%` (Clean Leads: `cinnamaldehyde, eugenol, eucalyptol, 6-gingerol, piperine, piperlongumine` | PAINS Watch: `ellagic_acid`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** punicic_acid (`CHEMBL5205249`) — `pChEMBL 8.3` (IC50 ≈ 5.01 nM on Conjugated linolenic acid PPARγ/antiproliferative ligand (Dāḍima Punica granatum))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Punica granatum punicic acid vs ellagic acid knockout arm separating PPARγ mucosal anti-inflammatory activity from tannin astringency
2. With vs without Elā (eucalyptol) + Pippalī (piperine) arm testing MAPK1 phosphorylation and mucosal bioavailability
