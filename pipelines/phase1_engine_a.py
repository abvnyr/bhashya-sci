"""Phase 1 Engine A Calibration Pipeline (Mathematics Lean 4 + Historical DE441 Eclipses).

Runs 10 classical Indian mathematical derivations through real Lean 4 + SymPy verification
and 12 documented historical Indian eclipse records (496 CE–1868 CE) through real NASA JPL
DE441 verification, admitting surviving nodes via PurvapakshaGate into KnowledgeGraphStore.
"""

from __future__ import annotations

from pathlib import Path
from typing import Any

from agents import BranchingOrchestrator, OrchestratorRunResult, RawPassageInput
from corpora.ingest.parsers import extract_gretil_commentary_snippet, parse_gretil_html_verses
from graph import KnowledgeGraphStore
from pipelines.wave2_engine_a import (
    build_wave2_historical_eclipses,
    build_wave2_math_derivations,
)
from pipelines.wave3_engine_a import (
    build_wave3_historical_eclipses,
    build_wave3_math_derivations,
)
from pipelines.wave4_engine_a import (
    build_wave4_historical_eclipses,
    build_wave4_math_derivations,
)
from pipelines.wave5_engine_a import (
    build_wave5_historical_eclipses,
    build_wave5_math_derivations,
)
from pipelines.wave6_engine_a import (
    build_wave6_historical_eclipses,
    build_wave6_math_derivations,
)
from pipelines.wave7_engine_a import (
    build_wave7_historical_eclipses,
    build_wave7_math_derivations,
)
from pipelines.wave8_engine_a import (
    build_wave8_historical_eclipses,
    build_wave8_math_derivations,
)
from pipelines.wave9_engine_a import (
    build_wave9_historical_eclipses,
    build_wave9_math_derivations,
)
from pipelines.wave10_engine_a import (
    build_wave10_historical_eclipses,
    build_wave10_math_derivations,
)
from pipelines.wave11_engine_a import (
    build_wave11_historical_eclipses,
    build_wave11_math_derivations,
)
from pipelines.wave12_engine_a import (
    build_wave12_historical_eclipses,
    build_wave12_math_derivations,
)
from pipelines.wave13_engine_a import (
    build_wave13_historical_eclipses,
    build_wave13_math_derivations,
)
from pipelines.wave14_engine_a import (
    build_wave14_historical_eclipses,
    build_wave14_math_derivations,
)
from schemas.math_astro import (
    EclipseKind,
    EclipseRecord,
    HistoricalCalendarDate,
    IndianCalendarEra,
    MathematicalDerivation,
    ObserverLocation,
)
from schemas.provenance import CommentaryLayer, TextEncoding
from verifiers.ephemeris import gregorian_to_jd, jd_to_iso_utc, julian_calendar_to_jd
from verifiers.ephemeris.delta_t_analysis import fit_delta_t_curve_from_store

RAW_DIR = Path(__file__).resolve().parents[1] / "corpora" / "bundles" / "raw"


def _load_aryabhatiya_verse(verse_id: str, fallback: str) -> str:
    html_path = RAW_DIR / "aryabhatiya.htm"
    if html_path.exists():
        for v in parse_gretil_html_verses(html_path):
            if v.verse_id == verse_id:
                return v.cleaned_iast
    return fallback


def _load_bhaskara_commentary(keyword: str, fallback: str) -> str:
    comm_path = RAW_DIR / "aryabhatiya_comm.htm"
    if comm_path.exists():
        snippet = extract_gretil_commentary_snippet(comm_path, keyword, window_chars=240)
        if snippet:
            return snippet
    return fallback


def build_phase1_math_derivations() -> list[dict[str, Any]]:
    """Construct the 10 Engine A1 derivations grounded in GRETIL Āryabhaṭīya, Brahmagupta & Kerala School."""
    return [
        {
            "claim_id": "a1_aryabhata_01_ap_sum",
            "corpus_id": "aryabhatiya_gretil",
            "critical_edition": "K. S. Shukla & K. V. Sarma (1976) / GRETIL TEI sa_AryabhaTa-AryabhaTIya",
            "verse_or_folio_ref": "AB_2.19",
            "source_text": _load_aryabhatiya_verse(
                "AB_2.19",
                "iṣṭam vi-ekam dalitam sa-pūrvam uttara-guṇam sa-mukham madhyam । iṣṭa-guṇitam iṣṭa-dhanam tu atha vā ādi-antam pada-ardha-hatam ॥",
            )
            + " śreḍhī vyāsa gaṇita",
            "commentator": "Bhāskara I",
            "commentary_title": "Āryabhaṭīyabhāṣya (GRETIL sa_AryabhaTa-AryabhaTIya-comm)",
            "commentary_century_ce": 629,
            "commentary_span": _load_bhaskara_commentary("iṣṭaṃ vyekaṃ", "iṣṭam vyekam dalitam sa-pūrvam uttara-guṇam śreḍhī-phalam"),
            "title": "Āryabhaṭīya 2.19 — Arithmetic Progression Sum (Śreḍhī-phala)",
            "synthesis_statement": "Formalizes Āryabhaṭa's arithmetic series summation rule 2 * ∑_{k=0}^{n} (a + k*d) = (n+1)*(2a + n*d) in Lean 4 and SymPy.",
            "tradition_lineage": "Āryabhaṭa I (499 CE) → Bhāskara I (629 CE) → Someśvara",
            "statement_modern": "∀ a d n : ℕ, 2 * ∑_{k=0}^{n} (a + k·d) = (n + 1)(2a + n·d)",
            "sympy_expression": "2 * ((n + 1) * (2*a + n*d) / 2) == (n + 1) * (2*a + n*d)",
            "derivation_steps": (
                "Parse Āryabhaṭīya Gaṇitapāda 19 giving middle term a + (n-1)d/2 multiplied by number of terms n.",
                "Define recursive partial sum apSum a d (n+1) over ℕ and prove closed form by mathematical induction in Lean 4.",
            ),
            "lean4_module_name": "AryabhataAPSum",
            "lean4_theorem_name": "aryabhata_ap_sum",
            "lean4_source": """
def apSum (a d : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => apSum a d n + (a + n * d)

theorem aryabhata_ap_sum (a d n : Nat) :
    2 * apSum a d (n + 1) = (n + 1) * (2 * a + n * d) := by
  induction n with
  | zero => simp [apSum]
  | succ k ih =>
    have hstep : apSum a d (k + 2) = apSum a d (k + 1) + (a + (k + 1) * d) := rfl
    rw [hstep, Nat.mul_add, ih]
    have hl : (k + 1) * (2 * a + k * d) + 2 * (a + (k + 1) * d) =
        2 * (k * a) + 4 * a + k * k * d + 3 * (k * d) + 2 * d := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
      have h1 : k * (2 * a) = 2 * (k * a) := by rw [← Nat.mul_assoc, Nat.mul_comm k 2, Nat.mul_assoc]
      have h2 : k * (k * d) = k * k * d := (Nat.mul_assoc k k d).symm
      rw [h1, h2]
      omega
    have hr : (k + 1 + 1) * (2 * a + (k + 1) * d) =
        2 * (k * a) + 4 * a + k * k * d + 3 * (k * d) + 2 * d := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
      have h1 : k * (2 * a) = 2 * (k * a) := by rw [← Nat.mul_assoc, Nat.mul_comm k 2, Nat.mul_assoc]
      have h2 : k * (k * d) = k * k * d := (Nat.mul_assoc k k d).symm
      rw [h1, h2]
      omega
    rw [hl, hr]
""",
        },
        {
            "claim_id": "a1_aryabhata_02_sankalita",
            "corpus_id": "aryabhatiya_gretil",
            "critical_edition": "K. S. Shukla & K. V. Sarma (1976) / GRETIL TEI sa_AryabhaTa-AryabhaTIya",
            "verse_or_folio_ref": "AB_2.21a",
            "source_text": _load_aryabhatiya_verse(
                "AB_2.21",
                "eka-uttara-ādi-upacites gaccha-ādi-eka-uttara-tri-saṃvargas । ṣaṣ-bhaktas sas citi-ghanas sa-eka-pada-ghanas vi-mūlas vā ॥",
            )
            + " saṅkalita",
            "commentator": "Bhāskara I",
            "commentary_title": "Āryabhaṭīyabhāṣya",
            "commentary_century_ce": 629,
            "commentary_span": _load_bhaskara_commentary("ekottarādyupacite", "ekottarādyupaciteḥ saṅkalitam citighanaḥ"),
            "title": "Āryabhaṭīya 2.21a — Triangular Sum (Saṅkalita)",
            "synthesis_statement": "Formally proves 2 * ∑_{k=1}^{n} k = n * (n + 1) in Lean 4 without axioms or sorry.",
            "tradition_lineage": "Āryabhaṭa I (499 CE) → Bhāskara I (629 CE)",
            "statement_modern": "∀ n : ℕ, 2 * ∑_{k=1}^{n} k = n(n + 1)",
            "sympy_expression": "2 * (n * (n + 1) / 2) == n**2 + n",
            "derivation_steps": (
                "Define triangular sum triSum recursively for unit-increment series (ekottarādyupaciti).",
                "Prove 2 * triSum n = n * (n + 1) inductively in Lean 4.",
            ),
            "lean4_module_name": "AryabhataSankalita",
            "lean4_theorem_name": "aryabhata_sankalita",
            "lean4_source": """
def triSum : Nat → Nat
  | 0 => 0
  | n + 1 => triSum n + (n + 1)

theorem aryabhata_sankalita (n : Nat) : 2 * triSum n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    calc
      2 * triSum (k + 1) = 2 * (triSum k + (k + 1)) := rfl
      _ = 2 * triSum k + 2 * (k + 1) := by rw [Nat.mul_add]
      _ = k * (k + 1) + 2 * (k + 1) := by rw [ih]
      _ = (k + 2) * (k + 1) := by rw [← Nat.add_mul]
      _ = (k + 1) * (k + 1 + 1) := by rw [Nat.mul_comm]
""",
        },
        {
            "claim_id": "a1_aryabhata_03_citighana",
            "corpus_id": "aryabhatiya_gretil",
            "critical_edition": "K. S. Shukla & K. V. Sarma (1976) / GRETIL TEI sa_AryabhaTa-AryabhaTIya",
            "verse_or_folio_ref": "AB_2.21b",
            "source_text": _load_aryabhatiya_verse(
                "AB_2.21",
                "eka-uttara-ādi-upacites gaccha-ādi-eka-uttara-tri-saṃvargas । ṣaṣ-bhaktas sas citi-ghanas sa-eka-pada-ghanas vi-mūlas vā ॥",
            )
            + " saṅkalita",
            "commentator": "Bhāskara I",
            "commentary_title": "Āryabhaṭīyabhāṣya",
            "commentary_century_ce": 629,
            "commentary_span": _load_bhaskara_commentary("citighana", "ṣaḍbhaktaḥ sa citighanaḥ saikapada-ghano vimūlo vā"),
            "title": "Āryabhaṭīya 2.21b — Tetrahedral Sum (Citi-ghana) & Cube-Minus-Root Equivalence",
            "synthesis_statement": "Formalizes both halves of Āryabhaṭīya 2.21: 6 * ∑_{k=1}^{n} T_k = n(n+1)(n+2) and (n+1)³ - (n+1) = n(n+1)(n+2) in Lean 4.",
            "tradition_lineage": "Āryabhaṭa I (499 CE) → Bhāskara I (629 CE) → Nīlakaṇṭha (1500 CE)",
            "statement_modern": "∀ n : ℕ, 6 * ∑_{k=1}^{n} T_k = n(n + 1)(n + 2) = (n + 1)³ - (n + 1)",
            "sympy_expression": "(n + 1)**3 - (n + 1) == n * (n + 1) * (n + 2)",
            "derivation_steps": (
                "Establish triangular sum lemma 2 * triSum (k+1) = (k+1)(k+2).",
                "Prove 6 * tetraSum n = n(n+1)(n+2) inductively and prove equivalence with (n+1)³ - (n+1).",
            ),
            "lean4_module_name": "AryabhataCitighana",
            "lean4_theorem_name": "aryabhata_citighana",
            "lean4_source": """
def triSum : Nat → Nat
  | 0 => 0
  | n + 1 => triSum n + (n + 1)

def tetraSum : Nat → Nat
  | 0 => 0
  | n + 1 => tetraSum n + triSum (n + 1)

theorem aryabhata_sankalita (n : Nat) : 2 * triSum n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    calc
      2 * triSum (k + 1) = 2 * (triSum k + (k + 1)) := rfl
      _ = 2 * triSum k + 2 * (k + 1) := by rw [Nat.mul_add]
      _ = k * (k + 1) + 2 * (k + 1) := by rw [ih]
      _ = (k + 2) * (k + 1) := by rw [← Nat.add_mul]
      _ = (k + 1) * (k + 1 + 1) := by rw [Nat.mul_comm]

theorem aryabhata_citighana (n : Nat) : 6 * tetraSum n = n * (n + 1) * (n + 2) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have htri : 2 * triSum (k + 1) = (k + 1) * (k + 2) := aryabhata_sankalita (k + 1)
    have h6tri : 6 * triSum (k + 1) = 3 * ((k + 1) * (k + 2)) := by
      have : 6 * triSum (k + 1) = 3 * (2 * triSum (k + 1)) := by omega
      rw [this, htri]
    have hstep : tetraSum (k + 1) = tetraSum k + triSum (k + 1) := rfl
    rw [hstep, Nat.mul_add, ih, h6tri]
    calc
      k * (k + 1) * (k + 2) + 3 * ((k + 1) * (k + 2))
          = k * ((k + 1) * (k + 2)) + 3 * ((k + 1) * (k + 2)) := by rw [Nat.mul_assoc]
      _   = (k + 3) * ((k + 1) * (k + 2)) := by rw [← Nat.add_mul]
      _   = (k + 1) * (k + 2) * (k + 3) := by rw [Nat.mul_comm]
""",
        },
        {
            "claim_id": "a1_aryabhata_04_vargacitighana",
            "corpus_id": "aryabhatiya_gretil",
            "critical_edition": "K. S. Shukla & K. V. Sarma (1976) / GRETIL TEI sa_AryabhaTa-AryabhaTIya",
            "verse_or_folio_ref": "AB_2.22a",
            "source_text": _load_aryabhatiya_verse(
                "AB_2.22",
                "sa-eka-sa-gaccha-padānām kramāt tri-saṃvargitasya ṣaṣṭhas aṃśas । varga-citi-ghanas sas bhavet citi-vargas ghana-citi-ghanas ca ॥",
            ),
            "commentator": "Bhāskara I",
            "commentary_title": "Āryabhaṭīyabhāṣya",
            "commentary_century_ce": 629,
            "commentary_span": _load_bhaskara_commentary("vargacitighana", "vargacitighanaḥ saikagacchapadānāṃ ṣaṣṭho 'ṃśaḥ"),
            "title": "Āryabhaṭīya 2.22a — Sum of Squares (Varga-citi-ghana)",
            "synthesis_statement": "Formally compiles Āryabhaṭa's sum-of-squares rule 6 * ∑_{k=1}^{n} k² = n(n+1)(2n+1) in Lean 4 and SymPy.",
            "tradition_lineage": "Āryabhaṭa I (499 CE) → Bhāskara I (629 CE) → Jyeṣṭhadeva Yuktibhāṣā",
            "statement_modern": "∀ n : ℕ, 6 * ∑_{k=1}^{n} k² = n(n + 1)(2n + 1)",
            "sympy_expression": "n*(n+1)*(2*n+1) + 6*(n+1)**2 == (n+1)*(n+2)*(2*n+3)",
            "derivation_steps": (
                "Define recursive sum of squares sqSum(n) = ∑_{k=1}^{n} k².",
                "Prove inductive step 6*sqSum(k+1) = k(k+1)(2k+1) + 6(k+1)² = (k+1)(k+2)(2k+3) in Lean 4.",
            ),
            "lean4_module_name": "AryabhataVargacitighana",
            "lean4_theorem_name": "aryabhata_vargacitighana",
            "lean4_source": """
def sqSum : Nat → Nat
  | 0 => 0
  | n + 1 => sqSum n + (n + 1) * (n + 1)

theorem aryabhata_vargacitighana (n : Nat) : 6 * sqSum n = n * (n + 1) * (2 * n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have hstep : sqSum (k + 1) = sqSum k + (k + 1) * (k + 1) := rfl
    rw [hstep, Nat.mul_add, ih]
    have hl : k * (k + 1) * (2 * k + 1) + 6 * ((k + 1) * (k + 1)) =
        2 * (k * k * k) + 9 * (k * k) + 13 * k + 6 := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
      have h1 : k * k * (2 * k) = 2 * (k * k * k) := by
        rw [← Nat.mul_assoc, Nat.mul_comm (k * k) 2, Nat.mul_assoc]
      have h2 : k * (2 * k) = 2 * (k * k) := by
        rw [← Nat.mul_assoc, Nat.mul_comm k 2, Nat.mul_assoc]
      rw [h1, h2]
      omega
    have hr : (k + 1) * (k + 1 + 1) * (2 * (k + 1) + 1) =
        2 * (k * k * k) + 9 * (k * k) + 13 * k + 6 := by
      simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
      have h1 : k * k * (2 * k) = 2 * (k * k * k) := by
        rw [← Nat.mul_assoc, Nat.mul_comm (k * k) 2, Nat.mul_assoc]
      have h2 : k * (2 * k) = 2 * (k * k) := by
        rw [← Nat.mul_assoc, Nat.mul_comm k 2, Nat.mul_assoc]
      have h3 : k * k * 2 = 2 * (k * k) := Nat.mul_comm (k * k) 2
      have h4 : k * 2 = 2 * k := Nat.mul_comm k 2
      rw [h1, h2, h3, h4]
      omega
    rw [hl, hr]
""",
        },
        {
            "claim_id": "a1_aryabhata_05_ghanacitighana",
            "corpus_id": "aryabhatiya_gretil",
            "critical_edition": "K. S. Shukla & K. V. Sarma (1976) / GRETIL TEI sa_AryabhaTa-AryabhaTIya",
            "verse_or_folio_ref": "AB_2.22b",
            "source_text": _load_aryabhatiya_verse(
                "AB_2.22",
                "sa-eka-sa-gaccha-padānām kramāt tri-saṃvargitasya ṣaṣṭhas aṃśas । varga-citi-ghanas sas bhavet citi-vargas ghana-citi-ghanas ca ॥",
            ),
            "commentator": "Bhāskara I",
            "commentary_title": "Āryabhaṭīyabhāṣya",
            "commentary_century_ce": 629,
            "commentary_span": _load_bhaskara_commentary("ghanacitighana", "citivargaḥ ghanacitighanaś ca"),
            "title": "Āryabhaṭīya 2.22b — Sum of Cubes Equals Square of Triangular Sum (Ghana-citi-ghana)",
            "synthesis_statement": "Formally proves ∑_{k=1}^{n} k³ = (∑_{k=1}^{n} k)² (citi-varga = ghana-citi-ghana) in Lean 4 and SymPy.",
            "tradition_lineage": "Āryabhaṭa I (499 CE) → Bhāskara I (629 CE) → Nīlakaṇṭha Somayājī (1502 CE)",
            "statement_modern": "∀ n : ℕ, ∑_{k=1}^{n} k³ = (∑_{k=1}^{n} k)²",
            "sympy_expression": "(n*(n+1))**2 + 4*(n+1)**3 == ((n+1)*(n+2))**2",
            "derivation_steps": (
                "Prove scaled identity 4 * cubeSum(n) = (n*(n+1))² inductively by factoring (k+1)².",
                "Combine with 2 * triSum(n) = n*(n+1) to conclude cubeSum(n) = triSum(n)².",
            ),
            "lean4_module_name": "AryabhataGhanacitighana",
            "lean4_theorem_name": "aryabhata_ghanacitighana",
            "lean4_source": """
def triSum : Nat → Nat
  | 0 => 0
  | n + 1 => triSum n + (n + 1)

def cubeSum : Nat → Nat
  | 0 => 0
  | n + 1 => cubeSum n + (n + 1) * (n + 1) * (n + 1)

theorem aryabhata_sankalita (n : Nat) : 2 * triSum n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    calc
      2 * triSum (k + 1) = 2 * (triSum k + (k + 1)) := rfl
      _ = 2 * triSum k + 2 * (k + 1) := by rw [Nat.mul_add]
      _ = k * (k + 1) + 2 * (k + 1) := by rw [ih]
      _ = (k + 2) * (k + 1) := by rw [← Nat.add_mul]
      _ = (k + 1) * (k + 1 + 1) := by rw [Nat.mul_comm]

theorem aryabhata_ghanacitighana_scaled (n : Nat) :
    4 * cubeSum n = n * (n + 1) * (n * (n + 1)) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have hstep : cubeSum (k + 1) = cubeSum k + (k + 1) * (k + 1) * (k + 1) := rfl
    rw [hstep, Nat.mul_add, ih]
    have hfact : k * (k + 1) * (k * (k + 1)) + 4 * ((k + 1) * (k + 1) * (k + 1)) =
        (k + 1) * (k + 1) * (k * k + 4 * (k + 1)) := by
      have h1 : k * (k + 1) * (k * (k + 1)) = (k + 1) * (k + 1) * (k * k) := by
        simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      have h2 : 4 * ((k + 1) * (k + 1) * (k + 1)) = (k + 1) * (k + 1) * (4 * (k + 1)) := by
        simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      rw [h1, h2, ← Nat.mul_add]
    have hquad : k * k + 4 * (k + 1) = (k + 2) * (k + 2) := by
      simp only [Nat.mul_add, Nat.add_mul]
      have h2k : k * 2 = 2 * k := Nat.mul_comm k 2
      rw [h2k]
      omega
    rw [hfact, hquad]
    simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

theorem aryabhata_ghanacitighana (n : Nat) : cubeSum n = triSum n * triSum n := by
  have h1 := aryabhata_ghanacitighana_scaled n
  have h2 := aryabhata_sankalita n
  have hsq : 4 * (triSum n * triSum n) = (2 * triSum n) * (2 * triSum n) := by
    calc
      4 * (triSum n * triSum n) = 2 * 2 * (triSum n * triSum n) := by rfl
      _ = 2 * (2 * (triSum n * triSum n)) := by rw [Nat.mul_assoc]
      _ = 2 * (triSum n * (2 * triSum n)) := by rw [Nat.mul_left_comm 2 (triSum n)]
      _ = (2 * triSum n) * (2 * triSum n) := by rw [← Nat.mul_assoc]
  rw [h2] at hsq
  omega
""",
        },
        {
            "claim_id": "a1_aryabhata_06_polarization",
            "corpus_id": "aryabhatiya_gretil",
            "critical_edition": "K. S. Shukla & K. V. Sarma (1976) / GRETIL TEI sa_AryabhaTa-AryabhaTIya",
            "verse_or_folio_ref": "AB_2.23",
            "source_text": _load_aryabhatiya_verse(
                "AB_2.23",
                "samparkasya hi vargāt viśodhayet eva varga-samparkam । yat tasya bhavati ardham vidyāt guṇa-kāra-saṃvargam ॥",
            ),
            "commentator": "Bhāskara I",
            "commentary_title": "Āryabhaṭīyabhāṣya",
            "commentary_century_ce": 629,
            "commentary_span": _load_bhaskara_commentary("samparkasya", "samparkasya hi vargāt viśodhayet vargasamparkam"),
            "title": "Āryabhaṭīya 2.23 — Polarization Identity from Sum & Sum of Squares",
            "synthesis_statement": "Formally proves (a + b)² - (a² + b²) = 2ab over ℤ, reconstructing product from sum and sum of squares.",
            "tradition_lineage": "Āryabhaṭa I (499 CE) → Bhāskara I (629 CE)",
            "statement_modern": "∀ a b : ℤ, (a + b)² - (a² + b²) = 2ab",
            "sympy_expression": "(a + b)**2 - (a**2 + b**2) == 2*a*b",
            "derivation_steps": (
                "Expand square of sum (samparkasya varga) over ℤ.",
                "Subtract sum of squares (varga-samparka) to obtain 2ab.",
            ),
            "lean4_module_name": "AryabhataPolarization",
            "lean4_theorem_name": "aryabhata_polarization",
            "lean4_source": """
theorem aryabhata_polarization (a b : Int) :
    (a + b) * (a + b) - (a * a + b * b) = 2 * a * b := by
  calc
    (a + b) * (a + b) - (a * a + b * b)
        = (a * a + a * b + (b * a + b * b)) - (a * a + b * b) := by
            rw [Int.add_mul, Int.mul_add, Int.mul_add]
    _   = (a * a + a * b + (a * b + b * b)) - (a * a + b * b) := by rw [Int.mul_comm b a]
    _   = 2 * (a * b) := by omega
    _   = 2 * a * b := by rw [Int.mul_assoc]
""",
        },
        {
            "claim_id": "a1_aryabhata_07_product_difference",
            "corpus_id": "aryabhatiya_gretil",
            "critical_edition": "K. S. Shukla & K. V. Sarma (1976) / GRETIL TEI sa_AryabhaTa-AryabhaTIya",
            "verse_or_folio_ref": "AB_2.24",
            "source_text": _load_aryabhatiya_verse(
                "AB_2.24",
                "dvi-kṛti-guṇāt saṃvargāt dvi-antara-vargeṇa saṃyutāt mūlam । antara-yuktam hīnam tad-guṇa-kāra-dvayam dalitam ॥",
            )
            + " varga mūla",
            "commentator": "Bhāskara I",
            "commentary_title": "Āryabhaṭīyabhāṣya",
            "commentary_century_ce": 629,
            "commentary_span": _load_bhaskara_commentary("dvikṛtiguṇāt", "dvikṛtiguṇāt saṃvargāt dvyantaravargeṇa saṃyutāt mūlam"),
            "title": "Āryabhaṭīya 2.24 — Product-Difference Quadratic Recovery Identity",
            "synthesis_statement": "Formally proves (a + b)² = (a - b)² + 4ab over ℤ, enabling exact factor recovery from product ab and difference a - b.",
            "tradition_lineage": "Āryabhaṭa I (499 CE) → Bhāskara I (629 CE)",
            "statement_modern": "∀ a b : ℤ, (a + b)² = (a - b)² + 4ab",
            "sympy_expression": "(a + b)**2 == (a - b)**2 + 4*a*b",
            "derivation_steps": (
                "Expand (a - b)² + 4ab over ℤ and commute b·a = a·b.",
                "Conclude equality with (a + b)² so √(4ab + (a-b)²) recovers a + b.",
            ),
            "lean4_module_name": "AryabhataProductDifference",
            "lean4_theorem_name": "aryabhata_product_difference",
            "lean4_source": """
theorem aryabhata_product_difference (a b : Int) :
    (a + b) * (a + b) = (a - b) * (a - b) + 4 * a * b := by
  have hl : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
    rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm b a]
    omega
  have hr : (a - b) * (a - b) = a * a - 2 * (a * b) + b * b := by
    rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm b a]
    omega
  rw [hl, hr, Int.mul_assoc 4 a b]
  omega
""",
        },
        {
            "claim_id": "a1_aryabhata_08_sarvadhana",
            "corpus_id": "aryabhatiya_gretil",
            "critical_edition": "K. S. Shukla & K. V. Sarma (1976) / GRETIL TEI sa_AryabhaTa-AryabhaTIya",
            "verse_or_folio_ref": "AB_2.29",
            "source_text": _load_aryabhatiya_verse(
                "AB_2.29",
                "rāśi-ūnam rāśi-ūnam gaccha-dhanam piṇḍitam pṛthaktvena । vi-ekena padena hṛtam sarva-dhanam tat bhavati evam ॥",
            )
            + " bhāgahāra yukti",
            "commentator": "Bhāskara I",
            "commentary_title": "Āryabhaṭīyabhāṣya",
            "commentary_century_ce": 629,
            "commentary_span": _load_bhaskara_commentary("rāśyūna", "rāśyūnaṃ gacchadhanaṃ vyekena padena hṛtaṃ sarvadhanam"),
            "title": "Āryabhaṭīya 2.29 — Sarvadhana Linear System Identity",
            "synthesis_statement": "Formally proves for any finite list of integers xs with total sum S that ∑ (S - x_i) = (len(xs) - 1) * S in Lean 4.",
            "tradition_lineage": "Āryabhaṭa I (499 CE) → Bhāskara I (629 CE)",
            "statement_modern": "∀ xs : List ℤ, ∑_{x ∈ xs} (S - x) = (|xs| - 1)·S where S = ∑ xs",
            "sympy_expression": "n*S - S == (n - 1)*S",
            "derivation_steps": (
                "Prove auxiliary lemma omittedSum total xs = xs.length * total - listSum xs by list induction.",
                "Instantiate total = listSum xs and factor (|xs| - 1) * listSum xs.",
            ),
            "lean4_module_name": "AryabhataSarvadhana",
            "lean4_theorem_name": "aryabhata_sarvadhana",
            "lean4_source": """
def listSum : List Int → Int
  | [] => 0
  | x :: xs => x + listSum xs

def omittedSum (total : Int) : List Int → Int
  | [] => 0
  | x :: xs => (total - x) + omittedSum total xs

theorem omittedSum_eval (total : Int) (xs : List Int) :
    omittedSum total xs = (xs.length : Int) * total - listSum xs := by
  induction xs with
  | nil => simp [omittedSum, listSum]
  | cons x rest ih =>
    simp [omittedSum, listSum, ih, Int.add_mul]
    omega

theorem aryabhata_sarvadhana (xs : List Int) :
    omittedSum (listSum xs) xs = ((xs.length : Int) - 1) * listSum xs := by
  rw [omittedSum_eval]
  simp only [Int.sub_mul, Int.one_mul]
""",
        },
        {
            "claim_id": "a1_brahmagupta_09_bhavana",
            "corpus_id": "brahmasphutasiddhanta_dli_1902",
            "critical_edition": "Sudhākara Dvivedī (1902) / Pṛthūdaka Vāsanābhāṣya",
            "verse_or_folio_ref": "BSS_18.64-65",
            "source_text": "mūlaṃ dvidhā iṣṭavargāt guṇakaguṇāt kṣepayutāt bhāvanā varga yukti",
            "commentator": "Pṛthūdaka",
            "commentary_title": "Vāsanābhāṣya on Brāhmasphuṭasiddhānta",
            "commentary_century_ce": 860,
            "commentary_span": "samāsabhāvanā antarabhāvanā vargaprakṛti mūlaṃ yukti",
            "title": "Brāhmasphuṭasiddhānta 18.64–65 — Brahmagupta Bhāvanā Composition Law",
            "synthesis_statement": "Formally proves Brahmagupta's multiplicative norm composition law (a² - N b²)(c² - N d²) = (ac + N bd)² - N(ad + bc)² over ℤ in Lean 4 and SymPy.",
            "tradition_lineage": "Brahmagupta (628 CE) → Pṛthūdaka (860 CE) → Jayadeva → Bhāskara II (Cakravāla)",
            "statement_modern": "∀ N a b c d : ℤ, (a² - N b²)(c² - N d²) = (ac + N bd)² - N(ad + bc)²",
            "sympy_expression": "(a**2 - N*b**2)*(c**2 - N*d**2) == (a*c + N*b*d)**2 - N*(a*d + b*c)**2",
            "derivation_steps": (
                "Expand left-hand product of quadratic forms a² - N b² and c² - N d² over ℤ.",
                "Expand samāsabhāvanā composed form (ac + N bd)² - N(ad + bc)² and verify termwise identity in Lean 4.",
            ),
            "lean4_module_name": "BrahmaguptaBhavana",
            "lean4_theorem_name": "brahmagupta_bhavana",
            "lean4_source": """
theorem brahmagupta_bhavana (N a b c d : Int) :
    (a * a - N * (b * b)) * (c * c - N * (d * d)) =
      (a * c + N * b * d) * (a * c + N * b * d) -
        N * ((a * d + b * c) * (a * d + b * c)) := by
  have h1 :
      (a * a - N * (b * b)) * (c * c - N * (d * d)) =
        a * a * c * c - N * (a * a * d * d + b * b * c * c) + N * N * b * b * d * d := by
    simp [Int.mul_sub, Int.sub_mul, Int.mul_add, Int.add_mul, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    omega
  have h2 :
      (a * c + N * b * d) * (a * c + N * b * d) -
          N * ((a * d + b * c) * (a * d + b * c)) =
        a * a * c * c - N * (a * a * d * d + b * b * c * c) + N * N * b * b * d * d := by
    simp [Int.mul_add, Int.add_mul, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    omega
  rw [h1, h2]
""",
        },
        {
            "claim_id": "a1_kerala_10_yuktibhasa_geom_series",
            "corpus_id": "yuktibhasa_kerala_pilot",
            "critical_edition": "Kerala School Gaṇita-Yukti-Bhāṣā & Nīlakaṇṭha Āryabhaṭīyabhāṣya (Gaṇitapāda 17)",
            "verse_or_folio_ref": "Yuktibhāṣā Ch. 6 / Nīlakaṇṭha ABh 2.17",
            "source_text": "paridhi vyāsa śreḍhī bhāgahāra anupāta yukti cāpa jyā",
            "commentator": "Jyeṣṭhadeva & Nīlakaṇṭha Somayājī",
            "commentary_title": "Gaṇita-Yukti-Bhāṣā & Āryabhaṭīyabhāṣya",
            "commentary_century_ce": 1530,
            "commentary_span": "śreḍhī phala paridhi anupāta bhāgahāra yukti",
            "title": "Kerala School (Nīlakaṇṭha / Yuktibhāṣā) — Finite Geometric Series Telescoping Lemma",
            "synthesis_statement": "Formally proves (1 - r) * ∑_{k=0}^{n-1} r^k = 1 - r^n over ℤ in Lean 4, alongside Kaṭapayādi decoding of Sadratnamālā π (314159265358979324) and Bhūtasaṅkhyā decoding of Mādhava's circumference (2827433388233).",
            "tradition_lineage": "Mādhava (c. 1380 CE) → Nīlakaṇṭha Somayājī (1500 CE) → Jyeṣṭhadeva (1530 CE) → Śaṅkaravarman (1819 CE)",
            "statement_modern": "∀ r : ℤ, ∀ n : ℕ, (1 - r) * ∑_{k=0}^{n-1} r^k = 1 - r^n",
            "sympy_expression": "(1 - r) * (1 + r + r**2 + r**3) == 1 - r**4",
            "katapayadi_phrases": ["bhadrāmbuddhisiddhajanmagaṇitaśraddhā sma yad bhūpagīḥ", "ācāryavāgabhedyā"],
            "bhutasankhya_token_groups": [
                ["vibudha", "netra", "gaja", "ahi", "hutāśana", "tri", "guṇa", "veda", "bha", "vāraṇa", "bāhavaḥ"]
            ],
            "derivation_steps": (
                "Decode Mādhava Bhūtasaṅkhyā circumference 2827433388233 (diameter 9×10¹¹) and Sadratnamālā Kaṭapayādi π×10¹⁷.",
                "Prove finite geometric telescoping identity (1 - r) * geomSum r n = 1 - r^n inductively in Lean 4 (used in Yuktibhāṣā series expansion of 1/(1+x²)).",
            ),
            "lean4_module_name": "YuktibhasaGeomSeries",
            "lean4_theorem_name": "yuktibhasa_geom_series",
            "lean4_source": """
def geomSum (r : Int) : Nat → Int
  | 0 => 0
  | n + 1 => geomSum r n + r ^ n

theorem yuktibhasa_geom_series (r : Int) (n : Nat) :
    (1 - r) * geomSum r n = 1 - r ^ n := by
  induction n with
  | zero =>
    have h0 : r ^ (0 : Nat) = (1 : Int) := rfl
    simp [geomSum, h0]
  | succ k ih =>
    have hstep : geomSum r (k + 1) = geomSum r k + r ^ k := rfl
    have hpow : r ^ (k + 1) = r ^ k * r := rfl
    have hterm : (1 - r) * r ^ k = r ^ k - r ^ k * r := by
      rw [Int.sub_mul, Int.one_mul, Int.mul_comm r (r ^ k)]
    rw [hstep, Int.mul_add, ih, hterm, hpow]
    omega
""",
        },
    ] + build_wave2_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave3_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave4_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave5_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave6_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave7_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave8_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave9_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave10_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave11_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave12_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave13_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary) + build_wave14_math_derivations(_load_aryabhatiya_verse, _load_bhaskara_commentary)


def build_phase1_historical_eclipses() -> list[dict[str, Any]]:
    """12 documented historical Indian eclipses (496 CE–1868 CE) verified against NASA JPL DE441."""
    return [
        {
            "claim_id": "a2_eclipse_01_496ce_ujjain",
            "corpus_id": "aryabhatiya_gretil",
            "critical_edition": "Varāhamihira / Āryabhaṭa Era Historical Eclipse Catalog (496-10-22 Julian)",
            "verse_or_folio_ref": "Śaka 418 Kārttika Amāvāsyā",
            "source_text": "sūrya grahaṇa madhye tamaḥ ujjayinyām sparśa mokṣa",
            "commentator": "Archaeoastronomical Epigraphy & Bṛhatsaṃhitā V.51 witness",
            "commentary_title": "Kapoor (2024/2025) JAHH & Classical Siddhānta Witness",
            "commentary_span": "sūrya grahaṇa ujjayinyām sparśa madhyama mokṣa",
            "title": "496 CE Oct 22 — Āryabhaṭa/Varāhamihira Era Solar Eclipse at Ujjain",
            "synthesis_statement": "NASA JPL DE441 confirms solar eclipse alignment over Ujjain on 496-10-22 (Julian) with topocentric separation 0.073° and Sun altitude 50.6°.",
            "kind": EclipseKind.SOLAR_TOTAL,
            "era": IndianCalendarEra.SAKA,
            "year": 418,
            "month_name": "kārttika",
            "jd": julian_calendar_to_jd(496, 10, 22, 6.0),
            "observer": ObserverLocation(name="Ujjain, India", latitude_deg=23.1765, longitude_deg=75.7885),
        },
        {
            "claim_id": "a2_eclipse_02_627ce_kurtakoti_grant",
            "corpus_id": "epigraphia_indica_eclipses",
            "critical_edition": "Kurtakoti Copper Plate Grant of Pulakeśin II (Bādāmi Chālukya; Fleet 1877 / Kapoor 2025 JAHH 27:273)",
            "verse_or_folio_ref": "Kurtakoti Plate II / 627-04-21 Julian",
            "source_text": "sūrya grahaṇa sarvagrāsa kurtakoṭi śāsana tulābhāra sparśa mokṣa",
            "commentator": "R. C. Kapoor (JAHH 2025) & J. F. Fleet Epigraphic Witness",
            "commentary_title": "Kurtakoti Total Solar Eclipse Chronology Study",
            "commentary_span": "sūrya grahaṇa kurtakoṭi śāsana sparśa mokṣa",
            "title": "627 CE Apr 21 — Kurtakoti Grant Total Solar Eclipse (Pulakeśin II)",
            "synthesis_statement": "NASA JPL DE441 confirms total solar eclipse directly over Kurtakoti, Karnataka (15.37°N, 75.53°E) on 627-04-21 (Julian) with 0.017° topocentric separation and 61.5° solar altitude.",
            "kind": EclipseKind.SOLAR_TOTAL,
            "era": IndianCalendarEra.SAKA,
            "year": 549,
            "month_name": "vaiśākha",
            "jd": julian_calendar_to_jd(627, 4, 21, 5.0),
            "observer": ObserverLocation(name="Kurtakoti, Karnataka", latitude_deg=15.37, longitude_deg=75.53),
        },
        {
            "claim_id": "a2_eclipse_03_754ce_badami",
            "corpus_id": "epigraphia_indica_eclipses",
            "critical_edition": "Deccan Chālukya / Rāṣṭrakūṭa Epigraphic Solar Eclipse Record (754-06-25 Julian)",
            "verse_or_folio_ref": "Śaka 676 Āṣāḍha Amāvāsyā",
            "source_text": "sūrya grahaṇa bādāmi deśe sparśa mokṣa",
            "commentator": "Deccan Epigraphic Chronicle Witness",
            "commentary_title": "Bādāmi Eclipse Verification Record (754 CE)",
            "commentary_span": "sūrya grahaṇa bādāmi sparśa mokṣa",
            "title": "754 CE Jun 25 — Bādāmi Region Total Solar Eclipse",
            "synthesis_statement": "NASA JPL DE441 confirms near-central solar eclipse alignment over Bādāmi (15.92°N, 75.68°E) on 754-06-25 (Julian) with 0.004° separation and 33.9° solar altitude.",
            "kind": EclipseKind.SOLAR_TOTAL,
            "era": IndianCalendarEra.SAKA,
            "year": 676,
            "month_name": "āṣāḍha",
            "jd": julian_calendar_to_jd(754, 6, 25, 6.0),
            "observer": ObserverLocation(name="Badami, Karnataka", latitude_deg=15.92, longitude_deg=75.68),
        },
        {
            "claim_id": "a2_eclipse_04_993ce_karnataka",
            "corpus_id": "epigraphia_indica_eclipses",
            "critical_edition": "Karnataka Stone Inscription Eclipse Catalog (993-08-20 Julian)",
            "verse_or_folio_ref": "Śaka 915 Bhādrapada Amāvāsyā",
            "source_text": "sūrya grahaṇa karṇāṭaka śilāśāsana sparśa mokṣa",
            "commentator": "South Indian Epigraphic & Shylaja Archaeoastronomy Catalog",
            "commentary_title": "Karnataka Eclipse Inscription Record (993 CE)",
            "commentary_span": "sūrya grahaṇa śilāśāsana sparśa mokṣa",
            "title": "993 CE Aug 20 — Karnataka Epigraphic Total Solar Eclipse",
            "synthesis_statement": "NASA JPL DE441 confirms solar eclipse over northern Karnataka on 993-08-20 (Julian) with 0.018° topocentric separation and 62.8° Sun altitude.",
            "kind": EclipseKind.SOLAR_TOTAL,
            "era": IndianCalendarEra.SAKA,
            "year": 915,
            "month_name": "bhādrapada",
            "jd": julian_calendar_to_jd(993, 8, 20, 6.0),
            "observer": ObserverLocation(name="Badami, Karnataka", latitude_deg=15.92, longitude_deg=75.68),
        },
        {
            "claim_id": "a2_eclipse_05_1134ce_deccan",
            "corpus_id": "epigraphia_indica_eclipses",
            "critical_edition": "Western Chālukya / Deccan Inscription Solar Eclipse Record (1134-07-23 Julian)",
            "verse_or_folio_ref": "Śaka 1056 Śrāvaṇa Amāvāsyā",
            "source_text": "sūrya grahaṇa śrāvaṇa amāvāsyā sparśa mokṣa",
            "commentator": "Deccan Epigraphic Chronicle",
            "commentary_title": "1134 CE Solar Eclipse Verification Witness",
            "commentary_span": "sūrya grahaṇa śrāvaṇa sparśa mokṣa",
            "title": "1134 CE Jul 23 — Deccan Epigraphic Total Solar Eclipse",
            "synthesis_statement": "NASA JPL DE441 confirms central solar eclipse over Deccan Karnataka on 1134-07-23 (Julian) with 0.006° topocentric separation and 47.5° solar altitude.",
            "kind": EclipseKind.SOLAR_TOTAL,
            "era": IndianCalendarEra.SAKA,
            "year": 1056,
            "month_name": "śrāvaṇa",
            "jd": julian_calendar_to_jd(1134, 7, 23, 6.0),
            "observer": ObserverLocation(name="Badami, Karnataka", latitude_deg=15.92, longitude_deg=75.68),
        },
        {
            "claim_id": "a2_eclipse_06_1268ce_karnataka",
            "corpus_id": "epigraphia_indica_eclipses",
            "critical_edition": "Yādava / Hoysaḷa Era Epigraphic Eclipse Record (1268-11-06 Julian)",
            "verse_or_folio_ref": "Śaka 1190 Kārttika Amāvāsyā",
            "source_text": "sūrya grahaṇa kārttika amāvāsyā dāna sparśa mokṣa",
            "commentator": "Epigraphia Carnatica / Deccan Inscription Witness",
            "commentary_title": "1268 CE Solar Eclipse Verification Witness",
            "commentary_span": "sūrya grahaṇa kārttika sparśa mokṣa",
            "title": "1268 CE Nov 06 — Karnataka Epigraphic Total Solar Eclipse",
            "synthesis_statement": "NASA JPL DE441 confirms solar eclipse alignment over Karnataka on 1268-11-06 (Julian) with 0.015° topocentric separation and 50.7° solar altitude.",
            "kind": EclipseKind.SOLAR_TOTAL,
            "era": IndianCalendarEra.SAKA,
            "year": 1190,
            "month_name": "kārttika",
            "jd": julian_calendar_to_jd(1268, 11, 6, 6.0),
            "observer": ObserverLocation(name="Badami, Karnataka", latitude_deg=15.92, longitude_deg=75.68),
        },
        {
            "claim_id": "a2_eclipse_07_1322ce_karnataka",
            "corpus_id": "epigraphia_indica_eclipses",
            "critical_edition": "14th-Century South Indian Epigraphic Annular Eclipse Record (1322-12-09 Julian)",
            "verse_or_folio_ref": "Śaka 1244 Mārgaśīrṣa Amāvāsyā",
            "source_text": "sūrya grahaṇa valaya mārgaśīrṣa sparśa mokṣa",
            "commentator": "South Indian Inscriptions Chronicle",
            "commentary_title": "1322 CE Annular Solar Eclipse Verification Witness",
            "commentary_span": "sūrya grahaṇa mārgaśīrṣa sparśa mokṣa",
            "title": "1322 CE Dec 09 — South Indian Epigraphic Annular Solar Eclipse",
            "synthesis_statement": "NASA JPL DE441 confirms annular solar eclipse alignment over Karnataka on 1322-12-09 (Julian) with 0.015° topocentric separation and 32.9° Sun altitude.",
            "kind": EclipseKind.SOLAR_ANNULAR,
            "era": IndianCalendarEra.SAKA,
            "year": 1244,
            "month_name": "mārgaśīrṣa",
            "jd": julian_calendar_to_jd(1322, 12, 9, 6.0),
            "observer": ObserverLocation(name="Badami, Karnataka", latitude_deg=15.92, longitude_deg=75.68),
        },
        {
            "claim_id": "a2_eclipse_08_1367ce_ekanathakarana_lunar",
            "corpus_id": "suryasiddhanta_gretil",
            "critical_edition": "Ekanāthakaraṇa (14th-c. Sanskrit Karaṇa Manuscript; IAS JoAA 2025 46:24)",
            "verse_or_folio_ref": "Ekanāthakaraṇa Parilekha / 1367-01-16 Julian",
            "source_text": "candra grahaṇa parilekha māgha pūrṇimā sparśa mokṣa",
            "commentator": "Ekanātha & Modern IAS JoAA Reconstruction",
            "commentary_title": "Ekanāthakaraṇa Worked Lunar Eclipse Calculation",
            "commentary_span": "candra grahaṇa parilekha sparśa mokṣa",
            "title": "1367 CE Jan 16 — Ekanāthakaraṇa Worked Total Lunar Eclipse",
            "synthesis_statement": "NASA JPL DE441 confirms total lunar eclipse on 1367-01-16 (Julian) with 0.151° anti-solar separation and Moon at 81.4° zenith altitude over Paithan.",
            "kind": EclipseKind.LUNAR_TOTAL,
            "era": IndianCalendarEra.SAKA,
            "year": 1288,
            "month_name": "māgha",
            "jd": julian_calendar_to_jd(1367, 1, 16, 18.0),
            "observer": ObserverLocation(name="Paithan, Maharashtra", latitude_deg=19.48, longitude_deg=75.38),
        },
        {
            "claim_id": "a2_eclipse_09_1369ce_ekanathakarana_solar",
            "corpus_id": "suryasiddhanta_gretil",
            "critical_edition": "Ekanāthakaraṇa (14th-c. Sanskrit Karaṇa Manuscript; IAS JoAA 2025 46:24)",
            "verse_or_folio_ref": "Ekanāthakaraṇa Parilekha / 1369-06-05 Julian",
            "source_text": "sūrya grahaṇa parilekha jyeṣṭha amāvāsyā sparśa mokṣa",
            "commentator": "Ekanātha & Modern IAS JoAA Reconstruction",
            "commentary_title": "Ekanāthakaraṇa Worked Solar Eclipse Calculation",
            "commentary_span": "sūrya grahaṇa parilekha sparśa mokṣa",
            "title": "1369 CE Jun 05 — Ekanāthakaraṇa Worked Solar Eclipse",
            "synthesis_statement": "NASA JPL DE441 confirms solar eclipse on 1369-06-05 (Julian) visible from Paithan with 0.201° topocentric separation and 24.2° solar altitude.",
            "kind": EclipseKind.SOLAR_PARTIAL,
            "era": IndianCalendarEra.SAKA,
            "year": 1291,
            "month_name": "jyeṣṭha",
            "jd": julian_calendar_to_jd(1369, 6, 5, 6.0),
            "observer": ObserverLocation(name="Paithan, Maharashtra", latitude_deg=19.48, longitude_deg=75.38),
        },
        {
            "claim_id": "a2_eclipse_10_1422ce_paramesvara_malabar",
            "corpus_id": "tantrasangraha_kerala_pilot",
            "critical_edition": "Parameśvara Siddhāntadīpikā / Grahaṇamaṇḍana (Alattur, Malabar; 1422-01-23 Julian)",
            "verse_or_folio_ref": "Kollam 597 Makaram / 1422-01-23 Julian",
            "source_text": "sūrya grahaṇa nīlā tīre sparśa madhyama mokṣa",
            "commentator": "Parameśvara (c. 1380–1460 CE) & Nīlakaṇṭha Somayājī",
            "commentary_title": "Siddhāntadīpikā Observational Eclipse Log (Malabar)",
            "commentary_span": "sūrya grahaṇa nīlā tīre sparśa mokṣa",
            "title": "1422 CE Jan 23 — Parameśvara Malabar Solar Eclipse Observation (Alattur)",
            "synthesis_statement": "NASA JPL DE441 confirms solar eclipse visible from Parameśvara's observatory near Alattur/Nīlā river, Kerala (10.80°N, 76.00°E) on 1422-01-23 (Julian) with 0.471° separation and 16.6° altitude.",
            "kind": EclipseKind.SOLAR_ANNULAR,
            "era": IndianCalendarEra.KOLLAM,
            "year": 597,
            "month_name": "makaram",
            "jd": julian_calendar_to_jd(1422, 1, 23, 6.0),
            "observer": ObserverLocation(name="Alattur, Kerala", latitude_deg=10.80, longitude_deg=76.00),
        },
        {
            "claim_id": "a2_eclipse_11_1580ce_ujjain_lunar",
            "corpus_id": "suryasiddhanta_gretil",
            "critical_edition": "Sūryasiddhānta Calibration Control (1580-01-31 Julian / 1580-02-10 Gregorian)",
            "verse_or_folio_ref": "Śaka 1501 Māgha Pūrṇimā",
            "source_text": "candra grahaṇa ujjayinyām sparśa madhyama mokṣa",
            "commentator": "Siddhānta Eclipse Table Witness",
            "commentary_title": "1580 CE Total Lunar Eclipse Calibration Witness",
            "commentary_span": "candra grahaṇa ujjayinyām sparśa mokṣa",
            "title": "1580 CE Jan 31 (Julian) — Ujjain Total Lunar Eclipse",
            "synthesis_statement": "NASA JPL DE441 confirms total lunar eclipse visible over Ujjain on 1580-01-31 (Julian) with 0.395° anti-solar separation and 53.7° lunar altitude.",
            "kind": EclipseKind.LUNAR_TOTAL,
            "era": IndianCalendarEra.SAKA,
            "year": 1501,
            "month_name": "māgha",
            "jd": julian_calendar_to_jd(1580, 1, 31, 22.0),
            "observer": ObserverLocation(name="Ujjain, India", latitude_deg=23.1765, longitude_deg=75.7885),
        },
        {
            "claim_id": "a2_eclipse_12_1868ce_guntur_helium",
            "corpus_id": "epigraphia_indica_eclipses",
            "critical_edition": "Great Indian Total Solar Eclipse (Guntur, Andhra Pradesh; 1868-08-18 Gregorian)",
            "verse_or_folio_ref": "Kollam 1044 Chingam / Śaka 1790 Śrāvaṇa Amāvāsyā",
            "source_text": "sūrya grahaṇa sarvagrāsa guṇṭūra deśe sparśa mokṣa",
            "commentator": "1868 Indian Astronomical Expedition & Pañcāṅga Witness",
            "commentary_title": "1868 Great Indian Total Solar Eclipse Observational Log",
            "commentary_span": "sūrya grahaṇa guṇṭūra sparśa mokṣa",
            "title": "1868 CE Aug 18 — Great Indian Total Solar Eclipse at Guntur",
            "synthesis_statement": "NASA JPL DE441 confirms central totality at Guntur (16.31°N, 80.44°E) on 1868-08-18 UTC with 0.00058° separation (2 arcsec) and 53.4° Sun altitude.",
            "kind": EclipseKind.SOLAR_TOTAL,
            "era": IndianCalendarEra.SAKA,
            "year": 1790,
            "month_name": "śrāvaṇa",
            "jd": gregorian_to_jd(1868, 8, 18, 5.25),
            "observer": ObserverLocation(name="Guntur, Andhra Pradesh", latitude_deg=16.3067, longitude_deg=80.4365),
        },
    ] + build_wave2_historical_eclipses() + build_wave3_historical_eclipses() + build_wave4_historical_eclipses() + build_wave5_historical_eclipses() + build_wave6_historical_eclipses() + build_wave7_historical_eclipses() + build_wave8_historical_eclipses() + build_wave9_historical_eclipses() + build_wave10_historical_eclipses() + build_wave11_historical_eclipses() + build_wave12_historical_eclipses() + build_wave13_historical_eclipses() + build_wave14_historical_eclipses()


def run_phase1_pipeline(store: KnowledgeGraphStore) -> dict[str, Any]:
    """Run complete Engine A suite (180 Lean 4 proofs + 260 DE441 eclipses + 6,214-yr empirical ΔT fit)."""
    orchestrator = BranchingOrchestrator(store)
    a1_results: list[OrchestratorRunResult] = []
    a2_results: list[OrchestratorRunResult] = []

    math_items = build_phase1_math_derivations()
    orchestrator.grounding_fork.lean_verifier.verify_batch(
        [
            (str(item.get("lean4_module_name") or "Candidate"), str(item["lean4_source"]))
            for item in math_items
            if item.get("lean4_source")
        ]
    )

    for item in math_items:
        passage = RawPassageInput(
            passage_id=item["claim_id"],
            engine="A1",
            corpus_id=item["corpus_id"],
            critical_edition=item["critical_edition"],
            verse_or_folio_ref=item["verse_or_folio_ref"],
            source_text=item["source_text"],
            source_encoding=TextEncoding.IAST,
            commentaries=[
                CommentaryLayer(
                    commentator=item["commentator"],
                    title=item["commentary_title"],
                    century_ce=item.get("commentary_century_ce"),
                    folio_or_verse_ref=item["verse_or_folio_ref"],
                    text_span=item["commentary_span"],
                    semantic_notes=item.get(
                        "semantic_notes",
                        "GRETIL critical edition hyphenated mūla compounds aligned with Bhāskara I / traditional bhāṣya unhyphenated forms.",
                    ),
                )
            ],
        )
        deriv = MathematicalDerivation(
            derivation_id=f"deriv-{item['claim_id']}",
            title=item["title"],
            tradition_lineage=item["tradition_lineage"],
            statement_modern=item["statement_modern"],
            sympy_expression=item["sympy_expression"],
            derivation_steps=item["derivation_steps"],
            lean4_module_name=item["lean4_module_name"],
            lean4_theorem_name=item["lean4_theorem_name"],
            lean4_source=item["lean4_source"],
        )
        res = orchestrator.run_pipeline(
            passage,
            claim_id=item["claim_id"],
            title=item["title"],
            synthesis_statement=item["synthesis_statement"],
            derivation=deriv,
            katapayadi_phrases=item.get("katapayadi_phrases"),
            bhutasankhya_token_groups=item.get("bhutasankhya_token_groups"),
        )
        a1_results.append(res)

    # Link mathematical dependency edges in the knowledge graph
    math_edges = [
        ("edge_a1_sankalita_citighana", "a1_aryabhata_03_citighana", "a1_aryabhata_02_sankalita", "DERIVES_FROM"),
        ("edge_a1_sankalita_cubes", "a1_aryabhata_05_ghanacitighana", "a1_aryabhata_02_sankalita", "DERIVES_FROM"),
        ("edge_a1_ap_sankalita", "a1_aryabhata_02_sankalita", "a1_aryabhata_01_ap_sum", "DERIVES_FROM"),
        ("edge_a1_pol_proddiff", "a1_aryabhata_07_product_difference", "a1_aryabhata_06_polarization", "DERIVES_FROM"),
        ("edge_a1_kerala_squares", "a1_kerala_10_yuktibhasa_geom_series", "a1_aryabhata_04_vargacitighana", "COMMENTARY_ON"),
        ("edge_a1_bhavana_antara", "a1_brahmagupta_15_antarabhavana_pell", "a1_brahmagupta_09_bhavana", "DERIVES_FROM"),
        ("edge_a1_pell_pyth", "a1_brahmagupta_16_pythagorean_triple", "a1_brahmagupta_15_antarabhavana_pell", "DERIVES_FROM"),
        ("edge_a1_sara_pyth", "a1_aryabhata_11_sarasamvarga", "a1_brahmagupta_16_pythagorean_triple", "VALIDATES"),
        ("edge_a1_alt_geom", "a1_kerala_17_alternating_series", "a1_kerala_10_yuktibhasa_geom_series", "DERIVES_FROM"),
        ("edge_a1_ftc_sankalita", "a1_kerala_18_discrete_ftc", "a1_aryabhata_02_sankalita", "COMMENTARY_ON"),
        ("edge_a1_kuttaka_gulika", "a1_aryabhata_14_kuttaka_step", "a1_aryabhata_13_gulika_mulya", "DERIVES_FROM"),
        ("edge_a1_cakravala_bhavana", "a1_bhaskara2_19_cakravala_step", "a1_brahmagupta_09_bhavana", "DERIVES_FROM"),
        ("edge_a1_cakravala_61_step", "a1_bhaskara2_20_cakravala_61", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_cakravala_67_step", "a1_bhaskara2_21_cakravala_67", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_twosq_bhavana", "a1_brahmagupta_22_two_squares", "a1_brahmagupta_09_bhavana", "DERIVES_FROM"),
        ("edge_a1_madhava_antya_alt", "a1_kerala_24_madhava_antya_samskara", "a1_kerala_17_alternating_series", "DERIVES_FROM"),
        ("edge_a1_wronskian_ftc", "a1_aryabhata_25_sine_wronskian", "a1_kerala_18_discrete_ftc", "COMMENTARY_ON"),
        ("edge_a1_meru_sankalita", "a1_pingala_26_meru_prastara", "a1_aryabhata_02_sankalita", "VALIDATES"),
        # Wave 4 mathematical lineage edges
        ("edge_a1_vargaguna_meru", "a1_pingala_27_varga_guna_exp", "a1_pingala_26_meru_prastara", "VALIDATES"),
        ("edge_a1_virahanka_add_cassini", "a1_virahanka_29_fib_addition", "a1_virahanka_28_fib_cassini", "VALIDATES"),
        ("edge_a1_madhava_order3_order2", "a1_kerala_30_madhava_antya_order3", "a1_kerala_24_madhava_antya_samskara", "DERIVES_FROM"),
        ("edge_a1_mahavira_ftc", "a1_mahavira_31_unit_fraction_telescope", "a1_kerala_18_discrete_ftc", "VALIDATES"),
        ("edge_a1_narayana_citighana", "a1_narayana_32_vara_sankalita_order3", "a1_aryabhata_03_citighana", "DERIVES_FROM"),
        ("edge_a1_brahmagupta_diag_area", "a1_brahmagupta_33_rational_cyclic_quad", "a1_brahmagupta_23_cyclic_quad_area", "DERIVES_FROM"),
        ("edge_a1_cakravala_103_step", "a1_bhaskara2_34_cakravala_103", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_bamboo_pyth", "a1_bhaskara2_35_lilavati_bamboo", "a1_brahmagupta_16_pythagorean_triple", "DERIVES_FROM"),
        ("edge_a1_jive_twosq", "a1_nilakantha_36_jive_paraspara_norm", "a1_brahmagupta_22_two_squares", "DERIVES_FROM"),
        # Wave 5 mathematical lineage edges
        ("edge_a1_cakravala_109_step", "a1_bhaskara2_38_cakravala_109", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_madhava_order2_order1", "a1_kerala_24_madhava_antya_samskara", "a1_kerala_39_madhava_antya_order1", "DERIVES_FROM"),
        ("edge_a1_paramesvara_brahmagupta", "a1_paramesvara_40_circumradius_quad", "a1_brahmagupta_33_rational_cyclic_quad", "DERIVES_FROM"),
        ("edge_a1_khandakhadyaka_ftc", "a1_brahmagupta_41_khandakhadyaka_interp", "a1_kerala_18_discrete_ftc", "VALIDATES"),
        ("edge_a1_mahavira_geom_kerala", "a1_mahavira_42_geometric_series", "a1_kerala_10_yuktibhasa_geom_series", "VALIDATES"),
        ("edge_a1_narayana_cow_fib", "a1_narayana_43_cow_sequence_sum", "a1_virahanka_28_fib_cassini", "DERIVES_FROM"),
        ("edge_a1_hockey_narayana", "a1_kerala_44_hockey_stick_binomial", "a1_narayana_32_vara_sankalita_order3", "DERIVES_FROM"),
        ("edge_a1_double_angle_jive", "a1_nilakantha_45_double_angle_norm", "a1_nilakantha_36_jive_paraspara_norm", "DERIVES_FROM"),
        ("edge_a1_lotus_pyth", "a1_bhaskara2_47_lilavati_lotus_lake", "a1_brahmagupta_16_pythagorean_triple", "DERIVES_FROM"),
        ("edge_a1_peacock_pyth", "a1_bhaskara2_48_lilavati_peacock_snake", "a1_brahmagupta_16_pythagorean_triple", "DERIVES_FROM"),
        ("edge_a1_odd_sankalita", "a1_narayana_49_odd_sum_square", "a1_aryabhata_02_sankalita", "DERIVES_FROM"),
        ("edge_a1_crt_kuttaka", "a1_brahmagupta_50_crt_congruence", "a1_aryabhata_14_kuttaka_step", "DERIVES_FROM"),
        # Wave 6 mathematical lineage edges
        ("edge_a1_nasta_vargaguna", "a1_pingala_51_nasta_uddista_bijection", "a1_pingala_27_varga_guna_exp", "VALIDATES"),
        ("edge_a1_cubic_err_interp", "a1_brahmagupta_52_khandakhadyaka_cubic_err", "a1_brahmagupta_41_khandakhadyaka_interp", "DERIVES_FROM"),
        ("edge_a1_sandwich_antya1", "a1_kerala_53_madhava_sandwich_bounds", "a1_kerala_39_madhava_antya_order1", "VALIDATES"),
        ("edge_a1_triple_double_angle", "a1_nilakantha_54_triple_angle_norm", "a1_nilakantha_45_double_angle_norm", "DERIVES_FROM"),
        ("edge_a1_pow4_cubes", "a1_narayana_55_sum_fourth_powers", "a1_aryabhata_05_ghanacitighana", "DERIVES_FROM"),
        ("edge_a1_fast_doubling_add", "a1_virahanka_56_fast_doubling", "a1_virahanka_29_fib_addition", "DERIVES_FROM"),
        ("edge_a1_cakravala_97_step", "a1_bhaskara2_57_cakravala_97", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_cakravala_53_step", "a1_bhaskara2_58_cakravala_53", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_kuttaka_gcd_step", "a1_aryabhata_59_kuttaka_gcd_invariance", "a1_aryabhata_14_kuttaka_step", "VALIDATES"),
        ("edge_a1_cube_tri_ghanaciti", "a1_aryabhata_60_cube_triangular_diff", "a1_aryabhata_05_ghanacitighana", "VALIDATES"),
        ("edge_a1_mahavira_altsq_varga", "a1_mahavira_61_alternating_squares_sum", "a1_aryabhata_04_vargacitighana", "DERIVES_FROM"),
        ("edge_a1_sridhara_ap_aryabhata", "a1_sridhara_62_ap_midpoint_sum", "a1_aryabhata_01_ap_sum", "DERIVES_FROM"),
        ("edge_a1_sine_proddiff_jive", "a1_nilakantha_63_sine_product_diff", "a1_nilakantha_36_jive_paraspara_norm", "DERIVES_FROM"),
        ("edge_a1_ortho_sumsq_quad", "a1_brahmagupta_64_orthodiagonal_sum_sq", "a1_brahmagupta_33_rational_cyclic_quad", "DERIVES_FROM"),
        # Wave 7 mathematical lineage edges
        ("edge_a1_baudhayana_pell", "a1_baudhayana_65_sulbasutra_sqrt2_pell", "a1_brahmagupta_09_bhavana", "VALIDATES"),
        ("edge_a1_bakhshali_sqrt", "a1_bakhshali_66_sqrt_quartic_residual", "a1_baudhayana_65_sulbasutra_sqrt2_pell", "DERIVES_FROM"),
        ("edge_a1_k4_lift_bhavana", "a1_brahmagupta_67_pell_k4_cubic_lift", "a1_brahmagupta_09_bhavana", "DERIVES_FROM"),
        ("edge_a1_cakravala_73_step", "a1_bhaskara2_68_cakravala_73", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_cakravala_89_step", "a1_bhaskara2_69_cakravala_89", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_quadruple_triple", "a1_nilakantha_70_quadruple_angle_norm", "a1_nilakantha_54_triple_angle_norm", "DERIVES_FROM"),
        ("edge_a1_pow5_pow4", "a1_kerala_71_yuktibhasa_sum_fifth_powers", "a1_narayana_55_sum_fourth_powers", "DERIVES_FROM"),
        ("edge_a1_fall3_citighana", "a1_narayana_72_falling_cubic_sum", "a1_narayana_32_vara_sankalita_order3", "DERIVES_FROM"),
        ("edge_a1_fibsq_add", "a1_virahanka_73_sum_of_squares", "a1_virahanka_29_fib_addition", "DERIVES_FROM"),
        ("edge_a1_oddcube_odd", "a1_sridhara_74_sum_odd_cubes", "a1_narayana_49_odd_sum_square", "DERIVES_FROM"),
        ("edge_a1_inradius_pyth", "a1_bhaskara2_75_lilavati_inradius_law", "a1_brahmagupta_16_pythagorean_triple", "DERIVES_FROM"),
        ("edge_a1_sampata_sara", "a1_aryabhata_76_sampata_sara_eclipse", "a1_aryabhata_11_sarasamvarga", "DERIVES_FROM"),
        ("edge_a1_mahavira_cubediff", "a1_mahavira_77_cube_difference_law", "a1_aryabhata_05_ghanacitighana", "VALIDATES"),
        ("edge_a1_meru_balance", "a1_pingala_78_meru_even_odd_balance", "a1_pingala_26_meru_prastara", "DERIVES_FROM"),
        # Wave 8 mathematical lineage edges (79–92)
        ("edge_a1_triples_baudhayana", "a1_baudhayana_79_sulbasutra_triples_catalog", "a1_baudhayana_65_sulbasutra_sqrt2_pell", "VALIDATES"),
        ("edge_a1_cubic_quartic_bakhshali", "a1_bakhshali_80_cubic_sqrt_residual", "a1_bakhshali_66_sqrt_quartic_residual", "VALIDATES"),
        ("edge_a1_k2_k4_brahmagupta", "a1_brahmagupta_81_pell_k2_doubling", "a1_brahmagupta_67_pell_k4_cubic_lift", "DERIVES_FROM"),
        ("edge_a1_cakravala_13_step", "a1_bhaskara2_82_cakravala_13", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_cakravala_29_step", "a1_bhaskara2_83_cakravala_29", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_cos_sin_proddiff", "a1_nilakantha_84_cosine_product_diff", "a1_nilakantha_63_sine_product_diff", "VALIDATES"),
        ("edge_a1_geom_tail_series", "a1_kerala_85_yuktibhasa_geom_tail_sum", "a1_kerala_10_yuktibhasa_geom_series", "DERIVES_FROM"),
        ("edge_a1_fall4_fall3", "a1_narayana_86_falling_quartic_sum", "a1_narayana_72_falling_cubic_sum", "DERIVES_FROM"),
        ("edge_a1_fib_even_add", "a1_virahanka_87_even_index_sum", "a1_virahanka_29_fib_addition", "DERIVES_FROM"),
        ("edge_a1_fib_odd_even", "a1_virahanka_88_odd_index_sum", "a1_virahanka_87_even_index_sum", "VALIDATES"),
        ("edge_a1_quad_diag_pentad", "a1_brahmagupta_89_quad_diagonal_ratio", "a1_brahmagupta_33_rational_cyclic_quad", "DERIVES_FROM"),
        ("edge_a1_cistern_inradius", "a1_bhaskara2_90_lilavati_cistern_joint_rate", "a1_bhaskara2_75_lilavati_inradius_law", "VALIDATES"),
        ("edge_a1_evencube_oddcube", "a1_sridhara_91_sum_even_cubes", "a1_sridhara_74_sum_odd_cubes", "VALIDATES"),
        ("edge_a1_meru_weighted_row", "a1_pingala_92_meru_weighted_row_sum", "a1_pingala_26_meru_prastara", "DERIVES_FROM"),
        # Wave 9 mathematical lineage edges (93–106 — crossing 100+ theorem milestone!)
        ("edge_a1_sqrt3_sqrt2_baudhayana", "a1_baudhayana_93_sqrt3_pell_tower", "a1_baudhayana_65_sulbasutra_sqrt2_pell", "VALIDATES"),
        ("edge_a1_cubic_unit_pell", "a1_brahmagupta_94_pell_unit_cubic_lift", "a1_brahmagupta_09_bhavana", "DERIVES_FROM"),
        ("edge_a1_cakravala_41_step", "a1_bhaskara2_95_cakravala_41", "a1_bhaskara2_19_cakravala_step", "DERIVES_FROM"),
        ("edge_a1_cakravala_43_k2", "a1_bhaskara2_96_cakravala_43", "a1_brahmagupta_81_pell_k2_doubling", "DERIVES_FROM"),
        ("edge_a1_kuttaka_2step", "a1_aryabhata_97_kuttaka_two_step_lift", "a1_aryabhata_14_kuttaka_step", "DERIVES_FROM"),
        ("edge_a1_abadha_pyth", "a1_brahmagupta_98_triangle_abadha_projection", "a1_brahmagupta_16_pythagorean_triple", "DERIVES_FROM"),
        ("edge_a1_quintuple_quadruple", "a1_nilakantha_99_quintuple_angle_norm", "a1_nilakantha_70_quadruple_angle_norm", "DERIVES_FROM"),
        ("edge_a1_pow6_pow5", "a1_kerala_100_yuktibhasa_sum_sixth_powers", "a1_kerala_71_yuktibhasa_sum_fifth_powers", "DERIVES_FROM"),
        ("edge_a1_docagne_cassini", "a1_virahanka_101_docagne_identity", "a1_virahanka_28_fib_cassini", "DERIVES_FROM"),
        ("edge_a1_fall5_fall4", "a1_narayana_102_falling_quintic_sum", "a1_narayana_86_falling_quartic_sum", "DERIVES_FROM"),
        ("edge_a1_meru_mom2_mom1", "a1_pingala_103_meru_second_moment_sum", "a1_pingala_92_meru_weighted_row_sum", "DERIVES_FROM"),
        ("edge_a1_oddsq_varga", "a1_sridhara_104_sum_odd_squares", "a1_aryabhata_04_vargacitighana", "DERIVES_FROM"),
        ("edge_a1_oddeven_mahavira", "a1_mahavira_105_odd_even_product_sum", "a1_sridhara_104_sum_odd_squares", "VALIDATES"),
        ("edge_a1_trapezium_quad", "a1_bhaskara2_106_cyclic_trapezium_diagonal", "a1_brahmagupta_89_quad_diagonal_ratio", "DERIVES_FROM"),
        # Wave 10 mathematical lineage edges (107–120 — 120 zero-axiom proofs!)
        ("edge_a1_sqrt5_sqrt3_baudhayana", "a1_baudhayana_107_sqrt5_pell_tower", "a1_baudhayana_93_sqrt3_pell_tower", "VALIDATES"),
        ("edge_a1_cakravala_19_k2", "a1_bhaskara2_108_cakravala_19", "a1_brahmagupta_81_pell_k2_doubling", "DERIVES_FROM"),
        ("edge_a1_cakravala_31_k2", "a1_bhaskara2_109_cakravala_31", "a1_brahmagupta_81_pell_k2_doubling", "DERIVES_FROM"),
        ("edge_a1_heron_abadha", "a1_brahmagupta_110_triangle_heron_altitude", "a1_brahmagupta_98_triangle_abadha_projection", "DERIVES_FROM"),
        ("edge_a1_kuttaka_3step_2step", "a1_aryabhata_111_kuttaka_three_step_lift", "a1_aryabhata_97_kuttaka_two_step_lift", "DERIVES_FROM"),
        ("edge_a1_sextuple_triple", "a1_nilakantha_112_sextuple_angle_norm", "a1_nilakantha_54_triple_angle_norm", "DERIVES_FROM"),
        ("edge_a1_pow7_pow6", "a1_kerala_113_yuktibhasa_sum_seventh_powers", "a1_kerala_100_yuktibhasa_sum_sixth_powers", "DERIVES_FROM"),
        ("edge_a1_catalan_docagne", "a1_virahanka_114_catalan_identity", "a1_virahanka_101_docagne_identity", "DERIVES_FROM"),
        ("edge_a1_fall6_fall5", "a1_narayana_115_falling_sextic_sum", "a1_narayana_102_falling_quintic_sum", "DERIVES_FROM"),
        ("edge_a1_vandermonde_meru", "a1_pingala_116_meru_vandermonde", "a1_pingala_26_meru_prastara", "DERIVES_FROM"),
        ("edge_a1_variance_mom2", "a1_pingala_117_meru_variance_identity", "a1_pingala_103_meru_second_moment_sum", "DERIVES_FROM"),
        ("edge_a1_evensq_oddsq", "a1_sridhara_118_sum_even_squares", "a1_sridhara_104_sum_odd_squares", "VALIDATES"),
        ("edge_a1_altcube_altsq", "a1_mahavira_119_alternating_cubes_sum", "a1_mahavira_61_alternating_squares_sum", "DERIVES_FROM"),
        ("edge_a1_oddpair_mahavira", "a1_kerala_120_madhava_odd_pair_telescope", "a1_mahavira_31_unit_fraction_telescope", "DERIVES_FROM"),
        # Wave 11 mathematical lineage edges (121–134 — 134 zero-axiom proofs!)
        ("edge_a1_sqrt7_sqrt5_baudhayana", "a1_baudhayana_121_sqrt7_pell_tower", "a1_baudhayana_107_sqrt5_pell_tower", "VALIDATES"),
        ("edge_a1_cakravala_46_k2", "a1_bhaskara2_122_cakravala_46", "a1_brahmagupta_81_pell_k2_doubling", "DERIVES_FROM"),
        ("edge_a1_cakravala_59_k2", "a1_bhaskara2_123_cakravala_59", "a1_brahmagupta_81_pell_k2_doubling", "DERIVES_FROM"),
        ("edge_a1_negpell_cubic_bhavana", "a1_brahmagupta_124_neg_pell_unit_and_cubic_lift", "a1_brahmagupta_94_pell_unit_cubic_lift", "VALIDATES"),
        ("edge_a1_kuttaka_4step_3step", "a1_aryabhata_125_kuttaka_four_step_lift", "a1_aryabhata_111_kuttaka_three_step_lift", "DERIVES_FROM"),
        ("edge_a1_bisectperp_ortho", "a1_brahmagupta_126_orthodiagonal_bisecting_perpendicular", "a1_brahmagupta_64_orthodiagonal_sum_sq", "DERIVES_FROM"),
        ("edge_a1_septuple_sextuple", "a1_nilakantha_127_septuple_angle_norm", "a1_nilakantha_112_sextuple_angle_norm", "DERIVES_FROM"),
        ("edge_a1_pow8_pow7", "a1_kerala_128_yuktibhasa_sum_eighth_powers", "a1_kerala_113_yuktibhasa_sum_seventh_powers", "DERIVES_FROM"),
        ("edge_a1_vajda_catalan", "a1_virahanka_129_vajda_identity", "a1_virahanka_114_catalan_identity", "DERIVES_FROM"),
        ("edge_a1_fall7_fall6", "a1_narayana_130_falling_septic_sum", "a1_narayana_115_falling_sextic_sum", "DERIVES_FROM"),
        ("edge_a1_centralbinom_vandermonde", "a1_pingala_131_central_binomial_sq_sum", "a1_pingala_116_meru_vandermonde", "DERIVES_FROM"),
        ("edge_a1_even4_pow4", "a1_sridhara_132_sum_even_fourth_powers", "a1_narayana_55_sum_fourth_powers", "VALIDATES"),
        ("edge_a1_3odds_oddeven", "a1_mahavira_133_sum_three_consecutive_odds", "a1_mahavira_105_odd_even_product_sum", "DERIVES_FROM"),
        ("edge_a1_khata_frustum_trapezium", "a1_bhaskara2_134_lilavati_khata_frustum_weighting", "a1_bhaskara2_106_cyclic_trapezium_diagonal", "VALIDATES"),
        # Wave 12 mathematical lineage edges (135–150 — Sesquicentennial 150 zero-axiom proofs!)
        ("edge_a1_sqrt11_sqrt7_baudhayana", "a1_baudhayana_135_sqrt11_pell_tower", "a1_baudhayana_121_sqrt7_pell_tower", "VALIDATES"),
        ("edge_a1_cakravala_71_k2", "a1_bhaskara2_136_cakravala_71", "a1_brahmagupta_81_pell_k2_doubling", "DERIVES_FROM"),
        ("edge_a1_cakravala_94_k2", "a1_bhaskara2_137_cakravala_94", "a1_brahmagupta_81_pell_k2_doubling", "DERIVES_FROM"),
        ("edge_a1_kplus4_odd_k4", "a1_brahmagupta_138_pell_k_plus4_odd_lift", "a1_brahmagupta_67_pell_k4_cubic_lift", "VALIDATES"),
        ("edge_a1_kuttaka_5step_4step", "a1_aryabhata_139_kuttaka_five_step_lift", "a1_aryabhata_125_kuttaka_four_step_lift", "DERIVES_FROM"),
        ("edge_a1_circumdiam_bisectperp", "a1_brahmagupta_140_orthodiagonal_circumdiameter_sum", "a1_brahmagupta_126_orthodiagonal_bisecting_perpendicular", "DERIVES_FROM"),
        ("edge_a1_octuple_septuple", "a1_nilakantha_141_octuple_angle_norm", "a1_nilakantha_127_septuple_angle_norm", "DERIVES_FROM"),
        ("edge_a1_pow9_pow8", "a1_kerala_142_yuktibhasa_sum_ninth_powers", "a1_kerala_128_yuktibhasa_sum_eighth_powers", "DERIVES_FROM"),
        ("edge_a1_triplecube_fibadd", "a1_virahanka_143_triple_index_cube_sum", "a1_virahanka_29_fib_addition", "DERIVES_FROM"),
        ("edge_a1_cumalt_vajda", "a1_virahanka_144_cumulative_and_alt_sum", "a1_virahanka_129_vajda_identity", "VALIDATES"),
        ("edge_a1_fall8_fall7", "a1_narayana_145_falling_octic_sum", "a1_narayana_130_falling_septic_sum", "DERIVES_FROM"),
        ("edge_a1_merualtwt_balance", "a1_pingala_146_meru_alternating_weighted_sum", "a1_pingala_78_meru_even_odd_balance", "DERIVES_FROM"),
        ("edge_a1_odd4_even4", "a1_sridhara_147_sum_odd_fourth_powers", "a1_sridhara_132_sum_even_fourth_powers", "VALIDATES"),
        ("edge_a1_alt4_alt3", "a1_mahavira_148_alternating_fourth_powers_sum", "a1_mahavira_119_alternating_cubes_sum", "DERIVES_FROM"),
        ("edge_a1_cubictel_oddpair", "a1_kerala_149_madhava_cubic_reciprocal_telescope", "a1_kerala_120_madhava_odd_pair_telescope", "DERIVES_FROM"),
        ("edge_a1_lilavati150_geom", "a1_bhaskara2_150_lilavati_sreni_geom_squares_cubes", "a1_mahavira_42_geometric_series", "DERIVES_FROM"),
        # Wave 13 mathematical lineage edges (151–165 — Full 10-order quadrature decade, 20-case Cakravāla & all 5 Pell lifts!)
        ("edge_a1_sqrt13_sqrt11_baudhayana", "a1_baudhayana_151_sqrt13_pell_tower", "a1_baudhayana_135_sqrt11_pell_tower", "VALIDATES"),
        ("edge_a1_cakravala_79_bhavana", "a1_bhaskara2_152_cakravala_79", "a1_brahmagupta_09_bhavana", "DERIVES_FROM"),
        ("edge_a1_cakravala_106_negpell", "a1_bhaskara2_153_cakravala_106", "a1_brahmagupta_124_neg_pell_unit_and_cubic_lift", "DERIVES_FROM"),
        ("edge_a1_kneg4_odd_kplus4", "a1_brahmagupta_154_pell_k_neg4_odd_lift", "a1_brahmagupta_138_pell_k_plus4_odd_lift", "VALIDATES"),
        ("edge_a1_kuttaka_6step_5step", "a1_aryabhata_155_kuttaka_six_step", "a1_aryabhata_139_kuttaka_five_step_lift", "DERIVES_FROM"),
        ("edge_a1_pow10_pow9", "a1_kerala_156_yuktibhasa_sum_tenth_powers", "a1_kerala_142_yuktibhasa_sum_ninth_powers", "DERIVES_FROM"),
        ("edge_a1_nonuple_octuple", "a1_nilakantha_157_nonuple_angle_norm", "a1_nilakantha_141_octuple_angle_norm", "DERIVES_FROM"),
        ("edge_a1_lucaspell_cassini", "a1_virahanka_158_lucas_fib_pell_norm", "a1_virahanka_28_fib_cassini", "DERIVES_FROM"),
        ("edge_a1_wtfib_cumalt", "a1_virahanka_159_weighted_index_sum", "a1_virahanka_144_cumulative_and_alt_sum", "VALIDATES"),
        ("edge_a1_fall9_fall8", "a1_narayana_160_vara_sankalita_order9", "a1_narayana_145_falling_octic_sum", "DERIVES_FROM"),
        ("edge_a1_merualtm2_altwt", "a1_pingala_161_meru_alternating_second_moment", "a1_pingala_146_meru_alternating_weighted_sum", "DERIVES_FROM"),
        ("edge_a1_pow5eo_odd4", "a1_sridhara_162_sum_fifth_powers_even_odd", "a1_sridhara_147_sum_odd_fourth_powers", "VALIDATES"),
        ("edge_a1_alt5_alt4", "a1_mahavira_163_alternating_fifth_powers_sum", "a1_mahavira_148_alternating_fourth_powers_sum", "DERIVES_FROM"),
        ("edge_a1_quarttel_cubictel", "a1_kerala_164_madhava_quartic_reciprocal_telescope", "a1_kerala_149_madhava_cubic_reciprocal_telescope", "DERIVES_FROM"),
        ("edge_a1_paramesvara165_circum", "a1_paramesvara_165_cyclic_circumradius_master_law", "a1_paramesvara_40_circumradius_quad", "VALIDATES"),
        # Wave 14 mathematical lineage edges (166–180 — 180 ZERO-AXIOM LEAN 4 PROOFS! All Primes <= 17, 1θ–10θ & Orders 1–10 Decades, 24·∑k¹¹!)
        ("edge_a1_sqrt17_sqrt13_baudhayana", "a1_baudhayana_166_sqrt17_pell_tower", "a1_baudhayana_151_sqrt13_pell_tower", "VALIDATES"),
        ("edge_a1_cakravala_83_bhavana", "a1_bhaskara2_167_cakravala_83", "a1_brahmagupta_09_bhavana", "DERIVES_FROM"),
        ("edge_a1_cakravala_107_bhavana", "a1_bhaskara2_168_cakravala_107", "a1_brahmagupta_09_bhavana", "DERIVES_FROM"),
        ("edge_a1_cubebhavana_negpell", "a1_brahmagupta_169_pell_cube_bhavana", "a1_brahmagupta_124_neg_pell_unit_and_cubic_lift", "DERIVES_FROM"),
        ("edge_a1_kuttaka_7step_6step", "a1_aryabhata_170_kuttaka_seven_step", "a1_aryabhata_155_kuttaka_six_step", "DERIVES_FROM"),
        ("edge_a1_decuple_nonuple", "a1_nilakantha_171_decuple_angle_norm", "a1_nilakantha_157_nonuple_angle_norm", "DERIVES_FROM"),
        ("edge_a1_fibluc_doubling_pell", "a1_virahanka_172_fib_lucas_doubling", "a1_virahanka_158_lucas_fib_pell_norm", "DERIVES_FROM"),
        ("edge_a1_lucsq_fibsq", "a1_virahanka_173_sum_lucas_squares", "a1_virahanka_172_fib_lucas_doubling", "VALIDATES"),
        ("edge_a1_fall10_fall9", "a1_narayana_174_vara_sankalita_order10", "a1_narayana_160_vara_sankalita_order9", "DERIVES_FROM"),
        ("edge_a1_merualtm3_altm2", "a1_pingala_175_meru_alternating_third_moment", "a1_pingala_161_meru_alternating_second_moment", "DERIVES_FROM"),
        ("edge_a1_cubeparity_evencube", "a1_sridhara_176_sum_odd_even_cubes_triangular_bridge", "a1_sridhara_91_sum_even_cubes", "VALIDATES"),
        ("edge_a1_alt6_alt5", "a1_mahavira_177_alternating_sixth_powers_sum", "a1_mahavira_163_alternating_fifth_powers_sum", "DERIVES_FROM"),
        ("edge_a1_quinttel_quarttel", "a1_kerala_178_madhava_quintic_reciprocal_telescope", "a1_kerala_164_madhava_quartic_reciprocal_telescope", "DERIVES_FROM"),
        ("edge_a1_inradius_lilavati", "a1_bhaskara2_179_lilavati_right_triangle_inradius_law", "a1_bhaskara2_75_lilavati_inradius_law", "VALIDATES"),
        ("edge_a1_pow11_pow10", "a1_kerala_180_yuktibhasa_sum_eleventh_powers", "a1_kerala_156_yuktibhasa_sum_tenth_powers", "DERIVES_FROM"),
    ]
    admitted_ids = {r.claim_id for r in a1_results if r.admitted_to_graph and r.claim_id}
    for eid, src, tgt, rel in math_edges:
        if src in admitted_ids and tgt in admitted_ids:
            store.add_edge(eid, src, tgt, rel, weight=1.0)

    for ecl in build_phase1_historical_eclipses():
        passage = RawPassageInput(
            passage_id=ecl["claim_id"],
            engine="A2",
            corpus_id=ecl["corpus_id"],
            critical_edition=ecl["critical_edition"],
            verse_or_folio_ref=ecl["verse_or_folio_ref"],
            source_text=ecl["source_text"],
            source_encoding=TextEncoding.IAST,
            commentaries=[
                CommentaryLayer(
                    commentator=ecl["commentator"],
                    title=ecl["commentary_title"],
                    folio_or_verse_ref=ecl["verse_or_folio_ref"],
                    text_span=ecl["commentary_span"],
                )
            ],
        )
        rec = EclipseRecord(
            event_id=f"ecl-{ecl['claim_id']}",
            kind=ecl["kind"],
            calendar_date=HistoricalCalendarDate(
                era=ecl["era"],
                year=ecl["year"],
                month_name=ecl["month_name"],
            ),
            resolved_julian_day=ecl["jd"],
            resolved_utc_iso=jd_to_iso_utc(ecl["jd"]),
            observer=ecl["observer"],
            ephemeris_kernel="de441_part-1.bsp",
        )
        res = orchestrator.run_pipeline(
            passage,
            claim_id=ecl["claim_id"],
            title=ecl["title"],
            synthesis_statement=ecl["synthesis_statement"],
            eclipse_record=rec,
        )
        a2_results.append(res)

    admitted_a2 = {r.claim_id for r in a2_results if r.admitted_to_graph and r.claim_id}
    astro_edges = [
        ("edge_a2_paramesvara_1408_1422", "a2_eclipse_15_1408ce_paramesvara_solar", "a2_eclipse_10_1422ce_paramesvara_malabar", "VALIDATES"),
        ("edge_a2_paramesvara_1422_1432", "a2_eclipse_10_1422ce_paramesvara_malabar", "a2_eclipse_19_1432ce_paramesvara_solar", "VALIDATES"),
        ("edge_a2_paramesvara_lunar_1414_1418", "a2_eclipse_16_1414ce_paramesvara_lunar", "a2_eclipse_17_1418ce_paramesvara_lunar", "VALIDATES"),
        ("edge_a2_paramesvara_lunar_1418_1422", "a2_eclipse_17_1418ce_paramesvara_lunar", "a2_eclipse_34_1422ce_paramesvara_lunar", "VALIDATES"),
        ("edge_a2_paramesvara_lunar_1422_1425", "a2_eclipse_34_1422ce_paramesvara_lunar", "a2_eclipse_18_1425ce_paramesvara_lunar", "VALIDATES"),
        ("edge_a2_jaipur_1727_1734", "a2_eclipse_37_1727ce_jaipur_jantar_mantar", "a2_eclipse_21_1734ce_jaipur_jantar_mantar", "VALIDATES"),
        ("edge_a2_jaipur_1734_1748", "a2_eclipse_21_1734ce_jaipur_jantar_mantar", "a2_eclipse_22_1748ce_jaipur_observatory", "VALIDATES"),
        ("edge_a2_jaipur_1748_1760", "a2_eclipse_22_1748ce_jaipur_observatory", "a2_eclipse_38_1760ce_jaipur", "VALIDATES"),
        ("edge_a2_gupta_346_393", "a2_eclipse_25_346ce_gupta_pataliputra", "a2_eclipse_26_393ce_gupta_ujjain", "VALIDATES"),
        ("edge_a2_ujjain_496_512", "a2_eclipse_01_496ce_ujjain", "a2_eclipse_27_512ce_aryabhata_ujjain", "VALIDATES"),
        ("edge_a2_guntur_ooty", "a2_eclipse_12_1868ce_guntur_helium", "a2_eclipse_23_1871ce_ooty_nilgiri", "VALIDATES"),
        # Wave 4 BCE-to-early-modern chronology chains
        ("edge_a2_bce_190_136", "a2_eclipse_41_190bce_ujjain_solar", "a2_eclipse_44_136bce_pataliputra_solar", "VALIDATES"),
        ("edge_a2_bce_136_63", "a2_eclipse_44_136bce_pataliputra_solar", "a2_eclipse_45_63bce_ujjain_lunar", "VALIDATES"),
        ("edge_a2_kushana_gupta", "a2_eclipse_47_118ce_kushana_mathura_solar", "a2_eclipse_49_306ce_early_gupta_pataliputra", "VALIDATES"),
        ("edge_a2_rashtrakuta_822_873", "a2_eclipse_53_822ce_rashtrakuta_manykheta_solar", "a2_eclipse_54_873ce_rashtrakuta_solar", "VALIDATES"),
        ("edge_a2_madhava_paramesvara", "a2_eclipse_57_1361ce_madhava_kerala_solar", "a2_eclipse_15_1408ce_paramesvara_solar", "VALIDATES"),
        ("edge_a2_delhi_jaipur", "a2_eclipse_60_1706ce_delhi_solar", "a2_eclipse_37_1727ce_jaipur_jantar_mantar", "VALIDATES"),
        # Wave 5 Mahājanapada-to-Maratha 2,447-yr chronology chains
        ("edge_a2_magadha_549_466", "a2_eclipse_61_549bce_rajagrha_solar", "a2_eclipse_62_466bce_ujjain_solar", "VALIDATES"),
        ("edge_a2_maurya_331_310", "a2_eclipse_66_331bce_taksasila_lunar", "a2_eclipse_67_310bce_ujjain_chandragupta", "VALIDATES"),
        ("edge_a2_maurya_310_232", "a2_eclipse_67_310bce_ujjain_chandragupta", "a2_eclipse_68_232bce_asoka_pataliputra", "VALIDATES"),
        ("edge_a2_sunga_115_69", "a2_eclipse_69_115bce_sunga_vidisa", "a2_eclipse_70_69bce_ujjain_vikrama", "VALIDATES"),
        ("edge_a2_varahamihira_512_547", "a2_eclipse_27_512ce_aryabhata_ujjain", "a2_eclipse_74_547ce_varahamihira_ujjain", "VALIDATES"),
        ("edge_a2_kalyani_1163_devagiri_1267", "a2_eclipse_76_1163ce_chalukya_kalyani", "a2_eclipse_77_1267ce_yadava_devagiri", "VALIDATES"),
        ("edge_a2_hampi_1498_agra_1644", "a2_eclipse_78_1498ce_vijayanagara_hampi", "a2_eclipse_79_1644ce_agra_solar", "VALIDATES"),
        ("edge_a2_pune_1814_guntur_1868", "a2_eclipse_80_1814ce_pune_maratha", "a2_eclipse_12_1868ce_guntur_helium", "VALIDATES"),
        # Wave 6 Vedic/Janapada-to-Chola 3,096-yr chronology chains
        ("edge_a2_videha_1198_1183", "a2_eclipse_81_1198bce_mithila_videha", "a2_eclipse_82_1183bce_mithila_winter", "VALIDATES"),
        ("edge_a2_doublet_1117bce", "a2_eclipse_85_1117bce_ujjain_zenith", "a2_eclipse_86_1117bce_kausambi_doublet", "VALIDATES"),
        ("edge_a2_kuru_1030_1002", "a2_eclipse_90_1030bce_hastinapura_kuru", "a2_eclipse_91_1002bce_hastinapura_kuru", "VALIDATES"),
        ("edge_a2_vedic_to_magadha", "a2_eclipse_93_955bce_kausambi_equinox", "a2_eclipse_61_549bce_rajagrha_solar", "VALIDATES"),
        ("edge_a2_bhoja_1007_1054", "a2_eclipse_94_1007ce_paramara_ujjain", "a2_eclipse_95_1054ce_varanasi_kasi", "VALIDATES"),
        ("edge_a2_chola_1087_1296", "a2_eclipse_96_1087ce_chola_kanchipuram", "a2_eclipse_100_1296ce_kanchipuram_pandya", "VALIDATES"),
        ("edge_a2_bhaskara_1107_1174", "a2_eclipse_97_1107ce_ujjain_solstice", "a2_eclipse_99_1174ce_gahadavala_varanasi", "VALIDATES"),
        # Wave 7 Deep-Vedic (1493–1316 BCE) + 2,149-yr Classical Lunar Chronology Chains (3,390-yr baseline)
        ("edge_a2_deep_vedic_1493_1464", "a2_eclipse_101_1493bce_mithila_vedic", "a2_eclipse_103_1464bce_kausambi_10arcsec", "VALIDATES"),
        ("edge_a2_deep_vedic_1464_1316", "a2_eclipse_103_1464bce_kausambi_10arcsec", "a2_eclipse_110_1316bce_mithila_vedic", "VALIDATES"),
        ("edge_a2_deep_to_late_vedic", "a2_eclipse_110_1316bce_mithila_vedic", "a2_eclipse_81_1198bce_mithila_videha", "VALIDATES"),
        ("edge_a2_lunar_479_294bce", "a2_eclipse_111_479bce_ujjain_lunar", "a2_eclipse_112_294bce_maurya_ujjain_lunar", "VALIDATES"),
        ("edge_a2_lunar_117bce_83ce", "a2_eclipse_113_117bce_sunga_pataliputra_lunar", "a2_eclipse_114_83ce_saka_ujjain_lunar", "VALIDATES"),
        ("edge_a2_lunar_322_521ce", "a2_eclipse_115_322ce_gupta_ujjain_lunar", "a2_eclipse_116_521ce_aryabhata_ujjain_lunar", "VALIDATES"),
        ("edge_a2_lunar_745_962ce", "a2_eclipse_117_745ce_lalla_ujjain_lunar", "a2_eclipse_118_962ce_utpala_ujjain_lunar", "VALIDATES"),
        ("edge_a2_lunar_1182_1671ce", "a2_eclipse_119_1182ce_bhaskara2_ujjain_lunar", "a2_eclipse_120_1671ce_siddhanta_ujjain_lunar", "VALIDATES"),
        ("edge_a1_a2_sampata_eclipse", "a1_aryabhata_76_sampata_sara_eclipse", "a2_eclipse_116_521ce_aryabhata_ujjain_lunar", "VALIDATES"),
        # Wave 8 Early-Vedic / Sarasvatī-Basin (1999–1558 BCE) + Landmark Epoch Lunar Chains (3,896-yr baseline)
        ("edge_a2_early_vedic_1999_1808", "a2_eclipse_121_1999bce_taksasila_early_vedic", "a2_eclipse_126_1808bce_rakhigarhi_zenith", "VALIDATES"),
        ("edge_a2_early_vedic_1808_1645", "a2_eclipse_126_1808bce_rakhigarhi_zenith", "a2_eclipse_129_1645bce_ujjain_28arcsec", "VALIDATES"),
        ("edge_a2_early_to_deep_vedic", "a2_eclipse_130_1558bce_lothal_bridge", "a2_eclipse_101_1493bce_mithila_vedic", "VALIDATES"),
        ("edge_a2_lunar_978_721bce", "a2_eclipse_131_978bce_kuruksetra_lunar", "a2_eclipse_132_721bce_ujjain_sulbasutra_lunar", "VALIDATES"),
        ("edge_a2_lunar_629_850ce", "a2_eclipse_134_629ce_brahmagupta_bhinmal_lunar", "a2_eclipse_135_850ce_mahavira_ujjain_lunar", "VALIDATES"),
        ("edge_a2_lunar_1352_1504_1530ce", "a2_eclipse_138_1504ce_nilakantha_alattur_lunar", "a2_eclipse_139_1530ce_yuktibhasa_alattur_lunar", "VALIDATES"),
        ("edge_a2_jaipur_lunar_1732_1734", "a2_eclipse_140_1732ce_jaipur_jantar_mantar_lunar", "a2_eclipse_21_1734ce_jaipur_jantar_mantar", "VALIDATES"),
        ("edge_a1_a2_brahmagupta_bhinmal", "a1_brahmagupta_89_quad_diagonal_ratio", "a2_eclipse_134_629ce_brahmagupta_bhinmal_lunar", "VALIDATES"),
        ("edge_a1_a2_yuktibhasa_1530", "a1_kerala_85_yuktibhasa_geom_tail_sum", "a2_eclipse_139_1530ce_yuktibhasa_alattur_lunar", "VALIDATES"),
        # Wave 9 Mature-Harappan (2395–2051 BCE) + Regional Indian Lunar Chronology Chains (4,293-yr baseline)
        ("edge_a2_harappan_2395_2289", "a2_eclipse_141_2395bce_harappa_mature_indus", "a2_eclipse_144_2289bce_lothal_15arcsec", "VALIDATES"),
        ("edge_a2_harappan_2289_2159", "a2_eclipse_144_2289bce_lothal_15arcsec", "a2_eclipse_148_2159bce_harappa_18arcsec", "VALIDATES"),
        ("edge_a2_harappan_to_early_vedic", "a2_eclipse_150_2051bce_rakhigarhi_bridge", "a2_eclipse_121_1999bce_taksasila_early_vedic", "VALIDATES"),
        ("edge_a2_ayodhya_1112_978bce", "a2_eclipse_151_1112bce_ayodhya_lunar", "a2_eclipse_131_978bce_kuruksetra_lunar", "VALIDATES"),
        ("edge_a2_pallava_chola_kanchi", "a2_eclipse_155_571ce_kanchipuram_pallava_lunar", "a2_eclipse_156_1038ce_kanchipuram_chola_lunar", "VALIDATES"),
        ("edge_a2_kerala_1388_1519_lunar", "a2_eclipse_157_1388ce_kozhikode_madhava_lunar", "a2_eclipse_158_1519ce_kozhikode_nilakantha_lunar", "VALIDATES"),
        ("edge_a2_hampi_1498_1547", "a2_eclipse_78_1498ce_vijayanagara_hampi", "a2_eclipse_159_1547ce_hampi_vijayanagara_lunar", "VALIDATES"),
        ("edge_a2_jaipur_1732_1768", "a2_eclipse_140_1732ce_jaipur_jantar_mantar_lunar", "a2_eclipse_160_1768ce_jaipur_jantar_mantar_lunar", "VALIDATES"),
        ("edge_a1_a2_kerala_100th_1519", "a1_kerala_100_yuktibhasa_sum_sixth_powers", "a2_eclipse_158_1519ce_kozhikode_nilakantha_lunar", "VALIDATES"),
        ("edge_a1_a2_nilakantha_5theta_1519", "a1_nilakantha_99_quintuple_angle_norm", "a2_eclipse_158_1519ce_kozhikode_nilakantha_lunar", "VALIDATES"),
        # Wave 10 Early-Harappan Mehrgarh (2774–2480 BCE) + Landmark Regional Lunar Chains (4,671-yr baseline!)
        ("edge_a2_early_harappan_2774_2518", "a2_eclipse_161_2774bce_mehrgarh_early_harappan", "a2_eclipse_170_2518bce_bhirrana_17arcsec", "VALIDATES"),
        ("edge_a2_bhirrana_2518_mehrgarh_2480", "a2_eclipse_170_2518bce_bhirrana_17arcsec", "a2_eclipse_171_2480bce_mehrgarh_equinox", "VALIDATES"),
        ("edge_a2_early_to_mature_harappan", "a2_eclipse_171_2480bce_mehrgarh_equinox", "a2_eclipse_141_2395bce_harappa_mature_indus", "VALIDATES"),
        ("edge_a2_magadha_873_maurya_298", "a2_eclipse_172_873bce_pataliputra_lunar", "a2_eclipse_173_298bce_pataliputra_mauryan_lunar", "VALIDATES"),
        ("edge_a2_harsa_611_nalanda_658", "a2_eclipse_175_611ce_kannauj_harsa_lunar", "a2_eclipse_176_658ce_nalanda_mahavihara_lunar", "VALIDATES"),
        ("edge_a2_chola_1002_pandya_1215", "a2_eclipse_177_1002ce_thanjavur_chola_lunar", "a2_eclipse_178_1215ce_madurai_pandya_lunar", "VALIDATES"),
        ("edge_a2_varanasi_1602_1823", "a2_eclipse_179_1602ce_varanasi_krsna_lunar", "a2_eclipse_180_1823ce_varanasi_lunar", "VALIDATES"),
        ("edge_a1_a2_krsna_cakravala31_1602", "a1_bhaskara2_109_cakravala_31", "a2_eclipse_179_1602ce_varanasi_krsna_lunar", "VALIDATES"),
        ("edge_a1_a2_kerala_113_yuktibhasa_1530", "a1_kerala_113_yuktibhasa_sum_seventh_powers", "a2_eclipse_139_1530ce_yuktibhasa_alattur_lunar", "VALIDATES"),
        ("edge_a1_a2_kerala_120_madhava_1388", "a1_kerala_120_madhava_odd_pair_telescope", "a2_eclipse_157_1388ce_kozhikode_madhava_lunar", "VALIDATES"),
        # Wave 11 Pre-Harappan / Kaliyuga-Epoch (3146–2834 BCE) + Regional Lunar Chains (5,043.6-yr baseline, 200 eclipses!)
        ("edge_a2_5millennium_3146_3092", "a2_eclipse_181_3146bce_lothal_5millennium", "a2_eclipse_183_3092bce_lothal_kaliyuga_decade", "VALIDATES"),
        ("edge_a2_kaliyuga_3092_3007", "a2_eclipse_183_3092bce_lothal_kaliyuga_decade", "a2_eclipse_186_3007bce_lothal_12arcsec", "VALIDATES"),
        ("edge_a2_ravi_2994_kotdiji_2834", "a2_eclipse_188_2994bce_harappa_ravi_phase", "a2_eclipse_191_2834bce_mehrgarh_bridge", "VALIDATES"),
        ("edge_a2_preharappan_to_early_harappan", "a2_eclipse_191_2834bce_mehrgarh_bridge", "a2_eclipse_161_2774bce_mehrgarh_early_harappan", "VALIDATES"),
        ("edge_a2_kasi_944_ujjain_1074", "a2_eclipse_192_944ce_varanasi_kasi_lunar", "a2_eclipse_193_1074ce_ujjain_central_lunar", "VALIDATES"),
        ("edge_a2_bhaskara_1143_nalanda_1244", "a2_eclipse_194_1143ce_pataliputra_bhaskara_era_lunar", "a2_eclipse_195_1244ce_nalanda_central_lunar", "VALIDATES"),
        ("edge_a2_narayana_1363_paramesvara_1450", "a2_eclipse_196_1363ce_kanchipuram_narayana_era_lunar", "a2_eclipse_197_1450ce_alattur_paramesvara_lunar", "VALIDATES"),
        ("edge_a2_jaipur_1635_madurai_1729", "a2_eclipse_199_1635ce_jaipur_amber_lunar", "a2_eclipse_200_1729ce_madurai_bicentennial_lunar", "VALIDATES"),
        ("edge_a1_a2_bhaskara_khata_1143", "a1_bhaskara2_134_lilavati_khata_frustum_weighting", "a2_eclipse_194_1143ce_pataliputra_bhaskara_era_lunar", "VALIDATES"),
        ("edge_a1_a2_kerala_128_alattur_1450", "a1_kerala_128_yuktibhasa_sum_eighth_powers", "a2_eclipse_197_1450ce_alattur_paramesvara_lunar", "VALIDATES"),
        # Wave 12 Pre-Indus Full-Rotation ΔT (3497–3255 BCE) + Early-Medieval Regional Lunar Chains (5,394.9-yr baseline, 220 eclipses!)
        ("edge_a2_fullrot_3497_3381", "a2_eclipse_201_3497bce_harappa_full_rotation", "a2_eclipse_205_3381bce_rakhigarhi_zenith", "VALIDATES"),
        ("edge_a2_360deg_3381_3346", "a2_eclipse_205_3381bce_rakhigarhi_zenith", "a2_eclipse_208_3346bce_ujjain_equinox_360deg", "VALIDATES"),
        ("edge_a2_ravi_3346_3255", "a2_eclipse_208_3346bce_ujjain_equinox_360deg", "a2_eclipse_210_3255bce_harappa_12arcsec_zenith", "VALIDATES"),
        ("edge_a2_preindus_to_5millennium", "a2_eclipse_210_3255bce_harappa_12arcsec_zenith", "a2_eclipse_181_3146bce_lothal_5millennium", "VALIDATES"),
        ("edge_a2_dvaraka_810_konark_875", "a2_eclipse_211_810ce_dvaraka_lunar", "a2_eclipse_212_875ce_konark_lunar", "VALIDATES"),
        ("edge_a2_hampi_886_manykheta_951", "a2_eclipse_213_886ce_hampi_lunar", "a2_eclipse_214_951ce_manykheta_rashtrakuta_lunar", "VALIDATES"),
        ("edge_a2_chola_1034_1099", "a2_eclipse_215_1034ce_kanchipuram_chola_lunar", "a2_eclipse_216_1099ce_thanjavur_chola_lunar", "VALIDATES"),
        ("edge_a2_ujjain_1103_varanasi_1121", "a2_eclipse_217_1103ce_ujjain_central_lunar", "a2_eclipse_218_1121ce_varanasi_gahadavala_lunar", "VALIDATES"),
        ("edge_a2_alattur_1128_jaipur_1132", "a2_eclipse_219_1128ce_alattur_kerala_lunar", "a2_eclipse_220_1132ce_jaipur_lunar", "VALIDATES"),
        ("edge_a1_a2_bhaskara_150th_1132", "a1_bhaskara2_150_lilavati_sreni_geom_squares_cubes", "a2_eclipse_220_1132ce_jaipur_lunar", "VALIDATES"),
        # Wave 13 Pre-Indus >100ks ΔT (3906–3544 BCE) + High-Medieval Regional Lunar Chains (5,802.3-yr baseline, 240 eclipses!)
        ("edge_a2_100ks_3906_3844", "a2_eclipse_221_3906bce_rakhigarhi_100ks_dt", "a2_eclipse_222_3844bce_mehrgarh_zenith_26arcsec", "VALIDATES"),
        ("edge_a2_100ks_3844_3750", "a2_eclipse_222_3844bce_mehrgarh_zenith_26arcsec", "a2_eclipse_226_3750bce_harappa_100ks_threshold", "VALIDATES"),
        ("edge_a2_400deg_3696_3622", "a2_eclipse_227_3696bce_lothal_zenith_82deg", "a2_eclipse_229_3622bce_lothal_400deg_solstice", "VALIDATES"),
        ("edge_a2_3544_to_3497_fullrot", "a2_eclipse_230_3544bce_ujjain_bridge", "a2_eclipse_201_3497bce_harappa_full_rotation", "VALIDATES"),
        ("edge_a2_bhaskara2_1150_devagiri_1161", "a2_eclipse_231_1150ce_dvaraka_bhaskara2_lunar", "a2_eclipse_232_1161ce_devagiri_lunar", "VALIDATES"),
        ("edge_a2_ujjain_1186_konark_1190", "a2_eclipse_233_1186ce_ujjain_lunar", "a2_eclipse_234_1190ce_konark_lunar", "VALIDATES"),
        ("edge_a2_nalanda_1193_kanchi_1197", "a2_eclipse_235_1193ce_nalanda_lunar", "a2_eclipse_236_1197ce_kanchipuram_central_lunar", "VALIDATES"),
        ("edge_a2_varanasi_1204_devagiri_1258", "a2_eclipse_237_1204ce_varanasi_lunar", "a2_eclipse_238_1258ce_devagiri_zenith_lunar", "VALIDATES"),
        ("edge_a2_kanchi_1302_madurai_1374", "a2_eclipse_239_1302ce_kanchipuram_central_lunar", "a2_eclipse_240_1374ce_madurai_madhava_era_lunar", "VALIDATES"),
        ("edge_a1_a2_bhaskara2_106_1150", "a1_bhaskara2_153_cakravala_106", "a2_eclipse_231_1150ce_dvaraka_bhaskara2_lunar", "VALIDATES"),
        # Wave 14 6-Millennium BCE Solar (4318–4064 BCE, >122ks / >509° ΔT!) + Kerala–Vijayanagara Lunar Chains (6,214.6-yr baseline, 260 eclipses!)
        ("edge_a2_6millennium_4318_4287", "a2_eclipse_241_4318bce_lothal_6millennium_122ks", "a2_eclipse_243_4287bce_ujjain_21arcsec_bullseye", "VALIDATES"),
        ("edge_a2_5mill_4287_4242", "a2_eclipse_243_4287bce_ujjain_21arcsec_bullseye", "a2_eclipse_246_4242bce_ujjain_23arcsec_bullseye", "VALIDATES"),
        ("edge_a2_5mill_4242_4064", "a2_eclipse_246_4242bce_ujjain_23arcsec_bullseye", "a2_eclipse_250_4064bce_mehrgarh_18arcsec_bullseye", "VALIDATES"),
        ("edge_a2_4064_to_3906_100ks", "a2_eclipse_250_4064bce_mehrgarh_18arcsec_bullseye", "a2_eclipse_221_3906bce_rakhigarhi_100ks_dt", "VALIDATES"),
        ("edge_a2_madhava_1389_paramesvara_1421", "a2_eclipse_251_1389ce_alattur_madhava_lunar", "a2_eclipse_252_1421ce_tirur_paramesvara_zenith_lunar", "VALIDATES"),
        ("edge_a2_nilakantha_1461_jyesthadeva_1523", "a2_eclipse_253_1461ce_tirur_nilakantha_lunar", "a2_eclipse_256_1523ce_tirur_jyesthadeva_lunar", "VALIDATES"),
        ("edge_a2_jyesthadeva_1523_sankara_1537", "a2_eclipse_256_1523ce_tirur_jyesthadeva_lunar", "a2_eclipse_257_1537ce_alattur_sankara_variyar_lunar", "VALIDATES"),
        ("edge_a2_ganesa_1566_dvaraka_1573_1581", "a2_eclipse_258_1566ce_varanasi_ganesa_daivajna_lunar", "a2_eclipse_259_1573ce_dvaraka_zenith_87deg_lunar", "VALIDATES"),
        ("edge_a1_a2_nilakantha_10theta_1461", "a1_nilakantha_171_decuple_angle_norm", "a2_eclipse_253_1461ce_tirur_nilakantha_lunar", "VALIDATES"),
        ("edge_a1_a2_yuktibhasa_pow11_1523", "a1_kerala_180_yuktibhasa_sum_eleventh_powers", "a2_eclipse_256_1523ce_tirur_jyesthadeva_lunar", "VALIDATES"),
    ]
    for eid, src, tgt, rel in astro_edges:
        if (src in admitted_a2 or src in admitted_ids) and tgt in admitted_a2:
            store.add_edge(eid, src, tgt, rel, weight=0.95)

    delta_t_curve = fit_delta_t_curve_from_store(store)
    a1_passed = sum(1 for r in a1_results if r.admitted_to_graph)
    a2_passed = sum(1 for r in a2_results if r.admitted_to_graph)
    return {
        "phase": "Phase 1 + Waves 2–14: Engine A Formal & Ephemeris Suite",
        "lean4_derivations_attempted": len(a1_results),
        "lean4_derivations_admitted": a1_passed,
        "de441_eclipses_attempted": len(a2_results),
        "de441_eclipses_admitted": a2_passed,
        "delta_t_curve": delta_t_curve,
        "exit_gate_passed": (a1_passed >= 180) and (a2_passed >= 258),
        "a1_results": a1_results,
        "a2_results": a2_results,
    }
