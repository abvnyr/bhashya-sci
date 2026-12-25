"""Smoke and functional tests for Lean 4, SymPy, NASA JPL DE440, and RDKit/Chemo verifiers."""

from __future__ import annotations

import pytest

from schemas.math_astro import EclipseKind, IndianCalendarEra, ObserverLocation
from schemas.pharmacology import (
    ProcessOperation,
    ProtocolEdge,
    ProtocolGraph,
    ProtocolNode,
    ThermalRegime,
    VesselMaterial,
)
from schemas.provenance import VerifierStatus
from verifiers.chemo import ChemoVerifier, PubChemConnector, lookup_nighantu_resolution
from verifiers.ephemeris import (
    KOLLAM_EPOCH_JD,
    KOLLAM_EPOCH_KALI_DAY,
    EphemerisVerifier,
    era_year_to_ce,
    iso_utc_to_jd,
    jd_to_kali_ahargana,
    kali_ahargana_to_jd,
)
from verifiers.lean4 import Lean4Verifier, SymPyVerifier


def test_lean4_project_build_and_anti_cheat_scanner() -> None:
    verifier = Lean4Verifier()
    build_art = verifier.build_project()
    assert build_art.status == VerifierStatus.PASSED, build_art.payload

    # Valid standalone Lean 4 theorem compiles cleanly
    valid_art = verifier.verify_source(
        "theorem add_zero_right (n : Nat) : n + 0 = n := by rfl\n",
        module_name="SmokeAddZero",
    )
    assert valid_art.status == VerifierStatus.PASSED

    # Sorry cheat is rejected before invocation
    sorry_art = verifier.verify_source(
        "theorem fake_riemann : 1 = 2 := by sorry\n",
        module_name="FakeSorry",
    )
    assert sorry_art.status == VerifierStatus.FAILED
    assert "sorry_placeholder" in sorry_art.payload["forbidden_tokens"]

    # Type-incorrect theorem fails Lean compilation
    bad_art = verifier.verify_source(
        "theorem bad_arith : 1 + 1 = 3 := by rfl\n",
        module_name="BadArith",
    )
    assert bad_art.status == VerifierStatus.FAILED


def test_sympy_verifier_identities() -> None:
    sym = SymPyVerifier()
    good = sym.verify_identity(
        "(a**2 - N*b**2)*(c**2 - N*d**2)",
        "(a*c + N*b*d)**2 - N*(a*d + b*c)**2",
        variables=["N", "a", "b", "c", "d"],
    )
    assert good.status == VerifierStatus.PASSED

    bad = sym.verify_identity("x**2 + 1", "(x + 1)**2", variables=["x"])
    assert bad.status == VerifierStatus.FAILED


def test_indian_calendar_converters() -> None:
    # Kollam epoch Kali day 1434160 -> JD 2022625.5 (Aug 25, 825 CE Julian)
    jd = kali_ahargana_to_jd(KOLLAM_EPOCH_KALI_DAY)
    assert jd == pytest.approx(KOLLAM_EPOCH_JD)
    assert jd_to_kali_ahargana(jd) == pytest.approx(KOLLAM_EPOCH_KALI_DAY)

    assert era_year_to_ce(IndianCalendarEra.SAKA, 1790, "elapsed", "śrāvaṇa") == 1868
    assert era_year_to_ce(IndianCalendarEra.SAKA, 1501, "elapsed", "māgha") == 1580
    assert era_year_to_ce(IndianCalendarEra.VIKRAMA, 2000, "elapsed", "śrāvaṇa") == 1943
    assert era_year_to_ce(IndianCalendarEra.KOLLAM, 1, "elapsed", "chingam") == 825


def test_jpl_de440_ephemeris_real_eclipses_and_negative_control() -> None:
    eph = EphemerisVerifier()

    # 1. Great Indian Total Solar Eclipse of Aug 18, 1868 observed at Guntur (helium discovery eclipse!)
    guntur = ObserverLocation(name="Guntur, India", latitude_deg=16.3067, longitude_deg=80.4365)
    art_1868 = eph.verify_eclipse(
        target_jd=iso_utc_to_jd("1868-08-18T05:15:00Z"),
        kind=EclipseKind.SOLAR_TOTAL,
        observer=guntur,
        kernel="de440s.bsp",
    )
    assert art_1868.status == VerifierStatus.PASSED, art_1868.payload
    assert art_1868.payload["min_separation_deg"] < 0.15

    # 2. Historical Total Lunar Eclipse of 1580-02-10 (proleptic Gregorian) via DE440 at Ujjain
    ujjain = ObserverLocation(name="Ujjain, India", latitude_deg=23.1765, longitude_deg=75.7885)
    art_1580 = eph.verify_eclipse(
        target_jd=iso_utc_to_jd("1580-02-10T22:00:00Z"),
        kind=EclipseKind.LUNAR_TOTAL,
        observer=ujjain,
        kernel="de440.bsp",
    )
    assert art_1580.status == VerifierStatus.PASSED, art_1580.payload

    # 3. Negative control: ordinary non-eclipse day (2024-06-15) MUST FAIL
    bogus = eph.verify_eclipse(
        target_jd=iso_utc_to_jd("2024-06-15T12:00:00Z"),
        kind=EclipseKind.SOLAR_TOTAL,
        observer=ujjain,
        kernel="de440s.bsp",
    )
    assert bogus.status == VerifierStatus.FAILED


def test_chemo_rdkit_shodhana_hydrolysis_and_ppi_network() -> None:
    chemo = ChemoVerifier()

    # Verify Śodhana de-esterification: aconitine (diester) -> benzoylaconine (monoester)
    aconitine = "CCN1CC2(CCC(C34C2C(C(C31)C5(CC(C6CC4C5(C6OC(=O)C7=CC=CC=C7)OC(=O)C)OC)O)OC)OC)COC"
    benzoylaconine = "CCN1CC2(CCC(C34C2C(C(C31)C5(CC(C6CC4C5(C6OC(=O)C7=CC=CC=C7)O)OC)O)OC)OC)COC"
    art_hyd = chemo.verify_shodhana_hydrolysis(
        parent_name="aconitine",
        parent_smiles=aconitine,
        product_name="benzoylaconine",
        product_smiles=benzoylaconine,
    )
    assert art_hyd.status == VerifierStatus.PASSED, art_hyd.payload
    assert art_hyd.payload["ester_groups_hydrolyzed"] == 1
    assert 41.0 < art_hyd.payload["molecular_weight_loss_da"] < 43.0

    # Verify uncertainty-propagated protocol network for Brāhmī + Pippalī
    brahmi = lookup_nighantu_resolution("brāhmī")
    pippali = lookup_nighantu_resolution("pippalī")
    assert brahmi is not None and pippali is not None
    pg = ProtocolGraph(
        protocol_id="proto-smoke-brahmi",
        formulation_name_iast="brāhmī-ghṛta",
        formulation_class="Ghṛta",
        species_resolutions=(brahmi, pippali),
        nodes=(
            ProtocolNode(
                node_id="s1",
                operation=ProcessOperation.CLEAN_SORT,
                description="Clean and juice Brāhmī.",
                input_materials=("brāhmī",),
                vessel=VesselMaterial.STONE_KHALVA,
                output_state_label="svarasa",
            ),
            ProtocolNode(
                node_id="s2",
                operation=ProcessOperation.LIPID_INFUSION_SNEHAPAKA,
                description="Infuse in ghṛta with pippalī.",
                input_materials=("svarasa", "pippalī"),
                solvent_or_medium="ghṛta",
                vessel=VesselMaterial.IRON_LOHA,
                thermal=ThermalRegime(intensity="mild_mridu"),
                carrier_anupana="ghṛta",
                output_state_label="brahmi_ghrta",
            ),
        ),
        edges=(ProtocolEdge(source_node_id="s1", target_node_id="s2", material_transferred="svarasa"),),
        dosage_and_condition="10 g twice daily",
    )
    net_art = chemo.verify_protocol_network(pg, allow_network_ppi=False)
    assert net_art.status == VerifierStatus.PASSED
    assert net_art.payload["ppi_edge_count"] >= 2
    assert net_art.payload["uncertainty_bounds"] == [0.4, 0.6]

    # Verify PubChem connector offline fallback + live API compatibility
    pubchem = PubChemConnector()
    curc_seed = pubchem.fetch_compound_by_name("curcumin", allow_network=False)
    assert curc_seed is not None and curc_seed["pubchem_cid"] == 969516
