# Lab Validation Dossier #17: Gokṣurādi Guggulu — 7→3 Herb Minimal Compression (57% Cut, +24 PPI Lift) & NR1H4/NR1I2 + NOS3 Synergy

- **Claim ID:** `b1_dossier_20_goksuradi_guggulu` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *gokṣurādi-guggulu* (Guggulu Vaṭī (Gokṣura-Decoction Purified Resin Pill))
- **Composite Discovery Score:** `0.7912`
- **Species Uncertainty Bounds:** `[0.22, 0.78]` (Entropies: `{'gokṣura': -0.0, 'guggulu': 0.7602, 'harītakī': -0.0, 'bibhītaka': -0.0, 'āmalakī': -0.0, 'pippalī': -0.0, 'śuṇṭhī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `e9080292ce1c666a62655250be48db3fb6d5db3203844e0ee05c1595c3546345`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0009-AHS, Sū., 10-1184.conllu#25) & Śārṅgadharasaṃhitā Madhyama 7.84–87 (`ŚdhSaṃh Madhyama 7.84 / Aṣṭāṅgahṛdayasaṃhitā-0009-AHS, Sū., 10-1184.conllu#25`)
- **Source Text (IAST):** `kṣīrekṣugokṣurakṣaudradrākṣādir madhuro gaṇaḥ । gokṣura kvāthe guggulu pākaḥ triphalā trikaṭu cūrṇaṃ loha pātre`

## Mechanistic Synthesis
Combines Gokṣura (Tribulus terrestris diosgenin: NOS3/PPARG/ESR1) with FDR-significant amalaki + goksura (PMI 5.72 bits, q = 1.79e-8), Guggulu (guggulsterone: ChEMBL NR1I2 IC50 = 2.4 nM, pChEMBL 8.62; FXR/NR1H4), and Trikaṭu (piperine CYP3A4/ABCB1), spanning 41 STRING PPI edges; minimal-cocktail ablation compresses 7 → 3 herbs (['goksura', 'guggulu', 'pippali'], -57.1% cut, 89% coverage, +24 synergy lift).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (18):** ABCB1, AKT1, CYP3A4, ESR1, GSTP1, IL6, LDLR, MAPK14, NFKB1, NOS3, NR1H4, PPARG, PTGS2, SOD1, STAT3, TNF, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 42
- **Mean RDKit QED:** 0.4497
- **RDKit PAINS-Free Ratio:** `60%` (Clean Leads: `diosgenin, guggulsterone, beta_sitosterol, piperine, piperlongumine, 6-gingerol` | PAINS Watch: `chebulinic_acid_aglycone_gallic, ellagic_acid, gallic_acid, ethyl_gallate`)
- **ChEMBL v35 Human Bioactivity (pChEMBL ≥ 5.0):** guggulsterone (`CHEMBL410683`) — `pChEMBL 8.62` (IC50 ≈ 2.4 nM on Nuclear receptor NR1I2 (PXR) & Mineralocorticoid receptor)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Minimal 3-herb core ['goksura', 'guggulu', 'pippali'] vs full 7-herb Gokṣurādi Guggulu on NOS3/NR1H4/PPARG panel
2. Gokṣura decoction resin purification vs plain water resin wash quantifying diosgenin-guggulsterone co-dispersion
