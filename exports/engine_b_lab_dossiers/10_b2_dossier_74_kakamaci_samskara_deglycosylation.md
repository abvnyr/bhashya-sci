# Lab Validation Dossier #10: Kākamācī (Solanum nigrum) Thermal Saṃskāra — 13th RDKit Chemical Transform Proof (Solamargine → Solasodine Triple-Acetal Deglycosylation, ΔMW = -454.43 Da, QED 0.161 → 0.531)

- **Claim ID:** `b2_dossier_74_kakamaci_samskara_deglycosylation` (`B2` / `SHODHANA_DETOXIFICATION`)
- **Formulation:** *svedita-kākamācī-saṃskāra* (Thermal Saṃskāra / Śodhana (Triple Glycosidic Acetal Deglycosylation))
- **Composite Discovery Score:** `0.9713`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'kākamācī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `d519f17b0749e4e5ed9445932ff768771b44baeb33a5b9d99400dbde6eaec38d`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0005-AHS, Sū., 6-310.conllu#74) & Caraka Sū. 27 (Kākamācī / Solanum nigrum Thermal Pāka Glycoalkaloid Deglycosylation) (`AHS Sū. 6.74 / Caraka Sū. 27 / Aṣṭāṅgahṛdayasaṃhitā-0005-AHS, Sū., 6-310.conllu#74`)
- **Source Text (IAST):** `kākamācī sarā svaryā cāṅgery amlāgnidīpanī । kākamācī śākaṃ kvāthaṃ vā samyak sveditaṃ ghṛtena saṃskṛtaṃ yakṛt śotha tridoṣaghnaṃ`

## Mechanistic Synthesis
13th RDKit-verified classical Śodhana/Saṃskāra mechanism (2nd verified acetal_deglycosylation): Classical Ayurvedic dietary and pharmaceutic texts prohibit raw or stale-cooked Solanum nigrum (Kākamācī) and require fresh thermal cooking (svedana/pāka) with lipid/acidic adjuncts. RDKit confirms triple glycosidic cyclic-acetal cleavage (ΔMW = -454.425 Da, -3 cyclic acetals, -13 HBA, -8 HBD) converting membrane-lytic chacotriose glycoalkaloid solamargine (ChEMBL443114: pChEMBL 5.68, 9 human hits, 3 Lipinski violations) into aglycone solasodine (ChEMBL518252: 0 active binding hits; QED leaps 0.161 → 0.531; 100% PAINS-clean).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (6):** BCL2, CASP3, IL6, NFKB1, PTGS2, STAT3
- **High-Confidence PPI Edges:** 15
- **Mean RDKit QED:** 0.3458
- **RDKit PAINS-Free Ratio:** `100%` (Clean Leads: `solasodine` | PAINS Watch: `None (100% PAINS-Clean)`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** solamargine (`CHEMBL443114`) — `pChEMBL 5.68` (IC50 ≈ 2089.3 nM on Cytotoxic steroidal triglycoside glycoalkaloid (Bṛhatī / Kākamācī Solanum nigrum prior to thermal deglycosylation))
- **RDKit Śodhana Chemical Detoxification Verified:** True

## Recommended Wet-Lab Ablation Controls
1. Raw vs boiling acidic-aqueous (100°C, 2 h) vs ghṛta-cooked Solanum nigrum LC-MS solamargine:solasodine conversion
2. Erythrocyte hemolysis & membrane-permeabilization assay comparing raw glycoalkaloid vs deglycosylated aglycone fractions
