/-
  Living Bhāṣya Engine — Phase 1 Engine A1 Formalization Benchmark Suite
  10 non-trivial classical Indian mathematical derivations formally compiled in Lean 4
  with zero `sorry` placeholders and zero external axioms:

  1. Āryabhaṭīya Gaṇitapāda 19 : Arithmetic Progression Sum (śreḍhī-phala)
  2. Āryabhaṭīya Gaṇitapāda 21a: Triangular Sum (saṅkalita)
  3. Āryabhaṭīya Gaṇitapāda 21b: Tetrahedral Sum (citi-ghana) & cube-minus-root form
  4. Āryabhaṭīya Gaṇitapāda 22a: Sum of Squares (varga-citi-ghana)
  5. Āryabhaṭīya Gaṇitapāda 22b: Sum of Cubes = Square of Triangular Sum (ghana-citi-ghana)
  6. Āryabhaṭīya Gaṇitapāda 23 : Sum-of-Squares Polarization Identity
  7. Āryabhaṭīya Gaṇitapāda 24 : Product-Difference Recovery Identity
  8. Āryabhaṭīya Gaṇitapāda 29 : Sarvadhana (Pairwise-Omitted Sum Identity)
  9. Brāhmasphuṭasiddhānta 18.64-65: Brahmagupta's Bhāvanā Composition Law over ℤ
  10. Kerala School (Nīlakaṇṭha / Yuktibhāṣā): Finite Geometric Series Telescoping Identity
-/

namespace BhashyaSci.Phase1

/-- Recursive triangular sum: 0 + 1 + ... + n. -/
def triSum : Nat → Nat
  | 0 => 0
  | n + 1 => triSum n + (n + 1)

/-- Recursive tetrahedral sum (saṅkalita-saṅkalita): ∑_{k=1}^n triSum k. -/
def tetraSum : Nat → Nat
  | 0 => 0
  | n + 1 => tetraSum n + triSum (n + 1)

/-- Recursive sum of squares: ∑_{k=1}^n k². -/
def sqSum : Nat → Nat
  | 0 => 0
  | n + 1 => sqSum n + (n + 1) * (n + 1)

/-- Recursive sum of cubes: ∑_{k=1}^n k³. -/
def cubeSum : Nat → Nat
  | 0 => 0
  | n + 1 => cubeSum n + (n + 1) * (n + 1) * (n + 1)

/-- Arithmetic progression partial sum: ∑_{k=0}^{n-1} (a + k*d). -/
def apSum (a d : Nat) : Nat → Nat
  | 0 => 0
  | n + 1 => apSum a d n + (a + n * d)

/-- Finite geometric series over ℤ: ∑_{k=0}^{n-1} r^k. -/
def geomSum (r : Int) : Nat → Int
  | 0 => 0
  | n + 1 => geomSum r n + r ^ n

/-- 1. Āryabhaṭīya Gaṇitapāda 19 (Śreḍhī-phala):
    2 * ∑_{k=0}^{n} (a + k*d) = (n + 1) * (2*a + n*d). -/
theorem aryabhata_ap_sum (a d n : Nat) :
    2 * apSum a d (n + 1) = (n + 1) * (2 * a + n * d) := by
  induction n with
  | zero =>
    simp [apSum]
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
      have h3 : 2 * (k * d) = 2 * (k * d) := rfl
      rw [h1, h2]
      omega
    rw [hl, hr]

/-- 2. Āryabhaṭīya Gaṇitapāda 21a (Saṅkalita):
    2 * (1 + 2 + ... + n) = n * (n + 1). -/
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

/-- 3. Āryabhaṭīya Gaṇitapāda 21b (Citi-ghana / Tetrahedral sum):
    6 * ∑_{k=1}^n T_k = n * (n + 1) * (n + 2). -/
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

/-- Āryabhaṭīya Gaṇitapāda 21b alternate form (`sa-eka-pada-ghanas vi-mūlas vā`):
    (n + 1)³ = n * (n + 1) * (n + 2) + (n + 1). -/
theorem aryabhata_citighana_cube_form (n : Nat) :
    (n + 1) * (n + 1) * (n + 1) = n * (n + 1) * (n + 2) + (n + 1) := by
  have hl : (n + 1) * (n + 1) * (n + 1) = n * n * n + 3 * (n * n) + 3 * n + 1 := by
    simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
    omega
  have hr : n * (n + 1) * (n + 2) + (n + 1) = n * n * n + 3 * (n * n) + 3 * n + 1 := by
    simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
    have h1 : n * n * 2 = 2 * (n * n) := Nat.mul_comm (n * n) 2
    have h2 : n * 2 = 2 * n := Nat.mul_comm n 2
    rw [h1, h2]
    omega
  rw [hl, hr]

/-- 4. Āryabhaṭīya Gaṇitapāda 22a (Varga-citi-ghana / Sum of Squares):
    6 * ∑_{k=1}^n k² = n * (n + 1) * (2 * n + 1). -/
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

/-- 5. Āryabhaṭīya Gaṇitapāda 22b (Ghana-citi-ghana / Sum of Cubes):
    4 * ∑_{k=1}^n k³ = (n * (n + 1))², hence ∑_{k=1}^n k³ = (triSum n)². -/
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
    have : 4 * (triSum n * triSum n) = 2 * (2 * (triSum n * triSum n)) := by omega
    calc
      4 * (triSum n * triSum n) = 2 * 2 * (triSum n * triSum n) := by rfl
      _ = 2 * (2 * (triSum n * triSum n)) := by rw [Nat.mul_assoc]
      _ = 2 * (triSum n * (2 * triSum n)) := by rw [Nat.mul_left_comm 2 (triSum n)]
      _ = (2 * triSum n) * (2 * triSum n) := by rw [← Nat.mul_assoc]
  rw [h2] at hsq
  omega

/-- 6. Āryabhaṭīya Gaṇitapāda 23 (Samparka-varga Polarization):
    (a + b)² - (a² + b²) = 2 * a * b over ℤ. -/
theorem aryabhata_polarization (a b : Int) :
    (a + b) * (a + b) - (a * a + b * b) = 2 * a * b := by
  calc
    (a + b) * (a + b) - (a * a + b * b)
        = (a * a + a * b + (b * a + b * b)) - (a * a + b * b) := by
            rw [Int.add_mul, Int.mul_add, Int.mul_add]
    _   = (a * a + a * b + (a * b + b * b)) - (a * a + b * b) := by rw [Int.mul_comm b a]
    _   = 2 * (a * b) := by omega
    _   = 2 * a * b := by rw [Int.mul_assoc]

/-- 7. Āryabhaṭīya Gaṇitapāda 24 (Product-Difference Recovery):
    (a + b)² = (a - b)² + 4 * a * b over ℤ. -/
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

/-- 8. Āryabhaṭīya Gaṇitapāda 29 (Sarvadhana / Pairwise-Omitted Sum Identity):
    Given n quantities with total sum S, summing (S - x_i) over all i gives (n - 1) * S. -/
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

/-- 9. Brāhmasphuṭasiddhānta 18.64-65 (Brahmagupta's Bhāvanā Composition Law):
    (a² - N b²)(c² - N d²) = (ac + N bd)² - N (ad + bc)² over ℤ. -/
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

/-- 10. Kerala School (Nīlakaṇṭha Āryabhaṭīyabhāṣya & Jyeṣṭhadeva Yuktibhāṣā):
    Finite geometric series telescoping identity: (1 - r) * ∑_{k=0}^{n-1} r^k = 1 - r^n.
    Core algebraic lemma underlying Kerala School infinite-series expansion of 1/(1 + x²). -/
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

end BhashyaSci.Phase1
