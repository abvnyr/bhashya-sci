import BhashyaSci.Phase1Derivations
import BhashyaSci.Wave2Derivations
import BhashyaSci.Wave3Derivations
import BhashyaSci.Wave4Derivations
import BhashyaSci.Wave5Derivations
import BhashyaSci.Wave6Derivations
import BhashyaSci.Wave7Derivations
import BhashyaSci.Wave8Derivations
import BhashyaSci.Wave9Derivations
import BhashyaSci.Wave10Derivations
import BhashyaSci.Wave11Derivations
import BhashyaSci.Wave12Derivations
import BhashyaSci.Wave13Derivations
import BhashyaSci.Wave14Derivations

/-
  Living Bhāṣya Engine (Engine A1) — Baseline Lean 4 Formalization Smoke Suite
  Formalizes foundational identities from Āryabhaṭīya (Gaṇitapāda),
  Brāhmasphuṭasiddhānta (Kuṭṭaka / Bhāvanā), and Kerala School chord algebra
  with zero `sorry` or external axioms.
-/

namespace BhashyaSci

/-- Sum of first n natural numbers: 0 + 1 + ... + n. -/
def triSum : Nat → Nat
  | 0 => 0
  | n + 1 => triSum n + (n + 1)

/-- Āryabhaṭīya Gaṇitapāda 21 (Saṅkalita): 2 * (1 + 2 + ... + n) = n * (n + 1). -/
theorem aryabhata_sankalita (n : Nat) : 2 * triSum n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    calc
      2 * triSum (k + 1)
          = 2 * (triSum k + (k + 1)) := rfl
      _   = 2 * triSum k + 2 * (k + 1) := by rw [Nat.mul_add]
      _   = k * (k + 1) + 2 * (k + 1) := by rw [ih]
      _   = (k + 2) * (k + 1) := by rw [← Nat.add_mul]
      _   = (k + 1) * (k + 1 + 1) := by rw [Nat.mul_comm]

/-- Brahmagupta's Bhāvanā composition identity (Brāhmasphuṭasiddhānta 18.64-65) over ℤ:
    (a² - N b²)(c² - N d²) = (ac + N bd)² - N (ad + bc)². -/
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

/-- Difference of squares identity used in Kerala School (Yuktibhāṣā) chord/arc reductions. -/
theorem diff_of_squares (a b : Int) : (a - b) * (a + b) = a * a - b * b := by
  calc
    (a - b) * (a + b) = (a - b) * a + (a - b) * b := by rw [Int.mul_add]
    _ = (a * a - b * a) + (a * b - b * b) := by rw [Int.sub_mul, Int.sub_mul]
    _ = (a * a - a * b) + (a * b - b * b) := by rw [Int.mul_comm b a]
    _ = a * a - b * b := by omega

end BhashyaSci
