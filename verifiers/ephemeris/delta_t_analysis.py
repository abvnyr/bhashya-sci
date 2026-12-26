"""Empirical Earth-Rotation ΔT(t) Secular Parabola Fit across DE441-Verified Indian Eclipses.

Fits ΔT(t) = c0 + c1*u + c2*u² where u = (year - 1820.0) / 100.0 (centuries from 1820 CE)
across all verified historical Indian eclipses (346 CE – 1898 CE) and compares the fitted
secular deceleration coefficient c2 against Morrison–Stephenson–Hohenkerk (2016) (~32 s/cy²).
"""

from __future__ import annotations

import json
import math
from pathlib import Path
from typing import Any

import numpy as np

from graph import KnowledgeGraphStore
from schemas.provenance import VerifierKind


def _parse_year_from_utc(utc_iso: str) -> float:
    """Extract approximate decimal astronomical year from ISO UTC timestamp (supports BCE '-189-03-11')."""
    date_part = utc_iso.split("T", 1)[0].strip()
    sign = -1 if date_part.startswith("-") else 1
    unsigned = date_part[1:] if sign == -1 else date_part
    parts = unsigned.split("-")
    year = sign * int(parts[0])
    month = int(parts[1]) if len(parts) > 1 else 6
    day = int(parts[2]) if len(parts) > 2 else 15
    return year + (month - 1) / 12.0 + (day - 1) / 365.25


def fit_delta_t_curve_from_store(
    store: KnowledgeGraphStore,
    *,
    output_path: Path | None = None,
) -> dict[str, Any]:
    """Fit secular quadratic ΔT(t) = c0 + c1*u + c2*u² over all admitted Engine A2 DE441 claims."""
    points: list[dict[str, Any]] = []
    for row in store.list_claims(engine="A2"):
        claim = store.get_claim(row["claim_id"])
        if claim is None:
            continue
        jpl = next(
            (a.payload for a in claim.provenance.verifier_artifacts if a.verifier == VerifierKind.JPL_EPHEMERIS),
            None,
        )
        if not jpl or jpl.get("delta_t_sec") is None or not jpl.get("best_syzygy_utc"):
            continue
        yr = _parse_year_from_utc(str(jpl["best_syzygy_utc"]))
        dt = float(jpl["delta_t_sec"])
        lon_shift = float(jpl.get("delta_t_longitude_shift_deg", dt / 240.0))
        points.append(
            {
                "claim_id": claim.claim_id,
                "title": claim.title,
                "year_ce": round(yr, 2),
                "u_centuries_from_1820": round((yr - 1820.0) / 100.0, 4),
                "delta_t_sec": round(dt, 1),
                "longitude_shift_deg": round(lon_shift, 3),
                "min_separation_deg": float(jpl.get("min_separation_deg", 0.0)),
                "observer": str(jpl.get("observer", "")),
            }
        )

    points.sort(key=lambda x: x["year_ce"])
    if len(points) < 3:
        return {
            "eclipse_count": len(points),
            "fit_available": False,
            "points": points,
        }

    u = np.array([p["u_centuries_from_1820"] for p in points], dtype=float)
    y = np.array([p["delta_t_sec"] for p in points], dtype=float)

    # Fit quadratic y = c2*u^2 + c1*u + c0
    coeffs = np.polyfit(u, y, 2)
    c2, c1, c0 = float(coeffs[0]), float(coeffs[1]), float(coeffs[2])
    y_hat = c2 * (u**2) + c1 * u + c0
    residuals = y - y_hat
    rms_sec = float(math.sqrt(float(np.mean(residuals**2))))
    ss_res = float(np.sum(residuals**2))
    ss_tot = float(np.sum((y - float(np.mean(y))) ** 2))
    r_squared = 1.0 - (ss_res / ss_tot) if ss_tot > 0 else 1.0

    # Morrison-Stephenson-Hohenkerk (2016) canonical secular parabola benchmark: ~32.0 s/cy^2
    msh_benchmark_c2 = 32.0
    for p, yh, res in zip(points, y_hat, residuals, strict=False):
        p["fitted_delta_t_sec"] = round(float(yh), 1)
        p["residual_sec"] = round(float(res), 1)

    report = {
        "eclipse_count": len(points),
        "fit_available": True,
        "year_span_ce": [points[0]["year_ce"], points[-1]["year_ce"]],
        "span_years": round(points[-1]["year_ce"] - points[0]["year_ce"], 1),
        "delta_t_range_sec": [points[0]["delta_t_sec"], points[-1]["delta_t_sec"]],
        "max_longitude_shift_deg": round(max(p["longitude_shift_deg"] for p in points), 3),
        "model": "ΔT(u) = c0 + c1·u + c2·u², u = (year - 1820) / 100",
        "coefficients": {
            "c0_sec": round(c0, 2),
            "c1_sec_per_cy": round(c1, 2),
            "c2_sec_per_cy2": round(c2, 3),
        },
        "msh_2016_reference_c2_sec_per_cy2": msh_benchmark_c2,
        "rms_residual_sec": round(rms_sec, 2),
        "r_squared": round(r_squared, 6),
        "points": points,
    }
    if output_path is not None:
        output_path.parent.mkdir(parents=True, exist_ok=True)
        output_path.write_text(json.dumps(report, indent=2, ensure_ascii=False), encoding="utf-8")
    return report
