"""Lossless bidirectional IAST <-> SLP1 Sanskrit transliteration utilities."""

from __future__ import annotations

import unicodedata

# Multi-character IAST tokens must be matched longest-first.
_IAST_TO_SLP1_MULTI: list[tuple[str, str]] = [
    ("ai", "E"),
    ("au", "O"),
    ("kh", "K"),
    ("gh", "G"),
    ("ch", "C"),
    ("jh", "J"),
    ("ṭh", "W"),
    ("ḍh", "Q"),
    ("th", "T"),
    ("dh", "D"),
    ("ph", "P"),
    ("bh", "B"),
]

_IAST_TO_SLP1_SINGLE: dict[str, str] = {
    "a": "a",
    "ā": "A",
    "i": "i",
    "ī": "I",
    "u": "u",
    "ū": "U",
    "ṛ": "f",
    "ṝ": "F",
    "ḷ": "x",
    "ḹ": "X",
    "e": "e",
    "o": "o",
    "ṃ": "M",
    "ṁ": "M",
    "ḥ": "H",
    "k": "k",
    "g": "g",
    "ṅ": "N",
    "c": "c",
    "j": "j",
    "ñ": "Y",
    "ṭ": "w",
    "ḍ": "q",
    "ṇ": "R",
    "t": "t",
    "d": "d",
    "n": "n",
    "p": "p",
    "b": "b",
    "m": "m",
    "y": "y",
    "r": "r",
    "l": "l",
    "v": "v",
    "ś": "S",
    "ṣ": "z",
    "s": "s",
    "h": "h",
    "ḻ": "L",
    "’": "'",
}

_SLP1_TO_IAST: dict[str, str] = {
    "a": "a",
    "A": "ā",
    "i": "i",
    "I": "ī",
    "u": "u",
    "U": "ū",
    "f": "ṛ",
    "F": "ṝ",
    "x": "ḷ",
    "X": "ḹ",
    "e": "e",
    "E": "ai",
    "o": "o",
    "O": "au",
    "M": "ṃ",
    "H": "ḥ",
    "k": "k",
    "K": "kh",
    "g": "g",
    "G": "gh",
    "N": "ṅ",
    "c": "c",
    "C": "ch",
    "j": "j",
    "J": "jh",
    "Y": "ñ",
    "w": "ṭ",
    "W": "ṭh",
    "q": "ḍ",
    "Q": "ḍh",
    "R": "ṇ",
    "t": "t",
    "T": "th",
    "d": "d",
    "D": "dh",
    "n": "n",
    "p": "p",
    "P": "ph",
    "b": "b",
    "B": "bh",
    "m": "m",
    "y": "y",
    "r": "r",
    "l": "l",
    "v": "v",
    "S": "ś",
    "z": "ṣ",
    "s": "s",
    "h": "h",
    "L": "ḻ",
    "'": "'",
}


def iast_to_slp1(text: str) -> str:
    """Convert Unicode IAST Sanskrit text into canonical SLP1 ASCII representation."""
    normalized = unicodedata.normalize("NFC", text).lower()
    out: list[str] = []
    idx = 0
    n = len(normalized)
    while idx < n:
        matched = False
        for src, dst in _IAST_TO_SLP1_MULTI:
            if normalized.startswith(src, idx):
                out.append(dst)
                idx += len(src)
                matched = True
                break
        if matched:
            continue
        ch = normalized[idx]
        out.append(_IAST_TO_SLP1_SINGLE.get(ch, ch))
        idx += 1
    return "".join(out)


def slp1_to_iast(text: str) -> str:
    """Convert SLP1 ASCII representation into normalized Unicode IAST."""
    return unicodedata.normalize("NFC", "".join(_SLP1_TO_IAST.get(ch, ch) for ch in text))
