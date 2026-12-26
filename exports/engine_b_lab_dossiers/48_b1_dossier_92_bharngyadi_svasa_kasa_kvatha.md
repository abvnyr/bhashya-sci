# Lab Validation Dossier #48: Bhārṅgyādi Śvāsa–Kāsa Kvātha (Bhāraṅgī + Puṣkaramūla + Śuṇṭhī + Pippalī) — Hispidulin (FLT3/PIM1)–Alantolactone–Piperine Airway Polypharmacology

- **Claim ID:** `b1_dossier_92_bharngyadi_svasa_kasa_kvatha` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *bhārṅgyādi-śvāsa-kāsa-kvātha* (Kvātha (Respiratory Bronchodilator Decoction))
- **Composite Discovery Score:** `0.8453`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'bhārgī': -0.0, 'puṣkaramūla': -0.0, 'śuṇṭhī': -0.0, 'pippalī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `8d2819e473366342994054c6bd46fd488a2cd0b8f4ee496a596f23c08cdf75ba`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Ci. 1 & Ci. 4 (Aṣṭāṅgahṛdayasaṃhitā-0052-AHS, Cikitsitasthāna, 1-4195.conllu#62) (Bhārṅgyādi Śvāsa–Kāsa Bronchodilator Kvātha) (`AHS Ci. 1.62 / Ci. 4 / Aṣṭāṅgahṛdayasaṃhitā-0052-AHS, Cikitsitasthāna, 1-4195.conllu#62`)
- **Source Text (IAST):** `sakaṭphalavacābhārgīdevāhvaṃ madhuhiṅgumat । bhāraṅgī puṣkaramūla śuṇṭhī pippalī kvāthaḥ śvāsakāsaharaḥ`

## Mechanistic Synthesis
Classical Bhārṅgyādi respiratory decoction pairing Clerodendrum serratum (Bhāraṅgī: 100% PAINS-clean QED 0.672 methoxyflavone hispidulin, live ChEMBL293776 17 human hits, FLT3 IC50 229 nM / pChEMBL 6.64; plus scutellarein CYP1B1 pChEMBL 6.66 carrying an honest PAINS catechol watch) with Puṣkaramūla (Inula racemosa alantolactone/isoalantolactone), Śuṇṭhī, and Pippalī (CYP3A4/UGT1A1 bioenhancer) converging on FLT3/PIM1/EGFR/NFKB1/PTGS2/STAT3 airway inflammation nodes.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (17):** ABCB1, CASP1, CYP1B1, CYP3A4, EGFR, FLT3, GSTP1, MAPK14, NFKB1, NLRP3, PIM1, PTGS2, RELA, STAT3, TNF, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 33
- **Mean RDKit QED:** 0.5323
- **RDKit PAINS-Free Ratio:** `86%` (Clean Leads: `hispidulin, isoalantolactone, alantolactone, 6-gingerol, piperine, piperlongumine` | PAINS Watch: `scutellarein`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** scutellarein (`CHEMBL55415`) — `pChEMBL 6.66` (Ki ≈ 218.8 nM on Cytochrome P450 1B1 (CYP1B1, Ki 218.8 nM; Bhārṅgī Clerodendrum serratum trihydroxyflavone; PAINS catechol watch))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Hispidulin vs scutellarein vs piperine factorial bronchial-smooth-muscle relaxation & IL6/NFKB1 assay
2. Glutathione adduct counter-screen separating reversible hispidulin FLT3/PIM1 modulation from lactone thiol reactivity
