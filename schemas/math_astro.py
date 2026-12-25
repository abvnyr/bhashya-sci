"""Engine A schemas: Mathematics derivations, Lean 4 artifacts, and historical eclipse records."""

from __future__ import annotations

from enum import StrEnum
from typing import Literal

from pydantic import BaseModel, ConfigDict, Field, field_validator, model_validator

from schemas.provenance import VerifierArtifact, VerifierKind


class NumericEncodingKind(StrEnum):
    """Classical Indian numeric encoding conventions."""

    KATAPAYADI = "KATAPAYADI"
    BHUTASANKHYA = "BHUTASANKHYA"
    ARYABHATA_ALPHA = "ARYABHATA_ALPHA"
    STANDARD_SANSKRIT_NUMERAL = "STANDARD_SANSKRIT_NUMERAL"
    DECIMAL_PROSE = "DECIMAL_PROSE"


class DecodedQuantity(BaseModel):
    """A classical verse phrase decoded into a numerical or symbolic quantity."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    raw_phrase: str = Field(min_length=1)
    encoding: NumericEncodingKind
    decoded_value: int | float | str
    unit: str | None = None
    verse_ref: str = Field(min_length=1)
    notes: str | None = None


class MathematicalDerivation(BaseModel):
    """Structured Engine A1 mathematical derivation linked to SymPy and Lean 4 artifacts."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    derivation_id: str = Field(min_length=3)
    title: str = Field(min_length=4)
    tradition_lineage: str = Field(min_length=3)
    statement_modern: str = Field(min_length=5)
    sympy_expression: str | None = None
    decoded_constants: tuple[DecodedQuantity, ...] = ()
    derivation_steps: tuple[str, ...] = Field(min_length=1)
    lean4_module_name: str | None = None
    lean4_theorem_name: str | None = None
    lean4_source: str | None = None
    lean4_artifact: VerifierArtifact | None = None
    sympy_artifact: VerifierArtifact | None = None

    @field_validator("derivation_steps")
    @classmethod
    def _steps_non_empty(cls, steps: tuple[str, ...]) -> tuple[str, ...]:
        if any(not step.strip() for step in steps):
            raise ValueError("All derivation steps must be non-empty.")
        return steps

    @model_validator(mode="after")
    def _check_artifacts(self) -> MathematicalDerivation:
        if self.lean4_artifact is not None and self.lean4_artifact.verifier != VerifierKind.LEAN4:
            raise ValueError("lean4_artifact must have verifier=LEAN4.")
        if self.sympy_artifact is not None and self.sympy_artifact.verifier != VerifierKind.SYMPY:
            raise ValueError("sympy_artifact must have verifier=SYMPY.")
        if self.lean4_artifact is not None and not self.lean4_source:
            raise ValueError("lean4_source is required when lean4_artifact is provided.")
        return self


class IndianCalendarEra(StrEnum):
    """Historical Indian calendar eras supported by Engine A2 converters."""

    SAKA = "SAKA"
    VIKRAMA = "VIKRAMA"
    KALIYUGA = "KALIYUGA"
    KOLLAM = "KOLLAM"
    CE_PROLEPTIC = "CE_PROLEPTIC"


class EclipseKind(StrEnum):
    """Astronomical event type validated against NASA JPL ephemerides."""

    SOLAR_TOTAL = "SOLAR_TOTAL"
    SOLAR_ANNULAR = "SOLAR_ANNULAR"
    SOLAR_PARTIAL = "SOLAR_PARTIAL"
    SOLAR_HYBRID = "SOLAR_HYBRID"
    LUNAR_TOTAL = "LUNAR_TOTAL"
    LUNAR_PARTIAL = "LUNAR_PARTIAL"
    LUNAR_PENUMBRAL = "LUNAR_PENUMBRAL"
    CONJUNCTION = "CONJUNCTION"


class HistoricalCalendarDate(BaseModel):
    """Classical Indian date specification prior to Julian Day conversion."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    era: IndianCalendarEra
    year: int
    elapsed_or_current: Literal["elapsed", "current"] = "elapsed"
    month_name: str | None = None
    paksha: Literal["shukla", "krishna"] | None = None
    tithi: int | None = Field(default=None, ge=1, le=15)
    kali_ahargana: int | None = Field(default=None, ge=0)
    weekday: str | None = None


class ObserverLocation(BaseModel):
    """Geographic coordinates of an observational site or inscription provenance."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    name: str = Field(min_length=2)
    latitude_deg: float = Field(ge=-90.0, le=90.0)
    longitude_deg: float = Field(ge=-180.0, le=180.0)
    elevation_m: float = Field(default=0.0, ge=-500.0, le=9000.0)


class EclipseRecord(BaseModel):
    """Engine A2 historical eclipse or planetary conjunction cross-checked with JPL DE440/DE441."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    event_id: str = Field(min_length=3)
    kind: EclipseKind
    calendar_date: HistoricalCalendarDate
    resolved_julian_day: float = Field(gt=0.0)
    resolved_utc_iso: str = Field(min_length=10)
    observer: ObserverLocation
    recorded_magnitude: float | None = Field(default=None, ge=0.0, le=2.5)
    recorded_duration_minutes: float | None = Field(default=None, gt=0.0, le=600.0)
    ephemeris_kernel: str = Field(default="de441", min_length=3)
    computed_separation_deg: float | None = Field(default=None, ge=0.0, le=180.0)
    time_residual_minutes: float | None = None
    ephemeris_artifact: VerifierArtifact | None = None

    @model_validator(mode="after")
    def _validate_ephemeris_artifact(self) -> EclipseRecord:
        if (
            self.ephemeris_artifact is not None
            and self.ephemeris_artifact.verifier != VerifierKind.JPL_EPHEMERIS
        ):
            raise ValueError("ephemeris_artifact must have verifier=JPL_EPHEMERIS.")
        return self
