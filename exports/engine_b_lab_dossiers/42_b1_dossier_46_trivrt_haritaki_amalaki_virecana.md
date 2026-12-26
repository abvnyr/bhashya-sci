# Lab Validation Dossier #42: Trivṛt + Harītakī + Āmalakī + Elā + Śuṇṭhī (Trivṛtādi / Avipattikara GI Core) — 2-Taxon Trivṛt Disambiguation + Eucalyptol (31.6 nM) & Lupeol (100 nM)

- **Claim ID:** `b1_dossier_46_trivrt_haritaki_amalaki_virecana` (`B1` / `MINIMAL_SYNERGY`)
- **Formulation:** *trivṛtādi-sukhavirecana-cūrṇa* (GI Cūrṇa (2-Taxon Trivṛt Motility & Mucosal Protection Architecture))
- **Composite Discovery Score:** `0.7800`
- **Species Uncertainty Bounds:** `[0.35, 0.65]` (Entropies: `{'trivṛt': 0.9341, 'harītakī': -0.0, 'āmalakī': -0.0, 'elā': -0.0, 'śuṇṭhī': -0.0}`)
- **Pūrvapakṣa Verdict:** `SIDDHANTA` | **Provenance Digest:** `61181d08bb6c01240115c757aefbd2e96440ef2c9ce81429607e3684e5039e2d`

## Classical Text & Lineage
- **Edition:** DCS CC-BY-4.0 Suśrutasaṃhitā Sūtrasthāna 44.64 (Suśrutasaṃhitā-0043-Su, Sū., 44-3591.conllu#64) & Carakasaṃhitā Sūtrasthāna 25.40 (Trivṛt Sukhavirecana Agrya) (`Su Sū 44.64 / Ca Sū 25.40 / Suśrutasaṃhitā-0043-Su, Sū., 44-3591.conllu#64`)
- **Source Text (IAST):** `harītakī viḍaṅgāni saindhavaṃ nāgaraṃ trivṛt । trivṛt harītakī āmalakī elā śuṇṭhī cūrṇaṃ sukhavirecanaṃ koṣṭha śodhanaṃ`

## Mechanistic Synthesis
Verbatim Suśruta Sū. 44.64 & Caraka Sū. 25.40 gentle-purgative GI core preserving 2-taxon Trivṛt botanical uncertainty (0.65 Operculina turpethum Aruṇa Trivṛt / 0.35 Marsdenia tenacissima Śyāmā trade taxon) across 119 DCS corpus mentions. Pairs PAINS-clean scopoletin, lupeol (live ChEMBL289191: CES1 IC50 = 100 nM, pChEMBL 7.00), betulin, Elettaria eucalyptol (MAPK1 31.6 nM), and 6-gingerol with Harītakī–Āmalakī tannins (honestly flagging gallic_acid catechol_A(92) PAINS alert so wet labs separate resin-glycoside / terpenoid motility effects from polyphenol assay interference).

## Target, PPI & Medicinal Chemistry Triage
- **Unique Human Targets (12):** ACHE, CES1, IL6, MAPK1, MAPK14, NFKB1, PPARG, PTGS2, SOD1, STAT3, TNF, TRPV1
- **High-Confidence PPI Edges:** 25
- **Mean RDKit QED:** 0.4494
- **RDKit PAINS-Free Ratio:** `62%` (Clean Leads: `scopoletin, betulin, lupeol, eucalyptol, 6-gingerol` | PAINS Watch: `chebulinic_acid_aglycone_gallic, ellagic_acid, gallic_acid`)
- **ChEMBL v35 Human Bioactivity (pChEMBL ≥ 5.0):** ellagic_acid (`CHEMBL6246`) — `pChEMBL 7.85` (Potency ≈ 14.13 nM on DNA repair nuclease/redox regulator APEX1)
- **RDKit Śodhana Chemical Detoxification Verified:** False

## Recommended Wet-Lab Ablation Controls
1. Operculina turpethum root bark vs Marsdenia tenacissima root head-to-head in GI motility & mucosal NFKB1/MAPK1 inflammation assay
2. Cardamom (eucalyptol) + ginger (6-gingerol) antispasmodic adjuvant arm vs Trivṛt-only control
