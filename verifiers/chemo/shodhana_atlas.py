"""Unified 13-Mechanism Classical Śodhana Chemical Detoxification Atlas (Engine B2).

Programmatically verifies every classical Ayurvedic Upaviṣa / Viṣa / thermal Saṃskāra
transformation in `bhashya-sci` via RDKit SMARTS reaction/functional-group auditing
(`ChemoVerifier.verify_shodhana_hydrolysis`) paired with live ChEMBL v37 `Homo sapiens`
bioactivity attenuation (`CHEMBL_VERIFIED_BIOACTIVITY_SEED`) and QED / MW / cLogP shifts.
"""

from __future__ import annotations

import json
from pathlib import Path
from typing import Any

from verifiers.chemo import ChemoVerifier
from verifiers.chemo.medchem import fetch_chembl_potency_summary, screen_compound_medchem
from verifiers.chemo.nighantu_db import SPECIES_PHYTOCHEMICALS_SEED

SHODHANA_ATLAS_SPECS: tuple[dict[str, str], ...] = (
    {
        "mechanism_id": "shodhana_01_vatsanabha",
        "dossier_claim_id": "b2_dossier_07_vatsanabha_shodhana",
        "dravya_iast": "Vatsanābha",
        "species": "Aconitum ferox",
        "classical_source": "Rasataraṅgiṇī Ch. 24.21–26 / Rasaratnasamuccaya",
        "medium_and_thermal_protocol": "Cow urine (gomūtra) immersion + cow milk (godugdha) boiling (100°C)",
        "parent_compound": "aconitine",
        "product_compound": "benzoylaconine",
        "detoxification_rationale": "C-8 acetyl ester hydrolysis cleaves the ultra-toxic diester diterpene alkaloid (NaV1.x neurotoxin) into markedly less toxic monoester benzoylaconine.",
    },
    {
        "mechanism_id": "shodhana_02_bhallataka",
        "dossier_claim_id": "b2_dossier_15_bhallataka_shodhana",
        "dravya_iast": "Bhallātaka",
        "species": "Semecarpus anacardium",
        "classical_source": "Rasataraṅgiṇī Ch. 24.479–486 / Caraka Ci. 1.2",
        "medium_and_thermal_protocol": "Brick-powder (iṣṭikā-cūrṇa) oil adsorption + coconut-water / milk thermal swedana (100°C)",
        "parent_compound": "anacardic_acid",
        "product_compound": "cardanol",
        "detoxification_rationale": "Thermal decarboxylation (-50.06 Da between C15:0 anacardic acid and C15:3 cardanol, -1 -COOH) converts vesicant salicylic-acid alkylphenol anacardic acid (ChEMBL pChEMBL 5.66) into less blistering phenolic lipid cardanol (0 active ChEMBL hits).",
    },
    {
        "mechanism_id": "shodhana_03_dhattura",
        "dossier_claim_id": "b2_dossier_23_dhattura_shodhana",
        "dravya_iast": "Dhattūra",
        "species": "Datura metel",
        "classical_source": "Rasataraṅgiṇī Ch. 24.349–354",
        "medium_and_thermal_protocol": "Cow-milk dolāyantra boiling (100°C, 3h) + warm-water rinse",
        "parent_compound": "atropine",
        "product_compound": "tropine",
        "detoxification_rationale": "Tropane ester hydrolysis (-148.16 Da, -1 ester, +1 -OH) cleaves the tropic-acid moiety from sub-nanomolar muscarinic toxin atropine (ChEMBL pChEMBL 9.98, 0.10 nM) to inactive tropine.",
    },
    {
        "mechanism_id": "shodhana_04_langali",
        "dossier_claim_id": "b2_dossier_31_langali_shodhana",
        "dravya_iast": "Lāṅgalī",
        "species": "Gloriosa superba",
        "classical_source": "Rasataraṅgiṇī Ch. 24.504–510",
        "medium_and_thermal_protocol": "Cow-urine (gomūtra) maceration 24h + buttermilk/aqueous thermal wash",
        "parent_compound": "colchicine",
        "product_compound": "colchiceine",
        "detoxification_rationale": "Tropolone O-methyl enol-ether demethylation (-14.03 Da, -1 -OCH₃, +1 -OH) attenuates antimitotic tubulin affinity ~30,000× (ChEMBL pChEMBL 10.01 → 5.54; 1,004 → 1 human hit).",
    },
    {
        "mechanism_id": "shodhana_05_jayapala",
        "dossier_claim_id": "b2_dossier_33_jayapala_shodhana",
        "dravya_iast": "Jayapāla",
        "species": "Croton tiglium",
        "classical_source": "Rasataraṅgiṇī Ch. 24.307–314",
        "medium_and_thermal_protocol": "Embryo (jihvā) excision + cow-milk dolāyantra boiling (100°C, 3h) + clay-plate oil blotting",
        "parent_compound": "phorbol_12_myristate_13_acetate",
        "product_compound": "phorbol",
        "detoxification_rationale": "Double fatty-acyl ester hydrolysis (-252.40 Da, -2 esters, +2 -OH) destroys the tumor-promoting PKC-activating phorbol diester (ChEMBL pChEMBL 7.57 → 0 active hits; QED rises 0.12 → 0.42).",
    },
    {
        "mechanism_id": "shodhana_06_karavira",
        "dossier_claim_id": "b2_dossier_41_karavira_shodhana",
        "dravya_iast": "Karavīra",
        "species": "Nerium oleander",
        "classical_source": "Rasataraṅgiṇī Ch. 24.487–492",
        "medium_and_thermal_protocol": "Cow-milk dolāyantra thermal swedana (100°C, 2h) + aqueous wash",
        "parent_compound": "oleandrin",
        "product_compound": "deacetyloleandrin",
        "detoxification_rationale": "C-16 acetyl ester hydrolysis (-42.04 Da, -1 ester, +1 -OH) attenuates Na⁺/K⁺-ATPase cardiotoxic glycoside oleandrin (ChEMBL pChEMBL 7.85, 14.1 nM → 0 active hits).",
    },
    {
        "mechanism_id": "shodhana_07_snuhi",
        "dossier_claim_id": "b2_dossier_49_snuhi_shodhana",
        "dravya_iast": "Snuhī",
        "species": "Euphorbia neriifolia",
        "classical_source": "Rasataraṅgiṇī Ch. 24.517–522 / Aṣṭāṅgahṛdayasaṃhitā Ci. 15",
        "medium_and_thermal_protocol": "Tamarind-leaf (ciñcā-patra) acidic juice maceration & solar/thermal drying (65–80°C) or cow-milk emulsification",
        "parent_compound": "ingenol_mebutate",
        "product_compound": "ingenol",
        "pharmacological_direction": "detoxification",
        "detoxification_rationale": "C-3 angelate ester hydrolysis (-82.10 Da, -1 ester, +1 -OH) cleaves the vesicant PKC-δ agonist moiety (ChEMBL PRKCD pChEMBL 8.39, 4.07 nM → 0 active hits; QED rises 0.3607 → 0.5260).",
    },
    {
        "mechanism_id": "shodhana_08_vijaya",
        "dossier_claim_id": "b2_dossier_57_vijaya_shodhana",
        "dravya_iast": "Vijayā",
        "species": "Cannabis sativa",
        "classical_source": "Rasataraṅgiṇī Ch. 24.391–404",
        "medium_and_thermal_protocol": "Babbūla-kvātha (Acacia nilotica bark) thermal wash + cow-milk bhāvanā + clarified butter (ghṛta-bharjana) roasting (110–130°C)",
        "parent_compound": "cannabidiolic_acid",
        "product_compound": "cannabidiol",
        "pharmacological_direction": "thermal_bioactivation",
        "detoxification_rationale": "Thermal decarboxylation (-44.01 Da, -1 -COOH) during ghṛta-bharjana converts acidic phytocannabinoid CBDA (0 active ChEMBL binding hits) into neutral bioactive CBD (37 human ChEMBL hits, DRD2 Ki 0.066 nM / pChEMBL 10.18, CASP1 18.8 nM, CNR1 151 nM; 100% PAINS-clean) — documenting classical Saṃskāra bio-activation alongside resin leaching.",
    },
    {
        "mechanism_id": "shodhana_09_arka",
        "dossier_claim_id": "b2_dossier_64_arka_ksira_shodhana_topical",
        "dravya_iast": "Arka (Arkakṣīra)",
        "species": "Calotropis procera",
        "classical_source": "Rasataraṅgiṇī Ch. 24.504–516 / Aṣṭāṅgahṛdayasaṃhitā Ci. 8 & Ci. 19",
        "medium_and_thermal_protocol": "Aqueous/acidic herbal maceration + thermal snehapāka lipid-infusion boiling (Mahāvajraka Taila, 100–110°C)",
        "parent_compound": "calotropin",
        "product_compound": "calotropagenin",
        "pharmacological_direction": "detoxification",
        "detoxification_rationale": "Glycosidic cyclic-acetal deglycosylation (-128.13 Da, -2 cyclic acetal/hemiketal centers, -3 HBA) cleaves the 2-ketosugar ring from cardenolide glycoside calotropin (ChEMBL NOTCH1 IC50 800 nM, pChEMBL 6.10 → 0 active hits; QED rises 0.2776 → 0.4786; Lipinski violations 1 → 0).",
    },
    {
        "mechanism_id": "shodhana_10_kupilu",
        "dossier_claim_id": "b2_dossier_08_kupilu_shodhana",
        "dravya_iast": "Kupīlu (Viṣatinduka)",
        "species": "Strychnos nux-vomica",
        "classical_source": "Rasataraṅgiṇī Ch. 24.131–149 / Rasaratnasamuccaya",
        "medium_and_thermal_protocol": "Cow-milk dolāyantra boiling (100°C, 3h) + testa/embryo excision + iron-pan ghṛta-bharjana roasting (160–190°C)",
        "parent_compound": "strychnine",
        "product_compound": "isostrychnine",
        "pharmacological_direction": "detoxification",
        "detoxification_rationale": "5th distinct Śodhana reaction class — thermal ether ring-opening isomerization (isomeric ΔMW = 0.000 Da, C21H22N2O2, -1 cyclic ether ring 7→6, +1 allylic -OH / HBD 0→1) breaks ring G of convulsant GLRA1 antagonist strychnine (ChEMBL Ki 5.0 nM, pChEMBL 8.30 → 0 active hits; QED jumps 0.681 → 0.799; 100% PAINS-clean).",
    },
    {
        "mechanism_id": "shodhana_11_parasikayavani",
        "dossier_claim_id": "b2_dossier_65_parasikayavani_shodhana",
        "dravya_iast": "Pārasīka Yavānī",
        "species": "Hyoscyamus niger",
        "classical_source": "Bhāvaprakāśa Harītakyādi 79–80 / Rasataraṅgiṇī Ch. 24 (Upaviṣa tropane sedative)",
        "medium_and_thermal_protocol": "Cow-milk dolāyantra thermal swedana (100°C, 3h) + warm-water alkaline wash & shade drying",
        "parent_compound": "scopolamine",
        "product_compound": "scopine",
        "pharmacological_direction": "detoxification",
        "detoxification_rationale": "Tropane ester hydrolysis (-148.16 Da, -1 tropate ester, +1 -OH, -2 HBA) cleaves the tropic-acid moiety from sub-nanomolar muscarinic anticholinergic toxin scopolamine (ChEMBL CHRM2 AC50 0.7 nM, pChEMBL 9.15; CHRM1/3 Ki 1.29 nM → 0 active hits; 100% PAINS-clean).",
    },
    {
        "mechanism_id": "shodhana_12_danti",
        "dossier_claim_id": "b2_dossier_73_danti_shodhana",
        "dravya_iast": "Dantī",
        "species": "Baliospermum montanum",
        "classical_source": "Caraka Saṃhitā Kalpasthāna 12.6 / Rasataraṅgiṇī Ch. 24 (Drastic purgative root Śodhana)",
        "medium_and_thermal_protocol": "Pippalī-madhu coating + Kuśa/clay-bolus Puṭapāka thermal roasting (140–170°C) + solar drying",
        "parent_compound": "12_deoxyphorbol_13_acetate",
        "product_compound": "12_deoxyphorbol",
        "pharmacological_direction": "detoxification",
        "detoxification_rationale": "C-13 acetyl ester hydrolysis (-42.04 Da, -1 ester, +1 -OH) cleaves the irritant PKC-γ-activating ester from 12-deoxyphorbol 13-acetate (ChEMBL PRKCG Ki 21.8 nM, pChEMBL 7.66, 6 human hits → 0 active hits; QED rises 0.488 → 0.529; 100% PAINS-clean).",
    },
    {
        "mechanism_id": "shodhana_13_kakamaci",
        "dossier_claim_id": "b2_dossier_74_kakamaci_samskara_deglycosylation",
        "dravya_iast": "Kākamācī",
        "species": "Solanum nigrum",
        "classical_source": "Aṣṭāṅgahṛdayasaṃhitā Sū. 6 & Ci. 15 / Bhāvaprakāśa Guḍūcyādi (Thermal Pāka / Saṃskāra)",
        "medium_and_thermal_protocol": "Acidic aqueous / thermal Pāka cooking & Snehapāka deglycosylation (100–115°C) to detoxify raw glycoalkaloids",
        "parent_compound": "solamargine",
        "product_compound": "solasodine",
        "pharmacological_direction": "detoxification",
        "detoxification_rationale": "Triple glycosidic cyclic-acetal deglycosylation (-454.43 Da, -3 cyclic acetal centers, -13 HBA, -8 HBD) cleaves the membrane-lytic chacotriose sugar chain from cytotoxic glycoalkaloid solamargine (ChEMBL pChEMBL 5.68, 9 human hits → 0 binding hits; QED jumps 0.161 → 0.531; Lipinski violations 3 → 1; 100% PAINS-clean).",
    },
    {
        "mechanism_id": "shodhana_14_puga",
        "dossier_claim_id": "b2_dossier_81_puga_tambula_curna_shodhana",
        "dravya_iast": "Pūga",
        "species": "Areca catechu",
        "classical_source": "Dhanvantarinighaṇṭu Candanādivarga ('saṃmohakṛt pūgam') / Aṣṭāṅgahṛdaya Sū. 2 (Tāmbūla-Cūrṇa Alkaline Processing)",
        "medium_and_thermal_protocol": "Aqueous boiling + slaked-lime Ca(OH)2 (Cūrṇa, pH ~11–12) alkaline saponification with Tāmbūla leaf",
        "parent_compound": "arecoline",
        "product_compound": "arecaidine",
        "pharmacological_direction": "detoxification",
        "detoxification_rationale": "Alkaline methyl-ester hydrolysis (-14.03 Da, -1 methyl ester, +1 -COOH) converts potent muscarinic agonist arecoline (ChEMBL CHRM1 Ki 14.0 nM, pChEMBL 7.85, 32 human hits — accounting for classical 'saṃmohakṛt' dizziness) into zwitterionic arecaidine (0 muscarinic ChEMBL hits; 0 PAINS). CRITICAL TOXICOLOGY AUDIT: areca nut + slaked lime carries IARC Group 1 oral submucous fibrosis / carcinogenicity risk; chemistry verification NEVER endorses chronic betel-quid use.",
    },
    {
        "mechanism_id": "shodhana_15_katphala",
        "dossier_claim_id": "b2_dossier_82_katphala_samskara_bioactivation",
        "dravya_iast": "Kaṭphala",
        "species": "Myrica esculenta",
        "classical_source": "Aṣṭāṅgahṛdayasaṃhitā Ci. 1 & Ci. 3 (Kaṭphalādi Kvātha / Sandhāna thermal & fermentation Saṃskāra)",
        "medium_and_thermal_protocol": "Acidic decoction (Kvātha, 100°C) or Sandhāna fermentation hydrolytic rhamnoside deglycosylation",
        "parent_compound": "myricitrin",
        "product_compound": "myricetin",
        "pharmacological_direction": "bioactivation",
        "detoxification_rationale": "2nd verified classical Saṃskāra bio-activation (alongside Vijayā CBDA→CBD): cyclic-acetal rhamnoside deglycosylation (-146.14 Da, -1 cyclic acetal, -4 HBA, -3 HBD) liberates free flavonol aglycone myricetin (ChEMBL 79 human hits, max pChEMBL 9.60 vs parent myricitrin 6 hits / 6.05; Lipinski violations drop 2 → 1; QED rises 0.303 → 0.440; honest PAINS pyrogallol watch retained on both!).",
    },
    {
        "mechanism_id": "shodhana_16_varahikanda",
        "dossier_claim_id": "b2_dossier_89_varahikanda_svedana_shodhana",
        "dravya_iast": "Vārāhīkanda",
        "species": "Dioscorea bulbifera",
        "classical_source": "Suśruta Saṃhitā Ci. 27 (Vārāhīkanda Rasāyana) & Bhāvaprakāśa Nighaṇṭu Guḍūcyādi (thermal Svedana / Kvātha tuber processing)",
        "medium_and_thermal_protocol": "Aqueous boiling / steam Svedana & Kvātha decoction (100°C) cleaving 3 cyclic acetal glycosidic linkages of steroidal trisaccharide saponin",
        "parent_compound": "dioscin",
        "product_compound": "diosgenin",
        "pharmacological_direction": "detoxification",
        "detoxification_rationale": "100% PAINS-clean spirostanol saponin detoxification: thermal cyclic-acetal deglycosylation (-454.425 Da, -3 cyclic acetals) converts membrane-lytic cytotoxic dioscin (live ChEMBL 44 human hits, max pChEMBL 7.30 / 50.1 nM) into neutral aglycone diosgenin (live ChEMBL 1 hit, pChEMBL 5.16 / 6,918 nM — >138x cytotoxicity attenuation; QED rises sharply & Lipinski violations drop from 3 to 1).",
    },
    {
        "mechanism_id": "shodhana_17_mandukaparni",
        "dossier_claim_id": "b2_dossier_90_mandukaparni_sandhana_bioactivation",
        "dravya_iast": "Maṇḍūkaparṇī",
        "species": "Centella asiatica",
        "classical_source": "Caraka Saṃhitā Ci. 1.3.30 (Medhya Rasāyana) & Śārṅgadhara Madhyama Khaṇḍa (Kvātha / Dhātakī Sandhāna fermentation Saṃskāra)",
        "medium_and_thermal_protocol": "Acidic aqueous Kvātha (100°C) / Dhātakī-initiated Sandhāna fermentation hydrolyzing C-28 trisaccharide ester bond",
        "parent_compound": "asiaticoside",
        "product_compound": "asiatic_acid",
        "pharmacological_direction": "bioactivation",
        "detoxification_rationale": "3rd verified classical Saṃskāra bio-activation (and 1st via ester_hydrolysis, complementing thermal_decarboxylation Vijayā and acetal_deglycosylation Kaṭphala!): C-28 ester hydrolysis (-470.424 Da, -1 ester, +1 -COOH) converts non-penetrant prodrug asiaticoside (0 direct ChEMBL pChEMBL>=5 hits, MW 959.1 Da) into 100% PAINS-clean bioactive ursane aglycone asiatic acid (live ChEMBL 4 human hits, max pChEMBL 5.40, MW 488.7 Da; Veber-compliant oral/CNS lead!).",
    },
    {
        "mechanism_id": "shodhana_18_sarsapa_sinigrin",
        "dossier_claim_id": "b2_dossier_97_sarsapa_kalka_myrosinase_activation",
        "dravya_iast": "Sarṣapa",
        "species": "Brassica juncea",
        "classical_source": "Caraka Saṃhitā Sū. 3 (Āragvadhīya Lepa) & Aṣṭāṅgahṛdaya Sū. 15.1 (Vamana/Pralepa warm-water Kalka Saṃskāra)",
        "medium_and_thermal_protocol": "Mechanical stone-mortar crushing (Kalka) + tepid aqueous/kāñjī maceration (35–45°C, strictly avoiding boiling that denatures endogenous myrosinase)",
        "parent_compound": "sinigrin",
        "product_compound": "allyl_isothiocyanate",
        "pharmacological_direction": "bioactivation",
        "detoxification_rationale": "6th RDKit reaction class (thioglycoside_isothiocyanate_activation) & 4th classical Saṃskāra bio-activation: endogenous myrosinase cleaves the S-glycoside anomeric bond of inactive glucosinolate sinigrin (-260.220 Da, -1 thioglycoside, +1 -N=C=S via Lossen rearrangement) into pungent bioactive allyl isothiocyanate (live ChEMBL CHEMBL233248, 12 human hits, max pChEMBL 6.60 on MIF & TRPA1/NFE2L2; PAINS-free with explicit Brenk covalent-electrophile/rubefacient disclosure).",
    },
    {
        "mechanism_id": "shodhana_19_tila_murcchana",
        "dossier_claim_id": "b2_dossier_98_tila_taila_murcchana_sesamol",
        "dravya_iast": "Tila",
        "species": "Sesamum indicum",
        "classical_source": "Bhaiṣajyaratnāvalī Jvarādhikāra (Taila Mūrcchana Saṃskāra) & Aṣṭāṅgahṛdaya Sū. 6.23",
        "medium_and_thermal_protocol": "Controlled roasting & thermal Snehapāka oil-curing (120–160°C) with acidic/polyphenolic Mūrcchana herbs hydrolyzing lignan acetal bridge",
        "parent_compound": "sesamolin",
        "product_compound": "sesamol",
        "pharmacological_direction": "bioactivation",
        "detoxification_rationale": "5th classical Saṃskāra bio-activation & 5th acetal cleavage proof: thermal Mūrcchana cleaves the phenoxy-tetrahydrofuran acetal center of sesamolin (-232.235 Da, -1 acetal, -3 HBA) into lipophilic radical-scavenging phenol sesamol (100% PAINS-clean CLEAN_LEAD → CLEAN_LEAD, QED 0.823 → 0.583), providing the exact chemical basis for classical Taila Mūrcchana oxidative rancidity stabilization.",
    },
    {
        "mechanism_id": "shodhana_20_mulaka_glucoraphenin",
        "dossier_claim_id": "b2_dossier_105_mulaka_kalka_myrosinase_sulforaphene",
        "dravya_iast": "Mūlaka",
        "species": "Raphanus sativus",
        "classical_source": "Aṣṭāṅgahṛdaya Sū. 6.102–103 (Bālamūlaka fresh Kalka / Svarasa) & Caraka Saṃhitā Sū. 27.167",
        "medium_and_thermal_protocol": "Mechanical crushing of fresh Raphanus sativus root/seed (Kalka/Svarasa) at ambient–tepid 35–40°C preserving endogenous myrosinase to cleave thioglycoside glucoraphenin",
        "parent_compound": "glucoraphenin",
        "product_compound": "sulforaphene",
        "pharmacological_direction": "bioactivation",
        "detoxification_rationale": "2nd verified thioglycoside_isothiocyanate_activation & 6th classical Saṃskāra bio-activation: endogenous myrosinase cleaves the S-glycoside anomeric bond of inactive glucosinolate glucoraphenin (-260.220 Da, -1 thioglycoside, +1 -N=C=S via Lossen rearrangement) into unsaturated isothiocyanate sulforaphene (live ChEMBL CHEMBL49659, 2 human hits, max pChEMBL 5.19; PAINS-free CLEAN_LEAD with explicit Brenk electrophile/Nrf2 covalent-activator disclosure).",
    },
    {
        "mechanism_id": "shodhana_21_matulunga_naringin",
        "dossier_claim_id": "b2_dossier_106_matulunga_sandhana_naringenin_bioactivation",
        "dravya_iast": "Mātuluṅga",
        "species": "Citrus medica",
        "classical_source": "Aṣṭāṅgahṛdaya Ci. 1.119 (Mātuluṅga Kesara) & Ci. 10.22 (Bījapūra Svarasa / Sandhāna Śukta fermentation)",
        "medium_and_thermal_protocol": "Acidic Sandhāna/Śukta fermentation & enzymatic α-L-rhamnosidase/β-glucosidase hydrolysis (30–40°C) cleaving neohesperidose disaccharide acetal linkages of naringin",
        "parent_compound": "naringin",
        "product_compound": "naringenin",
        "pharmacological_direction": "bioactivation",
        "detoxification_rationale": "7th classical Saṃskāra bio-activation & 6th acetal_deglycosylation proof with >1,700x experimental ChEMBL bio-activation: disaccharide acetal cleavage (-308.283 Da, -2 cyclic acetals, -6 HBD, -9 HBA) converts bulky low-bioavailability flavanone glycoside naringin (QED 0.202, 3 Lipinski violations, live ChEMBL CHEMBL451532 max pChEMBL 5.30 / 5,012 nM) into 100% PAINS-clean oral/BBB-friendly flavanone aglycone naringenin (QED 0.742, 0 Lipinski violations, live ChEMBL CHEMBL9352 31 human hits, max pChEMBL 8.54 / 2.88 nM on CYP19A1!).",
    },
)


def _find_compound(species: str, compound_name: str) -> dict[str, Any]:
    for comp in SPECIES_PHYTOCHEMICALS_SEED.get(species, []):
        if comp["compound_name"] == compound_name:
            return comp
    raise KeyError(f"Compound '{compound_name}' not found under species '{species}'")


def build_shodhana_chemistry_atlas(output_path: Path | None = None) -> dict[str, Any]:
    """Verify all 21 classical Śodhana/Saṃskāra chemical transformations across 6 reaction classes via RDKit + ChEMBL v37."""
    verifier = ChemoVerifier()
    entries: list[dict[str, Any]] = []
    transformation_counts: dict[str, int] = {}

    for spec in SHODHANA_ATLAS_SPECS:
        parent = _find_compound(spec["species"], spec["parent_compound"])
        product = _find_compound(spec["species"], spec["product_compound"])
        artifact = verifier.verify_shodhana_hydrolysis(
            parent_name=parent["compound_name"],
            parent_smiles=parent["smiles"],
            product_name=product["compound_name"],
            product_smiles=product["smiles"],
        )
        payload = artifact.payload
        parent_chembl = fetch_chembl_potency_summary(parent.get("chembl_id"))
        product_chembl = fetch_chembl_potency_summary(product.get("chembl_id"))
        parent_screen = screen_compound_medchem(
            parent["compound_name"], parent["smiles"], chembl_id=parent.get("chembl_id")
        )
        product_screen = screen_compound_medchem(
            product["compound_name"], product["smiles"], chembl_id=product.get("chembl_id")
        )
        tx_type = str(payload.get("transformation_type", "unknown"))
        transformation_counts[tx_type] = transformation_counts.get(tx_type, 0) + 1

        p_pchembl = float((parent_chembl or {}).get("max_pchembl", 0.0))
        d_pchembl = float((product_chembl or {}).get("max_pchembl", 0.0))
        p_hits = int((parent_chembl or {}).get("human_hits_pchembl_gte5", 0))
        d_hits = int((product_chembl or {}).get("human_hits_pchembl_gte5", 0))

        entries.append(
            {
                "pharmacological_direction": spec.get("pharmacological_direction", "detoxification"),
                **spec,
                "rdkit_status": artifact.status.value,
                "transformation_type": tx_type,
                "hydrolysis_confirmed": bool(payload.get("hydrolysis_confirmed", False)),
                "parent_smiles": payload["parent"]["canonical_smiles"],
                "product_smiles": payload["product"]["canonical_smiles"],
                "parent_formula": payload["parent"]["formula"],
                "product_formula": payload["product"]["formula"],
                "parent_mw_da": payload["parent"]["molecular_weight"],
                "product_mw_da": payload["product"]["molecular_weight"],
                "molecular_weight_loss_da": payload["molecular_weight_loss_da"],
                "ester_groups_hydrolyzed": payload["ester_groups_hydrolyzed"],
                "carboxyl_groups_removed": payload["carboxyl_groups_removed"],
                "methoxy_groups_hydrolyzed": payload["methoxy_groups_hydrolyzed"],
                "hydroxyl_groups_gained": payload["hydroxyl_groups_gained"],
                "acetal_groups_cleaved": payload.get("acetal_groups_cleaved", 0),
                "rings_opened": payload.get("rings_opened", 0),
                "thioglycoside_groups_cleaved": payload.get("thioglycoside_groups_cleaved", 0),
                "isothiocyanate_groups_formed": payload.get("isothiocyanate_groups_formed", 0),
                "parent_clogp": payload["parent"]["clogp"],
                "product_clogp": payload["product"]["clogp"],
                "parent_qed": payload["parent"]["qed"],
                "product_qed": payload["product"]["qed"],
                "parent_pains_count": parent_screen["pains_alert_count"],
                "product_pains_count": product_screen["pains_alert_count"],
                "parent_chembl_id": parent.get("chembl_id"),
                "product_chembl_id": product.get("chembl_id"),
                "parent_max_pchembl": p_pchembl,
                "product_max_pchembl": d_pchembl,
                "parent_human_hits_gte5": p_hits,
                "product_human_hits_gte5": d_hits,
                "pchembl_drop": round(p_pchembl - d_pchembl, 2) if p_pchembl > 0 else 0.0,
                "parent_top_target": (parent_chembl or {}).get("top_target", "Documented Upaviṣa / prodrug"),
                "product_top_target": (product_chembl or {}).get("top_target", "Post-Śodhana product"),
                "verifier_output_hash": artifact.output_hash,
            }
        )

    all_passed = all(
        str(e["rdkit_status"]).upper() == "PASSED" and e["hydrolysis_confirmed"]
        for e in entries
    )
    atlas = {
        "atlas_version": "bhashya-sci-shodhana-atlas-v3.5",
        "mechanisms_verified": sum(1 for e in entries if str(e["rdkit_status"]).upper() == "PASSED"),
        "mechanisms_total": len(entries),
        "reaction_classes_total": len(transformation_counts),
        "all_verified": all_passed,
        "transformation_class_counts": transformation_counts,
        "mean_mw_loss_da": round(
            sum(e["molecular_weight_loss_da"] for e in entries) / max(len(entries), 1), 3
        ),
        "mechanisms": entries,
    }

    if output_path is not None:
        output_path.parent.mkdir(parents=True, exist_ok=True)
        output_path.write_text(json.dumps(atlas, indent=2, ensure_ascii=False), encoding="utf-8")
    return atlas
