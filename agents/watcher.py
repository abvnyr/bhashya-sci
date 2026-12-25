"""Synthesis & Watcher Agent: polls live PubMed/arXiv feeds and re-triggers affected graph subgraphs."""

from __future__ import annotations

import uuid
import xml.etree.ElementTree as ET
from typing import Literal

import httpx
from pydantic import BaseModel, ConfigDict, Field

from graph.store import KnowledgeGraphStore


class ExternalLiteratureAlert(BaseModel):
    """Incoming paper or digital edition event from PubMed, arXiv, bioRxiv, or corpus registry."""

    model_config = ConfigDict(extra="forbid")

    source_feed: Literal["pubmed", "arxiv", "biorxiv", "corpus_update"]
    external_id: str = Field(min_length=2)
    title: str = Field(min_length=4)
    abstract_or_summary: str = Field(min_length=10)
    keywords: list[str] = Field(default_factory=list)


class WatcherTriggerPlan(BaseModel):
    """Subgraph re-synthesis trigger emitted when new literature overlaps stored claims."""

    event_id: str
    source_feed: str
    external_id: str
    title: str
    matched_claim_ids: list[str]
    matched_terms: list[str]


class SynthesisWatcherAgent:
    """Watches live PubMed/arXiv feeds & corpus updates to re-trigger canonical subgraphs."""

    PUBMED_ESEARCH = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esearch.fcgi"
    PUBMED_ESUMMARY = "https://eutils.ncbi.nlm.nih.gov/entrez/eutils/esummary.fcgi"
    ARXIV_QUERY = "https://export.arxiv.org/api/query"

    def __init__(self, store: KnowledgeGraphStore, timeout_seconds: float = 12.0) -> None:
        self.store = store
        self.timeout_seconds = timeout_seconds

    def fetch_live_pubmed_alerts(
        self,
        query: str,
        *,
        max_results: int = 3,
        extra_keywords: list[str] | None = None,
    ) -> list[ExternalLiteratureAlert]:
        """Poll NIH PubMed E-utilities live for recent biomedical papers matching `query`."""
        alerts: list[ExternalLiteratureAlert] = []
        try:
            sr = httpx.get(
                self.PUBMED_ESEARCH,
                params={"db": "pubmed", "term": query, "retmax": max_results, "retmode": "json", "sort": "date"},
                timeout=self.timeout_seconds,
            )
            if sr.status_code != 200:
                return []
            pmids = sr.json().get("esearchresult", {}).get("idlist", [])
            if not pmids:
                return []

            sm = httpx.get(
                self.PUBMED_ESUMMARY,
                params={"db": "pubmed", "id": ",".join(pmids), "retmode": "json"},
                timeout=self.timeout_seconds,
            )
            if sm.status_code != 200:
                return []
            result_map = sm.json().get("result", {})
            for pmid in pmids:
                rec = result_map.get(pmid)
                if not isinstance(rec, dict):
                    continue
                title = str(rec.get("title") or f"PubMed record {pmid}").strip()
                source = str(rec.get("fulljournalname") or rec.get("source") or "PubMed")
                pubdate = str(rec.get("pubdate") or "")
                summary = f"Published in {source} ({pubdate})."
                haystack = f"{title} {summary}".lower()
                matched_kw = [kw for kw in (extra_keywords or []) if kw.lower() in haystack]
                alerts.append(
                    ExternalLiteratureAlert(
                        source_feed="pubmed",
                        external_id=f"PMID:{pmid}",
                        title=title,
                        abstract_or_summary=summary,
                        keywords=matched_kw,
                    )
                )
        except httpx.HTTPError:
            return []
        return alerts

    def fetch_live_arxiv_alerts(
        self,
        search_query: str,
        *,
        max_results: int = 3,
        extra_keywords: list[str] | None = None,
    ) -> list[ExternalLiteratureAlert]:
        """Poll arXiv Atom API live for recent mathematics/astronomy preprints."""
        alerts: list[ExternalLiteratureAlert] = []
        try:
            resp = httpx.get(
                self.ARXIV_QUERY,
                params={
                    "search_query": search_query,
                    "start": 0,
                    "max_results": max_results,
                    "sortBy": "relevance",
                    "sortOrder": "descending",
                },
                timeout=self.timeout_seconds,
            )
            if resp.status_code != 200:
                return []
            root = ET.fromstring(resp.text)
            ns = {"atom": "http://www.w3.org/2005/Atom"}
            for entry in root.findall("atom:entry", ns):
                id_el = entry.find("atom:id", ns)
                title_el = entry.find("atom:title", ns)
                sum_el = entry.find("atom:summary", ns)
                if id_el is None or title_el is None or sum_el is None:
                    continue
                arxiv_id = (id_el.text or "").rsplit("/", 1)[-1].strip()
                title = " ".join((title_el.text or "").split())
                summary = " ".join((sum_el.text or "").split())[:500]
                if len(title) >= 4 and len(summary) >= 10:
                    haystack = f"{title} {summary}".lower()
                    matched_kw = [kw for kw in (extra_keywords or []) if kw.lower() in haystack]
                    alerts.append(
                        ExternalLiteratureAlert(
                            source_feed="arxiv",
                            external_id=f"arXiv:{arxiv_id}",
                            title=title,
                            abstract_or_summary=summary,
                            keywords=matched_kw,
                        )
                    )
        except (httpx.HTTPError, ET.ParseError):
            return []
        return alerts

    def process_alert(self, alert: ExternalLiteratureAlert) -> WatcherTriggerPlan:
        """Match an incoming literature alert against stored canonical claims & log trigger."""
        search_terms = {
            kw.strip().lower()
            for kw in alert.keywords
            if kw.strip() and len(kw.strip()) >= 3
        }
        for tok in alert.title.lower().replace(",", " ").replace(":", " ").replace(".", " ").split():
            if len(tok) >= 5:
                search_terms.add(tok)

        matched_ids: list[str] = []
        matched_terms: set[str] = set()

        for summary in self.store.list_claims():
            claim = self.store.get_claim(summary["claim_id"])
            if claim is None:
                continue
            blob = (
                f"{claim.title} {claim.synthesis_statement} "
                f"{claim.provenance.corpus_id} {claim.domain_payload}"
            ).lower()
            hits = [term for term in search_terms if term in blob]
            if hits:
                matched_ids.append(claim.claim_id)
                matched_terms.update(hits)

        event_id = f"watch-{uuid.uuid4().hex[:10]}"
        if matched_ids:
            self.store.record_watcher_event(
                event_id=event_id,
                source_feed=alert.source_feed,
                external_id=alert.external_id,
                title=alert.title,
                matched_claim_ids=matched_ids,
            )

        return WatcherTriggerPlan(
            event_id=event_id,
            source_feed=alert.source_feed,
            external_id=alert.external_id,
            title=alert.title,
            matched_claim_ids=matched_ids,
            matched_terms=sorted(matched_terms),
        )
