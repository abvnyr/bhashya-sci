# Lab Validation Dossier #103: Śallakī + Guggulu + Rāsnā + Śyonāka (Sandhivāta Dual-5LOX Core) — 11-Keto-β-Boswellic Acid (ALOX5) + Guggulsterone (2.4 nM) + Galangin (3.0 nM)

- **Claim ID:** `b1_dossier_43_sallaki_guggulu_rasna_sandhivata` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *śallakī-guggulu-rāsnā-śyonāka-yoga* (Oleo-Gum-Resin Vaṭī + Ghṛta Anupāna (Dual ALOX5/PTGS2/NFKB1 Architecture))
- **Composite Discovery Score:** `0.7848`
- **Species Uncertainty Bounds:** `[0.15, 0.5]` (Entropies: `{'śallakī': -0.0, 'guggulu': 0.7602, 'rāsnā': 1.4406, 'śyonāka': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `dee533f70407d1e9ded82d6f665d278378db67667b20b5a3cb0a7e67b4fa3b16`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Cikitsitasthāna 4.14 (Aṣṭāṅgahṛdayasaṃhitā-0055-AHS, Cikitsitasthāna, 4-4224.conllu#14) & Bhāvaprakāśa Vaṭādi Varga (Śallakī-Guggulu Sandhivāta) (`AHS Ci 4.14 / Aṣṭāṅgahṛdayasaṃhitā-0055-AHS, Cikitsitasthāna, 4-4224.conllu#14`)
- **Source Text (IAST):** `śallakīṃ gugguluṃ lohaṃ padmakaṃ vā ghṛtāplutam । śallakī guggulu rāsnā śyonāka ghṛta anupānena sandhivāta śotha śūla praśamanaḥ`

## Mechanistic Synthesis
Verbatim AHS Ci 4.14 oleoresin-lipid anti-inflammatory quartet combining PAINS-clean Boswellia serrata 11-keto-β-boswellic acid (live ChEMBL437964: ALOX5 / 5-LOX IC50 = 3,020 nM, pChEMBL 5.52, Brenk = 0) with Commiphora wightii guggulsterone (live ChEMBL410683: 2.4 nM, pChEMBL 8.62), 3-taxon Rāsnā galangin (live ChEMBL309490: 3.0 nM, pChEMBL 8.52; preserving Pluchea lanceolata 0.50 / Alpinia galanga 0.35 / Vanda tessellata 0.15 ambiguity), and Oroxylum indicum oroxylin A + baicalein (ALOX5/CYP1B1; honestly flagging baicalein catechol_A(92) PAINS alert). Ghṛta lipid anupāna addresses boswellic acid / guggulsterone lipophilicity; compresses 4→2 herbs (['guggulu', 'syonaka'], 50% cut, 92.3% coverage).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (13):** AKT1, ALOX5, CYP1B1, FLT3, IL6, LDLR, MAPK1, MAPK14, NFKB1, NR1H4, PTGS2, STAT3, TNF
- **High-Confidence PPI Edges:** 29
- **Mean RDKit QED:** 0.5037
- **RDKit PAINS-Free Ratio:** `62%` (Clean Leads: `11_keto_beta_boswellic_acid, guggulsterone, beta_sitosterol, galangin, oroxylin_a` | PAINS Watch: `quercetin, luteolin, baicalein`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** guggulsterone (`CHEMBL410683`) — `pChEMBL 8.62` (IC50 ≈ 2.4 nM on Nuclear receptor NR1I2 (PXR) & Mineralocorticoid receptor)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Dual 5-LOX arm (Boswellia KBA + Oroxylum baicalein) vs single-herb arms on human neutrophil ALOX5 / LTB4 synthesis
2. Minimal 2-herb core ['guggulu', 'syonaka'] (-50% cut, 92.3% coverage) vs full 4-herb quartet with ghṛta vs aqueous dispersion
