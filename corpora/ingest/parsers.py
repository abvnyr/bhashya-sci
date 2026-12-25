"""Parsers for real digitized Sanskrit corpora: GRETIL TEI/HTML and DCS CoNLL-U files."""

from __future__ import annotations

import re
from html import unescape
from pathlib import Path
from typing import Any

from pydantic import BaseModel, ConfigDict, Field


class GretilVerse(BaseModel):
    """A single verse extracted from a GRETIL HTML/TEI transformation."""

    model_config = ConfigDict(frozen=True)

    verse_id: str
    raw_text: str
    cleaned_iast: str


class DcsSentence(BaseModel):
    """A lemmatized, sandhi-split sentence extracted from a DCS CoNLL-U file."""

    model_config = ConfigDict(frozen=True)

    source_file: str
    sent_id: str
    text: str
    lemmas: tuple[str, ...] = ()
    tokens: tuple[str, ...] = ()
    metadata: dict[str, Any] = Field(default_factory=dict)


def clean_gretil_markup(text: str) -> str:
    """Remove GRETIL inline morph/sandhi sigils (%, @, #, $, //, /) while preserving IAST."""
    cleaned = re.sub(r"[%@#$]", "", text)
    cleaned = cleaned.replace("//", " ॥ ").replace("/", " । ")
    return re.sub(r"\s+", " ", cleaned).strip()


def parse_gretil_html_verses(path: str | Path, id_pattern: str = r"^[A-Z]{2,5}_\d+\.\d+") -> list[GretilVerse]:
    """Parse verse-indexed GRETIL HTML transformations (e.g. Āryabhaṭīya `AB_2.21`)."""
    raw_html = Path(path).read_text(encoding="utf-8", errors="replace")
    txt = re.sub(r"<br\s*/?>", "\n", raw_html)
    txt = re.sub(r"</p>|</div>|</tr>|</li>", "\n", txt)
    txt = re.sub(r"<[^>]+>", " ", txt)
    txt = unescape(txt)
    lines = [re.sub(r"\s+", " ", ln).strip() for ln in txt.splitlines() if ln.strip()]

    id_re = re.compile(id_pattern)
    verses: list[GretilVerse] = []
    buffer: list[str] = []
    for ln in lines:
        if id_re.match(ln):
            vid = ln.split()[0]
            if buffer:
                joined = " ".join(buffer[-3:])
                verses.append(
                    GretilVerse(
                        verse_id=vid,
                        raw_text=joined,
                        cleaned_iast=clean_gretil_markup(joined),
                    )
                )
            buffer = []
        else:
            if not ln.startswith(("GRETIL", "Licence", "Header", "Input", "Data entry")):
                buffer.append(ln)
    return verses


def extract_gretil_commentary_snippet(path: str | Path, keyword: str, window_chars: int = 360) -> str | None:
    """Locate a matching commentarial span in a GRETIL commentary file (e.g. Bhāskara I)."""
    raw_html = Path(path).read_text(encoding="utf-8", errors="replace")
    txt = re.sub(r"<[^>]+>", " ", raw_html)
    txt = re.sub(r"\s+", " ", unescape(txt))
    idx = txt.lower().find(keyword.lower())
    if idx == -1:
        return None
    start = max(0, idx - 60)
    end = min(len(txt), idx + window_chars)
    return clean_gretil_markup(txt[start:end])


def parse_dcs_conllu(path: str | Path) -> list[DcsSentence]:
    """Parse a Digital Corpus of Sanskrit (DCS) CoNLL-U file into DcsSentence records."""
    p = Path(path)
    content = p.read_text(encoding="utf-8", errors="replace")
    blocks = [b.strip() for b in content.split("\n\n") if b.strip()]
    sentences: list[DcsSentence] = []

    for idx, block in enumerate(blocks, start=1):
        meta: dict[str, Any] = {}
        text = ""
        sent_id = f"{p.stem}:{idx}"
        tokens: list[str] = []
        lemmas: list[str] = []

        for line in block.splitlines():
            if line.startswith("# "):
                rest = line[2:]
                if " = " in rest:
                    k, v = rest.split(" = ", 1)
                    k = k.strip()
                    v = v.strip()
                    if k == "text":
                        text = v
                    elif k in ("sent_id", "sent_counter"):
                        sent_id = v
                    else:
                        meta[k] = v
            elif not line.startswith("#"):
                cols = line.split("\t")
                if len(cols) >= 3 and cols[0].isdigit():
                    tokens.append(cols[1])
                    lemmas.append(cols[2])

        if text or tokens:
            sentences.append(
                DcsSentence(
                    source_file=p.name,
                    sent_id=sent_id,
                    text=text or " ".join(tokens),
                    tokens=tuple(tokens),
                    lemmas=tuple(lemmas),
                    metadata=meta,
                )
            )
    return sentences
