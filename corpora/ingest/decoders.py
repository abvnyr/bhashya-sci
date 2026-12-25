"""Classical Indian numeric verse decoders: Kaṭapayādi and Bhūtasaṅkhyā."""

from __future__ import annotations

import re

from corpora.ingest.transliteration import iast_to_slp1
from schemas.math_astro import DecodedQuantity, NumericEncodingKind

# SLP1 consonant -> Kaṭapayādi digit (Kerala School convention)
# k(1) K(2) g(3) G(4) N(5) c(6) C(7) j(8) J(9) Y(0)
# w(1) W(2) q(3) Q(4) R(5) t(6) T(7) d(8) D(9) n(0)
# p(1) P(2) b(3) B(4) m(5)
# y(1) r(2) l(3) v(4) S(5) z(6) s(7) h(8) L(9)
KATAPAYADI_SLP1: dict[str, int] = {
    "k": 1, "K": 2, "g": 3, "G": 4, "N": 5, "c": 6, "C": 7, "j": 8, "J": 9, "Y": 0,
    "w": 1, "W": 2, "q": 3, "Q": 4, "R": 5, "t": 6, "T": 7, "d": 8, "D": 9, "n": 0,
    "p": 1, "P": 2, "b": 3, "B": 4, "m": 5,
    "y": 1, "r": 2, "l": 3, "v": 4, "S": 5, "z": 6, "s": 7, "h": 8, "L": 9,
}

SLP1_VOWELS: frozenset[str] = frozenset("aAiIuUfFxXeEoO")
SLP1_CONSONANTS: frozenset[str] = frozenset(KATAPAYADI_SLP1.keys())

# Canonical Bhūtasaṅkhyā (word-numeral) dictionary in SLP1 stems/forms.
# Covers standard Siddhānta and Kerala School astronomical/mathematical verses.
BHUTASANKHYA_SLP1: dict[str, int] = {
    # 0
    "SUnya": 0, "Ka": 0, "gagana": 0, "ambara": 0, "AkASa": 0, "viyat": 0, "vyoman": 0, "Bindu": 0, "bindu": 0, "pUrRa": 0, "aBra": 0, "ananta": 0,
    # 1
    "eka": 1, "candra": 1, "indu": 1, "SaSin": 1, "SaSi": 1, "BU": 1, "BUmi": 1, "mahI": 1, "ku": 1, "rUpa": 1, "rUpA": 1, "pitAmaha": 1, "Adi": 1, "tanu": 1,
    # 2
    "dvi": 2, "yama": 2, "yamala": 2, "aSvin": 2, "aSvi": 2, "netra": 2, "akzi": 2, "nayana": 2, "locana": 2, "bAhu": 2, "bAhavaH": 2, "kara": 2, "pakza": 2, "dasra": 2, "yuga": 2, "yugala": 2, "dvaya": 2,
    # 3
    "tri": 3, "rAma": 3, "guRa": 3, "triguRa": 3, "loka": 3, "agni": 3, "anala": 3, "vahni": 3, "hutASana": 3, "pAvaka": 3, "dahana": 3, "kAla": 3, "pura": 3, "SikhI": 3,
    # 4
    "catur": 4, "veda": 4, "Sruti": 4, "abDi": 4, "samudra": 4, "sAgara": 4, "jalADi": 4, "arRava": 4, "yugAni": 4, "kfta": 4, "ASrama": 4, "varRa": 4, "diS": 4,
    # 5
    "paYca": 5, "bARa": 5, "izu": 5, "Sara": 5, "sAyaka": 5, "BUta": 5, "indriya": 5, "arTa": 5, "prARa": 5, "pARqava": 5, "tattva": 5,
    # 6
    "zaw": 6, "rasa": 6, "ftu": 6, "aNga": 6, "tarka": 6, "darSana": 6, "kAraka": 6, "mAsArDa": 6, "ari": 6,
    # 7
    "sapta": 7, "fzi": 7, "muni": 7, "svara": 7, "adri": 7, "naga": 7, "SEla": 7, "parvata": 7, "aSva": 7, "turaga": 7, "vAjin": 7, "dvIpa": 7, "DAtu": 7,
    # 8
    "azwa": 8, "vasu": 8, "gaja": 8, "nAga": 8, "ahi": 8, "sarpa": 8, "vAraRa": 8, "kuYjara": 8, "dantin": 8, "danti": 8, "dik": 8, "maNgala": 8, "siddhi": 8,
    # 9
    "nava": 9, "nanda": 9, "aNka": 9, "graha": 9, "raNDra": 9, "Cidra": 9, "nidDi": 9, "niDi": 9, "go": 9,
    # 10+
    "daSa": 10, "diSa": 10, "ASa": 10, "avatAra": 10, "paNkti": 10,
    "rudra": 11, "Bava": 11, "Siva": 11, "ISa": 11, "hara": 11, "akzOhiRI": 11,
    "sUrya": 12, "arka": 12, "ravi": 12, "BAnu": 12, "AdityA": 12, "Aditya": 12, "mAsa": 12, "rASi": 12,
    "viSva": 13, "viSvedeva": 13, "kAma": 13, "atijagatI": 13,
    "manu": 14, "indra": 14, "vidyA": 14, "Buvana": 14,
    "tiTi": 15, "aha": 15, "dina": 15,
    "azwi": 16, "kalA": 16, "nfpa": 16, "BUpa": 16,
    "atyaZwi": 17,
    "Dfti": 18,
    "atiDfti": 19,
    "kfti": 20, "naKa": 20,
    "prakfti": 21,
    "Akfti": 22,
    "vikfti": 23,
    "jina": 24, "gAyatrI": 24, "siddha": 24,
    "tattvAni": 25,
    "utkfti": 26,
    "nakzatra": 27, "uqu": 27, "Ba": 27,
    "danta": 32, "rada": 32,
    "deva": 33, "sura": 33, "amara": 33, "vibuDa": 33,
}


def decode_katapayadi(
    phrase: str,
    *,
    is_slp1: bool = False,
    reverse_digits: bool = True,
    verse_ref: str = "unspecified",
    unit: str | None = None,
) -> DecodedQuantity:
    """Decode a Sanskrit/Malayalam Kaṭapayādi chronogram or numerical phrase.

    Implements the standard Kerala School rule:
    - Each syllable (consonant cluster + vowel) contributes ONLY the last consonant
      immediately preceding the vowel (`ajhalau na saṃyuktāḥ`).
    - A standalone initial vowel without preceding consonant encodes 0.
    - Pure word-final consonants without a following vowel (virāma/halanta, e.g. final `t`/`m`/`n`)
      and anusvāra/visarga (`M`/`H`) are ignored.
    - Digits are read right-to-left (`aṅkānāṃ vāmato gatiḥ`) when `reverse_digits=True`.
    """
    slp1 = phrase if is_slp1 else iast_to_slp1(phrase)
    # Strip punctuation and normalize whitespace; keep letters and spaces
    cleaned = re.sub(r"[^a-zA-Z\s]", "", slp1)

    digits: list[int] = []
    idx = 0
    n = len(cleaned)
    while idx < n:
        ch = cleaned[idx]
        if ch.isspace() or ch in ("M", "H"):
            idx += 1
            continue

        if ch in SLP1_VOWELS:
            # Standalone vowel (not preceded by a consonant in the same syllable) -> 0
            digits.append(0)
            idx += 1
            continue

        if ch in SLP1_CONSONANTS:
            # Collect contiguous consonant cluster (may cross word space only if sandhi-fused;
            # spaces separate words so halt cluster at space)
            cluster: list[str] = []
            while idx < n and cleaned[idx] in SLP1_CONSONANTS:
                cluster.append(cleaned[idx])
                idx += 1
            # Check if followed by a vowel -> syllable formed, take LAST consonant of cluster
            if idx < n and cleaned[idx] in SLP1_VOWELS:
                last_cons = cluster[-1]
                digits.append(KATAPAYADI_SLP1[last_cons])
                idx += 1  # consume vowel
            else:
                # Halanta / bare consonant not followed by vowel -> ignored in Kaṭapayādi
                continue
        else:
            idx += 1

    if not digits:
        raise ValueError(f"No Kaṭapayādi syllables found in phrase: '{phrase}'")

    ordered = list(reversed(digits)) if reverse_digits else digits
    value_int = int("".join(str(d) for d in ordered))
    return DecodedQuantity(
        raw_phrase=phrase,
        encoding=NumericEncodingKind.KATAPAYADI,
        decoded_value=value_int,
        unit=unit,
        verse_ref=verse_ref,
        notes=f"slp1='{cleaned.strip()}'; raw_digits={digits}; ordered={ordered}",
    )


def decode_bhutasankhya(
    tokens: list[str],
    *,
    is_slp1: bool = False,
    reverse_place_order: bool = True,
    verse_ref: str = "unspecified",
    unit: str | None = None,
) -> DecodedQuantity:
    """Decode a sequence of Bhūtasaṅkhyā word-numerals using right-to-left place order.

    Example (Mādhava's π circumference for diameter 9e11):
      ['vibudha', 'netra', 'gaja', 'ahi', 'hutāśana', 'triguṇa', 'veda', 'bhava', 'vāraṇa', 'bāhavaḥ']
      -> [33, 2, 8, 8, 3, 3, 4, 11, 8, 2]
      Wait: standard verse tokens ['vibudha'(33), 'netra'(2), 'gaja'(8), 'ahi'(8), 'hutāśana'(3),
      'tri'(3), 'guṇa'(3), 'veda'(4), 'bha'(27), 'vāraṇa'(8), 'bāhavaḥ'(2)]
      reversed -> '2' '8' '27' '4' '3' '3' '3' '8' '8' '2' '33' = 2827433388233!
    """
    if not tokens:
        raise ValueError("Bhūtasaṅkhyā token list cannot be empty.")

    values: list[int] = []
    unmatched: list[str] = []
    for raw_tok in tokens:
        slp1 = (raw_tok if is_slp1 else iast_to_slp1(raw_tok)).strip()
        slp1_clean = re.sub(r"[^a-zA-Z]", "", slp1)
        if slp1_clean in BHUTASANKHYA_SLP1:
            values.append(BHUTASANKHYA_SLP1[slp1_clean])
        elif slp1_clean.endswith(("H", "m", "M")) and slp1_clean[:-1] in BHUTASANKHYA_SLP1:
            values.append(BHUTASANKHYA_SLP1[slp1_clean[:-1]])
        else:
            unmatched.append(raw_tok)

    if unmatched:
        raise ValueError(f"Unrecognized Bhūtasaṅkhyā token(s): {unmatched}")

    ordered = list(reversed(values)) if reverse_place_order else values
    decoded_int = int("".join(str(v) for v in ordered))
    return DecodedQuantity(
        raw_phrase=" ".join(tokens),
        encoding=NumericEncodingKind.BHUTASANKHYA,
        decoded_value=decoded_int,
        unit=unit,
        verse_ref=verse_ref,
        notes=f"token_values={values}; ordered={ordered}",
    )
