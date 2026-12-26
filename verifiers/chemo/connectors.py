"""External chemoinformatics & PPI connectors (PubChem, ChEMBL, STRING, IMPPAT)."""

from __future__ import annotations

from pathlib import Path
from typing import Any
from urllib.parse import quote

import httpx

from verifiers.chemo.nighantu_db import SEED_PPI_EDGES, SPECIES_PHYTOCHEMICALS_SEED


class PubChemConnector:
    """Client for NIH PubChem PUG-REST API with optional offline seed fallback."""

    BASE_URL = "https://pubchem.ncbi.nlm.nih.gov/rest/pug"

    def __init__(self, timeout_seconds: float = 10.0) -> None:
        self.timeout_seconds = timeout_seconds

    def fetch_compound_by_name(self, name: str, *, allow_network: bool = True) -> dict[str, Any] | None:
        """Retrieve CID, Canonical/Connectivity SMILES, MW, and XLogP from PubChem."""
        if allow_network:
            url = (
                f"{self.BASE_URL}/compound/name/{quote(name)}/property/"
                "CanonicalSMILES,IsomericSMILES,ConnectivitySMILES,MolecularWeight,XLogP,TPSA/JSON"
            )
            try:
                resp = httpx.get(url, timeout=self.timeout_seconds)
                if resp.status_code == 200:
                    props = resp.json().get("PropertyTable", {}).get("Properties", [])
                    if props:
                        p = props[0]
                        smiles = (
                            p.get("CanonicalSMILES")
                            or p.get("IsomericSMILES")
                            or p.get("ConnectivitySMILES")
                        )
                        return {
                            "source": "pubchem_live",
                            "compound_name": name,
                            "pubchem_cid": p.get("CID"),
                            "smiles": smiles,
                            "molecular_weight": p.get("MolecularWeight"),
                            "xlogp": p.get("XLogP"),
                            "tpsa": p.get("TPSA"),
                        }
            except httpx.HTTPError:
                pass

        # Deterministic offline fallback from seed index
        lowered = name.lower().strip()
        for compounds in SPECIES_PHYTOCHEMICALS_SEED.values():
            for comp in compounds:
                if comp["compound_name"].lower() == lowered:
                    return {
                        "source": "seed_cache",
                        "compound_name": comp["compound_name"],
                        "pubchem_cid": comp["pubchem_cid"],
                        "smiles": comp["smiles"],
                    }
        return None


class ChEMBLConnector:
    """Client for EMBL-EBI ChEMBL REST API."""

    BASE_URL = "https://www.ebi.ac.uk/chembl/api/data"

    def __init__(self, timeout_seconds: float = 10.0) -> None:
        self.timeout_seconds = timeout_seconds

    def search_molecule(self, name: str, *, allow_network: bool = True) -> dict[str, Any] | None:
        if allow_network:
            endpoints: list[tuple[str, dict[str, str | int]]] = [
                (f"{self.BASE_URL}/molecule.json", {"pref_name__iexact": name, "limit": 1}),
                (f"{self.BASE_URL}/molecule/search.json", {"q": name, "limit": 1}),
            ]
            for url, params in endpoints:
                try:
                    resp = httpx.get(url, params=params, timeout=self.timeout_seconds)
                    if resp.status_code == 200:
                        mols = resp.json().get("molecules", [])
                        if mols:
                            m = mols[0]
                            return {
                                "source": "chembl_live",
                                "chembl_id": m.get("molecule_chembl_id"),
                                "pref_name": m.get("pref_name"),
                                "max_phase": m.get("max_phase"),
                                "smiles": (m.get("molecule_structures") or {}).get("canonical_smiles"),
                            }
                except httpx.HTTPError:
                    break

        lowered = name.lower().strip()
        for compounds in SPECIES_PHYTOCHEMICALS_SEED.values():
            for comp in compounds:
                if comp["compound_name"].lower() == lowered and comp.get("chembl_id"):
                    return {
                        "source": "seed_cache",
                        "chembl_id": comp["chembl_id"],
                        "pref_name": comp["compound_name"].upper(),
                        "smiles": comp["smiles"],
                    }
        return None


class StringPPIConnector:
    """Client for STRING v12 human protein-protein interaction network API."""

    BASE_URL = "https://string-db.org/api/json/network"

    def __init__(self, timeout_seconds: float = 10.0) -> None:
        self.timeout_seconds = timeout_seconds
        self._client: httpx.Client | None = None
        self._cache: dict[tuple[tuple[str, ...], int, float, bool], list[dict[str, Any]]] = {}

    def fetch_interactions(
        self,
        gene_symbols: list[str],
        *,
        species: int = 9606,
        min_score: float = 0.7,
        allow_network: bool = False,
    ) -> list[dict[str, Any]]:
        """Query STRING PPI interactions for human targets, with deterministic seed fallback."""
        unique = sorted({g.upper() for g in gene_symbols})
        if len(unique) < 2:
            return []

        cache_key = (tuple(unique), species, min_score, allow_network)
        cached = self._cache.get(cache_key)
        if cached is not None:
            return list(cached)

        if allow_network:
            try:
                if self._client is None:
                    self._client = httpx.Client(timeout=self.timeout_seconds)
                resp = self._client.get(
                    self.BASE_URL,
                    params={
                        "identifiers": "%0d".join(unique),
                        "species": species,
                        "required_score": int(min_score * 1000),
                        "caller_identity": "bhashya_sci",
                    },
                )
                if resp.status_code == 200:
                    rows = resp.json()
                    result = [
                        {
                            "source": "string_live",
                            "gene_a": r.get("preferredName_A"),
                            "gene_b": r.get("preferredName_B"),
                            "score": float(r.get("score", 0.0)),
                        }
                        for r in rows
                    ]
                    self._cache[cache_key] = result
                    return list(result)
            except httpx.HTTPError:
                pass

        symbol_set = set(unique)
        fallback = [
            {"source": "seed_ppi", "gene_a": a, "gene_b": b, "score": score}
            for a, b, score in SEED_PPI_EDGES
            if a in symbol_set and b in symbol_set and score >= min_score
        ]
        self._cache[cache_key] = fallback
        return list(fallback)


class IMPPATConnector:
    """Connector for IMPPAT 2.0/3.0 local mirror tables and curated seed records."""

    def __init__(self, local_mirror_dir: Path | None = None) -> None:
        self.local_mirror_dir = local_mirror_dir

    def get_phytochemicals_for_species(self, scientific_name: str) -> list[dict[str, Any]]:
        """Return known phytochemical records for a Latin botanical binomial."""
        return list(SPECIES_PHYTOCHEMICALS_SEED.get(scientific_name.strip(), []))
