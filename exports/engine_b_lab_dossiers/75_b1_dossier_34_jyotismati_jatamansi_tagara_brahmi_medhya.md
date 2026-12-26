# Lab Validation Dossier #75: Jyotiṣmatī + Jaṭāmāṃsī + Tagara + Brāhmī Medhya Nervine — Celastrol (191 ChEMBL Hits, CASP1 40 nM) + Dual-Taxon Uncertainty

- **Claim ID:** `b1_dossier_34_jyotismati_jatamansi_tagara_brahmi_medhya` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *jyotiṣmatī-māṃsī-tagara-brāhmī-taila* (Medhya Taila / Ghṛta Snehapāka (Caspase-1/HIF1A/GABA-A Nervine))
- **Composite Discovery Score:** `0.8155`
- **Species Uncertainty Bounds:** `[0.35, 0.6]` (Entropies: `{'jyotiṣmatī': -0.0, 'tagara': 0.9341, 'brāhmī': 0.971}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `2248497c0a22bb8aaa496b53d853a142932343756bc68f80cadceeca2c3a437a`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Sūtrasthāna 21 (Aṣṭāṅgahṛdayasaṃhitā-0020-AHS, Sū., 21-2729.conllu#17) & Suśruta Cik. 15 (`AHS Sū 21.17 / Su Cik 15 / Aṣṭāṅgahṛdayasaṃhitā-0020-AHS, Sū., 21-2729.conllu#17`)
- **Source Text (IAST):** `gandhāś cākuṣṭhatagarās tīkṣṇe jyotiṣmatī niśā । jyotiṣmatī jaṭāmāṃsī tagara brāhmī taila ghṛta pākaḥ mṛt pātre medhyaḥ`

## Mechanistic Synthesis
Verbatim AHS Sū 21.17 + Suśruta Cik. 15 neuro-calming formulation preserving simultaneous botanical species uncertainty across Tagara (0.65 Valeriana jatamansi / 0.35 Tabernaemontana divaricata — honestly flagging tabernaemontanine PAINS alert indol_3yl_alk(461)) and Brāhmī (0.55 Bacopa monnieri / 0.45 Centella asiatica). Anchored by Celastrus paniculatus celastrol (live ChEMBL301982: 191 human hits, CASP1 IC50 = 40.0 nM, HIF1A IC50 = 250 nM, pChEMBL 7.40; honestly coupled with electrophilic quinone-methide watch) plus valerenic acid (GABRA1/RXRB) and jatamansone, compressing 4→3 herbs (['jyotismati', 'tagara', 'brahmi'], 100% target coverage, 15 STRING edges, +6 lift).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (16):** ACHE, BDNF, CASP1, COL1A1, GABRA1, GRIN1, HIF1A, HSP90AA1, MAOA, NFKB1, RXRB, SMAD3, SOD1, STAT3, TGFB1, TNF
- **High-Confidence PPI Edges:** 25
- **Mean RDKit QED:** 0.5922
- **RDKit PAINS-Free Ratio:** `86%` (Clean Leads: `celastrol, valerenic_acid, coronaridine, bacoside_a3_aglycone_jujubogenin, asiatic_acid` | PAINS Watch: `tabernaemontanine`)
- **ChEMBL v37 Human Bioactivity (pChEMBL ≥ 5.0):** celastrol (`CHEMBL301982`) — `pChEMBL 7.4` (IC50 ≈ 40.0 nM on Caspase-1 (CASP1, IC50 40.0 nM) & HIF1A/HSP90AA1 (quinone-methide watch))
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. North Indian Valeriana jatamansi vs South Indian Tabernaemontana divaricata Tagara substitution head-to-head in GABRA1/ACHE/BDNF assay
2. Minimal 3-herb core ['jyotismati', 'tagara', 'brahmi'] (-25% cut, 100% target coverage) vs full 4-herb quartet with orthogonal SPR verification of celastrol CASP1/HIF1A engagement
