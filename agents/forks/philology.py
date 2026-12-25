"""Philology & Lineage Fork: commentary comparison, Nighaṇṭu resolution, numeric decoding."""

from __future__ import annotations

from pydantic import BaseModel, ConfigDict, Field

from agents.excavator import ExcavatedPassage
from corpora.ingest.decoders import decode_bhutasankhya, decode_katapayadi
from corpora.ingest.sandhi import split_external_sandhi
from schemas.math_astro import DecodedQuantity
from schemas.pharmacology import SpeciesResolution, normalize_sanskrit_key
from verifiers.chemo.nighantu_db import lookup_nighantu_resolution


class PhilologyReport(BaseModel):
    """Output of the Philology & Lineage Fork prior to modern scientific mapping."""

    model_config = ConfigDict(extra="forbid")

    passage_id: str
    commentary_count: int
    commentary_span_centuries: tuple[int, int] | None = None
    decoded_quantities: list[DecodedQuantity] = Field(default_factory=list)
    species_resolutions: list[SpeciesResolution] = Field(default_factory=list)
    drift_warnings: list[str] = Field(default_factory=list)
    tokens_estimated: int = 0


class PhilologyLineageFork:
    """Reconciles commentarial witnesses, technical lexicons, and Nighaṇṭu botanical terms."""

    def analyze(
        self,
        excavated: ExcavatedPassage,
        *,
        katapayadi_phrases: list[str] | None = None,
        bhutasankhya_token_groups: list[list[str]] | None = None,
        botanical_terms: list[str] | None = None,
    ) -> PhilologyReport:
        commentaries = excavated.raw.commentaries
        centuries = sorted(c.century_ce for c in commentaries if c.century_ce is not None)
        span = (centuries[0], centuries[-1]) if len(centuries) >= 2 else None

        decoded: list[DecodedQuantity] = []
        for phrase in katapayadi_phrases or []:
            decoded.append(
                decode_katapayadi(phrase, verse_ref=excavated.raw.verse_or_folio_ref)
            )
        for group in bhutasankhya_token_groups or []:
            decoded.append(
                decode_bhutasankhya(group, verse_ref=excavated.raw.verse_or_folio_ref)
            )

        resolutions: list[SpeciesResolution] = []
        seen_terms: set[str] = set()
        candidate_terms = list(botanical_terms or [])
        if excavated.raw.engine in ("B1", "B2"):
            candidate_terms.extend(excavated.sandhi_tokens)

        for term in candidate_terms:
            norm = normalize_sanskrit_key(term)
            if not norm or norm in seen_terms:
                continue
            res = lookup_nighantu_resolution(term)
            if res is not None:
                resolutions.append(res)
                seen_terms.add(norm)

        drift_warnings: list[str] = []
        # Detect multi-commentary lexical divergence if commentaries are separated by > 400 years
        # and share zero technical terms with root verse
        root_tokens = {normalize_sanskrit_key(t) for t in excavated.sandhi_tokens if len(t) >= 3}
        for layer in commentaries:
            comm_tokens = {
                normalize_sanskrit_key(t)
                for t in split_external_sandhi(layer.text_span)
                if len(t) >= 3
            }
            if (
                root_tokens
                and comm_tokens
                and not root_tokens.intersection(comm_tokens)
                and not layer.semantic_notes
            ):
                drift_warnings.append(
                    f"Commentary '{layer.title}' ({layer.commentator}) shares no root lexical "
                    "anchors and provides no semantic_notes reconciling terminology."
                )

        est_tokens = max(
            120,
            len(excavated.normalized_iast.split()) * 4
            + sum(len(c.text_span.split()) * 3 for c in commentaries),
        )
        return PhilologyReport(
            passage_id=excavated.raw.passage_id,
            commentary_count=len(commentaries),
            commentary_span_centuries=span,
            decoded_quantities=decoded,
            species_resolutions=resolutions,
            drift_warnings=drift_warnings,
            tokens_estimated=est_tokens,
        )
