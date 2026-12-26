# Lab Validation Dossier #107: Bhūmyāmalakī–Kaṭukī–Guḍūcī–Āmalakī Kāmalā Kvātha — Propagating 2-Taxon Phyllanthus Uncertainty (H = 0.934 bits: Phyllanthin + Hypophyllanthin + Corilagin RAD52 6.30 + Apocynin/Picroside)

- **Claim ID:** `b1_dossier_101_bhumyamalaki_katuki_kamala_kvatha` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *bhūmyāmalakī-kaṭukī-guḍūcī-kāmalā-kvātha* (Hepatoprotective Kvātha (2-Taxon Phyllanthus Lignan + Iridoid Decoction))
- **Composite Discovery Score:** `0.7711`
- **Species Uncertainty Bounds:** `[0.35, 0.65]` (Entropies: `{'bhūmyāmalakī': 0.9341, 'kaṭukī': -0.0, 'guḍūcī': -0.0, 'āmalakī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `d67ccc521e88cd81047ea882b3b7947c199110273e274a7c406bc081794da462`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Ci. 4.53 (Aṣṭāṅgahṛdayasaṃhitā-0055-AHS, Cikitsitasthāna, 4-4224.conllu#53) & Ci. 16 Kāmalā (Bhūmyāmalakī / Phyllanthus amarus–urinaria Complex + Kaṭukī + Guḍūcī Hepatoprotective Hub) (`AHS Ci. 4.53 / Ci. 16 / Caraka Sū. 4.37 / Aṣṭāṅgahṛdayasaṃhitā-0055-AHS, Cikitsitasthāna, 4-4224.conllu#53`)
- **Source Text (IAST):** `paṭudvayaṃ tāmalakī jīvantī bilvapeśikā । bhūmyāmalakī tāmalakī kaṭukī guḍūcī āmalakī kāmalā yakṛt kvātha`

## Mechanistic Synthesis
Propagates regional Nighaṇṭu botanical uncertainty for Bhūmyāmalakī/Tāmalakī (0.65 Phyllanthus amarus / 0.35 Phyllanthus urinaria, H = 0.934 bits): BOTH taxa converge on antiviral/antifibrotic ellagitannin corilagin (live ChEMBL449392: RAD52 pChEMBL 6.30) while P. amarus supplies 100% PAINS-clean diarylbutane lignans phyllanthin & hypophyllanthin (QED 0.633), synergizing with Kaṭukī (apocynin, picroside I/II), Guḍūcī (berberine, tinosporaside), and Āmalakī on hepatic NFKB1/RELA/STAT3/TGFB1/HMOX1/CYP3A4 hubs (honest PAINS disclosure for ellagitannin/gallate polyphenols corilagin, ellagic acid, gallic acid).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (21):** ABCG2, ACHE, AKT1, CASP3, CYBB, CYP3A4, HMOX1, IL6, MAPK14, MMP9, NFKB1, PRKAA1, PTGS2, RAD52, RELA, SOD1, STAT3, TDP1, TGFB1, TNF, UGT1A1
- **High-Confidence PPI Edges:** 70
- **Mean RDKit QED:** 0.3468
- **RDKit PAINS-Free Ratio:** `73%` (Clean Leads: `hypophyllanthin, kaempferol, apocynin, berberine, magnoflorine` | PAINS Watch: `corilagin, ellagic_acid, gallic_acid`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** ellagic_acid (`CHEMBL6246`) — `pChEMBL 7.7` (Ki ≈ 20.0 nM on Casein kinase II subunit alpha (CSNK2A1, Ki 20.0 nM; Jambū / Triphalā dilactone polyphenol; PAINS catechol watch))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Phyllanthus amarus (phyllanthin-rich) vs Phyllanthus urinaria (corilagin/ellagic-rich) head-to-head HepG2/HBV replicon assay
2. Lignan-only (phyllanthin + hypophyllanthin + apocynin) PAINS-free sub-fraction vs full tannin-containing decoction
