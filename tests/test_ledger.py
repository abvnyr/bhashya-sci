"""Tests for Wave 2–3 corpus miner, RDKit PAINS/ChEMBL triage, ΔT fit, and Discovery & Value Ledger."""

from __future__ import annotations

import json
import sqlite3
from pathlib import Path

import pytest

from graph import KnowledgeGraphStore
from ledger import (
    DiscoveryValueTier,
    build_and_persist_discovery_ledger,
    compute_composite_value_index,
)
from pipelines.phase2_engine_b import run_phase2_pipeline
from pipelines.wave2_corpus_miner import (
    fisher_exact_enrichment_pvalue,
    optimize_minimal_cocktail,
    run_corpus_mining_and_cocktail_optimization,
)
from verifiers.chemo.medchem import screen_compound_medchem
from verifiers.chemo.runner import ChemoVerifier
from verifiers.ephemeris.delta_t_analysis import fit_delta_t_curve_from_store


def test_composite_value_index_bounds_and_monotonicity() -> None:
    low = compute_composite_value_index(5.0, 5.0, 5.0, 0.5)
    high = compute_composite_value_index(9.5, 9.5, 9.5, 1.0)
    assert 0.0 <= low < high <= 100.0
    assert compute_composite_value_index(10.0, 10.0, 10.0, 1.0) == 100.0


def test_minimal_cocktail_optimizer_compresses_arogyavardhini() -> None:
    res = optimize_minimal_cocktail(
        "Ārogyavardhinī Core Botanicals",
        ["katuki", "nimba", "haritaki", "bibhitaka", "amalaki", "citraka"],
        coverage_threshold=0.85,
    )
    assert len(res["minimal_cocktail"]) <= 3
    assert res["target_coverage_ratio"] >= 0.85
    assert res["herb_reduction_pct"] >= 50.0
    assert res["cross_herb_synergy_edge_lift"] > 0


def test_rdkit_medchem_pains_and_chembl_triage() -> None:
    """Ensure clean drug-like scaffolds pass CLEAN_LEAD while PAINS traps trigger honest PAINS_WATCH."""
    conessine = screen_compound_medchem(
        "conessine",
        "CC1C2CCC3C2(CCC4C3CC=C5C4(CCC(C5)N(C)C)C)CN1C",
        chembl_id="CHEMBL191703",
        allow_network=False,
    )
    assert conessine["medchem_grade"] == "CLEAN_LEAD"
    assert conessine["pains_alert_count"] == 0
    assert conessine["lipinski_violations"] == 0
    assert conessine["veber_oral_pass"] is True
    assert conessine["tpsa"] < 15.0
    assert conessine["chembl_bioactivity"] is not None
    assert conessine["chembl_bioactivity"]["max_pchembl"] >= 8.0

    vasicine = screen_compound_medchem(
        "vasicine",
        "OC1CCN2Cc3ccccc3N=C12",
        chembl_id="CHEMBL2163791",
        allow_network=False,
    )
    assert vasicine["medchem_grade"] == "CLEAN_LEAD"
    assert vasicine["pains_alert_count"] == 0
    assert vasicine["brenk_alert_count"] == 0
    assert vasicine["bbb_permeant_heuristic"] is True

    # Naphthoquinone (plumbagin) & catechol flavonoid (quercetin) must honestly flag PAINS_WATCH
    plumbagin = screen_compound_medchem(
        "plumbagin",
        "CC1=CC(=O)C2=C(C1=O)C=CC=C2O",
        chembl_id="CHEMBL295316",
        allow_network=False,
    )
    assert plumbagin["medchem_grade"] == "PAINS_WATCH"
    assert plumbagin["pains_alert_count"] >= 1

    quercetin = screen_compound_medchem(
        "quercetin",
        "O=C1C(O)=C(C2=CC(O)=C(O)C=C2)OC3=CC(O)=CC(O)=C13",
        allow_network=False,
    )
    assert quercetin["medchem_grade"] == "PAINS_WATCH"
    assert quercetin["pains_alert_count"] >= 1

    protopine = screen_compound_medchem(
        "protopine",
        "CN1CCc2cc3c(cc2C(=O)Cc2cc4c(cc2C1)OCO4)OCO3",
        chembl_id="CHEMBL486179",
        allow_network=False,
    )
    assert protopine["medchem_grade"] == "CLEAN_LEAD"
    assert protopine["pains_alert_count"] == 0
    assert protopine["bbb_permeant_heuristic"] is True
    assert protopine["chembl_bioactivity"] is not None
    assert protopine["chembl_bioactivity"]["max_pchembl"] >= 7.0

    embelin = screen_compound_medchem(
        "embelin",
        "CCCCCCCCCCCC1=C(O)C(=O)C=C(O)C1=O",
        chembl_id="CHEMBL221137",
        allow_network=False,
    )
    assert embelin["medchem_grade"] == "PAINS_WATCH"
    assert embelin["pains_alert_count"] >= 1
    assert embelin["chembl_bioactivity"] is not None
    assert embelin["chembl_bioactivity"]["human_hits_pchembl_gte5"] >= 200


def test_rdkit_langali_colchicine_enol_ether_demethylation() -> None:
    """Verify RDKit enol_ether_demethylation for Lāṅgalī Śodhana (colchicine → colchiceine, ΔMW = -14.027 Da)."""
    verifier = ChemoVerifier()
    art = verifier.verify_shodhana_hydrolysis(
        parent_name="colchicine",
        parent_smiles="COc1cc2c(c(OC)c1OC)-c1ccc(OC)c(=O)cc1[C@@H](NC(C)=O)CC2",
        product_name="colchiceine",
        product_smiles="COc1cc2c(c(OC)c1OC)-c1ccc(=O)c(O)cc1[C@@H](NC(C)=O)CC2",
    )
    assert art.status.value == "PASSED"
    assert art.payload["hydrolysis_confirmed"] is True
    assert art.payload["transformation_type"] == "enol_ether_demethylation"
    assert abs(art.payload["molecular_weight_loss_da"] - 14.027) < 0.05
    assert art.payload["methoxy_groups_hydrolyzed"] == 1
    assert art.payload["hydroxyl_groups_gained"] == 1


def test_rdkit_jayapala_pma_diester_hydrolysis_and_wave5_medchem() -> None:
    """Verify 5th RDKit Śodhana mechanism (Jayapāla PMA → phorbol, ΔMW = -252.40 Da) & Wave 5 live ChEMBL triage."""
    verifier = ChemoVerifier()
    art = verifier.verify_shodhana_hydrolysis(
        parent_name="phorbol_12_myristate_13_acetate",
        parent_smiles="CCCCCCCCCCCCCC(=O)OC1C(C2(C(C=C(CC3(C2C=C(C3=O)C)O)CO)C4C1(C4(C)C)OC(=O)C)O)C",
        product_name="phorbol",
        product_smiles="CC1C(C2(C(C2(C)C)C3C1(C4C=C(C(=O)C4(CC(=C3)CO)O)C)O)O)O",
    )
    assert art.status.value == "PASSED"
    assert art.payload["hydrolysis_confirmed"] is True
    assert art.payload["transformation_type"] == "ester_hydrolysis"
    assert abs(art.payload["molecular_weight_loss_da"] - 252.398) < 0.1
    assert art.payload["ester_groups_hydrolyzed"] == 2
    assert art.payload["hydroxyl_groups_gained"] == 2

    oleanolic = screen_compound_medchem(
        "oleanolic_acid",
        "CC1(CCC2(CCC3(C(=CCC4C3(CCC5C4(CCC(C5(C)C)O)C)C)C2C1)C)C(=O)O)C",
        chembl_id="CHEMBL168",
        allow_network=False,
    )
    assert oleanolic["pains_alert_count"] == 0
    assert oleanolic["chembl_bioactivity"] is not None
    assert oleanolic["chembl_bioactivity"]["max_pchembl"] >= 8.0

    loturine = screen_compound_medchem(
        "loturine",
        "CC1=NC=CC2=C1NC3=CC=CC=C23",
        chembl_id="CHEMBL12014",
        allow_network=False,
    )
    assert loturine["medchem_grade"] == "CLEAN_LEAD"
    assert loturine["pains_alert_count"] == 0
    assert loturine["chembl_bioactivity"] is not None
    assert loturine["chembl_bioactivity"]["max_pchembl"] >= 7.5


def test_rdkit_karavira_oleandrin_hydrolysis_and_wave6_medchem() -> None:
    """Verify 6th RDKit Śodhana mechanism (Karavīra oleandrin → deacetyloleandrin) & Wave 6 ChEMBL triage."""
    verifier = ChemoVerifier()
    art = verifier.verify_shodhana_hydrolysis(
        parent_name="oleandrin",
        parent_smiles="CC1C(C(CC(O1)OC2CCC3(C(C2)CCC4C3CCC5(C4(CC(C5C6=CC(=O)OC6)OC(=O)C)O)C)C)OC)O",
        product_name="deacetyloleandrin",
        product_smiles="CC1C(C(CC(O1)OC2CCC3(C(C2)CCC4C3CCC5(C4(CC(C5C6=CC(=O)OC6)O)O)C)C)OC)O",
    )
    assert art.status.value == "PASSED"
    assert art.payload["hydrolysis_confirmed"] is True
    assert art.payload["transformation_type"] == "ester_hydrolysis"
    assert abs(art.payload["molecular_weight_loss_da"] - 42.037) < 0.05
    assert art.payload["ester_groups_hydrolyzed"] == 1
    assert art.payload["hydroxyl_groups_gained"] == 1

    apigenin = screen_compound_medchem(
        "apigenin",
        "C1=CC(=CC=C1C2=CC(=O)C3=C(C=C(C=C3O2)O)O)O",
        chembl_id="CHEMBL28",
        allow_network=False,
    )
    assert apigenin["medchem_grade"] == "CLEAN_LEAD"
    assert apigenin["pains_alert_count"] == 0
    assert apigenin["brenk_alert_count"] == 0
    assert apigenin["chembl_bioactivity"] is not None
    assert apigenin["chembl_bioactivity"]["max_pchembl"] >= 7.9

    eucalyptol = screen_compound_medchem(
        "eucalyptol",
        "CC1(C2CCC(O1)(CC2)C)C",
        chembl_id="CHEMBL485259",
        allow_network=False,
    )
    assert eucalyptol["medchem_grade"] == "CLEAN_LEAD"
    assert eucalyptol["pains_alert_count"] == 0
    assert eucalyptol["chembl_bioactivity"] is not None
    assert eucalyptol["chembl_bioactivity"]["max_pchembl"] >= 7.5

    baicalein = screen_compound_medchem(
        "baicalein",
        "C1=CC=C(C=C1)C2=CC(=O)C3=C(O2)C=C(C(=C3O)O)O",
        chembl_id="CHEMBL8260",
        allow_network=False,
    )
    assert baicalein["medchem_grade"] == "PAINS_WATCH"
    assert baicalein["pains_alert_count"] >= 1
    assert baicalein["chembl_bioactivity"] is not None
    assert baicalein["chembl_bioactivity"]["max_pchembl"] >= 6.5


def test_rdkit_snuhi_ingenol_hydrolysis_and_shodhana_atlas() -> None:
    """Verify 7th RDKit Śodhana (Snuhī ingenol_mebutate → ingenol), 7-mechanism atlas, & Wave 7 medchem."""
    from verifiers.chemo.shodhana_atlas import build_shodhana_chemistry_atlas

    verifier = ChemoVerifier()
    art = verifier.verify_shodhana_hydrolysis(
        parent_name="ingenol_mebutate",
        parent_smiles="CC=C(C)C(=O)OC1C(=CC23C1(C(C(=CC(C2=O)C4C(C4(C)C)CC3C)CO)O)O)C",
        product_name="ingenol",
        product_smiles="CC1CC2C(C2(C)C)C3C=C(C(C4(C1(C3=O)C=C(C4O)C)O)O)CO",
    )
    assert art.status.value == "PASSED"
    assert art.payload["hydrolysis_confirmed"] is True
    assert art.payload["transformation_type"] == "ester_hydrolysis"
    assert abs(art.payload["molecular_weight_loss_da"] - 82.102) < 0.05
    assert art.payload["ester_groups_hydrolyzed"] == 1
    assert art.payload["hydroxyl_groups_gained"] == 1

    atlas = build_shodhana_chemistry_atlas()
    assert atlas["all_verified"] is True
    assert atlas["mechanisms_verified"] == 21
    assert atlas["mechanisms_total"] == 21
    assert atlas["reaction_classes_total"] == 6
    assert atlas["transformation_class_counts"]["ester_hydrolysis"] == 9
    assert atlas["transformation_class_counts"]["thermal_decarboxylation"] == 2
    assert atlas["transformation_class_counts"]["enol_ether_demethylation"] == 1
    assert atlas["transformation_class_counts"]["acetal_deglycosylation"] == 6
    assert atlas["transformation_class_counts"]["ether_ring_opening_isomerization"] == 1
    assert atlas["transformation_class_counts"]["thioglycoside_isothiocyanate_activation"] == 2

    resveratrol = screen_compound_medchem(
        "resveratrol",
        "C1=CC(=CC=C1C=CC2=CC(=CC(=C2)O)O)O",
        chembl_id="CHEMBL165",
        allow_network=False,
    )
    assert resveratrol["medchem_grade"] == "CLEAN_LEAD"
    assert resveratrol["pains_alert_count"] == 0
    assert resveratrol["chembl_bioactivity"] is not None
    assert resveratrol["chembl_bioactivity"]["max_pchembl"] >= 9.0

    lapachol = screen_compound_medchem(
        "lapachol",
        "CC(=CCC1=C(C2=CC=CC=C2C(=O)C1=O)O)C",
        chembl_id="CHEMBL15193",
        allow_network=False,
    )
    assert lapachol["medchem_grade"] == "PAINS_WATCH"
    assert lapachol["pains_alert_count"] >= 1

    dasamula = optimize_minimal_cocktail(
        "Complete 10-Root Daśamūla",
        ["bilva", "syonaka", "gambhari", "patala", "agnimantha", "salaparni", "prsniparni", "brhati", "kantakari", "goksura"],
        coverage_threshold=0.85,
    )
    assert len(dasamula["minimal_cocktail"]) <= 5
    assert dasamula["herb_reduction_pct"] >= 50.0
    assert dasamula["target_coverage_ratio"] >= 0.90
    assert dasamula["cross_herb_synergy_edge_lift"] >= 45


def test_wave8_vijaya_arka_shodhana_and_cocktails() -> None:
    """Verify 8th & 9th RDKit Śodhana transforms (Vijayā decarboxylation & Arka acetal deglycosylation), Wave 8 medchem & ablations."""
    verifier = ChemoVerifier()
    vijaya_art = verifier.verify_shodhana_hydrolysis(
        parent_name="cannabidiolic_acid",
        parent_smiles="CCCCCC1=CC(=C(C(=C1C(=O)O)O)C2C=C(CCC2C(=C)C)C)O",
        product_name="cannabidiol",
        product_smiles="CCCCCC1=CC(=C(C(=C1)O)C2C=C(CCC2C(=C)C)C)O",
    )
    assert vijaya_art.status.value == "PASSED"
    assert vijaya_art.payload["transformation_type"] == "thermal_decarboxylation"
    assert abs(vijaya_art.payload["molecular_weight_loss_da"] - 44.009) < 0.05
    assert vijaya_art.payload["carboxyl_groups_removed"] == 1

    arka_art = verifier.verify_shodhana_hydrolysis(
        parent_name="calotropin",
        parent_smiles="CC1CC(C2(C(O1)OC3CC4CCC5C(C4(CC3O2)C=O)CCC6(C5(CCC6C7=CC(=O)OC7)O)C)O)O",
        product_name="calotropagenin",
        product_smiles="CC12CCC3C(C1(CCC2C4=CC(=O)OC4)O)CCC5C3(CC(C(C5)O)O)C=O",
    )
    assert arka_art.status.value == "PASSED"
    assert arka_art.payload["transformation_type"] == "acetal_deglycosylation"
    assert abs(arka_art.payload["molecular_weight_loss_da"] - 128.127) < 0.1
    assert arka_art.payload["acetal_groups_cleaved"] == 2

    cbd = screen_compound_medchem(
        "cannabidiol",
        "CCCCCC1=CC(=C(C(=C1)O)C2C=C(CCC2C(=C)C)C)O",
        chembl_id="CHEMBL190461",
        allow_network=False,
    )
    assert cbd["medchem_grade"] == "CLEAN_LEAD"
    assert cbd["pains_alert_count"] == 0
    assert cbd["chembl_bioactivity"] is not None
    assert cbd["chembl_bioactivity"]["max_pchembl"] >= 10.0

    reserpine = screen_compound_medchem(
        "reserpine",
        "COC1C(CC2CN3CCC4=C(C3CC2C1C(=O)OC)NC5=C4C=CC(=C5)OC)OC(=O)C6=CC(=C(C(=C6)OC)OC)OC",
        chembl_id="CHEMBL772",
        allow_network=False,
    )
    assert reserpine["medchem_grade"] == "PAINS_WATCH"
    assert reserpine["chembl_bioactivity"] is not None
    assert reserpine["chembl_bioactivity"]["max_pchembl"] >= 8.2

    catur = optimize_minimal_cocktail("Complete 4/4 Caturjātaka", ["tvak", "ela", "tejapatra", "nagakesara"], coverage_threshold=0.85)
    assert len(catur["minimal_cocktail"]) == 4  # structurally irreducible!
    panca = optimize_minimal_cocktail("Complete 5/5 Pañcakola", ["pippali", "cavya", "citraka", "sunthi", "marica"], coverage_threshold=0.85)
    assert len(panca["minimal_cocktail"]) <= 3
    assert panca["target_coverage_ratio"] == 1.0


def test_wave9_kupilu_isomerization_parasika_and_cocktails() -> None:
    """Verify 10th & 11th RDKit Śodhana transforms (5th class ether_ring_opening_isomerization for Kupīlu + Pārasīka Yavānī hydrolysis), Wave 9 medchem & cocktails."""
    verifier = ChemoVerifier()
    kupilu_art = verifier.verify_shodhana_hydrolysis(
        parent_name="strychnine",
        parent_smiles="O=C1CC2OCC=C3CN4CCC56c7ccccc7N1C5C2C3CC46",
        product_name="isostrychnine",
        product_smiles="O=C1CC=C2C3CC4N(CCC45c4ccccc4N1C25)CC3=CCO",
    )
    assert kupilu_art.status.value == "PASSED"
    assert kupilu_art.payload["transformation_type"] == "ether_ring_opening_isomerization"
    assert abs(kupilu_art.payload["molecular_weight_loss_da"]) < 0.05
    assert kupilu_art.payload["rings_opened"] == 1
    assert kupilu_art.payload["hydroxyl_groups_gained"] >= 1

    parasika_art = verifier.verify_shodhana_hydrolysis(
        parent_name="scopolamine",
        parent_smiles="CN1C2CC(CC1C3C2O3)OC(=O)C(CO)C4=CC=CC=C4",
        product_name="scopine",
        product_smiles="CN1C2CC(CC1C3C2O3)O",
    )
    assert parasika_art.status.value == "PASSED"
    assert parasika_art.payload["transformation_type"] == "ester_hydrolysis"
    assert abs(parasika_art.payload["molecular_weight_loss_da"] - 148.161) < 0.05
    assert parasika_art.payload["ester_groups_hydrolyzed"] == 1

    nuciferine = screen_compound_medchem(
        "nuciferine",
        "CN1CCc2cc(OC)c(OC)c-3c2C1Cc1ccccc-31",
        chembl_id="CHEMBL464529",
        allow_network=False,
    )
    assert nuciferine["medchem_grade"] == "CLEAN_LEAD"
    assert nuciferine["pains_alert_count"] == 0
    assert nuciferine["chembl_bioactivity"] is not None
    assert nuciferine["chembl_bioactivity"]["max_pchembl"] >= 7.5

    myricetin = screen_compound_medchem(
        "myricetin",
        "O=c1c(O)c(-c2cc(O)c(O)c(O)c2)oc2cc(O)cc(O)c12",
        chembl_id="CHEMBL164",
        allow_network=False,
    )
    assert myricetin["medchem_grade"] == "PAINS_WATCH"
    assert myricetin["pains_alert_count"] >= 1
    assert myricetin["chembl_bioactivity"] is not None
    assert myricetin["chembl_bioactivity"]["max_pchembl"] >= 9.5

    hingu7 = optimize_minimal_cocktail(
        "Complete 7-Herb Hiṅgvaṣṭaka",
        ["hingu", "yavani", "jiraka", "krsnajiraka", "pippali", "marica", "sunthi"],
        coverage_threshold=0.85,
    )
    assert len(hingu7["minimal_cocktail"]) <= 4
    assert hingu7["herb_reduction_pct"] >= 40.0
    patola5 = optimize_minimal_cocktail(
        "Paṭolādi Gaṇa",
        ["patola", "katuki", "candana", "patha", "guduci"],
        coverage_threshold=0.85,
    )
    assert len(patola5["minimal_cocktail"]) <= 3
    assert patola5["minimal_ppi_edges"] >= 28


def test_wave10_danti_kakamaci_shodhana_and_cocktails() -> None:
    """Verify 12th & 13th RDKit Śodhana transforms (Dantī ester hydrolysis & Kākamācī triple-acetal deglycosylation), Wave 10 medchem & 40-cocktail compression."""
    verifier = ChemoVerifier()
    danti_art = verifier.verify_shodhana_hydrolysis(
        parent_name="12_deoxyphorbol_13_acetate",
        parent_smiles="CC(=O)O[C@@]12C[C@@H](C)[C@@]3(O)[C@@H](C=C(CO)C[C@]4(O)C(=O)C(C)=C[C@@H]34)[C@@H]1C2(C)C",
        product_name="12_deoxyphorbol",
        product_smiles="CC1CC2(C(C2(C)C)C3C1(C4C=C(C(=O)C4(CC(=C3)CO)O)C)O)O",
    )
    assert danti_art.status.value == "PASSED"
    assert danti_art.payload["transformation_type"] == "ester_hydrolysis"
    assert abs(danti_art.payload["molecular_weight_loss_da"] - 42.037) < 0.05
    assert danti_art.payload["ester_groups_hydrolyzed"] == 1

    kakamaci_art = verifier.verify_shodhana_hydrolysis(
        parent_name="solamargine",
        parent_smiles="C[C@@H]1CC[C@@]2(NC1)O[C@H]1C[C@H]3[C@@H]4CC=C5C[C@@H](O[C@@H]6O[C@H](CO)[C@@H](O[C@@H]7O[C@@H](C)[C@H](O)[C@@H](O)[C@H]7O)[C@H](O)[C@H]6O[C@@H]6O[C@@H](C)[C@H](O)[C@@H](O)[C@H]6O)CC[C@]5(C)[C@H]4CC[C@]3(C)[C@H]1[C@@H]2C",
        product_name="solasodine",
        product_smiles="C[C@@H]1CC[C@@]2(NC1)O[C@H]1C[C@H]3[C@@H]4CC=C5C[C@@H](O)CC[C@]5(C)[C@H]4CC[C@]3(C)[C@H]1[C@@H]2C",
    )
    assert kakamaci_art.status.value == "PASSED"
    assert kakamaci_art.payload["transformation_type"] == "acetal_deglycosylation"
    assert abs(kakamaci_art.payload["molecular_weight_loss_da"] - 454.425) < 0.2
    assert kakamaci_art.payload["acetal_groups_cleaved"] == 3

    genistein = screen_compound_medchem(
        "genistein",
        "O=c1c(-c2ccc(O)cc2)coc2cc(O)cc(O)c12",
        chembl_id="CHEMBL44",
        allow_network=False,
    )
    assert genistein["medchem_grade"] == "CLEAN_LEAD"
    assert genistein["pains_alert_count"] == 0
    assert genistein["chembl_bioactivity"] is not None
    assert genistein["chembl_bioactivity"]["max_pchembl"] >= 8.8

    wedelo = screen_compound_medchem(
        "wedelolactone",
        "COc1cc(O)c2c(c1)oc(=O)c1c3cc(O)c(O)cc3oc21",
        chembl_id="CHEMBL97453",
        allow_network=False,
    )
    assert wedelo["medchem_grade"] == "PAINS_WATCH"
    assert wedelo["pains_alert_count"] >= 1
    assert wedelo["chembl_bioactivity"] is not None
    assert wedelo["chembl_bioactivity"]["max_pchembl"] >= 6.2

    kanc = optimize_minimal_cocktail(
        "Kāñcanāra Guggulu",
        ["kancanara", "guggulu", "haritaki", "bibhitaka", "amalaki", "sunthi", "marica", "pippali"],
        coverage_threshold=0.85,
    )
    assert len(kanc["minimal_cocktail"]) <= 3
    assert kanc["herb_reduction_pct"] >= 60.0
    tali = optimize_minimal_cocktail(
        "Tālīsādi Cūrṇa",
        ["talisapatra", "marica", "sunthi", "pippali", "tvak", "ela"],
        coverage_threshold=0.85,
    )
    assert len(tali["minimal_cocktail"]) <= 3
    assert tali["herb_reduction_pct"] >= 50.0


def test_wave11_puga_katphala_shodhana_and_cocktails() -> None:
    """Verify 14th & 15th RDKit Śodhana transforms (Pūga arecoline ester hydrolysis & Kaṭphala myricitrin→myricetin deglycosylation bioactivation), Wave 11 medchem & 44-cocktail compression."""
    verifier = ChemoVerifier()
    puga_art = verifier.verify_shodhana_hydrolysis(
        parent_name="arecoline",
        parent_smiles="CN1CCC=C(C1)C(=O)OC",
        product_name="arecaidine",
        product_smiles="CN1CCC=C(C1)C(=O)O",
    )
    assert puga_art.status.value == "PASSED"
    assert puga_art.payload["transformation_type"] == "ester_hydrolysis"
    assert abs(puga_art.payload["molecular_weight_loss_da"] - 14.027) < 0.05
    assert puga_art.payload["ester_groups_hydrolyzed"] == 1

    katphala_art = verifier.verify_shodhana_hydrolysis(
        parent_name="myricitrin",
        parent_smiles="CC1C(C(C(C(O1)OC2=C(OC3=CC(=CC(=C3C2=O)O)O)C4=CC(=C(C(=C4)O)O)O)O)O)O",
        product_name="myricetin",
        product_smiles="C1=C(C=C(C(=C1O)O)O)C2=C(C(=O)C3=C(C=C(C=C3O2)O)O)O",
    )
    assert katphala_art.status.value == "PASSED"
    assert katphala_art.payload["transformation_type"] == "acetal_deglycosylation"
    assert abs(katphala_art.payload["molecular_weight_loss_da"] - 146.142) < 0.1
    assert katphala_art.payload["acetal_groups_cleaved"] == 1

    bergapten = screen_compound_medchem(
        "bergapten",
        "COC1=C2C=COC2=CC3=C1C=CC(=O)O3",
        chembl_id="CHEMBL24171",
        allow_network=False,
    )
    assert bergapten["medchem_grade"] == "CLEAN_LEAD"
    assert bergapten["pains_alert_count"] == 0
    assert bergapten["chembl_bioactivity"] is not None
    assert bergapten["chembl_bioactivity"]["max_pchembl"] >= 7.2

    ellagic = screen_compound_medchem(
        "ellagic_acid",
        "C1=C2C3=C(C(=C1O)O)OC(=O)C4=CC(=C(C(=C43)OC2=O)O)O",
        chembl_id="CHEMBL6246",
        allow_network=False,
    )
    assert ellagic["medchem_grade"] == "PAINS_WATCH"
    assert ellagic["pains_alert_count"] >= 1
    assert ellagic["chembl_bioactivity"] is not None
    assert ellagic["chembl_bioactivity"]["max_pchembl"] >= 7.6

    varunadi = optimize_minimal_cocktail(
        "Varuṇādi Gaṇa",
        ["varuna", "satavari", "citraka", "bilva", "murva", "pasanabheda"],
        coverage_threshold=0.85,
    )
    assert len(varunadi["minimal_cocktail"]) <= 4
    assert varunadi["minimal_ppi_edges"] >= 44
    kapittha = optimize_minimal_cocktail(
        "Kapittha–Jambū–Bilva Atīsāra",
        ["kapittha", "jambu", "bilva", "yavani", "dadima"],
        coverage_threshold=0.85,
    )
    assert len(kapittha["minimal_cocktail"]) <= 3
    assert kapittha["herb_reduction_pct"] >= 40.0


def test_wave12_varahi_mandukaparni_shodhana_and_cocktails() -> None:
    """Verify 16th & 17th RDKit Śodhana transforms (Vārāhīkanda dioscin→diosgenin & Maṇḍūkaparṇī asiaticoside→asiatic_acid 3rd bio-activation), Wave 12 ChEMBL v37 medchem & cocktails."""
    verifier = ChemoVerifier()
    varahi_art = verifier.verify_shodhana_hydrolysis(
        parent_name="dioscin",
        parent_smiles="CC1CCC2(C(C3C(O2)CC4C3(CCC5C4CC=C6C5(CCC(C6)OC7C(C(C(C(O7)CO)OC8C(C(C(C(O8)C)O)O)O)O)OC9C(C(C(C(O9)C)O)O)O)C)C)C)OC1",
        product_name="diosgenin",
        product_smiles="CC1CCC2(C(C3C(O2)CC4C3(CCC5C4CC=C6C5(CCC(C6)O)C)C)C)OC1",
    )
    assert varahi_art.status.value == "PASSED"
    assert varahi_art.payload["transformation_type"] == "acetal_deglycosylation"
    assert abs(varahi_art.payload["molecular_weight_loss_da"] - 454.425) < 0.05

    manduka_art = verifier.verify_shodhana_hydrolysis(
        parent_name="asiaticoside",
        parent_smiles="CC1CCC2(CCC3(C(=CCC4C3(CCC5C4(CC(C(C5(C)CO)O)O)C)C)C2C1C)C)C(=O)OC6C(C(C(C(O6)COC7C(C(C(C(O7)CO)OC8C(C(C(C(O8)C)O)O)O)O)O)O)O)O",
        product_name="asiatic_acid",
        product_smiles="CC1CCC2(CCC3(C(=CCC4C3(CCC5C4(CC(C(C5(C)CO)O)O)C)C)C2C1C)C)C(=O)O",
    )
    assert manduka_art.status.value == "PASSED"
    assert manduka_art.payload["transformation_type"] == "ester_hydrolysis"
    assert abs(manduka_art.payload["molecular_weight_loss_da"] - 470.424) < 0.05

    karanjin = screen_compound_medchem(
        "karanjin",
        "COC1=C(OC2=C(C1=O)C=CC3=C2C=CO3)C4=CC=CC=C4",
        chembl_id="CHEMBL208484",
        allow_network=False,
    )
    assert karanjin["medchem_grade"] == "CLEAN_LEAD"
    assert karanjin["pains_alert_count"] == 0
    assert karanjin["chembl_bioactivity"] is not None
    assert karanjin["chembl_bioactivity"]["max_pchembl"] >= 7.5

    hispidulin = screen_compound_medchem(
        "hispidulin",
        "COC1=C(C2=C(C=C1O)OC(=CC2=O)C3=CC=C(C=C3)O)O",
        chembl_id="CHEMBL293776",
        allow_network=False,
    )
    assert hispidulin["medchem_grade"] == "CLEAN_LEAD"
    assert hispidulin["pains_alert_count"] == 0
    assert hispidulin["chembl_bioactivity"] is not None
    assert hispidulin["chembl_bioactivity"]["max_pchembl"] >= 6.6

    aragvadhadi = optimize_minimal_cocktail(
        "Āragvadhādi–Karañja Kuṣṭhaghna Core",
        ["karanja", "saptaparna", "patola", "nimba", "khadira", "tuvaraka"],
        coverage_threshold=0.85,
    )
    assert len(aragvadhadi["minimal_cocktail"]) <= 4
    assert aragvadhadi["target_coverage_ratio"] >= 0.90
    sahacaradi = optimize_minimal_cocktail(
        "Sahacarādi–Badara Vāta & Atisāra Core",
        ["sahacara", "devadaru", "sunthi", "amra", "badara", "dhataki"],
        coverage_threshold=0.85,
    )
    assert len(sahacaradi["minimal_cocktail"]) <= 4
    assert sahacaradi["cross_herb_synergy_edge_lift"] >= 40


def test_wave13_sarsapa_tila_shodhana_and_cocktails() -> None:
    """Verify 18th & 19th RDKit Śodhana/Saṃskāra transforms (6th class thioglycoside_isothiocyanate_activation & Tila Mūrcchana), Śirīṣa 0.05 nM F3 lead, and Wave 13 cocktails."""
    verifier = ChemoVerifier()
    sarsapa_art = verifier.verify_shodhana_hydrolysis(
        parent_name="sinigrin",
        parent_smiles="C=CCC(=NOS(=O)(=O)O)SC1C(C(C(C(O1)CO)O)O)O",
        product_name="allyl_isothiocyanate",
        product_smiles="C=CCN=C=S",
    )
    assert sarsapa_art.status.value == "PASSED"
    assert sarsapa_art.payload["transformation_type"] == "thioglycoside_isothiocyanate_activation"
    assert abs(sarsapa_art.payload["molecular_weight_loss_da"] - 260.220) < 0.05
    assert sarsapa_art.payload["thioglycoside_groups_cleaved"] == 1
    assert sarsapa_art.payload["isothiocyanate_groups_formed"] == 1

    tila_art = verifier.verify_shodhana_hydrolysis(
        parent_name="sesamolin",
        parent_smiles="C1C2C(COC2OC3=CC4=C(C=C3)OCO4)C(O1)C5=CC6=C(C=C5)OCO6",
        product_name="sesamol",
        product_smiles="C1OC2=C(O1)C=C(C=C2)O",
    )
    assert tila_art.status.value == "PASSED"
    assert tila_art.payload["transformation_type"] == "acetal_deglycosylation"
    assert abs(tila_art.payload["molecular_weight_loss_da"] - 232.235) < 0.05

    echinocystic = screen_compound_medchem(
        "echinocystic_acid",
        "CC1(CCC2(C(C1)C3=CCC4C5(CCC(C(C5CCC4(C3(CC2O)C)C)(C)C)O)C)C(=O)O)C",
        chembl_id="CHEMBL230128",
        allow_network=False,
    )
    assert echinocystic["medchem_grade"] == "CLEAN_LEAD"
    assert echinocystic["pains_alert_count"] == 0
    assert echinocystic["chembl_bioactivity"] is not None
    assert echinocystic["chembl_bioactivity"]["max_pchembl"] >= 10.2

    sirisadi = optimize_minimal_cocktail(
        "Śirīṣādi Viṣaghna Antivenom Core",
        ["sirisa", "haridra", "manjistha", "pippali", "yastimadhu", "karanja"],
        coverage_threshold=0.85,
    )
    assert len(sirisadi["minimal_cocktail"]) <= 3
    assert sirisadi["herb_reduction_pct"] >= 50.0
    kulattha = optimize_minimal_cocktail(
        "Kulattha–Yava–Mudga–Bhūmyāmalakī Aśmarī-Yakṛt Core",
        ["kulattha", "yava", "mudga", "bhumyamalaki", "pasanabheda", "goksura"],
        coverage_threshold=0.85,
    )
    assert len(kulattha["minimal_cocktail"]) <= 3
    assert kulattha["cross_herb_synergy_edge_lift"] >= 25


def test_wave14_mulaka_matulunga_shodhana_and_pancavalkala() -> None:
    """Verify 20th & 21st RDKit Śodhana/Saṃskāra transforms (Mūlaka glucoraphenin→sulforaphene & Mātuluṅga naringin→naringenin >1,700x bio-activation), erysodine QED 0.910, and Complete 5/5 Pañcavalkala cocktail."""
    verifier = ChemoVerifier()
    mulaka_art = verifier.verify_shodhana_hydrolysis(
        parent_name="glucoraphenin",
        parent_smiles="CS(=O)C=CCCC(=NOS(=O)(=O)O)SC1OC(CO)C(O)C(O)C1O",
        product_name="sulforaphene",
        product_smiles="CS(=O)C=CCCN=C=S",
    )
    assert mulaka_art.status.value == "PASSED"
    assert mulaka_art.payload["transformation_type"] == "thioglycoside_isothiocyanate_activation"
    assert abs(mulaka_art.payload["molecular_weight_loss_da"] - 260.220) < 0.05
    assert mulaka_art.payload["thioglycoside_groups_cleaved"] == 1
    assert mulaka_art.payload["isothiocyanate_groups_formed"] == 1

    matulunga_art = verifier.verify_shodhana_hydrolysis(
        parent_name="naringin",
        parent_smiles="CC1OC(OC2C(Oc3cc(O)c4c(c3)OC(c3ccc(O)cc3)CC4=O)OC(CO)C(O)C2O)C(O)C(O)C1O",
        product_name="naringenin",
        product_smiles="O=C1CC(c2ccc(O)cc2)Oc2cc(O)cc(O)c21",
    )
    assert matulunga_art.status.value == "PASSED"
    assert matulunga_art.payload["transformation_type"] == "acetal_deglycosylation"
    assert abs(matulunga_art.payload["molecular_weight_loss_da"] - 308.283) < 0.05

    naringenin = screen_compound_medchem(
        "naringenin",
        "O=C1CC(c2ccc(O)cc2)Oc2cc(O)cc(O)c21",
        chembl_id="CHEMBL9352",
        allow_network=False,
    )
    assert naringenin["medchem_grade"] == "CLEAN_LEAD"
    assert naringenin["pains_alert_count"] == 0
    assert naringenin["chembl_bioactivity"] is not None
    assert naringenin["chembl_bioactivity"]["max_pchembl"] >= 8.5

    erysodine = screen_compound_medchem(
        "erysodine",
        "COc1cc2c(cc1O)CCN1CC=C3C=CC(OC)CC321",
        chembl_id="CHEMBL446533",
        allow_network=False,
    )
    assert erysodine["medchem_grade"] == "CLEAN_LEAD"
    assert erysodine["pains_alert_count"] == 0
    assert erysodine["qed"] >= 0.90
    assert erysodine["chembl_bioactivity"] is not None
    assert erysodine["chembl_bioactivity"]["max_pchembl"] >= 7.3

    gossypol = screen_compound_medchem(
        "gossypol",
        "Cc1cc2c(C(C)C)c(O)c(O)c(C=O)c2c(O)c1-c1c(C)cc2c(C(C)C)c(O)c(O)c(C=O)c2c1O",
        chembl_id="CHEMBL51483",
        allow_network=False,
    )
    assert gossypol["medchem_grade"] == "PAINS_WATCH"
    assert gossypol["pains_alert_count"] >= 1

    pancavalkala = optimize_minimal_cocktail(
        "Complete 5-Bark Pañcavalkala Vraṇa Core",
        ["nyagrodha", "udumbara", "asvattha", "plaksa", "parisa"],
        coverage_threshold=0.85,
    )
    assert len(pancavalkala["minimal_cocktail"]) <= 2
    assert pancavalkala["herb_reduction_pct"] >= 60.0
    assert pancavalkala["target_coverage_ratio"] >= 0.90


def test_lean4_benchmark_audit_harness() -> None:
    """Verify the 180-task Engine A Sanskrit-to-Lean4 JSONL benchmark passes all static verifier checks."""
    from evals import run_lean4_benchmark_audit

    audit = run_lean4_benchmark_audit(verify_lake_build=False)
    assert audit["total_tasks"] == 180
    assert audit["passed_tasks"] == 180
    assert audit["failed_tasks"] == 0
    assert audit["pass_rate"] == 1.0
    assert audit["zero_sorry_verified"] is True
    assert audit["unique_theorems"] == 180


def test_fisher_exact_enrichment_pvalue() -> None:
    """Strongly co-occurring herb pair yields tiny p-value; independent expectation does not."""
    p_enriched = fisher_exact_enrichment_pvalue(n_total=20000, count_a=50, count_b=40, count_ab=10)
    assert p_enriched < 1e-10
    p_random = fisher_exact_enrichment_pvalue(n_total=1000, count_a=200, count_b=200, count_ab=40)
    assert p_random > 0.4


def test_delta_t_curve_fit_handles_sparse_store(tmp_path: Path) -> None:
    with KnowledgeGraphStore(tmp_path / "empty_dt.db") as store:
        report = fit_delta_t_curve_from_store(store)
        assert report["fit_available"] is False
        assert report["eclipse_count"] == 0


def test_corpus_miner_and_ledger_persistence(tmp_path: Path) -> None:
    from verifiers.chemo.shodhana_atlas import build_shodhana_chemistry_atlas

    mining = run_corpus_mining_and_cocktail_optimization(tmp_path / "mining")
    assert (tmp_path / "mining" / "wave2_mining_report.json").exists()
    assert len(mining["minimal_synergistic_cocktails"]) >= 56
    assert mining["corpus_mining"]["total_text_units_scanned"] >= 65000
    assert mining["corpus_mining"]["fdr_01_significant_pairs"] >= 1650
    assert mining["corpus_mining"]["fdr_01_significant_indications"] >= 5
    assert mining["corpus_mining"]["fdr_05_significant_indications"] >= 18

    db_path = tmp_path / "ledger_test.db"
    with KnowledgeGraphStore(db_path) as store:
        p2 = run_phase2_pipeline(store, allow_network_ppi=False)
        assert p2["formulations_admitted"] == 112
        assert p2["exit_gate_passed"] is True

        atlas = build_shodhana_chemistry_atlas()
        ledger_out = build_and_persist_discovery_ledger(
            store,
            ranked_dossiers=p2["ranked_dossiers"],
            mining_report=mining,
            shodhana_atlas=atlas,
            ledger_dir=tmp_path / "ledger",
        )
        assert ledger_out["total_discoveries"] >= 115
        assert (tmp_path / "ledger" / "DISCOVERY_LEDGER.md").exists()
        assert (tmp_path / "ledger" / "discoveries.json").exists()

        # Verify SQLite persistence and tier filtering
        stored = store.list_discovery_ledger()
        assert len(stored) == ledger_out["total_discoveries"]
        tier1 = store.list_discovery_ledger(
            value_tier=DiscoveryValueTier.TIER_1_HIGH_COMMERCIAL_IP.value
        )
        assert len(tier1) >= 70
        assert stored[0]["composite_value_index"] >= stored[-1]["composite_value_index"]

        # Verify SQLite CHECK constraint rejects invalid value_tier
        with pytest.raises(sqlite3.IntegrityError):
            store.upsert_discovery_ledger_entry(
                {
                    "discovery_id": "bad_tier_entry",
                    "claim_id": None,
                    "wave": "Wave 14",
                    "engine": "B1",
                    "title": "Invalid tier test",
                    "value_tier": "INVALID_TIER",
                    "academic_prestige_score": 5.0,
                    "scientific_novelty_score": 5.0,
                    "commercial_ip_score": 5.0,
                    "epistemic_confidence": 0.5,
                    "composite_value_index": 50.0,
                    "value_thesis": "This should fail SQLite CHECK constraint.",
                    "monetization_or_publication_path": "None.",
                    "next_validation_milestone": "None.",
                    "evidence_summary": "None.",
                    "provenance_digest": "a" * 64,
                }
            )

        parsed_json = json.loads((tmp_path / "ledger" / "discoveries.json").read_text(encoding="utf-8"))
        assert parsed_json["total_discoveries"] == ledger_out["total_discoveries"]
