"""Deterministic Sanskrit sandhi splitting, compound decomposition, and clause tagging helpers."""

from __future__ import annotations

import re

from corpora.ingest.transliteration import iast_to_slp1, slp1_to_iast
from schemas.provenance import EpistemicTag, TaggedClause

# High-frequency scientific/technical Sanskrit lexicon stems (IAST/SLP1) for deterministic decomposition
TECHNICAL_STEMS_SLP1: frozenset[str] = frozenset(
    {
        # Mathematics / Astronomy
        "vyAsa", "pariDi", "jyA", "kojyA", "utkramajyA", "cApa", "Danus", "varga", "mUla",
        "Gana", "kzetra", "triBuja", "caturBuja", "karRa", "bAhu", "kowi", "graha", "grahaRa",
        "sUrya", "candra", "rAhu", "ketu", "tithi", "tiTi", "nakzatra", "ahargaRa", "yuga",
        "kali", "Saka", "kollam", "parikarman", "kuwwaka", "cakravAla", "saMkalita", "SreQI",
        # Ethnopharmacology / Pharmaceutics
        "kvATa", "cUrRa", "Gfta", "tEla", "Asava", "arizwa", "leha", "avaleha", "guwikA",
        "vaTI", "kalka", "svarasa", "hima", "PARwa", "SoDana", "mAraRa", "Bavana", "BAvanA",
        "pAka", "puwa", "anupAna", "saMskAra", "dravya", "rasa", "guRa", "vIrya", "vipAka",
        "vatsanABa", "brAhmI", "triPawu", "trikawu", "triPalA", "guggulu", "haridrA",
        "pippalI", "marica", "SuRWI", "maDu", "godugDa", "gomUtra", "tAmra", "loha", "mft",
        "pAtra", "agni", "manda", "maDyama", "tIvra", "yAma", "pala", "karza", "prasTa",
    }
)

_RITUAL_MARKERS = (
    "namaḥ",
    "namo",
    "praṇamya",
    "oṃ",
    "svasti",
    "maṅgala",
    "mantra",
    "devatā",
    "gaṇeśa",
    "brahmaṇe",
    "śivāya",
    "vande",
)

_FORMAL_DERIVATION_MARKERS = (
    "vyāsa",
    "paridhi",
    "jyā",
    "cāpa",
    "varga",
    "mūla",
    "śreḍhī",
    "saṅkalita",
    "kuṭṭaka",
    "yukti",
    "anupāta",
    "kṣetra",
    "karṇa",
    "bhuja",
    "koṭi",
    "bhāgahāra",
    "guṇana",
)

_OBSERVABLE_VARIABLE_MARKERS = (
    "pala",
    "karṣa",
    "prastha",
    "yāma",
    "ghaṭikā",
    "pātra",
    "loha",
    "tāmra",
    "mṛt",
    "godugdha",
    "gomūtra",
    "ghṛta",
    "taila",
    "kvātha",
    "śodhana",
    "bhāvanā",
    "puṭa",
    "caturthāvaśeṣa",
    "aṣṭamāvaśeṣa",
    "grahaṇa",
    "sparśa",
    "mokṣa",
    "madhyama",
)

_THEORETICAL_MODEL_MARKERS = (
    "doṣa",
    "vāta",
    "pitta",
    "kapha",
    "vīrya",
    "vipāka",
    "prabhāva",
    "mandocca",
    "śīghrocca",
    "paridhi-vṛtta",
    "prativṛtta",
)


def split_external_sandhi(iast_text: str) -> list[str]:
    """Perform rule-based external sandhi splitting for common Sanskrit scientific prose/verse.

    Handles GRETIL caret-marked sandhi (`^`), hyphenated compounds, and common
    savarṇadīrgha / guṇa / visarga-o junctions against known technical stems.
    """
    # Respect explicit GRETIL/DCS sandhi splitters first
    normalized = iast_text.replace("^", " ").replace("।", " ").replace("॥", " ")
    raw_tokens = [tok.strip(".,;:()[]\"'") for tok in re.split(r"[\s\-]+", normalized) if tok.strip()]

    result: list[str] = []
    for tok in raw_tokens:
        slp1 = iast_to_slp1(tok)
        # Attempt deterministic 2-part compound/sandhi split when both halves are known stems
        split_pair = _try_stem_split(slp1)
        if split_pair is not None:
            result.extend(slp1_to_iast(part) for part in split_pair)
        else:
            result.append(tok)
    return result


def _try_stem_split(slp1_word: str) -> tuple[str, str] | None:
    if len(slp1_word) < 6 or slp1_word in TECHNICAL_STEMS_SLP1:
        return None
    # Direct samāsa concatenation
    for i in range(3, len(slp1_word) - 2):
        left, right = slp1_word[:i], slp1_word[i:]
        if left in TECHNICAL_STEMS_SLP1 and right in TECHNICAL_STEMS_SLP1:
            return (left, right)
        # Savarṇadīrgha a + a -> A
        if slp1_word[i] == "A":
            left_a = slp1_word[:i] + "a"
            right_a = "a" + slp1_word[i + 1 :]
            if left_a in TECHNICAL_STEMS_SLP1 and right_a in TECHNICAL_STEMS_SLP1:
                return (left_a, right_a)
        # Guṇa a + i -> e, a + u -> o
        if slp1_word[i] == "e":
            left_a = slp1_word[:i] + "a"
            right_i = "i" + slp1_word[i + 1 :]
            if left_a in TECHNICAL_STEMS_SLP1 and right_i in TECHNICAL_STEMS_SLP1:
                return (left_a, right_i)
        if slp1_word[i] == "o":
            left_a = slp1_word[:i] + "a"
            right_u = "u" + slp1_word[i + 1 :]
            if left_a in TECHNICAL_STEMS_SLP1 and right_u in TECHNICAL_STEMS_SLP1:
                return (left_a, right_u)
    return None


def classify_clause_epistemic_tag(iast_clause: str) -> EpistemicTag:
    """Assign a deterministic baseline EpistemicTag (Invariant 2) to an extracted clause."""
    lowered = iast_clause.lower()
    if any(m in lowered for m in _RITUAL_MARKERS):
        return EpistemicTag.RITUAL_SYMBOLIC_FRAME
    if any(m in lowered for m in _FORMAL_DERIVATION_MARKERS):
        return EpistemicTag.FORMAL_DERIVATION
    if any(m in lowered for m in _OBSERVABLE_VARIABLE_MARKERS):
        return EpistemicTag.OBSERVABLE_VARIABLE
    if any(m in lowered for m in _THEORETICAL_MODEL_MARKERS):
        return EpistemicTag.THEORETICAL_MODEL
    return EpistemicTag.EMPIRICAL_HEURISTIC


def segment_and_tag_clauses(raw_iast: str, prefix: str = "clause") -> tuple[TaggedClause, ...]:
    """Split a verse/passage into non-empty clauses and assign clause-level epistemic tags.

    Preserves every clause (including ritual/symbolic framing) without deletion.
    """
    parts = [
        p.strip()
        for p in re.split(r"[।॥;\n]+|(?:\s*\|\|\s*)|(?:\s*\|\s*)", raw_iast)
        if p.strip()
    ]
    if not parts:
        parts = [raw_iast.strip()]

    clauses: list[TaggedClause] = []
    for idx, part in enumerate(parts, start=1):
        tag = classify_clause_epistemic_tag(part)
        note = (
            "Preserved non-modern frame; retained for context auditing per Invariant 2."
            if tag == EpistemicTag.RITUAL_SYMBOLIC_FRAME
            else None
        )
        clauses.append(
            TaggedClause(
                clause_id=f"{prefix}_{idx}",
                raw_text=part,
                normalized_iast=part,
                epistemic_tag=tag,
                preserved_context_note=note,
            )
        )
    return tuple(clauses)
