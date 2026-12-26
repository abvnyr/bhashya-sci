# Lab Validation Dossier #40: Punarnavādi Maṇḍūra Botanical-Iron Matrix — Multi-Species Uncertainty (Punarnavā + Dāruharidrā) & ABCB1/PRKAA1 Axis

- **Claim ID:** `b1_dossier_11_punarnavadi_mandura` (`B1` / `SAMSKARA_BIOTRANSFORMATION`)
- **Formulation:** *punarnavādi-maṇḍūra* (Maṇḍūra Vaṭī (Iron-Vessel Alkaline Reduction + Takra Anupāna))
- **Composite Discovery Score:** `0.8207`
- **Species Uncertainty Bounds:** `[0.35, 0.65]` (Entropies: `{'punarnavā': 0.9341, 'haridrā': -0.0, 'dāruharidrā': 0.9341, 'pippalī': -0.0, 'śuṇṭhī': -0.0, 'citraka': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `7c8854264512565753c84ef8354fd6e40594e20fa7bca0ab093e3e7864401e59`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Carakasaṃhitā (Carakasaṃhitā-0001-Ca, Sū., 2-3424.conllu#12) & Cikitsāsthāna 16.93–96 (`CS Ci 16.93–96 / Carakasaṃhitā-0001-Ca, Sū., 2-3424.conllu#12`)
- **Source Text (IAST):** `balāṃ śvadaṃṣṭrāṃ bṛhatīmeraṇḍaṃ sapunarnavam । punarnavā haridrā dāruharidrā pippalī śuṇṭhī citraka gomūtra loha pātre pākaḥ takra anupānena`

## Mechanistic Synthesis
Propagates simultaneous Nighaṇṭu botanical distributions for BOTH Punarnavā (0.65 Boerhavia diffusa / 0.35 Trianthema portulacastrum) and Dāruharidrā (0.65 Berberis aristata / 0.35 Coscinium fenestratum) processed in iron vessel with alkaline gomūtra and buttermilk (takra) anupāna, converging on 37 verified STRING PPI edges across ABCB1/PRKAA1/NFKB1/IL6/AKT1.

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (17):** ABCB1, AKT1, CASP3, CYBB, CYP3A4, GSTP1, IL6, LDLR, MAPK14, NFKB1, PRKAA1, PTGS2, SOD1, STAT3, TNF, TRPV1, UGT1A1
- **High-Confidence PPI Edges:** 35
- **Mean RDKit QED:** 0.5868
- **RDKit PAINS-Free Ratio:** `80%` (Clean Leads: `boeravinone_b, eupalitin, curcumin, demethoxycurcumin, berberine, piperine, piperlongumine, 6-gingerol` | PAINS Watch: `quercetin, plumbagin`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** quercetin (`CHEMBL50`) — `pChEMBL 7.92` (IC50 ≈ 12.02 nM on Aromatase)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Boerhavia diffusa (boeravinone B) vs Trianthema portulacastrum (quercetin) parallel extraction arms
2. Minimal 4-herb subset ['punarnava', 'daruharidra', 'pippali', 'citraka'] retaining 94.1% target coverage (+19 PPI edge lift)
