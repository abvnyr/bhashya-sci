# Lab Validation Dossier #61: Ārogyavardhinī Core Botanicals (Kaṭukī + Nimba + Triphalā + Citraka) — NOX2/CYBB + NFKB1/STAT3 Hepatoprotection

- **Claim ID:** `b1_dossier_10_arogyavardhini_katuki_nimba` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *ārogyavardhinī-kāṣṭhauṣadhi-yoga* (Bhāvanā Vaṭī (Juice-Triturated Botanical Core))
- **Composite Discovery Score:** `0.8012`
- **Species Uncertainty Bounds:** `[1.0, 1.0]` (Entropies: `{'kaṭukī': -0.0, 'nimba': -0.0, 'āmalakī': -0.0, 'harītakī': -0.0, 'bibhītaka': -0.0, 'citraka': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `887806160fc8bdf93af6ed5db4c4b9f6ebf60bc59497063081c3b9093ada20a0`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Rasaratnasamuccaya Ch. 20.87–93 & Bhāvaprakāśa (Bhāvaprakāśa-0003-BhPr, 6, 8-4558.conllu#48) (`RRS 20.87–93 / Bhāvaprakāśa-0003-BhPr, 6, 8-4558.conllu#48`)
- **Source Text (IAST):** `yatpātre na prasarati jale tailabinduḥ pratapte hiṅgurgandhaṃ tyajati ca nijaṃ tiktatāṃ nimbavalkaḥ । kaṭukī nimba svarasa bhāvanā triphalā citraka mardanam khalve`

## Mechanistic Synthesis
Kaṭukī (Picrorhiza kurroa: apocynin NOX2/CYBB inhibitor + picroside I/II) triturated (bhāvanā) in Nimba leaf juice (nimbolide) with Triphalā and Citraka (plumbagin) achieves 32 verified STRING PPI edges; minimal-cocktail optimization proves the 2-herb core ['katuki', 'amalaki'] retains 100% of all 32 PPI edges (+18 cross-herb synergy lift, 66.7% herb reduction).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (10):** AKT1, CASP3, CYBB, IL6, MAPK14, NFKB1, PTGS2, SOD1, STAT3, TNF
- **High-Confidence PPI Edges:** 31
- **Mean RDKit QED:** 0.4024
- **RDKit PAINS-Free Ratio:** `40%` (Clean Leads: `apocynin, nimbolide` | PAINS Watch: `quercetin, gallic_acid, ellagic_acid, chebulinic_acid_aglycone_gallic, ethyl_gallate, plumbagin`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** quercetin (`CHEMBL50`) — `pChEMBL 7.92` (IC50 ≈ 12.02 nM on Aromatase)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Minimal 2-herb core (Picrorhiza kurroa + Phyllanthus emblica) vs 6-herb botanical blend on HepG2 oxidative/NOX2 assay
2. Nimba svarasa bhāvanā vs plain water wet-milling comparing picroside/nimbolide recovery
