"""Corpus ingestion, normalization, and decoding utilities."""

from corpora.ingest.decoders import decode_bhutasankhya, decode_katapayadi
from corpora.ingest.registry import CorpusEntry, CorpusRegistry
from corpora.ingest.sandhi import (
    classify_clause_epistemic_tag,
    segment_and_tag_clauses,
    split_external_sandhi,
)
from corpora.ingest.transliteration import iast_to_slp1, slp1_to_iast

__all__ = [
    "CorpusEntry",
    "CorpusRegistry",
    "classify_clause_epistemic_tag",
    "decode_bhutasankhya",
    "decode_katapayadi",
    "iast_to_slp1",
    "segment_and_tag_clauses",
    "slp1_to_iast",
    "split_external_sandhi",
]
