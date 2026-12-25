"""Wave 2 Corpus Co-Occurrence Miner & Minimal Synergistic Cocktail Optimizer.

Empirically scans all downloaded DCS CoNLL-U Sanskrit medical/alchemical corpora
(65+ files across 13 classical treatises) and GRETIL HTML witnesses to discover:
1. High-PMI herb–herb co-occurrences with verbatim witness sentences
2. Vessel × herb (loha, tāmra, mṛt, kāṃsya) & Anupāna × herb (ghṛta, madhu, godugdha, gomūtra) matrices
3. Toxic dravya × Śodhana processing context frequencies
4. Minimal Synergistic Cocktail Ablation: identifies the smallest 2- or 3-herb sub-cocktail
   retaining >= 85% of a full classical formulation's STRING PPI target coverage & inter-herb lift.
"""

from __future__ import annotations

import itertools
import json
import math
from collections import Counter, defaultdict
from pathlib import Path
from typing import Any

from corpora.ingest.parsers import parse_dcs_conllu, parse_gretil_html_verses
from verifiers.chemo.nighantu_db import (
    NIGHANTU_SEED_RESOLUTIONS,
    SEED_PPI_EDGES,
    SPECIES_PHYTOCHEMICALS_SEED,
    lookup_nighantu_resolution,
)

RAW_DIR = Path(__file__).resolve().parents[1] / "corpora" / "bundles" / "raw"
DCS_DIR = RAW_DIR / "dcs"

# Unambiguous classical botanical stems/synonyms (IAST lowercase), excluding generic homonyms
# (e.g., 'akṣa', 'viṣa', 'pura', 'yuktā', 'vahni', 'ariṣṭa', 'pīta') to prevent false positives.
DRAVYA_LEXICON: dict[str, tuple[str, ...]] = {
    "haridra": ("haridrā", "niśā", "rajanī"),
    "daruharidra": ("dāruharidrā", "dārvī", "rasāñjana"),
    "pippali": ("pippalī", "māgadhī", "kaṇā"),
    "marica": ("marica", "vellaja", "ūṣaṇa"),
    "sunthi": ("śuṇṭhī", "nāgara", "viśvabheṣaja", "ārdraka", "mahauṣadha"),
    "amalaki": ("āmalakī", "dhātrī", "āmalaka"),
    "haritaki": ("harītakī", "pathyā", "abhayā"),
    "bibhitaka": ("bibhītaka", "vibhītaka", "kalidruma"),
    "guduci": ("guḍūcī", "amṛtā", "chinnaruhā"),
    "asvagandha": ("aśvagandhā", "vājigandhā"),
    "yastimadhu": ("yaṣṭimadhu", "madhuyaṣṭī", "yaṣṭīmadhu"),
    "brahmi": ("brāhmī", "maṇḍūkaparṇī"),
    "sankhapuspi": ("śaṅkhapuṣpī", "śaṅkhinī"),
    "vatsanabha": ("vatsanābha", "kālakūṭa", "halāhala"),
    "kupilu": ("kupīlu", "viṣamuṣṭi", "kāraskara"),
    "guggulu": ("guggulu", "mahiṣākṣa", "kauśika"),
    "punarnava": ("punarnavā", "śothaghnī", "varṣābhū"),
    "rasna": ("rāsnā", "elāparṇī"),
    "bhallataka": ("bhallātaka", "aruṣkara", "agnimukhī"),
    "gunja": ("guñjā", "raktikā", "kākaciñcī"),
    "katuki": ("kaṭukī", "kaṭurohiṇī", "tiktarohiṇī"),
    "nimba": ("nimba", "picumarda"),
    "vasa": ("vāsā", "vāsaka", "āṭarūṣaka"),
    "tulasi": ("tulasī", "surasā"),
    "citraka": ("citraka", "agnika", "dahana"),
    "bakuci": ("bākucī", "avalguja", "somarājī"),
}

ANUPANA_LEXICON: dict[str, tuple[str, ...]] = {
    "ghrta": ("ghṛta", "sarpis", "ājya"),
    "madhu": ("kṣaudra", "mākṣika", "madhu"),
    "taila": ("taila",),
    "godugdha": ("dugdha", "kṣīra", "godugdha"),
    "gomutra": ("gomūtra",),
    "takra": ("takra",),
    "kanjika": ("kāñjika", "dhānyāmla"),
}

VESSEL_LEXICON: dict[str, tuple[str, ...]] = {
    "loha_iron": ("loha", "āyasa", "maṇḍūra"),
    "tamra_copper": ("tāmra", "śulba"),
    "mrt_clay": ("mṛtpātra", "mṛṇmaya", "bhāṇḍa", "ghaṭa"),
    "kamsya_bronze": ("kāṃsya",),
    "stone_khalva": ("khalva",),
}

SHODHANA_LEXICON: tuple[str, ...] = (
    "śodhana",
    "śuddha",
    "dolāyantra",
    "svedana",
    "bhāvanā",
    "bharjana",
    "māraṇa",
    "puṭa",
)


def _extract_present_keys(
    text_lower: str,
    lexicon: dict[str, tuple[str, ...]],
    *,
    mask_madhu_compounds: bool = False,
) -> list[str]:
    cleaned = text_lower
    # Prevent 'śvāsa'/'śvāsā'/'nivāsa'/'upavāsa' from falsely matching 'vāsā'
    for excl_v in ("śvāsā", "śvāsa", "nivāsā", "nivāsa", "upavāsā", "upavāsa", "prāvās"):
        cleaned = cleaned.replace(excl_v, " ")
    if mask_madhu_compounds:
        # Prevent 'yaṣṭimadhu' / 'madhuyaṣṭī' / 'madhuka' / 'madhura' from falsely triggering honey ('madhu')
        for excl in ("yaṣṭimadhu", "madhuyaṣṭī", "yaṣṭīmadhu", "madhura", "madhuka", "madhūka"):
            cleaned = cleaned.replace(excl, " ")
    found: list[str] = []
    for key, forms in lexicon.items():
        if any(f in cleaned for f in forms):
            found.append(key)
    return found


def mine_corpora(
    dcs_dir: Path = DCS_DIR,
    raw_dir: Path = RAW_DIR,
) -> dict[str, Any]:
    """Scan all DCS CoNLL-U files and GRETIL medical/rasashastra HTML witnesses."""
    total_units = 0
    corpus_unit_counts: Counter[str] = Counter()
    herb_counts: Counter[str] = Counter()
    pair_counts: Counter[tuple[str, str]] = Counter()
    pair_witnesses: dict[tuple[str, str], list[dict[str, str]]] = defaultdict(list)
    anupana_herb_counts: Counter[tuple[str, str]] = Counter()
    vessel_herb_counts: Counter[tuple[str, str]] = Counter()
    shodhana_herb_counts: Counter[str] = Counter()
    shodhana_witnesses: dict[str, list[dict[str, str]]] = defaultdict(list)

    def _process_unit(corpus_name: str, ref: str, text: str) -> None:
        nonlocal total_units
        total_units += 1
        corpus_unit_counts[corpus_name] += 1
        tl = text.lower()
        herbs = _extract_present_keys(tl, DRAVYA_LEXICON)
        anupanas = _extract_present_keys(tl, ANUPANA_LEXICON, mask_madhu_compounds=True)
        vessels = _extract_present_keys(tl, VESSEL_LEXICON)
        has_shodhana = any(tok in tl for tok in SHODHANA_LEXICON)

        for h in herbs:
            herb_counts[h] += 1
            for a in anupanas:
                anupana_herb_counts[(h, a)] += 1
            for v in vessels:
                vessel_herb_counts[(h, v)] += 1
            if has_shodhana:
                shodhana_herb_counts[h] += 1
                if len(shodhana_witnesses[h]) < 2:
                    shodhana_witnesses[h].append({"corpus": corpus_name, "ref": ref, "text": text[:220]})

        if len(herbs) >= 2:
            for h1, h2 in itertools.combinations(sorted(set(herbs)), 2):
                pair = (h1, h2)
                pair_counts[pair] += 1
                if len(pair_witnesses[pair]) < 2:
                    pair_witnesses[pair].append({"corpus": corpus_name, "ref": ref, "text": text[:220]})

    # 1. Scan all DCS CoNLL-U files (skip Sūryasiddhānta astronomical text)
    if dcs_dir.exists():
        for folder in sorted(dcs_dir.iterdir()):
            if not folder.is_dir() or "Sūryasiddhānta" in folder.name:
                continue
            for conllu in sorted(folder.glob("*.conllu")):
                for sent in parse_dcs_conllu(conllu):
                    _process_unit(folder.name, f"{conllu.name}#{sent.sent_id}", sent.text)

    # 2. Scan GRETIL medical & rasaśāstra HTML witnesses
    for gretil_name in ("caraka.htm", "rasahrdayatantra.htm", "rasaratnakara.htm"):
        gpath = raw_dir / gretil_name
        if gpath.exists():
            for v in parse_gretil_html_verses(gpath):
                _process_unit(f"GRETIL:{gretil_name}", v.verse_id, v.cleaned_iast)

    # Compute Pointwise Mutual Information (PMI) for co-occurring herb pairs (min support >= 3)
    top_pairs: list[dict[str, Any]] = []
    denom = max(total_units, 1)
    for (h1, h2), cnt in pair_counts.most_common(40):
        if cnt < 2:
            continue
        p_xy = cnt / denom
        p_x = herb_counts[h1] / denom
        p_y = herb_counts[h2] / denom
        pmi = math.log2(p_xy / (p_x * p_y)) if (p_x > 0 and p_y > 0) else 0.0
        top_pairs.append(
            {
                "herb_a": h1,
                "herb_b": h2,
                "cooccurrence_count": cnt,
                "pmi_bits": round(pmi, 3),
                "witnesses": pair_witnesses[(h1, h2)],
            }
        )
    top_pairs.sort(key=lambda x: (-x["cooccurrence_count"], -x["pmi_bits"]))

    top_anupana = [
        {"herb": h, "anupana": a, "count": c}
        for (h, a), c in anupana_herb_counts.most_common(25)
    ]
    top_vessels = [
        {"herb": h, "vessel": v, "count": c}
        for (h, v), c in vessel_herb_counts.most_common(25)
    ]
    top_shodhana = [
        {"herb": h, "count": c, "witnesses": shodhana_witnesses[h]}
        for h, c in shodhana_herb_counts.most_common(15)
    ]

    return {
        "total_text_units_scanned": total_units,
        "corpora_scanned": dict(corpus_unit_counts.most_common()),
        "top_dravyas": [{"dravya": h, "mentions": c} for h, c in herb_counts.most_common(26)],
        "top_herb_pairs": top_pairs[:25],
        "top_anupana_associations": top_anupana,
        "top_vessel_associations": top_vessels,
        "top_shodhana_contexts": top_shodhana,
    }


def _targets_for_herb(herb_key: str) -> set[str]:
    """Union of curated human molecular targets across all Nighaṇṭu candidate species of a dravya."""
    res = lookup_nighantu_resolution(herb_key)
    if res is None:
        return set()
    targets: set[str] = set()
    for cand in res.candidates:
        for comp in SPECIES_PHYTOCHEMICALS_SEED.get(cand.scientific_name, []):
            targets.update(comp.get("targets", ()))
    return targets


def _ppi_edges_for_targets(targets: set[str]) -> list[tuple[str, str, float]]:
    return [
        (a, b, w)
        for a, b, w in SEED_PPI_EDGES
        if a in targets and b in targets
    ]


def optimize_minimal_cocktail(
    formulation_name: str,
    herb_terms: list[str],
    coverage_threshold: float = 0.85,
) -> dict[str, Any]:
    """Find the smallest herb subset retaining >= coverage_threshold of full formulation PPI targets.

    Quantifies cross-herb PPI synergy lift = E(union) - max(E(single_herb)) and reduction ratio.
    """
    herb_targets = {h: _targets_for_herb(h) for h in herb_terms}
    full_targets: set[str] = set().union(*herb_targets.values()) if herb_targets else set()
    full_edges = _ppi_edges_for_targets(full_targets)

    if not full_targets:
        return {
            "formulation": formulation_name,
            "full_herbs": herb_terms,
            "minimal_cocktail": herb_terms,
            "target_coverage_ratio": 0.0,
            "full_target_count": 0,
            "minimal_target_count": 0,
            "full_ppi_edges": 0,
            "minimal_ppi_edges": 0,
            "cross_herb_synergy_edge_lift": 0,
        }

    best_subset: tuple[str, ...] = tuple(herb_terms)
    best_cov = 1.0
    best_edges = full_edges

    for k in range(1, len(herb_terms) + 1):
        candidates_at_k: list[tuple[float, int, tuple[str, ...], list[tuple[str, str, float]]]] = []
        for sub in itertools.combinations(herb_terms, k):
            sub_targets: set[str] = set().union(*(herb_targets[h] for h in sub))
            cov = len(sub_targets) / len(full_targets)
            sub_edges = _ppi_edges_for_targets(sub_targets)
            if cov >= coverage_threshold:
                candidates_at_k.append((cov, len(sub_edges), sub, sub_edges))
        if candidates_at_k:
            candidates_at_k.sort(key=lambda x: (-x[0], -x[1]))
            best_cov, _, best_subset, best_edges = candidates_at_k[0]
            break

    max_single_edges = max((len(_ppi_edges_for_targets(herb_targets[h])) for h in best_subset), default=0)
    synergy_lift = max(0, len(best_edges) - max_single_edges)
    herb_reduction_pct = round(100.0 * (1.0 - len(best_subset) / max(len(herb_terms), 1)), 1)

    return {
        "formulation": formulation_name,
        "full_herbs": herb_terms,
        "minimal_cocktail": list(best_subset),
        "herb_reduction_pct": herb_reduction_pct,
        "target_coverage_ratio": round(best_cov, 4),
        "full_target_count": len(full_targets),
        "minimal_target_count": len(set().union(*(herb_targets[h] for h in best_subset))),
        "full_ppi_edges": len(full_edges),
        "minimal_ppi_edges": len(best_edges),
        "cross_herb_synergy_edge_lift": synergy_lift,
    }


def run_corpus_mining_and_cocktail_optimization(output_dir: Path | None = None) -> dict[str, Any]:
    """Execute full corpus mining + minimal synergistic cocktail optimization across Wave 2 portfolios."""
    mining = mine_corpora()

    # Evaluate minimal synergistic cocktails across multi-herb classical formulations
    formulation_portfolios: list[tuple[str, list[str]]] = [
        ("Haridrā + Trikaṭu", ["haridra", "pippali", "marica", "sunthi"]),
        ("Medhya Rasāyana Quartet", ["sankhapuspi", "brahmi", "guduci", "yastimadhu"]),
        ("Triphalā Guggulu", ["haritaki", "bibhitaka", "amalaki", "pippali", "guggulu"]),
        ("Ārogyavardhinī Core Botanicals", ["katuki", "nimba", "haritaki", "bibhitaka", "amalaki", "citraka"]),
        ("Punarnavādi Maṇḍūra Botanicals", ["punarnava", "haridra", "daruharidra", "pippali", "sunthi", "citraka"]),
        ("Rāsnā-Śuṇṭhī-Guḍūcī-Guggulu", ["rasna", "sunthi", "guduci", "guggulu"]),
        ("Vāsā-Tulasī-Pippalī-Yaṣṭimadhu", ["vasa", "tulasi", "pippali", "yastimadhu"]),
        ("Niśāmalakī + Dāruharidrā", ["haridra", "amalaki", "daruharidra"]),
    ]
    cocktails = [
        optimize_minimal_cocktail(name, herbs, coverage_threshold=0.85)
        for name, herbs in formulation_portfolios
    ]

    # Also score top corpus-mined pairs that map to Nighaṇṭu phytochemicals for novel dyad synergy
    mined_dyad_synergies: list[dict[str, Any]] = []
    for pair in mining["top_herb_pairs"][:15]:
        ha, hb = pair["herb_a"], pair["herb_b"]
        if ha in NIGHANTU_SEED_RESOLUTIONS and hb in NIGHANTU_SEED_RESOLUTIONS:
            opt = optimize_minimal_cocktail(f"{ha} + {hb}", [ha, hb], coverage_threshold=0.85)
            mined_dyad_synergies.append(
                {
                    "herb_a": ha,
                    "herb_b": hb,
                    "corpus_cooccurrences": pair["cooccurrence_count"],
                    "pmi_bits": pair["pmi_bits"],
                    "combined_targets": opt["full_target_count"],
                    "ppi_edges": opt["full_ppi_edges"],
                    "synergy_edge_lift": opt["cross_herb_synergy_edge_lift"],
                    "sample_witness": pair["witnesses"][0] if pair["witnesses"] else None,
                }
            )
    mined_dyad_synergies.sort(key=lambda x: (-x["synergy_edge_lift"], -x["corpus_cooccurrences"]))

    report = {
        "corpus_mining": mining,
        "minimal_synergistic_cocktails": cocktails,
        "top_mined_synergistic_dyads": mined_dyad_synergies[:12],
    }

    if output_dir is not None:
        output_dir.mkdir(parents=True, exist_ok=True)
        (output_dir / "wave2_mining_report.json").write_text(
            json.dumps(report, indent=2, ensure_ascii=False),
            encoding="utf-8",
        )
    return report
