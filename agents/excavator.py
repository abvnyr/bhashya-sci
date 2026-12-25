"""Excavator Agent: Ingests transliterated corpora, splits sandhi, links commentaries, tags clauses."""

from __future__ import annotations

from typing import Literal

from pydantic import BaseModel, ConfigDict, Field

from corpora.ingest.sandhi import segment_and_tag_clauses, split_external_sandhi
from corpora.ingest.transliteration import iast_to_slp1, slp1_to_iast
from schemas.provenance import CommentaryLayer, EpistemicTag, TaggedClause, TextEncoding


class RawPassageInput(BaseModel):
    """Transliterated primary passage + commentarial halo fed into the Excavator."""

    model_config = ConfigDict(extra="forbid")

    passage_id: str = Field(min_length=2)
    engine: Literal["A1", "A2", "B1", "B2"]
    corpus_id: str = Field(min_length=2)
    critical_edition: str = Field(min_length=4)
    verse_or_folio_ref: str = Field(min_length=1)
    source_text: str = Field(min_length=3)
    source_encoding: TextEncoding = TextEncoding.IAST
    commentaries: list[CommentaryLayer] = Field(default_factory=list)
    root_only_justification: str | None = None


class ExcavatedPassage(BaseModel):
    """Structured Excavator output with sandhi tokens, clause tags, and scientific density."""

    model_config = ConfigDict(extra="forbid")

    raw: RawPassageInput
    normalized_iast: str
    normalized_slp1: str
    sandhi_tokens: list[str]
    clauses: list[TaggedClause]
    primary_epistemic_tag: EpistemicTag
    scientific_density_score: float = Field(ge=0.0, le=1.0)
    should_branch: bool


class ExcavatorAgent:
    """Normalizes transliterated Sanskrit/Malayalam text and scores scientific node density."""

    SCIENTIFIC_TAGS: frozenset[EpistemicTag] = frozenset(
        {
            EpistemicTag.FORMAL_DERIVATION,
            EpistemicTag.OBSERVABLE_VARIABLE,
            EpistemicTag.EMPIRICAL_HEURISTIC,
            EpistemicTag.THEORETICAL_MODEL,
        }
    )

    def excavate(self, passage: RawPassageInput, *, branch_threshold: float = 0.25) -> ExcavatedPassage:
        if passage.source_encoding == TextEncoding.SLP1:
            norm_iast = slp1_to_iast(passage.source_text)
            norm_slp1 = passage.source_text
        else:
            norm_iast = passage.source_text
            norm_slp1 = iast_to_slp1(passage.source_text)

        tokens = split_external_sandhi(norm_iast)
        clauses = list(segment_and_tag_clauses(norm_iast, prefix=passage.passage_id))

        scientific_clauses = [c for c in clauses if c.epistemic_tag in self.SCIENTIFIC_TAGS]
        density = round(len(scientific_clauses) / max(1, len(clauses)), 4)

        # Select primary epistemic tag by priority (never promote ritual over formal/observable)
        priority = [
            EpistemicTag.FORMAL_DERIVATION,
            EpistemicTag.OBSERVABLE_VARIABLE,
            EpistemicTag.THEORETICAL_MODEL,
            EpistemicTag.EMPIRICAL_HEURISTIC,
            EpistemicTag.RITUAL_SYMBOLIC_FRAME,
        ]
        present_tags = {c.epistemic_tag for c in clauses}
        primary_tag = next(t for t in priority if t in present_tags)

        return ExcavatedPassage(
            raw=passage,
            normalized_iast=norm_iast,
            normalized_slp1=norm_slp1,
            sandhi_tokens=tokens,
            clauses=clauses,
            primary_epistemic_tag=primary_tag,
            scientific_density_score=density,
            should_branch=(density >= branch_threshold) and (primary_tag != EpistemicTag.RITUAL_SYMBOLIC_FRAME),
        )
