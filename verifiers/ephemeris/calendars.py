"""Historical Indian calendar and era converters for Engine A2 (Ephemerides & Eclipses)."""

from __future__ import annotations

from datetime import UTC, datetime

from astropy.time import Time

from schemas.math_astro import HistoricalCalendarDate, IndianCalendarEra

# Standard Surya Siddhanta / Aryabhatiya Kaliyuga epoch:
# Midnight at Ujjain (0h), Friday, Feb 18, 3102 BCE (Julian) = JD 588465.5
KALIYUGA_EPOCH_JD: float = 588465.5

# Kollam era (Malayalam era) epoch: Kali ahargaṇa 1434160 (encoded as 'ācāryavāgabhedyā')
# Corresponds to 825 CE (August 25, 825 CE Julian; JD 2022625.5)
KOLLAM_EPOCH_KALI_DAY: int = 1434160
KOLLAM_EPOCH_JD: float = KALIYUGA_EPOCH_JD + KOLLAM_EPOCH_KALI_DAY

# Traditional Indian era offsets relative to astronomical CE year (year 0 = 1 BCE)
# For elapsed (gata) years in Chaitradi/Meshadi conventions:
#   Śaka elapsed + 78 = CE year (approx; +79 for Jan–Mar)
#   Vikrama elapsed - 57 = CE year (approx; -56 for Jan–Mar)
#   Kaliyuga elapsed - 3101 = CE year (astronomical year = elapsed - 3101; 0 = 1 BCE)
#   Kollam + 824/825 = CE year (starts mid-August / Simha month)
SAKA_OFFSET_CE: int = 78
VIKRAMA_OFFSET_CE: int = -57
KALIYUGA_OFFSET_CE: int = -3101
KOLLAM_OFFSET_CE: int = 824

# Approximate month-of-year (1..12) mapping for classical lunisolar/solar Indian months
INDIAN_MONTH_TO_GREGORIAN_APPROX: dict[str, int] = {
    "caitra": 4,
    "chaitra": 4,
    "vaisakha": 5,
    "vaiśākha": 5,
    "jyestha": 6,
    "jyeṣṭha": 6,
    "asadha": 7,
    "āṣāḍha": 7,
    "sravana": 8,
    "śrāvaṇa": 8,
    "bhadrapada": 9,
    "bhādrapada": 9,
    "asvina": 10,
    "āśvina": 10,
    "karttika": 11,
    "kārttika": 11,
    "margasirsa": 12,
    "mārgaśīrṣa": 12,
    "pausa": 1,
    "pauṣa": 1,
    "magha": 2,
    "māgha": 2,
    "phalguna": 3,
    "phālguna": 3,
    # Malayalam / Kollam solar months (starting Chingam = Aug/Sep)
    "chingam": 8,
    "kanni": 9,
    "thulam": 10,
    "vrischikam": 11,
    "dhanu": 12,
    "makaram": 1,
    "kumbham": 2,
    "meenam": 3,
    "medam": 4,
    "edavam": 5,
    "mithunam": 6,
    "karkidakam": 7,
}


def kali_ahargana_to_jd(ahargana: float) -> float:
    """Convert Kaliyuga civil day count (*ahargaṇa*) to Julian Day (UT)."""
    return KALIYUGA_EPOCH_JD + float(ahargana)


def jd_to_kali_ahargana(jd: float) -> float:
    """Convert Julian Day (UT) to Kaliyuga *ahargaṇa*."""
    return float(jd) - KALIYUGA_EPOCH_JD


def era_year_to_ce(
    era: IndianCalendarEra,
    year: int,
    elapsed_or_current: str = "elapsed",
    month_name: str | None = None,
) -> int:
    """Convert an Indian era year (Śaka, Vikrama, Kaliyuga, Kollam, or CE) to CE year."""
    adj = 0 if elapsed_or_current == "elapsed" else -1
    y = year + adj
    m_approx = INDIAN_MONTH_TO_GREGORIAN_APPROX.get((month_name or "").strip().lower())

    if era == IndianCalendarEra.CE_PROLEPTIC:
        return year
    if era == IndianCalendarEra.SAKA:
        # Pauṣa/Māgha/Phālguna fall in Jan–Mar of CE year (Śaka + 79)
        extra = 1 if (m_approx is not None and m_approx <= 3) else 0
        return y + SAKA_OFFSET_CE + extra
    if era == IndianCalendarEra.VIKRAMA:
        extra = 1 if (m_approx is not None and m_approx <= 3) else 0
        return y + VIKRAMA_OFFSET_CE + extra
    if era == IndianCalendarEra.KALIYUGA:
        extra = 1 if (m_approx is not None and m_approx <= 3) else 0
        return y + KALIYUGA_OFFSET_CE + extra
    if era == IndianCalendarEra.KOLLAM:
        # Kollam year starts mid-August (Chingam); months Jan–Jul fall in Kollam + 825
        extra = 1 if (m_approx is not None and m_approx <= 7) else 0
        return y + KOLLAM_OFFSET_CE + extra
    raise ValueError(f"Unsupported IndianCalendarEra: {era}")


def gregorian_to_jd(year: int, month: int, day: int, hour_utc: float = 0.0) -> float:
    """Convert proleptic Gregorian calendar date to Julian Day."""
    a = (14 - month) // 12
    y = year + 4800 - a
    m = month + 12 * a - 3
    jdn = day + (153 * m + 2) // 5 + 365 * y + y // 4 - y // 100 + y // 400 - 32045
    return float(jdn) - 0.5 + hour_utc / 24.0


def julian_calendar_to_jd(year: int, month: int, day: int, hour_utc: float = 0.0) -> float:
    """Convert historical Julian calendar date (pre-1582-10-15) to Julian Day."""
    a = (14 - month) // 12
    y = year + 4800 - a
    m = month + 12 * a - 3
    jdn = day + (153 * m + 2) // 5 + 365 * y + y // 4 - 32083
    return float(jdn) - 0.5 + hour_utc / 24.0


def jd_to_iso_utc(jd: float) -> str:
    """Convert a Julian Day to an ISO-8601 UTC timestamp string using Astropy."""
    t = Time(jd, format="jd", scale="utc")
    return str(t.isot) + "Z"


def resolve_historical_date_to_jd(date: HistoricalCalendarDate) -> float:
    """Resolve a HistoricalCalendarDate to an approximate or exact Julian Day.

    If `kali_ahargana` is supplied, uses exact Kaliyuga *ahargaṇa* conversion.
    Otherwise resolves era + month + paksha/tithi to a target JD window center
    suitable for ephemeris syzygy refinement.
    """
    if date.kali_ahargana is not None:
        return kali_ahargana_to_jd(date.kali_ahargana)

    ce_year = era_year_to_ce(
        date.era, date.year, date.elapsed_or_current, date.month_name
    )
    month = INDIAN_MONTH_TO_GREGORIAN_APPROX.get((date.month_name or "").strip().lower(), 6)
    # Approximate day-of-month from paksha + tithi if provided
    day = 15
    if date.tithi is not None:
        day = min(28, max(1, date.tithi if date.paksha == "shukla" else 15 + (date.tithi // 2)))

    # Use Julian calendar prior to Gregorian reform (1582-10-15)
    if (ce_year, month, day) < (1582, 10, 15):
        return julian_calendar_to_jd(ce_year, month, day, 12.0)
    return gregorian_to_jd(ce_year, month, day, 12.0)


def iso_utc_to_jd(iso_str: str) -> float:
    """Parse an ISO-8601 UTC timestamp into Julian Day."""
    cleaned = iso_str.replace("Z", "+00:00")
    dt = datetime.fromisoformat(cleaned).astimezone(UTC)
    hour_frac = dt.hour + dt.minute / 60.0 + (dt.second + dt.microsecond / 1e6) / 3600.0
    return gregorian_to_jd(dt.year, dt.month, dt.day, hour_frac)
