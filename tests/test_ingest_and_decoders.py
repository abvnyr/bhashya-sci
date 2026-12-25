"""Tests for transliteration, Kaṭapayādi/Bhūtasaṅkhyā decoders, sandhi, and corpus registry."""

from __future__ import annotations

import math

from corpora.ingest import (
    CorpusRegistry,
    decode_bhutasankhya,
    decode_katapayadi,
    iast_to_slp1,
    segment_and_tag_clauses,
    slp1_to_iast,
    split_external_sandhi,
)
from schemas.provenance import EpistemicTag


def test_iast_slp1_roundtrip() -> None:
    samples = [
        "āryabhaṭīyaṃ bhāṣyam",
        "śārṅgadharasaṃhitā",
        "brāhmasphuṭasiddhāntaḥ",
        "vatsanābhaśodhanaṃ",
        "caturthāvaśeṣaḥ",
    ]
    for s in samples:
        slp1 = iast_to_slp1(s)
        back = slp1_to_iast(slp1)
        assert back == s


def test_katapayadi_kerala_school_controls() -> None:
    # 1. Start of Kollam Era (825 CE) Kali day chronogram: ācāryavāgabhedyā -> 1434160
    kollam = decode_katapayadi("ācāryavāgabhedyā", verse_ref="Kerala chronogram")
    assert kollam.decoded_value == 1434160

    # 2. Yuktidīpikā (Śaṅkara Vāriyar) sine coefficient: vidvān -> 44
    vidvan = decode_katapayadi("vidvān", verse_ref="Yuktidīpikā II.437")
    assert vidvan.decoded_value == 44

    # 3. Sadratnamālā (Śaṅkaravarman, 1819 CE): π * 10^17 = 314159265358979324
    # bhadrāmbuddhisiddhajanmagaṇitaśraddhā sma yad bhūpagīḥ
    pi_17 = decode_katapayadi(
        "bhadrāmbuddhisiddhajanmagaṇitaśraddhā sma yad bhūpagīḥ",
        verse_ref="Sadratnamālā 3.3",
    )
    assert pi_17.decoded_value == 314159265358979324
    approx_pi = int(pi_17.decoded_value) / 1e17
    assert math.isclose(approx_pi, math.pi, rel_tol=1e-16)


def test_bhutasankhya_madhava_pi() -> None:
    # Mādhava's celebrated circumference for diameter 9 * 10^11:
    # vibudha(33) netra(2) gaja(8) ahi(8) hutāśana(3) tri(3) guṇa(3) veda(4) bha(27) vāraṇa(8) bāhavaḥ(2)
    tokens = [
        "vibudha",
        "netra",
        "gaja",
        "ahi",
        "hutāśana",
        "tri",
        "guṇa",
        "veda",
        "bha",
        "vāraṇa",
        "bāhavaḥ",
    ]
    decoded = decode_bhutasankhya(tokens, verse_ref="Kriyākramakarī / Mādhava")
    assert decoded.decoded_value == 2827433388233
    pi_est = int(decoded.decoded_value) / 9e11
    assert abs(pi_est - math.pi) < 1e-10


def test_sandhi_and_non_destructive_clause_tagging() -> None:
    tokens = split_external_sandhi("vyāsaparidhi^varga-mūla")
    assert "vyāsa" in tokens
    assert "paridhi" in tokens
    assert "varga" in tokens
    assert "mūla" in tokens

    passage = "praṇamya gaṇeśam । haridrā kvāthaḥ caturthāvaśeṣaḥ loha pātre"
    clauses = segment_and_tag_clauses(passage, prefix="p1")
    # Invariant 2: ritual opening is tagged RITUAL_SYMBOLIC_FRAME, NEVER silently deleted
    assert len(clauses) == 2
    assert clauses[0].epistemic_tag == EpistemicTag.RITUAL_SYMBOLIC_FRAME
    assert clauses[0].preserved_context_note is not None
    assert clauses[1].epistemic_tag == EpistemicTag.OBSERVABLE_VARIABLE


def test_corpus_registry_loads_phase1_and_phase2_tracks() -> None:
    reg = CorpusRegistry.load()
    assert len(reg.corpora) >= 15
    assert reg.get("aryabhatiya_gretil") is not None
    assert reg.get("jpl_de440_de441_ephemeris") is not None
    assert reg.get("caraka_samhita") is not None
    assert reg.get("imppat_database") is not None
    assert len(reg.by_track("A1")) >= 5
    assert len(reg.by_track("B1")) >= 6
