# Lab Validation Dossier #109: Nāgakeśara + Haridrā + Mañjiṣṭhā — 2-Taxon Regional Ambiguity (Mesua/Mammea, H=0.93 bits) & Dual ALOX5/PTGS2 Axis

- **Claim ID:** `b1_dossier_27_nagakesara_haridra_manjistha_rakta` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *nāgakeśara-haridrā-mañjiṣṭhā-kvātha* (Kvātha / Lepa (Taxonomically Stratified Eicosanoid-Inflammatory Triad))
- **Composite Discovery Score:** `0.7460`
- **Species Uncertainty Bounds:** `[0.35, 0.65]` (Entropies: `{'nāgakeśara': 0.9341, 'haridrā': -0.0, 'mañjiṣṭhā': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `af875d4e07bd3421c720f54471911609189e978154a6ff2c2ab73f87ff8f5363`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0116-AHS, Utt., 37-5004.conllu#71) & Bhāvaprakāśa Karpūrādi Varga (`AHS Utt 37.71 / Aṣṭāṅgahṛdayasaṃhitā-0116-AHS, Utt., 37-5004.conllu#71`)
- **Source Text (IAST):** `haridrādvayapattaṅgamañjiṣṭhānatakesaraiḥ । nāgakeśara haridrā mañjiṣṭhā kvāthaḥ mṛt pātre madhu anupānena`

## Mechanistic Synthesis
Preserves the documented Nighaṇṭu regional split of Nāgakeśara (0.65 Mesua ferrea stamens / 0.35 Mammea suriga Maharashtra Surangi buds, H = 0.93 bits) alongside Rogādhikāra-enriched nagakesara → kustha_dermatology (q = 0.039) and top-5 herb pair haridra + manjistha (PMI = 5.14 bits, q = 1.62e-28). Both Nāgakeśara taxa share 4-phenylcoumarin mesuol converging on ALOX5/PTGS2 dual eicosanoid inhibition (STRING edge 0.971) with catechin (ChEMBL CA7 Ki = 447 nM) and Rubia anthraquinones.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (8):** ACHE, ALOX5, MAPK14, NFKB1, PTGS2, SOD1, STAT3, TNF
- **High-Confidence PPI Edges:** 10
- **Mean RDKit QED:** 0.4634
- **RDKit PAINS-Free Ratio:** `50%` (Clean Leads: `mesuol, curcumin, demethoxycurcumin` | PAINS Watch: `catechin, purpurin, alizarin`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** purpurin (`CHEMBL294264`) — `pChEMBL 6.52` (IC50 ≈ 302.0 nM on Acetylcholinesterase (ACHE) & tau aggregation)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Head-to-head Mesua ferrea stamens vs Mammea suriga flower buds LC-MS quantification of mesuol & catechin on ALOX5/PTGS2
2. Minimal 2-herb core ['nagakesara', 'manjistha'] retaining 100% of 11 STRING PPI edges (-33.3% herb cut)
