/-!
# Wave 4 Machine-Verified Classical Indian Mathematical Derivations (Theorems 27–36)

Zero `sorry`, zero external axioms, Lean 4.14.0 core only.
Covers:
  27. Piṅgala Chandaḥśāstra 8.28–31 (c. 300 BCE): Varga-guṇa binary exponentiation correctness
  28. Virahāṅka (c. 600 CE) / Hemacandra (1150 CE): Mātrā-vṛtta Fibonacci Cassini identity
  29. Virahāṅka / Hemacandra: Fibonacci addition theorem F(m+n+1) = F(m+1)F(n+1) + F(m)F(n)
  30. Mādhava / Yuktibhāṣā / Kriyākramakarī: 3rd-order Antya-saṃskāra exact +72 O(p⁻⁷) cancellation
  31. Mahāvīra Gaṇitasārasaṅgraha 4.75–78 (850 CE): Telescoping unit-fraction sum identity
  32. Nārāyaṇa Paṇḍita Gaṇitakaumudī (1356 CE): 4th-order Vāra-saṅkalita (pentatope) identity
  33. Brahmagupta BSS 12.28/38 (628 CE): Rational cyclic quadrilateral Ptolemy diagonal product
  34. Bhāskara II Bījagaṇita §88 (1150 CE): Cakravāla minimal solution 227528² - 103·22419² = 1
  35. Bhāskara II Līlāvatī §148 (1150 CE): Broken-bamboo Pythagorean height recovery identity
  36. Nīlakaṇṭha Tantrasaṅgraha 2.20 / Mādhava: Jīve-paraspara-nyāya sine-cosine radius conservation
-/

namespace BhashyaSci.Wave4

-- ============================================================================
-- 27. Piṅgala Chandaḥśāstra 8.28–31: Varga-guṇa Binary Exponentiation
-- ============================================================================

def vargaGuna (a : Nat) : Nat → Nat
  | 0 => 1
  | n + 1 =>
    if (n + 1) % 2 = 0 then
      let h := vargaGuna a ((n + 1) / 2)
      h * h
    else
      a * vargaGuna a n
termination_by n => n

theorem pingala_varga_guna_exp (a n : Nat) : vargaGuna a n = a ^ n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero =>
      simp [vargaGuna]
    | succ m =>
      unfold vargaGuna
      split
      · rename_i heven
        have hlt : (m + 1) / 2 < m + 1 := Nat.div_lt_self (Nat.succ_pos m) (by decide)
        rw [ih ((m + 1) / 2) hlt, ← Nat.pow_add]
        have h2 : (m + 1) / 2 + (m + 1) / 2 = m + 1 := by omega
        rw [h2]
      · have hlt : m < m + 1 := Nat.lt_succ_self m
        rw [ih m hlt, Nat.pow_succ, Nat.mul_comm]

-- ============================================================================
-- 28. Virahāṅka (c. 600 CE) / Hemacandra: Mātrā-vṛtta Cassini Identity
-- ============================================================================

def virahanka : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => virahanka (n + 1) + virahanka n

def altSign : Nat → Int
  | 0 => 1
  | n + 1 => -(altSign n)

theorem virahanka_fib_cassini (n : Nat) :
    virahanka (n + 1) * virahanka (n + 1) - virahanka n * virahanka (n + 2) = altSign n := by
  induction n with
  | zero => decide
  | succ k ih =>
    have hrec : virahanka (k + 3) = virahanka (k + 2) + virahanka (k + 1) := rfl
    have hrec2 : virahanka (k + 2) = virahanka (k + 1) + virahanka k := rfl
    have hstep :
        virahanka (k + 2) * virahanka (k + 2) - virahanka (k + 1) * virahanka (k + 3) =
          -(virahanka (k + 1) * virahanka (k + 1) - virahanka k * virahanka (k + 2)) := by
      rw [hrec]
      have h1 :
          virahanka (k + 1) * (virahanka (k + 2) + virahanka (k + 1)) =
            virahanka (k + 1) * virahanka (k + 2) + virahanka (k + 1) * virahanka (k + 1) :=
        Int.mul_add _ _ _
      have h2 :
          virahanka (k + 2) * virahanka (k + 2) - virahanka (k + 1) * virahanka (k + 2) =
            (virahanka (k + 2) - virahanka (k + 1)) * virahanka (k + 2) :=
        (Int.sub_mul _ _ _).symm
      have h3 : virahanka (k + 2) - virahanka (k + 1) = virahanka k := by
        rw [hrec2]
        omega
      rw [h1]
      have h4 :
          virahanka (k + 2) * virahanka (k + 2) -
              (virahanka (k + 1) * virahanka (k + 2) + virahanka (k + 1) * virahanka (k + 1)) =
            (virahanka (k + 2) * virahanka (k + 2) - virahanka (k + 1) * virahanka (k + 2)) -
              virahanka (k + 1) * virahanka (k + 1) := by omega
      rw [h4, h2, h3]
      omega
    rw [hstep, ih]
    rfl

-- ============================================================================
-- 29. Virahāṅka / Hemacandra: Fibonacci Addition Law
-- ============================================================================

theorem virahanka_fib_addition (m n : Nat) :
    virahanka (m + n + 1) =
      virahanka (m + 1) * virahanka (n + 1) + virahanka m * virahanka n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 =>
      simp [virahanka]
    | 1 =>
      have hm : m + 1 + 1 = m + 2 := by omega
      rw [hm]
      simp [virahanka]
    | k + 2 =>
      have hrec : virahanka (m + (k + 2) + 1) =
          virahanka (m + (k + 1) + 1) + virahanka (m + k + 1) := by
        have hidx : m + (k + 2) + 1 = (m + k + 1) + 2 := by omega
        have hidx1 : m + (k + 1) + 1 = (m + k + 1) + 1 := by omega
        rw [hidx, hidx1]
        rfl
      have ih1 := ih (k + 1) (by omega)
      have ih0 := ih k (by omega)
      have hfk : virahanka (k + 2) = virahanka (k + 1) + virahanka k := rfl
      have hfk1 : virahanka (k + 3) = virahanka (k + 2) + virahanka (k + 1) := rfl
      rw [hrec, ih1, ih0, hfk1, hfk]
      simp only [Int.mul_add]
      omega

-- ============================================================================
-- 30. Mādhava / Yuktibhāṣā: 3rd-Order Antya-saṃskāra Exact +72 O(p⁻⁷) Identity
-- ============================================================================

private theorem madhava_order3_core (u s : Int) (hs : u * u = s) :
    (s - 2 * u + 5) * (s + 2 * u + 6) * (s + u) +
      (s + 2 * u + 5) * (s - 2 * u + 6) * (s - u) -
      2 * (s - 1) * ((s + 6) * (s + 6) - 4 * s) = 72 := by
  have hfoil_mp : ∀ A B C D : Int, (A - B) * (C + D) = A * C + A * D - B * C - B * D := by
    intro A B C D
    rw [Int.sub_mul, Int.mul_add, Int.mul_add]
    omega
  have hfoil_pm : ∀ A B C D : Int, (A + B) * (C - D) = A * C - A * D + B * C - B * D := by
    intro A B C D
    rw [Int.add_mul, Int.mul_sub, Int.mul_sub]
    omega
  have h4s : (2 * u) * (2 * u) = 4 * s := by
    have h22 : (2 : Int) * 2 = 4 := rfl
    calc
      (2 * u) * (2 * u) = (2 * 2) * (u * u) := by
        simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      _ = 4 * s := by rw [h22, hs]
  have h2u2 : (2 * u) * u = 2 * s := by rw [Int.mul_assoc, hs]
  have h56 : (s + 5) * (s + 6) = s * s + 11 * s + 30 := by
    simp only [Int.add_mul, Int.mul_add]
    have c1 : s * 6 = 6 * s := Int.mul_comm s 6
    rw [c1]
    omega
  have hsu1 : (s + 5) * (2 * u) = 2 * (s * u) + 10 * u := by
    rw [Int.add_mul]
    have t1 : s * (2 * u) = 2 * (s * u) := by rw [← Int.mul_assoc, Int.mul_comm s 2, Int.mul_assoc]
    have t2 : 5 * (2 * u) = 10 * u := by rw [← Int.mul_assoc]; rfl
    rw [t1, t2]
  have hsu2 : (2 * u) * (s + 6) = 2 * (s * u) + 12 * u := by
    rw [Int.mul_add]
    have t1 : (2 * u) * s = 2 * (s * u) := by rw [Int.mul_assoc, Int.mul_comm u s]
    have t2 : (2 * u) * 6 = 12 * u := by rw [Int.mul_comm (2 * u) 6, ← Int.mul_assoc]; rfl
    rw [t1, t2]
  have hP1 : (s - 2 * u + 5) * (s + 2 * u + 6) = (s * s + 7 * s + 30) - 2 * u := by
    have ha : s - 2 * u + 5 = (s + 5) - 2 * u := by omega
    have hb : s + 2 * u + 6 = (s + 6) + 2 * u := by omega
    rw [ha, hb, hfoil_mp, h56, hsu1, hsu2, h4s]
    omega
  have hP2 : (s + 2 * u + 5) * (s - 2 * u + 6) = (s * s + 7 * s + 30) + 2 * u := by
    have ha : s + 2 * u + 5 = (s + 5) + 2 * u := by omega
    have hb : s - 2 * u + 6 = (s + 6) - 2 * u := by omega
    rw [ha, hb, hfoil_pm, h56, hsu1, hsu2, h4s]
    omega
  have hAB : (s - 2 * u + 5) * (s + 2 * u + 6) * (s + u) +
      (s + 2 * u + 5) * (s - 2 * u + 6) * (s - u) =
      2 * ((s * s + 7 * s + 30) * s) - 4 * s := by
    rw [hP1, hP2, hfoil_mp, hfoil_pm, h2u2]
    omega
  have hAB_poly : 2 * ((s * s + 7 * s + 30) * s) - 4 * s =
      2 * (s * s * s) + 14 * (s * s) + 56 * s := by
    simp only [Int.add_mul, Int.mul_add]
    have d1 : 7 * s * s = 7 * (s * s) := Int.mul_assoc 7 s s
    have d2 : 2 * (7 * (s * s)) = 14 * (s * s) := by rw [← Int.mul_assoc]; rfl
    have d3 : 2 * (30 * s) = 60 * s := by rw [← Int.mul_assoc]; rfl
    rw [d1, d2, d3]
    omega
  have hC_poly : 2 * (s - 1) * ((s + 6) * (s + 6) - 4 * s) =
      2 * (s * s * s) + 14 * (s * s) + 56 * s - 72 := by
    have hsq : (s + 6) * (s + 6) - 4 * s = s * s + 8 * s + 36 := by
      simp only [Int.add_mul, Int.mul_add]
      have : s * 6 = 6 * s := Int.mul_comm s 6
      rw [this]
      omega
    rw [hsq]
    have hprod : (s - 1) * (s * s + 8 * s + 36) =
        s * s * s + 7 * (s * s) + 28 * s - 36 := by
      simp only [Int.sub_mul, Int.mul_add, Int.one_mul]
      have c1 : s * (s * s) = s * s * s := (Int.mul_assoc s s s).symm
      have c2 : s * (8 * s) = 8 * (s * s) := by rw [← Int.mul_assoc, Int.mul_comm s 8, Int.mul_assoc]
      have c3 : s * 36 = 36 * s := Int.mul_comm s 36
      rw [c1, c2, c3]
      omega
    rw [Int.mul_assoc, hprod]
    simp only [Int.mul_sub, Int.mul_add]
    have e1 : 2 * (7 * (s * s)) = 14 * (s * s) := by rw [← Int.mul_assoc]; rfl
    have e2 : 2 * (28 * s) = 56 * s := by rw [← Int.mul_assoc]; rfl
    rw [e1, e2]
    omega
  rw [hAB, hAB_poly, hC_poly]
  omega

theorem madhava_antya_samskara_order3 (p : Int) :
    (p * p + 4) * ((p + 2) * (p + 2) + 5) * (p + 1) * (p + 2) +
      ((p + 2) * (p + 2) + 4) * (p * p + 5) * (p + 1) * p -
      2 * p * (p + 2) * (p * p + 5) * ((p + 2) * (p + 2) + 5) = 72 := by
  have hp : p = (p + 1) - 1 := by omega
  have hp2 : p + 2 = (p + 1) + 1 := by omega
  have hqm : p * p = (p + 1) * (p + 1) - 2 * (p + 1) + 1 := by
    simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
    omega
  have hqp : (p + 2) * (p + 2) = (p + 1) * (p + 1) + 2 * (p + 1) + 1 := by
    rw [hp2]
    simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
    omega
  have hA : (p * p + 4) * ((p + 2) * (p + 2) + 5) * (p + 1) * (p + 2) =
      ((p + 1) * (p + 1) - 2 * (p + 1) + 5) * ((p + 1) * (p + 1) + 2 * (p + 1) + 6) *
        ((p + 1) * (p + 1) + (p + 1)) := by
    rw [hqm, hqp, hp2]
    have h1 : (p + 1) * (p + 1) - 2 * (p + 1) + 1 + 4 = (p + 1) * (p + 1) - 2 * (p + 1) + 5 := by omega
    have h2 : (p + 1) * (p + 1) + 2 * (p + 1) + 1 + 5 = (p + 1) * (p + 1) + 2 * (p + 1) + 6 := by omega
    have h3 : (p + 1) * ((p + 1) + 1) = (p + 1) * (p + 1) + (p + 1) := by
      rw [Int.mul_add, Int.mul_one]
    rw [h1, h2, Int.mul_assoc, h3]
  have hB : ((p + 2) * (p + 2) + 4) * (p * p + 5) * (p + 1) * p =
      ((p + 1) * (p + 1) + 2 * (p + 1) + 5) * ((p + 1) * (p + 1) - 2 * (p + 1) + 6) *
        ((p + 1) * (p + 1) - (p + 1)) := by
    rw [hqm, hqp]
    have h1 : (p + 1) * (p + 1) + 2 * (p + 1) + 1 + 4 = (p + 1) * (p + 1) + 2 * (p + 1) + 5 := by omega
    have h2 : (p + 1) * (p + 1) - 2 * (p + 1) + 1 + 5 = (p + 1) * (p + 1) - 2 * (p + 1) + 6 := by omega
    have h3 : (p + 1) * p = (p + 1) * (p + 1) - (p + 1) := by
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      omega
    rw [h1, h2, Int.mul_assoc, h3]
  have hC : 2 * p * (p + 2) * (p * p + 5) * ((p + 2) * (p + 2) + 5) =
      2 * ((p + 1) * (p + 1) - 1) *
        (((p + 1) * (p + 1) + 6) * ((p + 1) * (p + 1) + 6) - 4 * ((p + 1) * (p + 1))) := by
    have hsqdiff : ∀ X Y : Int, (X - Y) * (X + Y) = X * X - Y * Y := by
      intro X Y
      rw [Int.sub_mul, Int.mul_add, Int.mul_add, Int.mul_comm X Y]
      omega
    have hpprod : p * (p + 2) = (p + 1) * (p + 1) - 1 := by
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have : p * 2 = 2 * p := Int.mul_comm p 2
      rw [this]
      omega
    have hsqprod : (p * p + 5) * ((p + 2) * (p + 2) + 5) =
        ((p + 1) * (p + 1) + 6) * ((p + 1) * (p + 1) + 6) - 4 * ((p + 1) * (p + 1)) := by
      rw [hqm, hqp]
      have ha : (p + 1) * (p + 1) - 2 * (p + 1) + 1 + 5 = ((p + 1) * (p + 1) + 6) - 2 * (p + 1) := by omega
      have hb : (p + 1) * (p + 1) + 2 * (p + 1) + 1 + 5 = ((p + 1) * (p + 1) + 6) + 2 * (p + 1) := by omega
      have hd : (2 * (p + 1)) * (2 * (p + 1)) = 4 * ((p + 1) * (p + 1)) := by
        have h22 : (2 : Int) * 2 = 4 := rfl
        calc
          (2 * (p + 1)) * (2 * (p + 1)) = (2 * 2) * ((p + 1) * (p + 1)) := by
            simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 4 * ((p + 1) * (p + 1)) := by rw [h22]
      rw [ha, hb, hsqdiff, hd]
    calc
      2 * p * (p + 2) * (p * p + 5) * ((p + 2) * (p + 2) + 5)
          = 2 * (p * (p + 2)) * ((p * p + 5) * ((p + 2) * (p + 2) + 5)) := by
              simp only [Int.mul_assoc]
      _   = 2 * ((p + 1) * (p + 1) - 1) *
              (((p + 1) * (p + 1) + 6) * ((p + 1) * (p + 1) + 6) - 4 * ((p + 1) * (p + 1))) := by
              rw [hpprod, hsqprod]
  rw [hA, hB, hC]
  exact madhava_order3_core (p + 1) ((p + 1) * (p + 1)) rfl

-- ============================================================================
-- 31. Mahāvīra Gaṇitasārasaṅgraha 4.75–78 (850 CE): Unit-Fraction Telescoping
-- ============================================================================

/-- Exact integer-cleared sum of m consecutive unit-fraction differences:
    ∑_{j=0}^{m-1} 1/((n+j)(n+j+1)) = m / (n * (n + m)) represented via exact rational pairs. -/
def mahaviraPairSum (n : Int) : Nat → Int × Int
  | 0 => (0, 1)
  | k + 1 =>
    let (num, den) := mahaviraPairSum n k
    let d := (n + k) * (n + k + 1)
    (num * d + den, den * d)

theorem mahavira_unit_fraction_telescope (n : Int) (m : Nat) :
    (mahaviraPairSum n m).1 * (n * (n + m)) = (m : Int) * (mahaviraPairSum n m).2 := by
  induction m with
  | zero =>
    simp [mahaviraPairSum]
  | succ k ih =>
    have hstep1 :
        (mahaviraPairSum n (k + 1)).1 =
          (mahaviraPairSum n k).1 * ((n + k) * (n + k + 1)) + (mahaviraPairSum n k).2 := rfl
    have hstep2 :
        (mahaviraPairSum n (k + 1)).2 =
          (mahaviraPairSum n k).2 * ((n + k) * (n + k + 1)) := rfl
    rw [hstep1, hstep2]
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    have hnm : n + ((k : Int) + 1) = n + k + 1 := by omega
    rw [hcast, hnm]
    have hmul1 :
        (mahaviraPairSum n k).1 * ((n + k) * (n + k + 1)) * (n * (n + k + 1)) =
          ((mahaviraPairSum n k).1 * (n * (n + k))) * ((n + k + 1) * (n + k + 1)) := by
      simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have hmul2 :
        ((k : Int) * (mahaviraPairSum n k).2) * ((n + k + 1) * (n + k + 1)) +
            (mahaviraPairSum n k).2 * (n * (n + k + 1)) =
          ((k : Int) + 1) * ((mahaviraPairSum n k).2 * ((n + k) * (n + k + 1))) := by
      have hl :
          ((k : Int) * (mahaviraPairSum n k).2) * ((n + k + 1) * (n + k + 1)) +
              (mahaviraPairSum n k).2 * (n * (n + k + 1)) =
            ((mahaviraPairSum n k).2 * (n + k + 1)) * ((k : Int) * (n + k + 1) + n) := by
        symm
        rw [Int.mul_add]
        have t1 :
            ((mahaviraPairSum n k).2 * (n + k + 1)) * ((k : Int) * (n + k + 1)) =
              ((k : Int) * (mahaviraPairSum n k).2) * ((n + k + 1) * (n + k + 1)) := by
          simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        have t2 :
            ((mahaviraPairSum n k).2 * (n + k + 1)) * n =
              (mahaviraPairSum n k).2 * (n * (n + k + 1)) := by
          simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        rw [t1, t2]
      have hr :
          ((k : Int) + 1) * ((mahaviraPairSum n k).2 * ((n + k) * (n + k + 1))) =
            ((mahaviraPairSum n k).2 * (n + k + 1)) * (((k : Int) + 1) * (n + k)) := by
        simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have hcore : (k : Int) * (n + k + 1) + n = ((k : Int) + 1) * (n + k) := by
        simp only [Int.mul_add, Int.add_mul, Int.one_mul, Int.mul_one]
        omega
      rw [hl, hr, hcore]
    rw [Int.add_mul, hmul1, ih, hmul2]

-- ============================================================================
-- 32. Nārāyaṇa Paṇḍita Gaṇitakaumudī (1356 CE): 4th-Order Vāra-saṅkalita
-- ============================================================================

def tetraSum : Nat → Nat
  | 0 => 0
  | n + 1 => tetraSum n + (n + 1) * (n + 2) / 2

def pentaSum : Nat → Nat
  | 0 => 0
  | n + 1 => pentaSum n + tetraSum (n + 1)

private theorem prod_consec_even (k : Nat) : 2 * ((k + 1) * (k + 2) / 2) = (k + 1) * (k + 2) := by
  have hmod : ((k + 1) * (k + 2)) % 2 = 0 := by
    have hq := Nat.div_add_mod k 2
    have hlt : k % 2 < 2 := Nat.mod_lt k (by decide)
    cases hrem : k % 2 with
    | zero =>
      have hk : k = 2 * (k / 2) := by omega
      rw [hk]
      have hfac : (2 * (k / 2) + 1) * (2 * (k / 2) + 2) = 2 * ((2 * (k / 2) + 1) * (k / 2 + 1)) := by
        have h2 : 2 * (k / 2) + 2 = 2 * (k / 2 + 1) := by omega
        rw [h2, ← Nat.mul_assoc, Nat.mul_comm (2 * (k / 2) + 1) 2, Nat.mul_assoc]
      rw [hfac]
      exact Nat.mul_mod_right 2 _
    | succ r =>
      have hr : r = 0 := by omega
      have hk : k = 2 * (k / 2) + 1 := by omega
      rw [hk]
      have hfac : (2 * (k / 2) + 1 + 1) * (2 * (k / 2) + 1 + 2) =
          2 * ((k / 2 + 1) * (2 * (k / 2) + 3)) := by
        have h1 : 2 * (k / 2) + 1 + 1 = 2 * (k / 2 + 1) := by omega
        have h2 : 2 * (k / 2) + 1 + 2 = 2 * (k / 2) + 3 := by omega
        rw [h1, h2, Nat.mul_assoc]
      rw [hfac]
      exact Nat.mul_mod_right 2 _
  omega

theorem tetraSum_closed (n : Nat) : 6 * tetraSum n = n * (n + 1) * (n + 2) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have hdiv := prod_consec_even k
    have hstep : 6 * tetraSum (k + 1) = 6 * tetraSum k + 3 * ((k + 1) * (k + 2)) := by
      have hdef : tetraSum (k + 1) = tetraSum k + (k + 1) * (k + 2) / 2 := rfl
      rw [hdef, Nat.mul_add]
      omega
    rw [hstep, ih]
    have hfac : k * (k + 1) * (k + 2) + 3 * ((k + 1) * (k + 2)) =
        (k + 3) * ((k + 1) * (k + 2)) := by
      rw [Nat.mul_assoc k (k + 1) (k + 2), ← Nat.add_mul]
    have hcomm : (k + 3) * ((k + 1) * (k + 2)) = (k + 1) * (k + 2) * (k + 3) := by
      rw [Nat.mul_comm (k + 3)]
    rw [hfac, hcomm]

theorem narayana_vara_sankalita_order3 (n : Nat) :
    24 * pentaSum n = n * (n + 1) * (n + 2) * (n + 3) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have hstep : 24 * pentaSum (k + 1) = 24 * pentaSum k + 4 * (6 * tetraSum (k + 1)) := by
      have hdef : pentaSum (k + 1) = pentaSum k + tetraSum (k + 1) := rfl
      rw [hdef, Nat.mul_add]
      omega
    rw [hstep, ih, tetraSum_closed (k + 1)]
    have hfac : k * (k + 1) * (k + 2) * (k + 3) + 4 * ((k + 1) * (k + 2) * (k + 3)) =
        (k + 4) * ((k + 1) * (k + 2) * (k + 3)) := by
      have ha : k * (k + 1) * (k + 2) * (k + 3) = k * ((k + 1) * (k + 2) * (k + 3)) := by
        simp only [Nat.mul_assoc]
      rw [ha, ← Nat.add_mul]
    have hcomm : (k + 4) * ((k + 1) * (k + 2) * (k + 3)) =
        (k + 1) * (k + 2) * (k + 3) * (k + 4) := by
      rw [Nat.mul_comm (k + 4)]
    rw [hfac, hcomm]

-- ============================================================================
-- 33. Brahmagupta BSS 12.28/38: Rational Cyclic Quadrilateral Diagonal Product
-- ============================================================================

theorem brahmagupta_rational_cyclic_quad (a1 b1 c1 a2 b2 c2 : Int)
    (h1 : a1 * a1 + b1 * b1 = c1 * c1)
    (h2 : a2 * a2 + b2 * b2 = c2 * c2) :
    (a1 * b2 + b1 * a2) * (a1 * a2 + b1 * b2) =
      (a1 * c2) * (b1 * c2) + (a2 * c1) * (b2 * c1) := by
  have hL :
      (a1 * b2 + b1 * a2) * (a1 * a2 + b1 * b2) =
        a1 * b1 * (a2 * a2 + b2 * b2) + a2 * b2 * (a1 * a1 + b1 * b1) := by
    simp only [Int.add_mul, Int.mul_add, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    omega
  have hR :
      (a1 * c2) * (b1 * c2) + (a2 * c1) * (b2 * c1) =
        a1 * b1 * (c2 * c2) + a2 * b2 * (c1 * c1) := by
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  rw [hL, hR, h1, h2]

-- ============================================================================
-- 34. Bhāskara II Bījagaṇita §88 (1150 CE): Cakravāla Solution for N = 103
-- ============================================================================

theorem bhaskara_cakravala_103_seed :
    (477 : Int) * 477 - 103 * (47 * 47) = 2 := by
  decide

theorem bhaskara_cakravala_103 :
    (227528 : Int) * 227528 - 103 * (22419 * 22419) = 1 := by
  have hseed : (477 : Int) * 477 - 103 * (47 * 47) = 2 := bhaskara_cakravala_103_seed
  have h2a : (477 : Int) * 477 + 103 * (47 * 47) = 2 * 227528 := by decide
  have h2b : (2 : Int) * 477 * 47 = 2 * 22419 := by decide
  have hscaled :
      ((2 : Int) * 227528) * (2 * 227528) - 103 * ((2 * 22419) * (2 * 22419)) = 2 * 2 := by
    rw [← h2a, ← h2b, ← hseed]
    decide
  omega

-- ============================================================================
-- 35. Bhāskara II Līlāvatī §148: Broken-Bamboo Pythagorean Height Recovery
-- ============================================================================

theorem bhaskara_lilavati_bamboo_break (H x d : Int)
    (hpyth : x * x + d * d = (H - x) * (H - x)) :
    2 * H * x = H * H - d * d ∧
      (H * H - d * d) * (H * H - d * d) + (2 * H * d) * (2 * H * d) =
        (H * H + d * d) * (H * H + d * d) := by
  constructor
  · have hexp : (H - x) * (H - x) = H * H - 2 * H * x + x * x := by
      rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm x H, Int.mul_assoc 2 H x]
      omega
    rw [hexp] at hpyth
    omega
  · have h4 : (2 * H * d) * (2 * H * d) = 4 * ((H * H) * (d * d)) := by
      have h22 : (2 : Int) * 2 = 4 := rfl
      calc
        (2 * H * d) * (2 * H * d) = (2 * 2) * ((H * H) * (d * d)) := by
          simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        _ = 4 * ((H * H) * (d * d)) := by rw [h22]
    have h1 :
        (H * H - d * d) * (H * H - d * d) =
          (H * H) * (H * H) - 2 * ((H * H) * (d * d)) + (d * d) * (d * d) := by
      rw [Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm (d * d) (H * H)]
      omega
    have h2 :
        (H * H + d * d) * (H * H + d * d) =
          (H * H) * (H * H) + 2 * ((H * H) * (d * d)) + (d * d) * (d * d) := by
      rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm (d * d) (H * H)]
      omega
    rw [h1, h4, h2]
    omega

-- ============================================================================
-- 36. Nīlakaṇṭha Tantrasaṅgraha 2.20 / Mādhava: Jīve-paraspara-nyāya Conservation
-- ============================================================================

theorem nilakantha_jive_paraspara_norm (s1 c1 s2 c2 : Int) :
    (s1 * c2 + c1 * s2) * (s1 * c2 + c1 * s2) +
        (c1 * c2 - s1 * s2) * (c1 * c2 - s1 * s2) =
      (s1 * s1 + c1 * c1) * (s2 * s2 + c2 * c2) ∧
    (s1 * c2 - c1 * s2) * (s1 * c2 - c1 * s2) +
        (c1 * c2 + s1 * s2) * (c1 * c2 + s1 * s2) =
      (s1 * s1 + c1 * c1) * (s2 * s2 + c2 * c2) := by
  have hr :
      (s1 * s1 + c1 * c1) * (s2 * s2 + c2 * c2) =
        s1 * s1 * s2 * s2 + s1 * s1 * c2 * c2 + c1 * c1 * s2 * s2 + c1 * c1 * c2 * c2 := by
    simp only [Int.add_mul, Int.mul_add, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    omega
  constructor
  · have hl :
        (s1 * c2 + c1 * s2) * (s1 * c2 + c1 * s2) +
            (c1 * c2 - s1 * s2) * (c1 * c2 - s1 * s2) =
          s1 * s1 * s2 * s2 + s1 * s1 * c2 * c2 + c1 * c1 * s2 * s2 + c1 * c1 * c2 * c2 := by
      simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub,
                 Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      omega
    rw [hl, hr]
  · have hl :
        (s1 * c2 - c1 * s2) * (s1 * c2 - c1 * s2) +
            (c1 * c2 + s1 * s2) * (c1 * c2 + s1 * s2) =
          s1 * s1 * s2 * s2 + s1 * s1 * c2 * c2 + c1 * c1 * s2 * s2 + c1 * c1 * c2 * c2 := by
      simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub,
                 Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      omega
    rw [hl, hr]

end BhashyaSci.Wave4
