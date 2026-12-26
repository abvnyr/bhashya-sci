# Lab Validation Dossier #101: Niśāmalakī + Dāruharidrā Kvātha — Chemotaxonomic Convergence on Berberine/AMPK (PRKAA1)

- **Claim ID:** `b1_dossier_02_nisamalaki_daruharidra_berberine` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *niśāmalakī-dāruharidrā-kvātha* (Kvātha (Quarter-Reduced Aqueous Decoction))
- **Composite Discovery Score:** `0.7874`
- **Species Uncertainty Bounds:** `[0.35, 0.65]` (Entropies: `{'haridrā': -0.0, 'āmalakī': -0.0, 'dāruharidrā': 0.9341}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `b2ea9cca3ade8ac9ba53e1f1690c86d5e827d110a78c415e5e6491d36481af0a`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā (Aṣṭāṅgahṛdayasaṃhitā-0000-AHS, Sū., 1-276.conllu#26) & Bhāvaprakāśa Nighaṇṭu (`AH Ci 12.5 / Prameha Cikitsā`)
- **Source Text (IAST):** `haridrā āmalakī dāruharidrā kvāthaḥ caturthāvaśeṣaḥ mṛt pātre madhu anupānena`

## Mechanistic Synthesis
Despite regional botanical drift of Dāruharidrā (0.65 Berberis aristata Himalayan vs 0.35 Coscinium fenestratum Kerala), BOTH candidate taxa converge chemically on berberine (PRKAA1/LDLR), synergizing with curcumin and ellagic/gallic acids on NFKB1/PTGS2/STAT3.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (8):** LDLR, MAPK14, NFKB1, PRKAA1, PTGS2, SOD1, STAT3, TNF
- **High-Confidence PPI Edges:** 9
- **Mean RDKit QED:** 0.5284
- **RDKit PAINS-Free Ratio:** `60%` (Clean Leads: `curcumin, demethoxycurcumin, berberine` | PAINS Watch: `gallic_acid, ellagic_acid`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** ellagic_acid (`CHEMBL6246`) — `pChEMBL 7.7` (Ki ≈ 20.0 nM on Casein kinase II subunit alpha (CSNK2A1, Ki 20.0 nM; Jambū / Triphalā dilactone polyphenol; PAINS catechol watch))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Berberis aristata vs Coscinium fenestratum head-to-head LC-MS berberine equivalence assay
2. Quarter-volume thermal reduction (1/4) vs cold maceration (hima) extraction yield comparison
