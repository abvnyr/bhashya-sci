"""Corpus registry loader for Spine + Halo bundles."""

from __future__ import annotations

from pathlib import Path
from typing import Literal

import yaml
from pydantic import BaseModel, ConfigDict, Field

DEFAULT_REGISTRY_PATH = Path(__file__).resolve().parents[1] / "registry.yaml"


class CorpusEntry(BaseModel):
    """Single entry in corpora/registry.yaml."""

    model_config = ConfigDict(extra="allow")

    corpus_id: str = Field(min_length=2)
    track: Literal["A1", "A2", "B1", "B2"]
    role: Literal["spine", "commentarial_halo", "lexical_bridge", "modern_grounding"]
    title: str = Field(min_length=2)
    author: str = Field(min_length=2)
    language: str = Field(min_length=2)
    encoding: str = Field(min_length=2)
    source_url: str = Field(min_length=8)
    edition_basis: str = Field(min_length=2)
    license_note: str | None = None
    enabled: bool = True


class CorpusRegistry(BaseModel):
    """Parsed corpus registry supporting filtering by track and bundle role."""

    registry_version: str
    last_updated: str
    corpora: list[CorpusEntry]

    @classmethod
    def load(cls, path: str | Path = DEFAULT_REGISTRY_PATH) -> CorpusRegistry:
        data = yaml.safe_load(Path(path).read_text(encoding="utf-8"))
        return cls.model_validate(data)

    def get(self, corpus_id: str) -> CorpusEntry | None:
        return next((c for c in self.corpora if c.corpus_id == corpus_id), None)

    def by_track(self, track: Literal["A1", "A2", "B1", "B2"]) -> list[CorpusEntry]:
        return [c for c in self.corpora if c.track == track and c.enabled]

    def by_role(self, role: str) -> list[CorpusEntry]:
        return [c for c in self.corpora if c.role == role and c.enabled]
