"""NASA JPL DE440/DE441 ephemeris verification harness for Engine A2."""

from __future__ import annotations

import math
import uuid
from pathlib import Path
from typing import Any

import numpy as np
from skyfield.api import Loader, wgs84

from schemas.math_astro import EclipseKind, ObserverLocation
from schemas.provenance import VerifierArtifact, VerifierKind, VerifierStatus, sha256_canonical
from verifiers.ephemeris.calendars import jd_to_iso_utc

KERNELS_DIR = Path(__file__).parent / "kernels"

# Angular separation thresholds (degrees) at syzygy for solar/lunar eclipse feasibility
SOLAR_ECLIPSE_MAX_SEP_DEG = 1.60  # Geocentric/topocentric Moon-Sun disk + parallax bound
LUNAR_ECLIPSE_MAX_ANTI_SEP_DEG = 1.65  # Anti-solar umbra + penumbra + Moon radius bound
CONJUNCTION_DEFAULT_MAX_SEP_DEG = 5.0

KERNEL_URLS: dict[str, str] = {
    "de440s.bsp": "https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de440s.bsp",
    "de440.bsp": "https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de440.bsp",
    "de441_part-1.bsp": "https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de441_part-1.bsp",
    "de441_part-2.bsp": "https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/planets/de441_part-2.bsp",
}


class EphemerisVerifier:
    """Validates historical solar/lunar eclipses & conjunctions against NASA JPL DE440/DE441."""

    def __init__(self, kernels_dir: Path = KERNELS_DIR, default_kernel: str = "de440s.bsp") -> None:
        self.kernels_dir = Path(kernels_dir)
        self.kernels_dir.mkdir(parents=True, exist_ok=True)
        self.default_kernel = default_kernel
        self._loader = Loader(str(self.kernels_dir))
        self._ts = self._loader.timescale()
        self._loaded_kernels: dict[str, Any] = {}

    def select_kernel_for_jd(self, jd: float, requested_kernel: str | None = None) -> str:
        """Select the best available local JPL kernel covering the requested Julian Day."""
        if requested_kernel:
            fname = requested_kernel if requested_kernel.endswith(".bsp") else f"{requested_kernel}.bsp"
            if (self.kernels_dir / fname).exists():
                return fname

        # DE440s covers ~1849–2150 CE (JD ~2396758 to ~2506370)
        if 2396760.0 <= jd <= 2506360.0 and (self.kernels_dir / "de440s.bsp").exists():
            return "de440s.bsp"
        # DE440 covers 1550–2650 CE (JD ~2287184 to ~2688976)
        if 2287185.0 <= jd <= 2688975.0 and (self.kernels_dir / "de440.bsp").exists():
            return "de440.bsp"
        # DE441 part 1 covers -13200 to +1969 CE
        if jd <= 2440587.5 and (self.kernels_dir / "de441_part-1.bsp").exists():
            return "de441_part-1.bsp"
        if (self.kernels_dir / self.default_kernel).exists():
            return self.default_kernel
        raise FileNotFoundError(
            f"No JPL SPK kernel covering JD {jd:.2f} found in {self.kernels_dir}. "
            f"Available: {[p.name for p in self.kernels_dir.glob('*.bsp')]}"
        )

    def _get_eph(self, kernel_filename: str) -> Any:
        if kernel_filename not in self._loaded_kernels:
            self._loaded_kernels[kernel_filename] = self._loader(kernel_filename)
        return self._loaded_kernels[kernel_filename]

    def verify_eclipse(
        self,
        *,
        target_jd: float,
        kind: EclipseKind,
        observer: ObserverLocation,
        search_window_days: float = 1.5,
        step_minutes: float = 5.0,
        kernel: str | None = None,
    ) -> VerifierArtifact:
        """Search around `target_jd` for syzygy alignment and verify eclipse feasibility."""
        input_payload = {
            "target_jd": target_jd,
            "kind": kind.value,
            "observer": observer.model_dump(),
            "search_window_days": search_window_days,
            "step_minutes": step_minutes,
            "kernel": kernel,
        }
        input_hash = sha256_canonical(input_payload)
        artifact_id = f"jpl-{uuid.uuid4().hex[:12]}"

        try:
            kernel_file = self.select_kernel_for_jd(target_jd, requested_kernel=kernel)
            eph = self._get_eph(kernel_file)
            earth = eph["earth"]
            sun = eph["sun"]
            moon = eph["moon"]

            n_steps = max(25, int((2.0 * search_window_days * 1440.0) / step_minutes) + 1)
            jds = np.linspace(target_jd - search_window_days, target_jd + search_window_days, n_steps)
            times = self._ts.ut1_jd(jds)

            is_solar = kind in (
                EclipseKind.SOLAR_TOTAL,
                EclipseKind.SOLAR_ANNULAR,
                EclipseKind.SOLAR_PARTIAL,
                EclipseKind.SOLAR_HYBRID,
            )
            is_lunar = kind in (
                EclipseKind.LUNAR_TOTAL,
                EclipseKind.LUNAR_PARTIAL,
                EclipseKind.LUNAR_PENUMBRAL,
            )

            site = earth + wgs84.latlon(
                observer.latitude_deg,
                observer.longitude_deg,
                elevation_m=observer.elevation_m,
            )

            if is_solar:
                # Topocentric apparent Sun-Moon angular separation as seen from observer
                obs_sun = site.at(times).observe(sun).apparent()
                obs_moon = site.at(times).observe(moon).apparent()
                seps_deg = obs_sun.separation_from(obs_moon).degrees
                best_idx = int(np.argmin(seps_deg))
                min_sep_deg = float(seps_deg[best_idx])
                best_jd = float(jds[best_idx])
                sun_alt_deg = float(obs_sun.altaz()[0].degrees[best_idx])
                threshold = SOLAR_ECLIPSE_MAX_SEP_DEG
                # Topocentric solar eclipse requires angular separation <= ~0.6 deg (sun+moon radii)
                # and Sun above horizon (altitude > -1.0 deg for refraction)
                passed = (min_sep_deg <= 0.62) and (sun_alt_deg > -1.0)
                detail_extra = {
                    "topocentric_sun_altitude_deg": round(sun_alt_deg, 3),
                    "geocentric_check_threshold_deg": threshold,
                    "topocentric_contact_threshold_deg": 0.62,
                }
            elif is_lunar:
                # Geocentric angular distance of Moon from Earth's anti-solar axis
                geo_sun = earth.at(times).observe(sun).apparent()
                geo_moon = earth.at(times).observe(moon).apparent()
                # Anti-solar angle = 180° - Sun-Earth-Moon elongation
                elong_deg = geo_sun.separation_from(geo_moon).degrees
                anti_sep_deg = np.abs(180.0 - elong_deg)
                best_idx = int(np.argmin(anti_sep_deg))
                min_sep_deg = float(anti_sep_deg[best_idx])
                best_jd = float(jds[best_idx])
                obs_moon_alt = float(site.at(self._ts.ut1_jd(best_jd)).observe(moon).apparent().altaz()[0].degrees)
                passed = min_sep_deg <= LUNAR_ECLIPSE_MAX_ANTI_SEP_DEG
                detail_extra = {
                    "anti_solar_separation_deg": round(min_sep_deg, 4),
                    "observer_moon_altitude_deg": round(obs_moon_alt, 3),
                    "visible_at_observer": obs_moon_alt > -1.0,
                    "lunar_eclipse_threshold_deg": LUNAR_ECLIPSE_MAX_ANTI_SEP_DEG,
                }
            else:
                geo_sun = earth.at(times).observe(sun).apparent()
                geo_moon = earth.at(times).observe(moon).apparent()
                seps_deg = geo_sun.separation_from(geo_moon).degrees
                best_idx = int(np.argmin(seps_deg))
                min_sep_deg = float(seps_deg[best_idx])
                best_jd = float(jds[best_idx])
                passed = min_sep_deg <= CONJUNCTION_DEFAULT_MAX_SEP_DEG
                detail_extra = {"conjunction_threshold_deg": CONJUNCTION_DEFAULT_MAX_SEP_DEG}

            residual_minutes = (best_jd - target_jd) * 1440.0
            best_utc = jd_to_iso_utc(best_jd)
            best_time = self._ts.ut1_jd(best_jd)
            delta_t_sec = float(best_time.delta_t)
            # Earth rotates 360° per 86400 s -> 1/240 deg/s (0.0041667°/s)
            delta_t_lon_shift_deg = delta_t_sec / 240.0

            out_payload: dict[str, Any] = {
                "kernel_file": kernel_file,
                "kind": kind.value,
                "target_jd": target_jd,
                "best_syzygy_jd": round(best_jd, 6),
                "best_syzygy_utc": best_utc,
                "time_residual_minutes": round(residual_minutes, 2),
                "min_separation_deg": round(min_sep_deg, 5),
                "delta_t_sec": round(delta_t_sec, 1),
                "delta_t_longitude_shift_deg": round(delta_t_lon_shift_deg, 3),
                "observer": observer.name,
                **detail_extra,
            }

            if math.isnan(min_sep_deg):
                status = VerifierStatus.ERROR
            else:
                status = VerifierStatus.PASSED if passed else VerifierStatus.FAILED

            summary = (
                f"JPL {kernel_file} verified {kind.value} near {best_utc} "
                f"(sep={min_sep_deg:.4f}°, residual={residual_minutes:+.1f} min)."
                if status == VerifierStatus.PASSED
                else f"JPL {kernel_file} did NOT confirm {kind.value} at {observer.name} "
                f"(min sep={min_sep_deg:.4f}°, residual={residual_minutes:+.1f} min)."
            )
            return VerifierArtifact(
                artifact_id=artifact_id,
                verifier=VerifierKind.JPL_EPHEMERIS,
                verifier_version=f"skyfield-jpl-{kernel_file}",
                status=status,
                input_hash=input_hash,
                output_hash=sha256_canonical(out_payload),
                summary=summary,
                payload=out_payload,
            )
        except Exception as exc:
            err_payload = {"error": str(exc)}
            return VerifierArtifact(
                artifact_id=artifact_id,
                verifier=VerifierKind.JPL_EPHEMERIS,
                verifier_version="skyfield-jpl-error",
                status=VerifierStatus.ERROR,
                input_hash=input_hash,
                output_hash=sha256_canonical(err_payload),
                summary=f"Ephemeris verification error: {exc}",
                payload=err_payload,
            )
