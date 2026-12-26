/-
  Living Bhāṣya Engine (`bhashya-sci`) — Wave 8 Zero-Axiom Formal Derivations (Theorems 79–92).
  Zero external axioms, zero `sorry`, pure Lean 4.14.0 core proofs covering:
    79. Baudhāyana / Āpastamba Śulbasūtra (c. 800 BCE) canonical 6 altar Pythagorean triples catalog
    80. Bakhshālī / Brahmagupta cubic rational square-root residual (a³+3aN)² - N(3a²+N)² = (a²-N)³
    81. Brahmagupta BSS 18.67 (628 CE) Pell k = ±2 direct unit-solution doubling (x²∓1)² - N(xy)² = 1
    82. Bhāskara II Cakravāla N = 13 minimal Pell solution (18² - 13·5² = -1 ∧ 649² - 13·180² = 1)
    83. Bhāskara II Cakravāla N = 29 minimal Pell solution (70² - 29·13² = -1 ∧ 9801² - 29·1820² = 1)
    84. Nīlakaṇṭha Tantrasaṅgraha 2.20 (1501 CE) cosine product-to-difference identity
    85. Jyeṣṭhadeva Yuktibhāṣā / Nīlakaṇṭha ABh 2.17 shifted geometric tail summation
    86. Nārāyaṇa Paṇḍita Gaṇitakaumudī order-4 falling-product quartic sum 5·∑k(k+1)(k+2)(k+3)
    87. Virahāṅka / Hemacandra even-index Fibonacci sum ∑_{k=1}^n F(2k) + 1 = F(2n+1)
    88. Virahāṅka / Hemacandra odd-index Fibonacci sum ∑_{k=0}^{n-1} F(2k+1) = F(2n)
    89. Brahmagupta BSS 12.28 (628 CE) cyclic-quadrilateral diagonal theorem e²(ab+cd) = (ac+bd)(ad+bc)
    90. Bhāskara II Līlāvatī §95 (1150 CE) cistern joint-rate balance t(a+b)=ab → (a-t)(b-t)=t²
    91. Śrīdhara Pāṭīgaṇita (c. 750 CE) sum of even cubes ∑_{k=1}^n (2k)³ = 2·n²(n+1)²
    92. Piṅgala Chandaḥśāstra 8.34 (c. 300 BCE) weighted Meru-prastāra sum 2·∑k·C(n+1,k) = (n+1)·2^(n+1)
-/

namespace BhashyaSci.Wave8

-- 79. Baudhāyana / Āpastamba Śulbasūtra (c. 800 BCE): Canonical 6 Altar Pythagorean Triples Catalog
theorem sulbasutra_pythagorean_triples_catalog :
    3 * 3 + 4 * 4 = 5 * 5 ∧
      5 * 5 + 12 * 12 = 13 * 13 ∧
      8 * 8 + 15 * 15 = 17 * 17 ∧
      7 * 7 + 24 * 24 = 25 * 25 ∧
      12 * 12 + 35 * 35 = 37 * 37 ∧
      15 * 15 + 36 * 36 = 39 * 39 := by
  decide

-- 80. Bakhshālī / Brahmagupta Cubic Rational Square-Root Residual (a³+3aN)² - N(3a²+N)² = (a²-N)³
theorem bakhshali_cubic_sqrt_residual (a N : Int) :
    (a * a * a + 3 * a * N) * (a * a * a + 3 * a * N) -
      N * ((3 * a * a + N) * (3 * a * a + N)) =
      (a * a - N) * (a * a - N) * (a * a - N) := by
  have hgen : ∀ A M : Int,
      A * ((A + 3 * M) * (A + 3 * M)) - M * ((3 * A + M) * (3 * A + M)) =
        (A - M) * (A - M) * (A - M) := by
    intro A M
    have h1 : (A + 3 * M) * (A + 3 * M) = A * A + 6 * (A * M) + 9 * (M * M) := by
      simp only [Int.add_mul, Int.mul_add]
      have t1 : A * (3 * M) = 3 * (A * M) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have t2 : 3 * M * A = 3 * (A * M) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have t3 : 3 * M * (3 * M) = 9 * (M * M) := by
        have h9 : (3 : Int) * 3 = 9 := rfl
        calc 3 * M * (3 * M) = (3 * 3) * (M * M) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 9 * (M * M) := by rw [h9]
      rw [t1, t2, t3]
      omega
    have h2 : (3 * A + M) * (3 * A + M) = 9 * (A * A) + 6 * (A * M) + M * M := by
      simp only [Int.add_mul, Int.mul_add]
      have t1 : 3 * A * (3 * A) = 9 * (A * A) := by
        have h9 : (3 : Int) * 3 = 9 := rfl
        calc 3 * A * (3 * A) = (3 * 3) * (A * A) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 9 * (A * A) := by rw [h9]
      have t2 : 3 * A * M = 3 * (A * M) := Int.mul_assoc 3 A M
      have t3 : M * (3 * A) = 3 * (A * M) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      rw [t1, t2, t3]
      omega
    have h3 : (A - M) * (A - M) * (A - M) =
        A * A * A - 3 * (A * A * M) + 3 * (A * M * M) - M * M * M := by
      have hsq : (A - M) * (A - M) = A * A - 2 * (A * M) + M * M := by
        simp only [Int.sub_mul, Int.mul_sub]
        have hc : M * A = A * M := Int.mul_comm M A
        rw [hc]
        omega
      rw [hsq]
      simp only [Int.add_mul, Int.sub_mul, Int.mul_sub]
      have c1 : 2 * (A * M) * A = 2 * (A * A * M) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have c2 : 2 * (A * M) * M = 2 * (A * M * M) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have c3 : M * M * A = A * M * M := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      rw [c1, c2, c3]
      omega
    rw [h1, h2, h3]
    simp only [Int.mul_add]
    have e1 : A * (A * A) = A * A * A := (Int.mul_assoc A A A).symm
    have e2 : A * (6 * (A * M)) = 6 * (A * A * M) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have e3 : A * (9 * (M * M)) = 9 * (A * M * M) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have e4 : M * (9 * (A * A)) = 9 * (A * A * M) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have e5 : M * (6 * (A * M)) = 6 * (A * M * M) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have e6 : M * (M * M) = M * M * M := (Int.mul_assoc M M M).symm
    rw [e1, e2, e3, e4, e5, e6]
    omega
  have hfac : a * a * a + 3 * a * N = a * (a * a + 3 * N) := by
    rw [Int.mul_add]
    have h1 : a * (a * a) = a * a * a := (Int.mul_assoc a a a).symm
    have h2 : a * (3 * N) = 3 * a * N := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [h1, h2]
  have hsq : (a * (a * a + 3 * N)) * (a * (a * a + 3 * N)) =
      (a * a) * ((a * a + 3 * N) * (a * a + 3 * N)) := by
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have h3a : 3 * a * a = 3 * (a * a) := Int.mul_assoc 3 a a
  rw [hfac, hsq, h3a]
  exact hgen (a * a) N

-- 81. Brahmagupta BSS 18.67 (628 CE): Direct Pell k = ±2 Unit-Solution Doubling
theorem brahmagupta_pell_k2_doubling (N x y : Int) :
    (x * x - N * (y * y) = 2 → (x * x - 1) * (x * x - 1) - N * ((x * y) * (x * y)) = 1) ∧
      (x * x - N * (y * y) = -2 → (x * x + 1) * (x * x + 1) - N * ((x * y) * (x * y)) = 1) := by
  have hxy : N * ((x * y) * (x * y)) = (x * x) * (N * (y * y)) := by
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  constructor
  · intro hp
    have hNy2 : N * (y * y) = x * x - 2 := by omega
    rw [hxy, hNy2]
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_one, Int.one_mul]
    have c1 : (x * x) * 2 = 2 * (x * x) := Int.mul_comm _ _
    rw [c1]
    omega
  · intro hm
    have hNy2 : N * (y * y) = x * x + 2 := by omega
    rw [hxy, hNy2]
    simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
    have c1 : (x * x) * 2 = 2 * (x * x) := Int.mul_comm _ _
    rw [c1]
    omega

-- 82. Bhāskara II Cakravāla Benchmark N = 13
theorem bhaskara_cakravala_13 :
    let x0 : Int := 18
    let y0 : Int := 5
    let x : Int := x0 * x0 + 13 * y0 * y0
    let y : Int := 2 * x0 * y0
    x0 * x0 - 13 * y0 * y0 = -1 ∧
      x = 649 ∧
      y = 180 ∧
      x * x - 13 * y * y = 1 := by
  decide

-- 83. Bhāskara II Cakravāla Benchmark N = 29
theorem bhaskara_cakravala_29 :
    let x0 : Int := 70
    let y0 : Int := 13
    let x : Int := x0 * x0 + 29 * y0 * y0
    let y : Int := 2 * x0 * y0
    x0 * x0 - 29 * y0 * y0 = -1 ∧
      x = 9801 ∧
      y = 1820 ∧
      x * x - 29 * y * y = 1 := by
  decide

-- 84. Nīlakaṇṭha Tantrasaṅgraha 2.20 (1501 CE): Cosine Product-to-Difference Identity
theorem nilakantha_cosine_product_diff (c1 s1 c2 s2 : Int) :
    (c1 * c2 - s1 * s2) * (c1 * c2 + s1 * s2) =
      c1 * c1 * (c2 * c2 + s2 * s2) - s2 * s2 * (c1 * c1 + s1 * s1) := by
  have hL : (c1 * c2 - s1 * s2) * (c1 * c2 + s1 * s2) =
      (c1 * c1) * (c2 * c2) - (s1 * s1) * (s2 * s2) := by
    simp only [Int.sub_mul, Int.mul_add]
    have t1 : c1 * c2 * (c1 * c2) = (c1 * c1) * (c2 * c2) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t2 : s1 * s2 * (c1 * c2) = c1 * c2 * (s1 * s2) := Int.mul_comm _ _
    have t3 : s1 * s2 * (s1 * s2) = (s1 * s1) * (s2 * s2) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [t1, t2, t3]
    omega
  have hR : c1 * c1 * (c2 * c2 + s2 * s2) - s2 * s2 * (c1 * c1 + s1 * s1) =
      (c1 * c1) * (c2 * c2) - (s1 * s1) * (s2 * s2) := by
    simp only [Int.mul_add]
    have t1 : s2 * s2 * (c1 * c1) = c1 * c1 * (s2 * s2) := Int.mul_comm _ _
    have t2 : s2 * s2 * (s1 * s1) = s1 * s1 * (s2 * s2) := Int.mul_comm _ _
    rw [t1, t2]
    omega
  rw [hL, hR]

-- 85. Jyeṣṭhadeva Yuktibhāṣā / Nīlakaṇṭha ABh 2.17: Shifted Geometric Tail Sum
def geomTailSum (r : Int) (a : Nat) : Nat → Int
  | 0 => 0
  | m + 1 => geomTailSum r a m + r ^ (a + m)

theorem yuktibhasa_geom_tail_sum (r : Int) (a m : Nat) :
    (1 - r) * geomTailSum r a m = r ^ a - r ^ (a + m) := by
  induction m with
  | zero =>
    simp [geomTailSum]
  | succ k ih =>
    change (1 - r) * (geomTailSum r a k + r ^ (a + k)) = r ^ a - r ^ (a + (k + 1))
    rw [Int.mul_add, ih]
    have hstep : (1 - r) * r ^ (a + k) = r ^ (a + k) - r ^ (a + (k + 1)) := by
      rw [Int.sub_mul, Int.one_mul]
      have hp : a + (k + 1) = (a + k) + 1 := by omega
      rw [hp, Int.pow_succ, Int.mul_comm (r ^ (a + k)) r]
    rw [hstep]
    omega

-- 86. Nārāyaṇa Paṇḍita Gaṇitakaumudī: Order-4 Falling-Product Quartic Sum 5·∑k(k+1)(k+2)(k+3)
def fallQuarticSum : Nat → Nat
  | 0 => 0
  | n + 1 => fallQuarticSum n + (n + 1) * (n + 2) * (n + 3) * (n + 4)

theorem narayana_falling_quartic_sum (n : Nat) :
    5 * fallQuarticSum n = n * (n + 1) * (n + 2) * (n + 3) * (n + 4) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    change 5 * (fallQuarticSum k + (k + 1) * (k + 2) * (k + 3) * (k + 4)) =
      (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5)
    rw [Nat.mul_add, ih]
    have hL : k * (k + 1) * (k + 2) * (k + 3) * (k + 4) =
        k * ((k + 1) * (k + 2) * (k + 3) * (k + 4)) := by
      simp only [Nat.mul_assoc]
    rw [hL, ← Nat.add_mul, Nat.mul_comm]

-- 87 & 88. Virahāṅka / Hemacandra Even-Index and Odd-Index Fibonacci Sums
def vFib : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => vFib (n + 1) + vFib n

def sumFibEven : Nat → Nat
  | 0 => 0
  | n + 1 => sumFibEven n + vFib (2 * (n + 1))

def sumFibOdd : Nat → Nat
  | 0 => 0
  | n + 1 => sumFibOdd n + vFib (2 * n + 1)

theorem virahanka_even_index_sum (n : Nat) :
    sumFibEven n + 1 = vFib (2 * n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have hstep : sumFibEven (k + 1) + 1 = vFib (2 * k + 2) + (sumFibEven k + 1) := by
      change (sumFibEven k + vFib (2 * (k + 1))) + 1 = vFib (2 * k + 2) + (sumFibEven k + 1)
      have hidx : 2 * (k + 1) = 2 * k + 2 := by omega
      rw [hidx]
      omega
    have hrhs : vFib (2 * (k + 1) + 1) = vFib (2 * k + 2) + vFib (2 * k + 1) := by
      have hidx : 2 * (k + 1) + 1 = (2 * k + 1) + 2 := by omega
      rw [hidx]
      rfl
    rw [hstep, ih, hrhs]

theorem virahanka_odd_index_sum (n : Nat) :
    sumFibOdd n = vFib (2 * n) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    change sumFibOdd k + vFib (2 * k + 1) = vFib (2 * (k + 1))
    rw [ih]
    have hidx : 2 * (k + 1) = 2 * k + 2 := by omega
    rw [hidx]
    change vFib (2 * k) + vFib (2 * k + 1) = vFib (2 * k + 1) + vFib (2 * k)
    exact Nat.add_comm _ _

-- 89. Brahmagupta BSS 12.28 (628 CE): Cyclic-Quadrilateral Diagonal Theorem e²(ab+cd) = (ac+bd)(ad+bc)
theorem brahmagupta_quad_diagonal_ratio
    (a1 b1 c1 a2 b2 c2 : Int)
    (h1 : a1 * a1 + b1 * b1 = c1 * c1)
    (h2 : a2 * a2 + b2 * b2 = c2 * c2) :
    let a := a1 * c2
    let b := c1 * b2
    let c := b1 * c2
    let d := c1 * a2
    let e := a1 * a2 + b1 * b2
    let f := a1 * b2 + b1 * a2
    e * f = a * c + b * d ∧
      e * (a * b + c * d) = f * (a * d + b * c) ∧
      e * e * (a * b + c * d) = (a * c + b * d) * (a * d + b * c) := by
  dsimp only
  have habcd : (a1 * c2) * (c1 * b2) + (b1 * c2) * (c1 * a2) = (c1 * c2) * (a1 * b2 + b1 * a2) := by
    rw [Int.mul_add]
    have t1 : (a1 * c2) * (c1 * b2) = (c1 * c2) * (a1 * b2) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t2 : (b1 * c2) * (c1 * a2) = (c1 * c2) * (b1 * a2) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [t1, t2]
  have hadbc : (a1 * c2) * (c1 * a2) + (c1 * b2) * (b1 * c2) = (c1 * c2) * (a1 * a2 + b1 * b2) := by
    rw [Int.mul_add]
    have t1 : (a1 * c2) * (c1 * a2) = (c1 * c2) * (a1 * a2) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t2 : (c1 * b2) * (b1 * c2) = (c1 * c2) * (b1 * b2) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [t1, t2]
  have hptol : (a1 * a2 + b1 * b2) * (a1 * b2 + b1 * a2) =
      (a1 * c2) * (b1 * c2) + (c1 * b2) * (c1 * a2) := by
    have hL : (a1 * a2 + b1 * b2) * (a1 * b2 + b1 * a2) =
        (a1 * b1) * (a2 * a2 + b2 * b2) + (a2 * b2) * (a1 * a1 + b1 * b1) := by
      simp only [Int.add_mul, Int.mul_add]
      have p1 : a1 * a2 * (a1 * b2) = (a2 * b2) * (a1 * a1) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have p2 : a1 * a2 * (b1 * a2) = (a1 * b1) * (a2 * a2) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have p3 : b1 * b2 * (a1 * b2) = (a1 * b1) * (b2 * b2) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have p4 : b1 * b2 * (b1 * a2) = (a2 * b2) * (b1 * b1) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      rw [p1, p2, p3, p4]
      omega
    rw [hL, h1, h2]
    have q1 : (a1 * b1) * (c2 * c2) = (a1 * c2) * (b1 * c2) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have q2 : (a2 * b2) * (c1 * c1) = (c1 * b2) * (c1 * a2) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [q1, q2]
  have hrat : (a1 * a2 + b1 * b2) * ((a1 * c2) * (c1 * b2) + (b1 * c2) * (c1 * a2)) =
      (a1 * b2 + b1 * a2) * ((a1 * c2) * (c1 * a2) + (c1 * b2) * (b1 * c2)) := by
    rw [habcd, hadbc]
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  refine ⟨hptol, hrat, ?_⟩
  calc
    (a1 * a2 + b1 * b2) * (a1 * a2 + b1 * b2) *
        ((a1 * c2) * (c1 * b2) + (b1 * c2) * (c1 * a2))
        = (a1 * a2 + b1 * b2) *
            ((a1 * a2 + b1 * b2) * ((a1 * c2) * (c1 * b2) + (b1 * c2) * (c1 * a2))) := by
          rw [Int.mul_assoc]
    _ = (a1 * a2 + b1 * b2) *
          ((a1 * b2 + b1 * a2) * ((a1 * c2) * (c1 * a2) + (c1 * b2) * (b1 * c2))) := by
          rw [hrat]
    _ = ((a1 * a2 + b1 * b2) * (a1 * b2 + b1 * a2)) *
          ((a1 * c2) * (c1 * a2) + (c1 * b2) * (b1 * c2)) := by
          rw [← Int.mul_assoc]
    _ = ((a1 * c2) * (b1 * c2) + (c1 * b2) * (c1 * a2)) *
          ((a1 * c2) * (c1 * a2) + (c1 * b2) * (b1 * c2)) := by
          rw [hptol]

-- 90. Bhāskara II Līlāvatī §95 (1150 CE): Cistern Joint-Rate Balance t(a+b) = ab → (a-t)(b-t) = t²
theorem bhaskara_lilavati_cistern_joint_rate (a b t : Int) (h : t * (a + b) = a * b) :
    (a - t) * (b - t) = t * t := by
  have hexp : (a - t) * (b - t) = a * b - t * (a + b) + t * t := by
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_add]
    have c1 : a * t = t * a := Int.mul_comm a t
    rw [c1]
    omega
  rw [hexp, h]
  omega

-- 91. Śrīdhara Pāṭīgaṇita (c. 750 CE): Sum of Even Cubes ∑_{k=1}^n (2k)³ = 2·n²(n+1)²
def sumEvenCubes : Nat → Nat
  | 0 => 0
  | n + 1 => sumEvenCubes n + (2 * (n + 1)) * (2 * (n + 1)) * (2 * (n + 1))

theorem sridhara_sum_even_cubes (n : Nat) :
    sumEvenCubes n = 2 * (n * n) * ((n + 1) * (n + 1)) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    change sumEvenCubes k + (2 * (k + 1)) * (2 * (k + 1)) * (2 * (k + 1)) =
      2 * ((k + 1) * (k + 1)) * ((k + 2) * (k + 2))
    rw [ih]
    have hcube : (2 * (k + 1)) * (2 * (k + 1)) * (2 * (k + 1)) =
        2 * ((k + 1) * (k + 1)) * (4 * (k + 1)) := by
      calc
        (2 * (k + 1)) * (2 * (k + 1)) * (2 * (k + 1)) =
            (2 * 2 * 2) * ((k + 1) * (k + 1) * (k + 1)) := by
          simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
        _ = (2 * 4) * ((k + 1) * (k + 1) * (k + 1)) := rfl
        _ = 2 * ((k + 1) * (k + 1)) * (4 * (k + 1)) := by
          simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    have hL : 2 * (k * k) * ((k + 1) * (k + 1)) = 2 * ((k + 1) * (k + 1)) * (k * k) := by
      simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    rw [hcube, hL, ← Nat.mul_add]
    have hquad : k * k + 4 * (k + 1) = (k + 2) * (k + 2) := by
      simp only [Nat.add_mul, Nat.mul_add]
      have c1 : k * 2 = 2 * k := Nat.mul_comm k 2
      rw [c1]
      omega
    rw [hquad]

-- 92. Piṅgala Chandaḥśāstra 8.34 (c. 300 BCE): Weighted Meru-Prastāra Row Sum 2·∑k·C(n+1,k) = (n+1)·2^(n+1)
def meruW : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => meruW n k + meruW n (k + 1)

def meruRowSumW (n : Nat) : Nat → Nat
  | 0 => meruW n 0
  | k + 1 => meruRowSumW n k + meruW n (k + 1)

def weightedMeruSum (n : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => weightedMeruSum n k + (k + 1) * meruW n (k + 1)

private theorem meruW_out_of_bounds (n k : Nat) (h : n < k) : meruW n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ j => rfl
  | succ m ih =>
    cases k with
    | zero => omega
    | succ j =>
      have h1 : m < j := by omega
      have h2 : m < j + 1 := by omega
      simp [meruW, ih j h1, ih (j + 1) h2]

private theorem meruRowSumW_step (n k : Nat) :
    meruRowSumW (n + 1) (k + 1) = meruRowSumW n k + meruRowSumW n (k + 1) := by
  induction k with
  | zero =>
    simp [meruRowSumW, meruW]
  | succ j ih =>
    change meruRowSumW (n + 1) (j + 1) + meruW (n + 1) (j + 2) =
      (meruRowSumW n j + meruW n (j + 1)) + (meruRowSumW n (j + 1) + meruW n (j + 2))
    rw [ih]
    change (meruRowSumW n j + meruRowSumW n (j + 1)) + (meruW n (j + 1) + meruW n (j + 2)) =
      (meruRowSumW n j + meruW n (j + 1)) + (meruRowSumW n (j + 1) + meruW n (j + 2))
    omega

private theorem meruRowSumW_pow2 (n : Nat) : meruRowSumW n n = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ m ih =>
    rw [meruRowSumW_step]
    have htail : meruRowSumW m (m + 1) = meruRowSumW m m := by
      change meruRowSumW m m + meruW m (m + 1) = meruRowSumW m m
      rw [meruW_out_of_bounds m (m + 1) (by omega), Nat.add_zero]
    rw [htail, ih, Nat.pow_succ]
    omega

private theorem meruW_absorption (n k : Nat) :
    (k + 1) * meruW (n + 1) (k + 1) = (n + 1) * meruW n k := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => rfl
    | succ j =>
      have h0 : meruW 0 (j + 1) = 0 := rfl
      have h1 : meruW 1 (j + 2) = 0 := meruW_out_of_bounds 1 (j + 2) (by omega)
      rw [h0, h1]
      simp
  | succ m ih =>
    cases k with
    | zero =>
      have hcol1 : ∀ r : Nat, meruW r 1 = r := by
        intro r
        induction r with
        | zero => rfl
        | succ t iht =>
          change meruW t 0 + meruW t 1 = t + 1
          have h0 : meruW t 0 = 1 := by cases t <;> rfl
          rw [h0, iht]
          omega
      change 1 * meruW (m + 2) 1 = (m + 2) * meruW (m + 1) 0
      have h0 : meruW (m + 1) 0 = 1 := rfl
      rw [hcol1 (m + 2), h0]
      omega
    | succ j =>
      change (j + 2) * (meruW (m + 1) (j + 1) + meruW (m + 1) (j + 2)) =
        (m + 2) * meruW (m + 1) (j + 1)
      rw [Nat.mul_add, ih (j + 1)]
      have hsplit : (j + 2) * meruW (m + 1) (j + 1) =
          (j + 1) * meruW (m + 1) (j + 1) + meruW (m + 1) (j + 1) := by
        exact Nat.succ_mul (j + 1) (meruW (m + 1) (j + 1))
      rw [hsplit, ih j]
      have hre : (m + 1) * meruW m j + meruW (m + 1) (j + 1) + (m + 1) * meruW m (j + 1) =
          (m + 1) * (meruW m j + meruW m (j + 1)) + meruW (m + 1) (j + 1) := by
        rw [Nat.mul_add]
        omega
      rw [hre]
      have hpas : meruW m j + meruW m (j + 1) = meruW (m + 1) (j + 1) := rfl
      rw [hpas]
      exact (Nat.succ_mul (m + 1) (meruW (m + 1) (j + 1))).symm

private theorem weightedMeruSum_eq (n k : Nat) :
    weightedMeruSum (n + 1) (k + 1) = (n + 1) * meruRowSumW n k := by
  induction k with
  | zero =>
    change 0 + 1 * meruW (n + 1) 1 = (n + 1) * meruW n 0
    rw [Nat.zero_add, meruW_absorption n 0]
  | succ j ih =>
    change weightedMeruSum (n + 1) (j + 1) + (j + 2) * meruW (n + 1) (j + 2) =
      (n + 1) * (meruRowSumW n j + meruW n (j + 1))
    rw [ih, meruW_absorption n (j + 1), ← Nat.mul_add]

theorem pingala_meru_weighted_row_sum (n : Nat) :
    2 * weightedMeruSum (n + 1) (n + 1) = (n + 1) * 2 ^ (n + 1) := by
  rw [weightedMeruSum_eq n n, meruRowSumW_pow2 n, Nat.pow_succ]
  simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

end BhashyaSci.Wave8
