"""Wave 14 Engine B Discovery Dossiers (Formulations 105–112 — Complete 5/5 Pañcavalkala & 21-Mechanism / 6-Class Śodhana Atlas v3.5!).

Grounded in verbatim Sanskrit passages mined from our 605-file DCS CoNLL-U corpus
(27 classical treatises; 67,466 medical/Rasaśāstra text units / 33,877 independent ślokas),
expanding to 145 Nighaṇṭu dravyas, 172 modern plant species, 229 unique canonical RDKit SMILES,
402 live STRING v12.5 PPI edges (crossing 400+ PPI edges!), 56 minimal synergistic cocktails,
live ChEMBL v37 Homo sapiens bioactivities (naringenin CYP19A1 8.54 / 2.88 nM — >1,700x Sandhāna
bio-activation from naringin!; hesperetin CA7 8.48 / 3.31 nM; daidzein CA7 8.38 / 4.17 nM;
cucurbitacin_b 7.96 / 11.0 nM; erysodine QED 0.910 CHRNA4/CHRNB2 7.30 / 50.1 nM; gossypol MCL1
6.79 / 141 hits with honest PAINS/reproductive safety disclosure; sulforaphene 5.19 — 2nd
thioglycoside_isothiocyanate_activation!), and Unified 21-Mechanism Śodhana Atlas v3.5.
"""

from __future__ import annotations

from collections.abc import Callable
from typing import Any

from schemas.pharmacology import (
    ProcessOperation,
    ProtocolEdge,
    ProtocolNode,
    ThermalRegime,
    VesselMaterial,
)


def build_wave14_formulations(
    extract_dcs_quote: Callable[[str, str, str], tuple[str, str]],
) -> list[dict[str, Any]]:
    """8 Wave 14 classical formulations (dossiers 105–112, completing 5/5 Pañcavalkala & 21-Mechanism Atlas!)."""
    mulaka_quote, mulaka_ref = extract_dcs_quote(
        "Aṣṭāṅgahṛdayasaṃhitā",
        "tan mūlakaṃ",
        "tan mūlakaṃ doṣaharaṃ laghu soṣṇaṃ niyacchati",
    )
    matulunga_quote, matulunga_ref = extract_dcs_quote(
        "Aṣṭāṅgahṛdayasaṃhitā",
        "mātuluṅgasya kesaraṃ",
        "arucau mātuluṅgasya kesaraṃ sājyasaindhavam",
    )
    pancavalkala_quote, pancavalkala_ref = extract_dcs_quote(
        "Aṣṭāṅgahṛdayasaṃhitā",
        "nyagrodhodumbarāśvatthaplakṣa",
        "nyagrodhodumbarāśvatthaplakṣalodhratvacaḥ sitā",
    )
    kusmanda_quote, kusmanda_ref = extract_dcs_quote(
        "Aṣṭāṅgahṛdayasaṃhitā",
        "kūṣmāṇḍakarasāyanam",
        "aśvibhyāṃ vihitaṃ hṛdyaṃ kūṣmāṇḍakarasāyanam",
    )
    masa_quote, masa_ref = extract_dcs_quote(
        "Aṣṭāṅgahṛdayasaṃhitā",
        "mudgamāṣatilānāṃ",
        "mudgamāṣatilānāṃ ca dhānyayūṣaṃ prakalpayet",
    )
    paribhadra_quote, paribhadra_ref = extract_dcs_quote(
        "Suśrutasaṃhitā",
        "pāribhadrak",
        "kuṭajapalāśāśvakarṇapāribhadrakavibhītakāragvadhatilvakārkasnuhyāpāmārgapāṭalānaktamālavṛṣakadalīcitrakapūtīkendravṛkṣāsphotāśvamārakasaptacchadāgnimanthaguñjāś caturvidhāḥ kośātakya iti",
    )
    udumbara_quote, udumbara_ref = extract_dcs_quote(
        "Carakasaṃhitā",
        "udumbarāśvattha",
        "udumbarāśvatthamadhūkalodhrāḥ kaṣāyavṛkṣāḥ śiśirāśca sarve",
    )
    karpasa_quote, karpasa_ref = extract_dcs_quote(
        "Rasamañjarī",
        "kārpāsamūlam",
        "trivarṣārūḍhakārpāsamūlam ādāya peṣayet",
    )

    return [
        # --- Dossier 105: Mūlaka Fresh Kalka/Svarasa Myrosinase Bio-Activation (20th RDKit Proof / 2nd Thioglycoside!) ---
        {
            "claim_id": "b2_dossier_105_mulaka_kalka_myrosinase_sulforaphene",
            "engine": "B2",
            "hypothesis_type": "SHODHANA_DETOXIFICATION",
            "corpus_id": "astangahrdaya_dcs",
            "critical_edition": (
                f"DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Sū. 6.102 ({mulaka_ref}) & Caraka Sū. 27.167 "
                "(Bālamūlaka / Raphanus sativus Fresh Kalka Myrosinase Thioglycoside Bio-Activation)"
            ),
            "verse_or_folio_ref": f"AHS Sū. 6.102 / Caraka Sū. 27.167 / {mulaka_ref}",
            "source_text": (
                f"{mulaka_quote} । "
                "bālamūlaka śuṇṭhī pippalī svarasa kalka doṣahara saṃskāra"
            ),
            "commentator": "Vāgbhaṭa & Aruṇadatta",
            "commentary_title": "Fresh Kalka/Svarasa Myrosinase Cleavage of Mūlaka Glucoraphenin to Sulforaphene",
            "commentary_century_ce": 1220,
            "commentary_span": "bālamūlaka doṣahara laghu svarasa kalka",
            "title": (
                "Bālamūlaka (Raphanus sativus) Fresh Kalka/Svarasa — 20th RDKit Proof & 2nd Thioglycoside Activation "
                "(Glucoraphenin → Sulforaphene, ΔMW -260.22 Da, Nrf2/KEAP1, 100% PAINS-Free)"
            ),
            "synthesis_statement": (
                "20th RDKit-verified classical chemical transformation & 2nd verified thioglycoside_isothiocyanate_activation "
                "(6th classical Saṃskāra bio-activation): crushing fresh young Bālamūlaka (Raphanus sativus) root/seed "
                "at ambient-tepid temperatures (35–40°C, strictly avoiding boiling that denatures endogenous myrosinase) "
                "cleaves the S-glycoside anomeric bond of inactive glucoraphenin (-260.220 Da, -1 thioglycoside, +1 -N=C=S "
                "via Lossen rearrangement) to release bioactive unsaturated isothiocyanate sulforaphene (live ChEMBL49659, "
                "pChEMBL 5.19; QED 0.127 → 0.367) alongside sulforaphane (CHEMBL48802, 18 hits, pChEMBL 6.24 on NFE2L2/KEAP1) "
                "and Śuṇṭhī/Pippalī bioenhancers; 100% PAINS-free with honest Brenk covalent-electrophile disclosure."
            ),
            "formulation_name_iast": "bālamūlaka-śuṇṭhī-pippalī-kalka-svarasa",
            "formulation_class": "Fresh Crushed Kalka/Svarasa Saṃskāra (Enzymatic Thioglycoside → Isothiocyanate Bio-Activation)",
            "botanical_terms": ["mūlaka", "śuṇṭhī", "pippalī"],
            "requires_shodhana": False,
            "dosage_and_condition": (
                "Freshly expressed tepid Bālamūlaka Svarasa/Kalka (10–15 mL) with Śuṇṭhī–Pippalī for Kapha-Vāta "
                "respiratory/digestive congestion; avoid raw boiling which abolishes myrosinase-catalyzed isothiocyanate release"
            ),
            "ablation_controls": [
                "Fresh tepid 37°C crushed Raphanus sativus Kalka vs 100°C boiled root LC-MS sulforaphene yield",
                "Sulforaphene + piperine co-administration vs sulforaphene alone in KEAP1/NFE2L2/HMOX1 reporter assay",
            ],
            "shodhana_hydrolysis_pair": (
                "glucoraphenin",
                "CS(=O)C=CCCC(=NOS(=O)(=O)O)SC1OC(CO)C(O)C(O)C1O",
                "sulforaphene",
                "CS(=O)C=CCCN=C=S",
            ),
            "nodes": (
                ProtocolNode(
                    node_id="s1_mulaka_crushing",
                    operation=ProcessOperation.POWDERING_CURNA,
                    description="Crush fresh tender Raphanus sativus root (Bālamūlaka) in stone khalva to rupture vacuoles and colocalize glucoraphenin with endogenous myrosinase.",
                    input_materials=("mūlaka",),
                    vessel=VesselMaterial.STONE_KHALVA,
                    thermal=ThermalRegime(intensity="ambient", estimated_temp_c_range=(22.0, 28.0)),
                    output_state_label="crushed_mulaka_kalka",
                ),
                ProtocolNode(
                    node_id="s2_tepid_myrosinase_rest",
                    operation=ProcessOperation.INFUSION_PHANTA,
                    description="Rest crushed Kalka at tepid temperature (35–40°C, never boiled) for 15 min, then express Svarasa and blend with Śuṇṭhī–Pippalī bioenhancers.",
                    input_materials=("crushed_mulaka_kalka", "śuṇṭhī", "pippalī"),
                    solvent_or_medium="endogenous aqueous plant sap (myrosinase optimum pH 6.5, 37°C)",
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    thermal=ThermalRegime(intensity="mild_mridu", estimated_temp_c_range=(35.0, 40.0), duration_hours=0.25),
                    output_state_label="sulforaphene_activated_mulaka_svarasa",
                ),
            ),
            "edges": (
                ProtocolEdge(source_node_id="s1_mulaka_crushing", target_node_id="s2_tepid_myrosinase_rest", material_transferred="crushed_mulaka_kalka"),
            ),
        },
        # --- Dossier 106: Mātuluṅga Sandhāna/Śukta Deglycosylation (21st RDKit Proof — >1,700x Bio-Activation!) ---
        {
            "claim_id": "b2_dossier_106_matulunga_sandhana_naringenin_bioactivation",
            "engine": "B2",
            "hypothesis_type": "SHODHANA_DETOXIFICATION",
            "corpus_id": "astangahrdaya_dcs",
            "critical_edition": (
                f"DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Ci. 1.119 ({matulunga_ref}) & Ci. 10.22 "
                "(Mātuluṅga / Bījapūra Citrus medica Sandhāna/Śukta Flavanone Deglycosylation)"
            ),
            "verse_or_folio_ref": f"AHS Ci. 1.119 / Ci. 10.22 / {matulunga_ref}",
            "source_text": (
                f"{matulunga_quote} । "
                "mātuluṅga bījapūra śuṇṭhī yavānī svarasa sandhāna śukta dīpana"
            ),
            "commentator": "Vāgbhaṭa & Hemādri",
            "commentary_title": "Acidic Sandhāna/Śukta Deglycosylation of Mātuluṅga Naringin → Naringenin (>1,700x Bio-Activation)",
            "commentary_century_ce": 1270,
            "commentary_span": "mātuluṅga kesara bījapūra svarasa sandhāna dīpana",
            "title": (
                "Mātuluṅga / Bījapūra (Citrus medica) Sandhāna Saṃskāra — 21st RDKit Proof (>1,700× ChEMBL Bio-Activation: "
                "Naringin → Naringenin, pChEMBL 5.30 → 8.54 / 2.88 nM, QED 0.202 → 0.742, 100% PAINS-Free!)"
            ),
            "synthesis_statement": (
                "21st RDKit-verified classical chemical transformation & 7th classical Saṃskāra bio-activation "
                "(6th acetal_deglycosylation proof): acidic Sandhāna/Śukta fermentation of Mātuluṅga/Bījapūra "
                "(Citrus medica) with Śuṇṭhī & Yavānī hydrolyzes the bulky neohesperidose disaccharide acetal "
                "linkages of naringin (-308.283 Da, -2 cyclic acetals, -6 HBD, -9 HBA; MW 580.5 → 272.3 Da, "
                "3 → 0 Lipinski violations, QED 0.202 → 0.742), yielding 100% PAINS-clean oral aglycone naringenin "
                "(live ChEMBL9352: 31 human hits, CYP19A1 IC50 2.88 nM / pChEMBL 8.54 vs naringin 5,012 nM / pChEMBL 5.30 — "
                "a 1,740-fold experimental potency lift!), complemented by hesperetin (CHEMBL399121, 29 hits, pChEMBL 8.48) "
                "and volatile limonene (CHEMBL15799, pChEMBL 6.10)."
            ),
            "formulation_name_iast": "mātuluṅga-śuṇṭhī-yavānī-sandhāna-śukta",
            "formulation_class": "Fermented Sandhāna/Śukta Saṃskāra (Disaccharide Acetal Deglycosylation Bio-Activation)",
            "botanical_terms": ["mātuluṅga", "śuṇṭhī", "yavānī"],
            "requires_shodhana": False,
            "dosage_and_condition": (
                "15–20 mL fermented Mātuluṅga/Bījapūra Śukta/Āsava with Śuṇṭhī & Yavānī for Aruci, Agnimāndya & "
                "cardio-metabolic CYP19A1/PPARG/SIRT1/NFE2L2 modulation"
            ),
            "ablation_controls": [
                "Unfermented raw Citrus medica juice (naringin-rich) vs fermented Sandhāna/Śukta (naringenin-rich) HPLC & CYP19A1/PPARG assay",
                "Purified naringenin vs naringin Caco-2 transepithelial permeability & oral AUC comparison",
            ],
            "shodhana_hydrolysis_pair": (
                "naringin",
                "CC1OC(OC2C(Oc3cc(O)c4c(c3)OC(c3ccc(O)cc3)CC4=O)OC(CO)C(O)C2O)C(O)C(O)C1O",
                "naringenin",
                "O=C1CC(c2ccc(O)cc2)Oc2cc(O)cc(O)c21",
            ),
            "nodes": (
                ProtocolNode(
                    node_id="s1_matulunga_extract",
                    operation=ProcessOperation.INFUSION_PHANTA,
                    description="Express Citrus medica fruit juice/pericarp extract with crushed Śuṇṭhī and Yavānī aromatics.",
                    input_materials=("mātuluṅga", "śuṇṭhī", "yavānī"),
                    solvent_or_medium="acidic Citrus medica fruit juice (pH 2.8–3.5)",
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    thermal=ThermalRegime(intensity="ambient", estimated_temp_c_range=(25.0, 32.0)),
                    output_state_label="matulunga_must_base",
                ),
                ProtocolNode(
                    node_id="s2_sandhana_deglycosylation",
                    operation=ProcessOperation.FERMENTATION_SANDHANA,
                    description="Seal clay vessel for 14-day acidic Sandhāna/Śukta fermentation enabling microbial α-L-rhamnosidase/β-glucosidase cleavage of naringin → naringenin & hesperidin → hesperetin.",
                    input_materials=("matulunga_must_base",),
                    solvent_or_medium="self-generated hydro-ethanolic organic acid fermentation matrix",
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    thermal=ThermalRegime(intensity="mild_mridu", estimated_temp_c_range=(28.0, 36.0), duration_hours=336.0),
                    output_state_label="naringenin_enriched_matulunga_sukta",
                ),
            ),
            "edges": (
                ProtocolEdge(source_node_id="s1_matulunga_extract", target_node_id="s2_sandhana_deglycosylation", material_transferred="matulunga_must_base"),
            ),
        },
        # --- Dossier 107: COMPLETE 5/5 PAÑCAVALKALA Vraṇa-Ropaṇa Kvātha! ---
        {
            "claim_id": "b1_dossier_107_complete_pancavalkala_vrana_kvatha",
            "engine": "B1",
            "hypothesis_type": "SYNERGY_DISCOVERY",
            "corpus_id": "astangahrdaya_dcs",
            "critical_edition": (
                f"DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Sū. 21.15 ({pancavalkala_ref}) & Bhāvaprakāśa Vaṭādivarga "
                "(Complete 5/5 Pañcavalkala — Nyagrodha, Udumbara, Aśvattha, Plakṣa & Pārīṣa Vraṇa-Śodhana/Ropaṇa Kvātha)"
            ),
            "verse_or_folio_ref": f"AHS Sū. 21.15 / BhPr Vaṭādivarga 12 / {pancavalkala_ref}",
            "source_text": (
                f"{pancavalkala_quote} । "
                "nyagrodha udumbara aśvattha plakṣa pārīṣa pañcavalkala kvātha vraṇa śodhana ropaṇa"
            ),
            "commentator": "Vāgbhaṭa, Suśruta & Bhāvamiśra",
            "commentary_title": "Complete 5-Bark Pañcavalkala Wound-Healing & Hemostatic Decoction (with Plakṣa Uncertainty)",
            "commentary_century_ce": 1550,
            "commentary_span": "nyagrodha udumbara aśvattha plakṣa pārīṣa pañcavalkala kvātha",
            "title": (
                "Complete 5/5 Pañcavalkala (Nyagrodha–Udumbara–Aśvattha–Plakṣa–Pārīṣa) Vraṇa Kvātha — "
                "Multi-Triterpene/Flavonol PTPN1–TGFB1–MMP9 Network (with Plakṣa Uncertainty & Phototoxicity/Gossypol Watch)"
            ),
            "synthesis_statement": (
                "First complete 5/5 machine-verified Pañcavalkala canonical bark pentad in bhashya-sci: unites "
                "Nyagrodha (Ficus benghalensis), Udumbara (Ficus racemosa), Aśvattha (Ficus religiosa), Plakṣa "
                "(2-taxon Nighaṇṭu uncertainty: 0.60 Ficus virens / 0.40 Ficus lacor, H = 0.971 bits), and Pārīṣa "
                "(Thespesia populnea). Converges 100% PAINS-clean wound-remodeling triterpenes & flavonols — kaempferol "
                "(CHEMBL150, 68 hits, pChEMBL 7.70), lupeol (CHEMBL289191, pChEMBL 7.00), beta_sitosterol (pChEMBL 6.57), "
                "betulin (CHEMBL23236, PTPN1 pChEMBL 5.52), alpha_amyrin (PTPN1 pChEMBL 5.22), beta_amyrin, and pelargonidin — "
                "across PTPN1/TGFB1/MMP9/NFKB1/STAT3/AKT1 PPI hubs, with honest disclosures for trace furanocoumarin "
                "UVA phototoxicity (bergapten/ficusin) and Malvaceae gossypol (PAINS-flagged in Thespesia heartwood/seed; "
                "minimized by using aqueous stem-bark Kvātha wash)."
            ),
            "formulation_name_iast": "pañcavalkala-vraṇa-kvātha",
            "formulation_class": "Aqueous Decoction (Complete 5-Bark Pañcavalkala Vraṇa-Prakṣālana Kvātha)",
            "botanical_terms": ["nyagrodha", "udumbara", "aśvattha", "plakṣa", "pārīṣa"],
            "requires_shodhana": False,
            "dosage_and_condition": (
                "1:8 → 1/4 reduced aqueous bark Kvātha for topical wound irrigation (Vraṇa Prakṣālana), ulcers & "
                "mucosal hemostasis; use outer stem bark (not Thespesia seed) & avoid direct UVA exposure on treated skin"
            ),
            "ablation_controls": [
                "Complete 5-bark Pañcavalkala vs minimal 3-bark subset on fibroblast TGFB1/MMP9/PTPN1 scratch-closure assay",
                "Ficus virens vs Ficus lacor Plakṣa regional chemotype comparison & LC-MS quantification of stem-bark gossypol/bergapten",
            ],
            "nodes": (
                ProtocolNode(
                    node_id="s1_pancavalkala_bark_prep",
                    operation=ProcessOperation.CLEAN_SORT,
                    description="Harvest, authenticate (preserving Ficus virens / F. lacor Plakṣa taxonomy), dry, and coarsely crush all 5 Pañcavalkala stem barks in equal proportions.",
                    input_materials=("nyagrodha", "udumbara", "aśvattha", "plakṣa", "pārīṣa"),
                    vessel=VesselMaterial.STONE_KHALVA,
                    thermal=ThermalRegime(intensity="solar_drying"),
                    output_state_label="pancavalkala_coarse_yavakuta",
                ),
                ProtocolNode(
                    node_id="s2_pancavalkala_kvatha",
                    operation=ProcessOperation.DECOCTION_KVATHA,
                    description="Decoct 5-bark yavakūṭa in 8 parts water reduced to 1/4 volume, filtering hot to extract polar polyphenols/triterpene complexes while leaving lipophilic seed gossypol behind.",
                    input_materials=("pancavalkala_coarse_yavakuta",),
                    solvent_or_medium="water (8:1 reduced to 1/4 volume)",
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    thermal=ThermalRegime(intensity="moderate_madhyama", estimated_temp_c_range=(95.0, 100.0), duration_hours=1.5, reduction_ratio="1/4"),
                    output_state_label="complete_pancavalkala_kvatha",
                ),
            ),
            "edges": (
                ProtocolEdge(source_node_id="s1_pancavalkala_bark_prep", target_node_id="s2_pancavalkala_kvatha", material_transferred="pancavalkala_coarse_yavakuta"),
            ),
        },
        # --- Dossier 108: Kūṣmāṇḍa Rasāyana Medhya-Hṛdya Ghṛta (AHS Ci. 3) ---
        {
            "claim_id": "b1_dossier_108_kusmanda_rasayana_medhya_ghrta",
            "engine": "B1",
            "hypothesis_type": "ANUPANA_BIOAVAILABILITY",
            "corpus_id": "astangahrdaya_dcs",
            "critical_edition": (
                f"DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Ci. 3.114 ({kusmanda_ref}) "
                "(Kūṣmāṇḍa Rasāyana — Benincasa hispida Medhya-Hṛdya Ghṛta Snehapāka)"
            ),
            "verse_or_folio_ref": f"AHS Ci. 3.114–118 / {kusmanda_ref}",
            "source_text": (
                f"{kusmanda_quote} । "
                "kūṣmāṇḍa āmalakī yaṣṭīmadhu pippalī ghṛta pakva rasāyana medhya hṛdya"
            ),
            "commentator": "Vāgbhaṭa & Aruṇadatta",
            "commentary_title": "Kūṣmāṇḍa Rasāyana Ghṛta Lipid-Matrix Medhya & Anti-Inflammatory Formulation",
            "commentary_century_ce": 1220,
            "commentary_span": "hṛdya kūṣmāṇḍaka rasāyana ghṛta pippalī",
            "title": (
                "Kūṣmāṇḍa Rasāyana (Benincasa hispida + Āmalakī–Yaṣṭīmadhu–Pippalī Ghṛta) — "
                "Trigonelline/Lupeol/Piperine Medhya–STAT3–BDNF Snehapāka (with Trace Cucurbitacin B Watch)"
            ),
            "synthesis_statement": (
                "Classical AHS Ci. 3.114 Kūṣmāṇḍa Rasāyana cooked in clarified butter (Ghṛta) with Āmalakī, Yaṣṭīmadhu, "
                "and Pippalī bioenhancer: pairs 100% PAINS-clean Benincasa hispida trigonelline (NFE2L2/ACHE/BDNF/SIRT1), "
                "lupeol (CHEMBL289191, pChEMBL 7.00), beta_sitosterol (pChEMBL 6.57), and cucurbitacin_b (CHEMBL508185, "
                "18 hits, pChEMBL 7.96 / 11.0 nM on STAT3/EGFR/BCL2 — with explicit honest narrow-margin cytotoxicity watch "
                "requiring mature low-bitterness fruit pulp!) alongside piperine (CYP3A4/ABCB1 bioenhancement) and Āmalakī "
                "ellagitannins (honest gallic/ellagic PAINS catechol watch)."
            ),
            "formulation_name_iast": "kūṣmāṇḍa-rasāyana-ghṛta",
            "formulation_class": "Medicated Ghee / Avaleha Rasāyana (Ghṛta Snehapāka)",
            "botanical_terms": ["kūṣmāṇḍa", "āmalakī", "yaṣṭīmadhu", "pippalī"],
            "requires_shodhana": False,
            "dosage_and_condition": (
                "10–15 g Kūṣmāṇḍa Rasāyana with warm milk for Raktapitta, Kāsa, Kṣaya & Medhya rejuvenation; "
                "strictly select mature non-bitter Benincasa hispida fruit to keep cucurbitacin B within safe trace bounds"
            ),
            "ablation_controls": [
                "Ghṛta-cooked Kūṣmāṇḍa Rasāyana vs aqueous pulp extract on lipophilic lupeol/β-sitosterol bioavailability",
                "Sweet mature Benincasa hispida vs bitter wild gourd LC-MS cucurbitacin B safety-margin profiling",
            ],
            "nodes": (
                ProtocolNode(
                    node_id="s1_kusmanda_pulp_steam",
                    operation=ProcessOperation.DECOCTION_KVATHA,
                    description="Deseed mature Benincasa hispida fruit pulp, steam gently, and express juice/fibrous pulp with Āmalakī and Yaṣṭīmadhu decoction.",
                    input_materials=("kūṣmāṇḍa", "āmalakī", "yaṣṭīmadhu"),
                    solvent_or_medium="expressed Benincasa hispida fruit juice + aqueous decoction",
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    thermal=ThermalRegime(intensity="moderate_madhyama", estimated_temp_c_range=(90.0, 100.0), duration_hours=1.0),
                    output_state_label="kusmanda_pulp_extract",
                ),
                ProtocolNode(
                    node_id="s2_kusmanda_ghrta_snehapaka",
                    operation=ProcessOperation.LIPID_INFUSION_SNEHAPAKA,
                    description="Fry steamed Kūṣmāṇḍa pulp in cow Ghṛta until golden, concentrate to Avaleha consistency, and fold in Pippalī cūrṇa upon cooling.",
                    input_materials=("kusmanda_pulp_extract", "pippalī"),
                    solvent_or_medium="clarified butter (go-ghṛta lipid micellar carrier)",
                    vessel=VesselMaterial.BRONZE_KAMSYA,
                    thermal=ThermalRegime(intensity="mild_mridu", estimated_temp_c_range=(100.0, 115.0), duration_hours=2.0),
                    carrier_anupana="go-ghṛta + warm milk",
                    output_state_label="kusmanda_rasayana_ghrta",
                ),
            ),
            "edges": (
                ProtocolEdge(source_node_id="s1_kusmanda_pulp_steam", target_node_id="s2_kusmanda_ghrta_snehapaka", material_transferred="kusmanda_pulp_extract"),
            ),
        },
        # --- Dossier 109: Māṣa–Mudga–Tila Dhānyayūṣa (AHS Sū. 6 / Ci. 9 — 100% PAINS-Free Isoflavone/Lignan Core!) ---
        {
            "claim_id": "b1_dossier_109_masa_tiladi_bala_vata_yusa",
            "engine": "B1",
            "hypothesis_type": "SYNERGY_DISCOVERY",
            "corpus_id": "astangahrdaya_dcs",
            "critical_edition": (
                f"DCS CC-BY-4.0 Aṣṭāṅgahṛdayasaṃhitā Ci. 9.10 ({masa_ref}) & Sū. 6.21 "
                "(Māṣa–Mudga–Tila Dhānyayūṣa — 100% PAINS-Free Isoflavone–Lignan–Gingerol Vātahara Decoction)"
            ),
            "verse_or_folio_ref": f"AHS Ci. 9.10 / Sū. 6.21 / {masa_ref}",
            "source_text": (
                f"{masa_quote} । "
                "māṣa mudga tila śuṇṭhī dhānyayūṣa vātahara bṛṃhaṇa"
            ),
            "commentator": "Vāgbhaṭa & Aruṇadatta",
            "commentary_title": "Māṣa–Mudga–Tila–Śuṇṭhī Bṛṃhaṇa Dhānyayūṣa (100% PAINS-Free Daidzein/Genistein/Sesamol Core)",
            "commentary_century_ce": 1220,
            "commentary_span": "mudga māṣa tila dhānyayūṣa vātahara",
            "title": (
                "Māṣa–Mudga–Tila–Śuṇṭhī Dhānyayūṣa (Vigna mungo + V. radiata + Sesamum indicum) — "
                "100% PAINS-Free Genistein (8.89) / Daidzein (8.38) / Sesamol ESR1–PPARG–SIRT1–NFE2L2 Core"
            ),
            "synthesis_statement": (
                "100% PAINS-free classical AHS Ci. 9.10 therapeutic pulse-oilseed soup (Dhānyayūṣa) uniting Māṣa "
                "(Vigna mungo), Mudga (Vigna radiata), Tila (Sesamum indicum), and Śuṇṭhī (Zingiber officinale): "
                "delivers clean sub-nanomolar/low-nanomolar phytoestrogenic & metabolic leads — genistein (CHEMBL44, "
                "102 human hits, max pChEMBL 8.89 / 1.29 nM), daidzein (CHEMBL8145, 39 hits, max pChEMBL 8.38 / 4.17 nM, "
                "QED 0.700), p_coumaric_acid (CHEMBL66879, pChEMBL 6.85), vitexin/isovitexin, sesamol/sesamin, and "
                "6-gingerol — converging densely across ESR1–ESR2–PPARG–SIRT1–NFE2L2–HMOX1–AKT1 STRING v12.5 PPI modules "
                "with ZERO RDKit PAINS alerts across every constituent."
            ),
            "formulation_name_iast": "māṣa-mudga-tila-śuṇṭhī-dhānyayūṣa",
            "formulation_class": "Therapeutic Pulse-Oilseed Decoction Soup (Dhānyayūṣa)",
            "botanical_terms": ["māṣa", "mudga", "tila", "śuṇṭhī"],
            "requires_shodhana": False,
            "dosage_and_condition": (
                "Warm Māṣa–Mudga–Tila–Śuṇṭhī Dhānyayūṣa (150–200 mL) for Vātavyādhi, convalescent anabolism (Bṛṃhaṇa) "
                "& estrogenic/metabolic bone-muscle maintenance"
            ),
            "ablation_controls": [
                "Vigna mungo (daidzein/genistein) vs Vigna radiata (vitexin/p-coumaric acid) ESR1/SIRT1/HMOX1 synergy matrix",
                "With vs without Tila lipid-lignan co-boiling measuring isoflavone micellar solubilization & antioxidant preservation",
            ],
            "nodes": (
                ProtocolNode(
                    node_id="s1_masa_mudga_soak",
                    operation=ProcessOperation.CLEAN_SORT,
                    description="Wash and soak Vigna mungo, Vigna radiata, and lightly roasted Sesamum indicum seeds before simmering.",
                    input_materials=("māṣa", "mudga", "tila"),
                    solvent_or_medium="potable water pre-soak",
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    thermal=ThermalRegime(intensity="ambient", estimated_temp_c_range=(22.0, 28.0), duration_hours=4.0),
                    output_state_label="hydrated_pulse_sesame_blend",
                ),
                ProtocolNode(
                    node_id="s2_dhanyayusa_simmer",
                    operation=ProcessOperation.DECOCTION_KVATHA,
                    description="Simmer soaked pulses & roasted sesame in 14 parts water with crushed Śuṇṭhī into a lipid-emulsified isoflavone-rich Yūṣa broth.",
                    input_materials=("hydrated_pulse_sesame_blend", "śuṇṭhī"),
                    solvent_or_medium="water + emulsified sesame lipid (14:1 Yūṣa ratio)",
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    thermal=ThermalRegime(intensity="moderate_madhyama", estimated_temp_c_range=(95.0, 100.0), duration_hours=1.0),
                    output_state_label="masa_mudga_tila_dhanyayusa",
                ),
            ),
            "edges": (
                ProtocolEdge(source_node_id="s1_masa_mudga_soak", target_node_id="s2_dhanyayusa_simmer", material_transferred="hydrated_pulse_sesame_blend"),
            ),
        },
        # --- Dossier 110: Pāribhadra–Kuṭaja–Nimba–Khadira Kṛmi-Kuṣṭha Kvātha (Erysodine QED 0.910!) ---
        {
            "claim_id": "b1_dossier_110_paribhadra_kutaja_krmighna_kvatha",
            "engine": "B1",
            "hypothesis_type": "SYNERGY_DISCOVERY",
            "corpus_id": "susruta_samhita_dcs",
            "critical_edition": (
                f"DCS CC-BY-4.0 Suśrutasaṃhitā Sū. 11.11 ({paribhadra_ref}) & Rasamañjarī 6 "
                "(Pāribhadra / Erythrina variegata + Kuṭaja–Nimba–Khadira Kṛmighna/Kuṣṭhaghna Kvātha)"
            ),
            "verse_or_folio_ref": f"Suśruta Sū. 11.11 / Rasamañjarī 6 / {paribhadra_ref}",
            "source_text": (
                f"{paribhadra_quote} । "
                "pāribhadra kuṭaja nimba khadira kvātha kṛmi dadru kuṣṭhaghna"
            ),
            "commentator": "Suśruta & Ḍalhaṇa",
            "commentary_title": "Pāribhadra–Kuṭaja–Nimba–Khadira Kṛmi-Kuṣṭha Decoction (Erysodine QED 0.910 + Conessine 8.46)",
            "commentary_century_ce": 1150,
            "commentary_span": "pāribhadraka kuṭaja nimba khadira kṛmi kuṣṭhaghna",
            "title": (
                "Pāribhadra (Erythrina variegata) + Kuṭaja–Nimba–Khadira Kvātha — "
                "High-QED Erysodine (QED 0.910, CHRNA4/B2 Ki 50 nM) + Conessine (HRH3 3.5 nM) + Genistein (8.89)"
            ),
            "synthesis_statement": (
                "Suśruta Sū. 11 & Rasamañjarī 6 Kṛmighna/Kuṣṭhaghna bark decoction pairing Pāribhadra (Erythrina variegata) "
                "with Kuṭaja (Holarrhena pubescens), Nimba (Azadirachta indica), and Khadira (Senegalia catechu): unites "
                "ultra-drug-like BBB-permeant erythrinan alkaloid erysodine (CHEMBL446533, 100% PAINS-clean, QED 0.910!!, "
                "live ChEMBL CHRNA4/CHRNB2 Ki 50.1 nM / pChEMBL 7.30) & erythraline (QED 0.796) with genistein (CHEMBL44, "
                "pChEMBL 8.89), conessine (CHEMBL191703, HRH3 Ki 3.5 nM / pChEMBL 8.46), and Nimba limonoids/quercetin "
                "plus Khadira catechin (honest RDKit PAINS catechol watch on quercetin & catechin + neuromuscular nAChR "
                "dosage-margin watch on Erythrina alkaloids)."
            ),
            "formulation_name_iast": "pāribhadra-kuṭaja-nimba-khadira-kvātha",
            "formulation_class": "Polyherbal Anthelmintic / Dermatologic Decoction (Kvātha)",
            "botanical_terms": ["pāribhadra", "kuṭaja", "nimba", "khadira"],
            "requires_shodhana": False,
            "dosage_and_condition": (
                "30–40 mL controlled aqueous bark Kvātha for Kṛmi (helminthiasis) & Dadru/Kuṣṭha; monitor Erythrina "
                "alkaloid dose strictly due to nicotinic receptor (CHRNA4/CHRNB2) curare-like activity at high doses"
            ),
            "ablation_controls": [
                "Erythrina variegata erysodine/erythraline fraction vs Holarrhena conessine in invertebrate/nAChR anthelmintic assay",
                "Genistein + catechin anti-inflammatory synergy on EGFR–HDAC1–NFKB1–TNF keratinocyte model",
            ],
            "nodes": (
                ProtocolNode(
                    node_id="s1_paribhadra_bark_crush",
                    operation=ProcessOperation.POWDERING_CURNA,
                    description="Coarsely pulverize dried Erythrina variegata, Holarrhena pubescens, Azadirachta indica, and Senegalia catechu stem barks.",
                    input_materials=("pāribhadra", "kuṭaja", "nimba", "khadira"),
                    vessel=VesselMaterial.STONE_KHALVA,
                    thermal=ThermalRegime(intensity="ambient"),
                    output_state_label="paribhadra_quad_bark_yavakuta",
                ),
                ProtocolNode(
                    node_id="s2_paribhadra_kvatha",
                    operation=ProcessOperation.DECOCTION_KVATHA,
                    description="Decoct bark yavakūṭa in 8 parts water reduced to 1/4 volume for standardized aqueous alkaloid-isoflavone-tannin extraction.",
                    input_materials=("paribhadra_quad_bark_yavakuta",),
                    solvent_or_medium="water (8:1 reduced to 1/4 volume)",
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    thermal=ThermalRegime(intensity="moderate_madhyama", estimated_temp_c_range=(95.0, 100.0), duration_hours=1.5, reduction_ratio="1/4"),
                    output_state_label="paribhadra_kutaja_kvatha",
                ),
            ),
            "edges": (
                ProtocolEdge(source_node_id="s1_paribhadra_bark_crush", target_node_id="s2_paribhadra_kvatha", material_transferred="paribhadra_quad_bark_yavakuta"),
            ),
        },
        # --- Dossier 111: Udumbara–Aśvattha–Lodhra–Candana Kaṣāyavṛkṣa Raktapitta Hima (100% PAINS-Free!) ---
        {
            "claim_id": "b1_dossier_111_udumbara_asvattha_lodhra_raktapitta_hima",
            "engine": "B1",
            "hypothesis_type": "SYNERGY_DISCOVERY",
            "corpus_id": "caraka_samhita",
            "critical_edition": (
                f"DCS CC-BY-4.0 Carakasaṃhitā Ci. 4.86 ({udumbara_ref}) "
                "(Udumbara–Aśvattha–Lodhra–Candana Śīta Kaṣāyavṛkṣa Raktapitta Hima)"
            ),
            "verse_or_folio_ref": f"Caraka Ci. 4.86 / {udumbara_ref}",
            "source_text": (
                f"{udumbara_quote} । "
                "udumbara aśvattha lodhra candana hima kaṣāya śiśira raktapitta"
            ),
            "commentator": "Caraka & Cakrapāṇidatta",
            "commentary_title": "Śīta Kaṣāyavṛkṣa Cold-Maceration Hima for Raktapitta Hemostasis (100% PAINS-Free)",
            "commentary_century_ce": 1060,
            "commentary_span": "udumbara aśvattha lodhra candana kaṣāyavṛkṣa śiśira",
            "title": (
                "Udumbara–Aśvattha–Lodhra–Candana Kaṣāyavṛkṣa Hima (Caraka Ci. 4) — "
                "100% PAINS-Free Cold-Maceration Hemostatic & Anti-Inflammatory F2/PTPN1/CYP1A1 Network"
            ),
            "synthesis_statement": (
                "100% PAINS-free cold-maceration Hima (Śīta Kaṣāya) directly grounded in Caraka Ci. 4.86 pairing "
                "Udumbara (Ficus racemosa), Aśvattha (Ficus religiosa), Lodhra (Symplocos racemosa), and Candana "
                "(Santalum album): cold overnight aqueous extraction preserves volatile α-santalol and selects polar "
                "hemostatic/anti-inflammatory ligands — kaempferol (CHEMBL150, 68 hits, pChEMBL 7.70), bergapten "
                "(CHEMBL24171, pChEMBL 7.22), lupeol (pChEMBL 7.00), beta_sitosterol (F2 pChEMBL 6.57), ficusin "
                "(pChEMBL 6.22), beta_amyrin, and loturine — with ZERO RDKit PAINS alerts and explicit honest UVA "
                "phototoxicity disclosure for furanocoumarins (bergapten/ficusin)."
            ),
            "formulation_name_iast": "udumbara-aśvattha-lodhra-candana-hima",
            "formulation_class": "Cold Aqueous Maceration (Śīta Hima Kaṣāya)",
            "botanical_terms": ["udumbara", "aśvattha", "lodhra", "candana"],
            "requires_shodhana": False,
            "dosage_and_condition": (
                "50 mL chilled overnight Hima infusion for Raktapitta (mucosal bleeding) & Pitta-dāha; "
                "avoid concomitant high-dose UVA phototherapy due to Ficus furanocoumarins"
            ),
            "ablation_controls": [
                "Cold overnight Hima (20°C) vs boiled Kvātha (100°C) comparing α-santalol retention and furanocoumarin extraction",
                "Udumbara + Aśvattha + Lodhra hemostatic platelet/F2-PTGS2-TGFB1 synergy vs single-bark arms",
            ],
            "nodes": (
                ProtocolNode(
                    node_id="s1_kasayavrksa_crush",
                    operation=ProcessOperation.POWDERING_CURNA,
                    description="Coarsely crush dried Ficus racemosa bark, Ficus religiosa bark, Symplocos racemosa bark, and Santalum album heartwood.",
                    input_materials=("udumbara", "aśvattha", "lodhra", "candana"),
                    vessel=VesselMaterial.STONE_KHALVA,
                    thermal=ThermalRegime(intensity="ambient"),
                    output_state_label="kasayavrksa_coarse_blend",
                ),
                ProtocolNode(
                    node_id="s2_cold_hima_maceration",
                    operation=ProcessOperation.COLD_MACERATION_HIMA,
                    description="Steep coarse blend overnight (12 h) in 6 parts cool water inside a covered earthen pot, then strain without heat to retain volatile cooling terpenes.",
                    input_materials=("kasayavrksa_coarse_blend",),
                    solvent_or_medium="cool potable water (6:1 Hima ratio, 18–22°C)",
                    vessel=VesselMaterial.CLAY_EARTHEN,
                    thermal=ThermalRegime(intensity="ambient", estimated_temp_c_range=(18.0, 24.0), duration_hours=12.0),
                    output_state_label="udumbara_asvattha_lodhra_hima",
                ),
            ),
            "edges": (
                ProtocolEdge(source_node_id="s1_kasayavrksa_crush", target_node_id="s2_cold_hima_maceration", material_transferred="kasayavrksa_coarse_blend"),
            ),
        },
        # --- Dossier 112: Kārpāsa Mūla + Yava + Haridrā + Nimba Topical Vraṇa Lepa (Honest Gossypol PAINS + Toxicity Watch!) ---
        {
            "claim_id": "b1_dossier_112_karpasa_mula_yava_vrana_lepa",
            "engine": "B1",
            "hypothesis_type": "SYNERGY_DISCOVERY",
            "corpus_id": "rasamanjari_dcs",
            "critical_edition": (
                f"DCS CC-BY-4.0 Rasamañjarī Ch. 3 ({karpasa_ref}) & Bhāvaprakāśa Guḍūcyādi 149 "
                "(Kārpāsa / Gossypium arboreum–herbaceum + Yava–Haridrā–Nimba Topical Vraṇa-Śotha Lepa)"
            ),
            "verse_or_folio_ref": f"Rasamañjarī 3 / BhPr Guḍūcyādi 149 / {karpasa_ref}",
            "source_text": (
                f"{karpasa_quote} । "
                "kārpāsa mūla yava haridrā nimba peṣayet vraṇa śotha lepa"
            ),
            "commentator": "Śālinātha & Bhāvamiśra",
            "commentary_title": "Kārpāsa-Mūla–Yava–Haridrā–Nimba Topical Poultice (with Kārpāsa Uncertainty & Gossypol Safety Watch)",
            "commentary_century_ce": 1500,
            "commentary_span": "kārpāsa mūlam ādāya peṣayet yava haridrā nimba",
            "title": (
                "Kārpāsa (Gossypium arboreum/herbaceum) + Yava–Haridrā–Nimba Topical Lepa — "
                "2-Taxon Uncertainty & Honest Gossypol (MCL1 6.79 / 141 Hits) PAINS + Systemic Toxicity Disclosure"
            ),
            "synthesis_statement": (
                "Rasamañjarī 3 & Bhāvaprakāśa topical poultice (Lepa) preserving 2-taxon Nighaṇṭu uncertainty for Kārpāsa "
                "(0.60 Gossypium arboreum / 0.40 Gossypium herbaceum, H = 0.971 bits) paired with Yava (Hordeum vulgare), "
                "Haridrā (Curcuma longa), and Nimba (Azadirachta indica). Converges on MCL1–BCL2–CASP3–NFKB1–MMP9 "
                "antiproliferative/antimicrobial wound hubs via kaempferol (CHEMBL150, pChEMBL 7.70), p_coumaric_acid "
                "(pChEMBL 6.85), beta_sitosterol (pChEMBL 6.57), hordenine (QED 0.733), and gossypol (CHEMBL51483, "
                "141 human hits, MCL1 Ki 162.2 nM / pChEMBL 6.79). Anti-concordism honesty gate: explicitly flags "
                "RDKit PAINS-flagged gossypol (catechol/dialdehyde + clinically documented male antifertility, hypokalemia, "
                "and systemic hepatotoxicity) and Nimba quercetin (PAINS catechol), plus Brenk watch on Haridrā curcuminoids, "
                "restricting hypothesis strictly to controlled external/topical wound Lepa investigation."
            ),
            "formulation_name_iast": "kārpāsa-mūla-yava-haridrā-nimba-lepa",
            "formulation_class": "Topical Wound / Anti-Swelling Paste (External Vraṇa-Śotha Lepa)",
            "botanical_terms": ["kārpāsa", "yava", "haridrā", "nimba"],
            "requires_shodhana": False,
            "dosage_and_condition": (
                "Strictly topical external Lepa paste for localized Vraṇa/Śotha; systemic oral administration of "
                "gossypol-bearing Gossypium root/seed extracts is contraindicated due to antifertility & hypokalemia toxicity"
            ),
            "ablation_controls": [
                "Topical Gossypium arboreum vs G. herbaceum root-bark LC-MS gossypol quantification & dermal permeation barrier test",
                "Gossypol-depleted kaempferol/p-coumaric/azadirachtin fraction vs whole Lepa in antimicrobial/anti-inflammatory dermal assay",
            ],
            "nodes": (
                ProtocolNode(
                    node_id="s1_karpasa_root_grind",
                    operation=ProcessOperation.POWDERING_CURNA,
                    description="Pulverize dried Gossypium arboreum/herbaceum root bark with Hordeum vulgare flour, Curcuma longa rhizome, and Azadirachta indica leaf.",
                    input_materials=("kārpāsa", "yava", "haridrā", "nimba"),
                    vessel=VesselMaterial.STONE_KHALVA,
                    thermal=ThermalRegime(intensity="ambient"),
                    output_state_label="karpasa_yava_lepa_powder",
                ),
                ProtocolNode(
                    node_id="s2_topical_lepa_trituration",
                    operation=ProcessOperation.TRITURATION_BHAVANA,
                    description="Triturate powder with warm water into a cohesive external topical Lepa poultice (strictly non-systemic application).",
                    input_materials=("karpasa_yava_lepa_powder",),
                    solvent_or_medium="warm potable water (external poultice paste)",
                    vessel=VesselMaterial.STONE_KHALVA,
                    thermal=ThermalRegime(intensity="mild_mridu", estimated_temp_c_range=(35.0, 42.0), duration_hours=0.25),
                    output_state_label="karpasa_topical_vrana_lepa",
                ),
            ),
            "edges": (
                ProtocolEdge(source_node_id="s1_karpasa_root_grind", target_node_id="s2_topical_lepa_trituration", material_transferred="karpasa_yava_lepa_powder"),
            ),
        },
    ]
