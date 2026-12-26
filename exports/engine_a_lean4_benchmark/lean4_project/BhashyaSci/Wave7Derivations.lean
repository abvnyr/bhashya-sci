/-
  Living Bhāṣya Engine (`bhashya-sci`) — Wave 7 Zero-Axiom Formal Derivations (Theorems 65–78).
  Zero external axioms, zero `sorry`, pure Lean 4.14.0 core proofs covering:
    65. Baudhāyana Śulbasūtra 1.61–62 (c. 800 BCE) √2 rational approximation 577² - 2·408² = 1
    66. Bakhshālī Manuscript (c. 3rd–7th c. CE) exact quartic residual P² - (a²+r)Q² = r⁴
    67. Brahmagupta BSS 18.67–68 (628 CE) Pell k = -4 doubling & cubic lifting identities
    68. Bhāskara II Cakravāla N = 73 minimal Pell solution (2281249² - 73·267000² = 1)
    69. Bhāskara II Cakravāla N = 89 minimal Pell solution (500001² - 89·53000² = 1)
    70. Nīlakaṇṭha Tantrasaṅgraha 2.22 (1501 CE) quadruple-angle norm conservation c₄² + s₄² = (c²+s²)⁴
    71. Jyeṣṭhadeva Yuktibhāṣā Ch. 6 exact 5th-power sum 12·∑k⁵ = n²(n+1)²(2n²+2n-1)
    72. Nārāyaṇa Paṇḍita Gaṇitakaumudī falling-product cubic sum 4·∑k(k+1)(k+2) = n(n+1)(n+2)(n+3)
    73. Virahāṅka / Hemacandra sum of squares ∑_{k=1}^n F(k)² = F(n)·F(n+1)
    74. Śrīdhara Pāṭīgaṇita (c. 750 CE) sum of odd cubes ∑_{k=0}^{n-1} (2k+1)³ = n²(2n²-1)
    75. Bhāskara II Līlāvatī §139 (1150 CE) right-triangle inradius law (a+b-c)(a+b+c) = 2ab
    76. Āryabhaṭīya 2.18 (499 CE) Sampāta-śara intersecting-circles eclipse-chord theorem
    77. Mahāvīra Gaṇitasārasaṅgraha (850 CE) cube-difference law (a+b)³ - (a-b)³ = 2b(3a²+b²)
    78. Piṅgala Chandaḥśāstra 8.34 (c. 300 BCE) Meru-prastāra alternating binomial balance = 0
-/

namespace BhashyaSci.Wave7

-- 65. Baudhāyana Śulbasūtra 1.61–62 (c. 800 BCE): √2 ≈ 1 + 1/3 + 1/(3·4) - 1/(3·4·34) = 577/408
theorem baudhayana_sulbasutra_sqrt2_pell :
    let d : Int := 3 * 4 * 34
    let n : Int := d + (4 * 34) + 34 - 1
    d = 408 ∧ n = 577 ∧ n * n - 2 * d * d = 1 := by
  decide

-- 66. Bakhshālī Manuscript (c. 3rd–7th c. CE): Exact Quartic Square-Root Residual P² - (a²+r)Q² = r⁴
theorem bakhshali_sqrt_quartic_residual (a r : Int) :
    let A := a * a
    let P := 8 * A * A + 8 * A * r + r * r
    let Q := 4 * a * (2 * A + r)
    P * P - (A + r) * (Q * Q) = r * r * r * r := by
  dsimp only
  have hgen : ∀ A R : Int,
      (8 * A * A + 8 * A * R + R * R) * (8 * A * A + 8 * A * R + R * R) -
        (A + R) * (16 * A * ((2 * A + R) * (2 * A + R))) = R * R * R * R := by
    intro A R
    have hP2 :
        (8 * A * A + 8 * A * R + R * R) * (8 * A * A + 8 * A * R + R * R) =
          64 * (A * A * A * A) + 128 * (A * A * A * R) + 80 * (A * A * R * R) +
            16 * (A * R * R * R) + R * R * R * R := by
      simp only [Int.add_mul, Int.mul_add]
      have c1 : 8 * A * A * (8 * A * A) = 64 * (A * A * A * A) := by
        have h64 : (8 : Int) * 8 = 64 := rfl
        calc 8 * A * A * (8 * A * A) = (8 * 8) * (A * A * A * A) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 64 * (A * A * A * A) := by rw [h64]
      have c2 : 8 * A * A * (8 * A * R) = 64 * (A * A * A * R) := by
        have h64 : (8 : Int) * 8 = 64 := rfl
        calc 8 * A * A * (8 * A * R) = (8 * 8) * (A * A * A * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 64 * (A * A * A * R) := by rw [h64]
      have c3 : 8 * A * A * (R * R) = 8 * (A * A * R * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have c4 : 8 * A * R * (8 * A * A) = 64 * (A * A * A * R) := by
        have h64 : (8 : Int) * 8 = 64 := rfl
        calc 8 * A * R * (8 * A * A) = (8 * 8) * (A * A * A * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 64 * (A * A * A * R) := by rw [h64]
      have c5 : 8 * A * R * (8 * A * R) = 64 * (A * A * R * R) := by
        have h64 : (8 : Int) * 8 = 64 := rfl
        calc 8 * A * R * (8 * A * R) = (8 * 8) * (A * A * R * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 64 * (A * A * R * R) := by rw [h64]
      have c6 : 8 * A * R * (R * R) = 8 * (A * R * R * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have c7 : R * R * (8 * A * A) = 8 * (A * A * R * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have c8 : R * R * (8 * A * R) = 8 * (A * R * R * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have c9 : R * R * (R * R) = R * R * R * R := by simp only [Int.mul_assoc]
      rw [c1, c2, c3, c4, c5, c6, c7, c8, c9]
      omega
    have hQ2 : (2 * A + R) * (2 * A + R) = 4 * (A * A) + 4 * (A * R) + R * R := by
      simp only [Int.add_mul, Int.mul_add]
      have t1 : 2 * A * (2 * A) = 4 * (A * A) := by
        have h4 : (2 : Int) * 2 = 4 := rfl
        calc 2 * A * (2 * A) = (2 * 2) * (A * A) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 4 * (A * A) := by rw [h4]
      have t2 : 2 * A * R = 2 * (A * R) := Int.mul_assoc 2 A R
      have t3 : R * (2 * A) = 2 * (A * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      rw [t1, t2, t3]
      omega
    have hAQ :
        (A + R) * (16 * A * (4 * (A * A) + 4 * (A * R) + R * R)) =
          64 * (A * A * A * A) + 128 * (A * A * A * R) + 80 * (A * A * R * R) +
            16 * (A * R * R * R) := by
      simp only [Int.add_mul, Int.mul_add]
      have d1 : A * (16 * A * (4 * (A * A))) = 64 * (A * A * A * A) := by
        have h64 : (16 : Int) * 4 = 64 := rfl
        calc A * (16 * A * (4 * (A * A))) = (16 * 4) * (A * A * A * A) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 64 * (A * A * A * A) := by rw [h64]
      have d2 : A * (16 * A * (4 * (A * R))) = 64 * (A * A * A * R) := by
        have h64 : (16 : Int) * 4 = 64 := rfl
        calc A * (16 * A * (4 * (A * R))) = (16 * 4) * (A * A * A * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 64 * (A * A * A * R) := by rw [h64]
      have d3 : A * (16 * A * (R * R)) = 16 * (A * A * R * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have d4 : R * (16 * A * (4 * (A * A))) = 64 * (A * A * A * R) := by
        have h64 : (16 : Int) * 4 = 64 := rfl
        calc R * (16 * A * (4 * (A * A))) = (16 * 4) * (A * A * A * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 64 * (A * A * A * R) := by rw [h64]
      have d5 : R * (16 * A * (4 * (A * R))) = 64 * (A * A * R * R) := by
        have h64 : (16 : Int) * 4 = 64 := rfl
        calc R * (16 * A * (4 * (A * R))) = (16 * 4) * (A * A * R * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 64 * (A * A * R * R) := by rw [h64]
      have d6 : R * (16 * A * (R * R)) = 16 * (A * R * R * R) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      rw [d1, d2, d3, d4, d5, d6]
      omega
    rw [hP2, hQ2, hAQ]
    omega
  have hQsq : (4 * a * (2 * (a * a) + r)) * (4 * a * (2 * (a * a) + r)) =
      16 * (a * a) * ((2 * (a * a) + r) * (2 * (a * a) + r)) := by
    have h16 : (4 : Int) * 4 = 16 := rfl
    calc
      (4 * a * (2 * (a * a) + r)) * (4 * a * (2 * (a * a) + r)) =
          (4 * 4) * ((a * a) * ((2 * (a * a) + r) * (2 * (a * a) + r))) := by
        simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      _ = 16 * (a * a) * ((2 * (a * a) + r) * (2 * (a * a) + r)) := by
        rw [h16]
        simp only [Int.mul_assoc]
  rw [hQsq]
  exact hgen (a * a) r

-- 67. Brahmagupta BSS 18.67–68 (628 CE): Pell k = -4 Doubling (+4) & Cubic Lifting (-4) Identities
theorem brahmagupta_pell_k4_cubic_lift (N x y : Int) (h : x * x - N * (y * y) = -4) :
    (x * x + 2) * (x * x + 2) - N * ((x * y) * (x * y)) = 4 ∧
      (x * (x * x + 3)) * (x * (x * x + 3)) - N * ((y * (x * x + 1)) * (y * (x * x + 1))) = -4 := by
  have hNy2 : N * (y * y) = x * x + 4 := by omega
  constructor
  · have hxy : N * ((x * y) * (x * y)) = (x * x) * (N * (y * y)) := by
      simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [hxy, hNy2]
    simp only [Int.add_mul, Int.mul_add]
    have c1 : (x * x) * 2 = 2 * (x * x) := Int.mul_comm _ _
    have c2 : (x * x) * 4 = 4 * (x * x) := Int.mul_comm _ _
    have c3 : (2 : Int) * 2 = 4 := rfl
    rw [c1, c2, c3]
    omega
  · have hL : (x * (x * x + 3)) * (x * (x * x + 3)) = (x * x) * ((x * x + 3) * (x * x + 3)) := by
      simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have hR : N * ((y * (x * x + 1)) * (y * (x * x + 1))) = (N * (y * y)) * ((x * x + 1) * (x * x + 1)) := by
      simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [hL, hR, hNy2]
    have hpoly : ∀ u : Int, u * ((u + 3) * (u + 3)) - (u + 4) * ((u + 1) * (u + 1)) = -4 := by
      intro u
      have p1 : (u + 3) * (u + 3) = u * u + 6 * u + 9 := by
        simp only [Int.add_mul, Int.mul_add]
        have t1 : u * 3 = 3 * u := Int.mul_comm u 3
        have t2 : (3 : Int) * 3 = 9 := rfl
        rw [t1, t2]
        omega
      have p2 : (u + 1) * (u + 1) = u * u + 2 * u + 1 := by
        simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
        omega
      rw [p1, p2]
      simp only [Int.add_mul, Int.mul_add, Int.mul_one]
      have t1 : u * (6 * u) = 6 * (u * u) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have t2 : u * 9 = 9 * u := Int.mul_comm u 9
      have t3 : u * (2 * u) = 2 * (u * u) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have t4 : 4 * (2 * u) = 8 * u := by omega
      rw [t1, t2, t3, t4]
      omega
    exact hpoly (x * x)

-- 68. Bhāskara II Cakravāla Benchmark N = 73
theorem bhaskara_cakravala_73 :
    let x0 : Int := 1068
    let y0 : Int := 125
    let x : Int := x0 * x0 + 73 * y0 * y0
    let y : Int := 2 * x0 * y0
    x0 * x0 - 73 * y0 * y0 = -1 ∧
      x = 2281249 ∧
      y = 267000 ∧
      x * x - 73 * y * y = 1 := by
  decide

-- 69. Bhāskara II Cakravāla Benchmark N = 89
theorem bhaskara_cakravala_89 :
    let x0 : Int := 500
    let y0 : Int := 53
    let x : Int := x0 * x0 + 89 * y0 * y0
    let y : Int := 2 * x0 * y0
    x0 * x0 - 89 * y0 * y0 = -1 ∧
      x = 500001 ∧
      y = 53000 ∧
      x * x - 89 * y * y = 1 := by
  decide

-- 70. Nīlakaṇṭha Tantrasaṅgraha 2.22 (1501 CE): Quadruple-Angle Norm Conservation c₄² + s₄² = (c²+s²)⁴
private theorem dbl_norm (c s : Int) :
    (c * c - s * s) * (c * c - s * s) + (2 * c * s) * (2 * c * s) = (c * c + s * s) * (c * c + s * s) := by
  have h1 : (c * c - s * s) * (c * c - s * s) = (c * c) * (c * c) - 2 * ((c * c) * (s * s)) + (s * s) * (s * s) := by
    simp only [Int.sub_mul, Int.mul_sub]
    have hc : (s * s) * (c * c) = (c * c) * (s * s) := Int.mul_comm _ _
    rw [hc]
    omega
  have h2 : (2 * c * s) * (2 * c * s) = 4 * ((c * c) * (s * s)) := by
    have h4 : (2 : Int) * 2 = 4 := rfl
    calc (2 * c * s) * (2 * c * s) = (2 * 2) * ((c * c) * (s * s)) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      _ = 4 * ((c * c) * (s * s)) := by rw [h4]
  have h3 : (c * c + s * s) * (c * c + s * s) = (c * c) * (c * c) + 2 * ((c * c) * (s * s)) + (s * s) * (s * s) := by
    simp only [Int.add_mul, Int.mul_add]
    have hc : (s * s) * (c * c) = (c * c) * (s * s) := Int.mul_comm _ _
    rw [hc]
    omega
  rw [h1, h2, h3]
  omega

theorem nilakantha_quadruple_angle_norm (c s : Int) :
    let c2 := c * c - s * s
    let s2 := 2 * c * s
    let c4 := c2 * c2 - s2 * s2
    let s4 := 2 * c2 * s2
    let r2 := c * c + s * s
    c4 * c4 + s4 * s4 = r2 * r2 * r2 * r2 := by
  dsimp only
  rw [dbl_norm (c * c - s * s) (2 * c * s), dbl_norm c s]
  simp only [Int.mul_assoc]

-- 71. Jyeṣṭhadeva Yuktibhāṣā Ch. 6: Exact 5th-Power Sum 12·∑k⁵ = n²(n+1)²(2n²+2n-1)
def sumPow5Int : Nat → Int
  | 0 => 0
  | n + 1 => sumPow5Int n + ((n + 1 : Int) * (n + 1) * (n + 1) * (n + 1) * (n + 1))

private theorem pow5_step_poly (m : Int) :
    m * m * ((m + 1) * (m + 1)) * (2 * m * m + 2 * m - 1) +
      12 * ((m + 1) * (m + 1) * (m + 1) * (m + 1) * (m + 1)) =
      (m + 1) * (m + 1) * ((m + 2) * (m + 2)) * (2 * (m + 1) * (m + 1) + 2 * (m + 1) - 1) := by
  have hL :
      m * m * ((m + 1) * (m + 1)) * (2 * m * m + 2 * m - 1) =
        ((m + 1) * (m + 1)) * (m * m * (2 * m * m + 2 * m - 1)) := by
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have hM :
      12 * ((m + 1) * (m + 1) * (m + 1) * (m + 1) * (m + 1)) =
        ((m + 1) * (m + 1)) * (12 * ((m + 1) * (m + 1) * (m + 1))) := by
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have hR :
      (m + 1) * (m + 1) * ((m + 2) * (m + 2)) * (2 * (m + 1) * (m + 1) + 2 * (m + 1) - 1) =
        ((m + 1) * (m + 1)) * (((m + 2) * (m + 2)) * (2 * (m + 1) * (m + 1) + 2 * (m + 1) - 1)) := by
    simp only [Int.mul_assoc]
  rw [hL, hM, hR, ← Int.mul_add]
  apply congrArg (((m + 1) * (m + 1)) * ·)
  have p1 : m * m * (2 * m * m + 2 * m - 1) = 2 * (m * m * m * m) + 2 * (m * m * m) - m * m := by
    simp only [Int.mul_add, Int.mul_sub, Int.mul_one]
    have t1 : m * m * (2 * m * m) = 2 * (m * m * m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t2 : m * m * (2 * m) = 2 * (m * m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [t1, t2]
  have p2 : (m + 1) * (m + 1) * (m + 1) = m * m * m + 3 * (m * m) + 3 * m + 1 := by
    have hsq : (m + 1) * (m + 1) = m * m + 2 * m + 1 := by
      simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
      omega
    rw [hsq]
    simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
    have c1 : 2 * m * m = 2 * (m * m) := Int.mul_assoc 2 m m
    rw [c1]
    omega
  have p3 : (m + 2) * (m + 2) = m * m + 4 * m + 4 := by
    simp only [Int.add_mul, Int.mul_add]
    have c1 : m * 2 = 2 * m := Int.mul_comm m 2
    have c2 : (2 : Int) * 2 = 4 := rfl
    rw [c1, c2]
    omega
  have p4 : 2 * (m + 1) * (m + 1) + 2 * (m + 1) - 1 = 2 * (m * m) + 6 * m + 3 := by
    have hsq : (m + 1) * (m + 1) = m * m + 2 * m + 1 := by
      simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
      omega
    have ha : 2 * (m + 1) * (m + 1) = 2 * ((m + 1) * (m + 1)) := Int.mul_assoc _ _ _
    rw [ha, hsq]
    simp only [Int.mul_add, Int.mul_one]
    omega
  have p5 : (m * m + 4 * m + 4) * (2 * (m * m) + 6 * m + 3) =
      2 * (m * m * m * m) + 14 * (m * m * m) + 35 * (m * m) + 36 * m + 12 := by
    simp only [Int.add_mul, Int.mul_add]
    have c1 : m * m * (2 * (m * m)) = 2 * (m * m * m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have c2 : m * m * (6 * m) = 6 * (m * m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have c3 : m * m * 3 = 3 * (m * m) := Int.mul_comm _ _
    have c4 : 4 * m * (2 * (m * m)) = 8 * (m * m * m) := by
      have h8 : (4 : Int) * 2 = 8 := rfl
      calc 4 * m * (2 * (m * m)) = (4 * 2) * (m * m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        _ = 8 * (m * m * m) := by rw [h8]
    have c5 : 4 * m * (6 * m) = 24 * (m * m) := by
      have h24 : (4 : Int) * 6 = 24 := rfl
      calc 4 * m * (6 * m) = (4 * 6) * (m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        _ = 24 * (m * m) := by rw [h24]
    have c6 : 4 * m * 3 = 12 * m := by omega
    have c7 : 4 * (2 * (m * m)) = 8 * (m * m) := by omega
    have c8 : 4 * (6 * m) = 24 * m := by omega
    have c9 : (4 : Int) * 3 = 12 := rfl
    rw [c1, c2, c3, c4, c5, c6, c7, c8, c9]
    omega
  rw [p1, p2, p3, p4, p5]
  omega

theorem yuktibhasa_sum_fifth_powers (n : Nat) :
    12 * sumPow5Int n =
      (n : Int) * (n : Int) * (((n : Int) + 1) * ((n : Int) + 1)) *
        (2 * (n : Int) * (n : Int) + 2 * (n : Int) - 1) := by
  induction n with
  | zero => decide
  | succ k ih =>
    unfold sumPow5Int
    rw [Int.mul_add, ih]
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [hcast]
    have hstep := pow5_step_poly (k : Int)
    have h2 : (k : Int) + 1 + 1 = (k : Int) + 2 := by omega
    rw [h2]
    exact hstep

-- 72. Nārāyaṇa Paṇḍita Gaṇitakaumudī: Falling-Product Cubic Sum 4·∑k(k+1)(k+2) = n(n+1)(n+2)(n+3)
def sumFall3 : Nat → Nat
  | 0 => 0
  | n + 1 => sumFall3 n + (n + 1) * (n + 2) * (n + 3)

theorem narayana_falling_cubic_sum (n : Nat) :
    4 * sumFall3 n = n * (n + 1) * (n + 2) * (n + 3) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    unfold sumFall3
    rw [Nat.mul_add, ih]
    have hL : k * (k + 1) * (k + 2) * (k + 3) = ((k + 1) * (k + 2) * (k + 3)) * k := by
      simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    have hM : 4 * ((k + 1) * (k + 2) * (k + 3)) = ((k + 1) * (k + 2) * (k + 3)) * 4 := Nat.mul_comm _ _
    rw [hL, hM, ← Nat.mul_add]

-- 73. Virahāṅka / Hemacandra (c. 700 CE): Sum of Squares ∑_{k=1}^n F(k)² = F(n)·F(n+1)
def vfib7 : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => vfib7 (n + 1) + vfib7 n

def vfibSqSum : Nat → Nat
  | 0 => 0
  | n + 1 => vfibSqSum n + vfib7 (n + 1) * vfib7 (n + 1)

theorem virahanka_sum_of_squares (n : Nat) :
    vfibSqSum n = vfib7 n * vfib7 (n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    unfold vfibSqSum
    rw [ih]
    have hrec : vfib7 (k + 2) = vfib7 (k + 1) + vfib7 k := rfl
    rw [hrec, Nat.mul_add]
    have hc : vfib7 (k + 1) * vfib7 k = vfib7 k * vfib7 (k + 1) := Nat.mul_comm _ _
    rw [hc]
    omega

-- 74. Śrīdhara Pāṭīgaṇita (c. 750 CE): Sum of Odd Cubes ∑_{k=0}^{n-1} (2k+1)³ = n²(2n²-1)
def sumOddCubes : Nat → Int
  | 0 => 0
  | n + 1 => sumOddCubes n + ((2 * (n : Int) + 1) * (2 * (n : Int) + 1) * (2 * (n : Int) + 1))

theorem sridhara_sum_odd_cubes (n : Nat) :
    sumOddCubes n = (n : Int) * (n : Int) * (2 * (n : Int) * (n : Int) - 1) := by
  induction n with
  | zero => decide
  | succ k ih =>
    unfold sumOddCubes
    rw [ih]
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [hcast]
    have hstep : ∀ m : Int,
        m * m * (2 * m * m - 1) + (2 * m + 1) * (2 * m + 1) * (2 * m + 1) =
          (m + 1) * (m + 1) * (2 * (m + 1) * (m + 1) - 1) := by
      intro m
      have p1 : m * m * (2 * m * m - 1) = 2 * (m * m * m * m) - m * m := by
        rw [Int.mul_sub, Int.mul_one]
        have t1 : m * m * (2 * m * m) = 2 * (m * m * m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        rw [t1]
      have p2 : (2 * m + 1) * (2 * m + 1) * (2 * m + 1) =
          8 * (m * m * m) + 12 * (m * m) + 6 * m + 1 := by
        have hsq : (2 * m + 1) * (2 * m + 1) = 4 * (m * m) + 4 * m + 1 := by
          simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
          have t1 : 2 * m * (2 * m) = 4 * (m * m) := by
            have h4 : (2 : Int) * 2 = 4 := rfl
            calc 2 * m * (2 * m) = (2 * 2) * (m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
              _ = 4 * (m * m) := by rw [h4]
          rw [t1]
          omega
        rw [hsq]
        simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
        have t1 : 4 * (m * m) * (2 * m) = 8 * (m * m * m) := by
          have h8 : (4 : Int) * 2 = 8 := rfl
          calc 4 * (m * m) * (2 * m) = (4 * 2) * (m * m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
            _ = 8 * (m * m * m) := by rw [h8]
        have t2 : 4 * m * (2 * m) = 8 * (m * m) := by
          have h8 : (4 : Int) * 2 = 8 := rfl
          calc 4 * m * (2 * m) = (4 * 2) * (m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
            _ = 8 * (m * m) := by rw [h8]
        rw [t1, t2]
        omega
      have p3 : (m + 1) * (m + 1) = m * m + 2 * m + 1 := by
        simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
        omega
      have p4 : 2 * (m + 1) * (m + 1) - 1 = 2 * (m * m) + 4 * m + 1 := by
        have ha : 2 * (m + 1) * (m + 1) = 2 * ((m + 1) * (m + 1)) := Int.mul_assoc _ _ _
        rw [ha, p3]
        simp only [Int.mul_add, Int.mul_one]
        omega
      have p5 : (m * m + 2 * m + 1) * (2 * (m * m) + 4 * m + 1) =
          2 * (m * m * m * m) + 8 * (m * m * m) + 11 * (m * m) + 6 * m + 1 := by
        simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
        have c1 : m * m * (2 * (m * m)) = 2 * (m * m * m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        have c2 : m * m * (4 * m) = 4 * (m * m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        have c3 : 2 * m * (2 * (m * m)) = 4 * (m * m * m) := by
          have h4 : (2 : Int) * 2 = 4 := rfl
          calc 2 * m * (2 * (m * m)) = (2 * 2) * (m * m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
            _ = 4 * (m * m * m) := by rw [h4]
        have c4 : 2 * m * (4 * m) = 8 * (m * m) := by
          have h8 : (2 : Int) * 4 = 8 := rfl
          calc 2 * m * (4 * m) = (2 * 4) * (m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
            _ = 8 * (m * m) := by rw [h8]
        rw [c1, c2, c3, c4]
        omega
      rw [p1, p2, p4, p3, p5]
      omega
    exact hstep (k : Int)

-- 75. Bhāskara II Līlāvatī §139 (1150 CE): Right-Triangle Inradius Identity (a+b-c)(a+b+c) = 2ab
theorem bhaskara_lilavati_inradius_identity (a b c : Int) (h : a * a + b * b = c * c) :
    (a + b - c) * (a + b + c) = 2 * a * b := by
  have hdiff : (a + b - c) * (a + b + c) = (a + b) * (a + b) - c * c := by
    rw [Int.sub_mul, Int.mul_add (a + b) (a + b) c, Int.mul_add c (a + b) c]
    have hc : c * (a + b) = (a + b) * c := Int.mul_comm _ _
    rw [hc]
    omega
  have hsq : (a + b) * (a + b) = a * a + 2 * a * b + b * b := by
    simp only [Int.add_mul, Int.mul_add]
    have hc : b * a = a * b := Int.mul_comm b a
    have ha : 2 * a * b = 2 * (a * b) := Int.mul_assoc 2 a b
    rw [hc, ha]
    omega
  rw [hdiff, hsq, ← h]
  omega

-- 76. Āryabhaṭīya 2.18 (499 CE): Sampāta-śara Intersecting-Circles Eclipse-Chord Theorem
-- For circles of diameters d₁, d₂ with overlap (grāsa) g and denominator D = d₁ + d₂ - 2g,
-- the numerators N₁ = g(d₂ - g) and N₂ = g(d₁ - g) satisfy:
--   N₁ + N₂ = g·D  (arrow sum = grāsa)  AND  N₁(D·d₁ - N₁) = N₂(D·d₂ - N₂)  (equal half-chords).
theorem aryabhata_sampata_sara_eclipse_circles (d1 d2 g : Int) :
    let D := d1 + d2 - 2 * g
    let N1 := g * (d2 - g)
    let N2 := g * (d1 - g)
    N1 + N2 = g * D ∧ N1 * (D * d1 - N1) = N2 * (D * d2 - N2) := by
  dsimp only
  constructor
  · rw [Int.mul_sub, Int.mul_sub, Int.mul_sub, Int.mul_add]
    have h2 : g * (2 * g) = 2 * (g * g) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [h2]
    omega
  · have hF1 : (d1 + d2 - 2 * g) * d1 - g * (d2 - g) = (d1 - g) * (d1 + d2 - g) := by
      rw [Int.sub_mul, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_sub, Int.mul_add]
      have c1 : 2 * g * d1 = 2 * (d1 * g) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have c2 : g * d1 = d1 * g := Int.mul_comm g d1
      have c3 : d2 * d1 = d1 * d2 := Int.mul_comm d2 d1
      rw [c1, c2, c3]
      omega
    have hF2 : (d1 + d2 - 2 * g) * d2 - g * (d1 - g) = (d2 - g) * (d1 + d2 - g) := by
      rw [Int.sub_mul, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_sub, Int.mul_add, Int.mul_sub, Int.mul_add]
      have c1 : 2 * g * d2 = 2 * (d2 * g) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have c2 : g * d2 = d2 * g := Int.mul_comm g d2
      have c3 : d2 * d1 = d1 * d2 := Int.mul_comm d2 d1
      have c4 : g * d1 = d1 * g := Int.mul_comm g d1
      rw [c1, c2, c3, c4]
      omega
    rw [hF1, hF2]
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]

-- 77. Mahāvīra Gaṇitasārasaṅgraha (850 CE): Cube-Difference Identity (a+b)³ - (a-b)³ = 2b(3a²+b²)
theorem mahavira_cube_difference_law (a b : Int) :
    (a + b) * (a + b) * (a + b) - (a - b) * (a - b) * (a - b) =
      2 * b * (3 * a * a + b * b) := by
  have hp : (a + b) * (a + b) * (a + b) =
      a * a * a + 3 * (a * a * b) + 3 * (a * b * b) + b * b * b := by
    have hsq : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
      simp only [Int.add_mul, Int.mul_add]
      have hc : b * a = a * b := Int.mul_comm b a
      rw [hc]
      omega
    rw [hsq]
    simp only [Int.add_mul, Int.mul_add]
    have t1 : 2 * (a * b) * a = 2 * (a * a * b) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t2 : 2 * (a * b) * b = 2 * (a * b * b) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t3 : b * b * a = a * b * b := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [t1, t2, t3]
    omega
  have hm : (a - b) * (a - b) * (a - b) =
      a * a * a - 3 * (a * a * b) + 3 * (a * b * b) - b * b * b := by
    have hsq : (a - b) * (a - b) = a * a - 2 * (a * b) + b * b := by
      simp only [Int.sub_mul, Int.mul_sub]
      have hc : b * a = a * b := Int.mul_comm b a
      rw [hc]
      omega
    rw [hsq]
    simp only [Int.add_mul, Int.sub_mul, Int.mul_sub]
    have t1 : 2 * (a * b) * a = 2 * (a * a * b) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t2 : 2 * (a * b) * b = 2 * (a * b * b) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t3 : b * b * a = a * b * b := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [t1, t2, t3]
    omega
  have hr : 2 * b * (3 * a * a + b * b) = 6 * (a * a * b) + 2 * (b * b * b) := by
    rw [Int.mul_add]
    have t1 : 2 * b * (3 * a * a) = 6 * (a * a * b) := by
      have h6 : (2 : Int) * 3 = 6 := rfl
      calc 2 * b * (3 * a * a) = (2 * 3) * (a * a * b) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        _ = 6 * (a * a * b) := by rw [h6]
    have t2 : 2 * b * (b * b) = 2 * (b * b * b) := by simp only [Int.mul_assoc]
    rw [t1, t2]
  rw [hp, hm, hr]
  omega

-- 78. Piṅgala Chandaḥśāstra 8.34 (c. 300 BCE): Meru-prastāra Alternating Binomial Balance = 0
def meruBinom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => meruBinom n k + meruBinom n (k + 1)

def altMeruSum (n : Nat) : Nat → Int
  | 0 => (meruBinom n 0 : Int)
  | k + 1 => altMeruSum n k + (if (k + 1) % 2 == 0 then (meruBinom n (k + 1) : Int) else -(meruBinom n (k + 1) : Int))

private theorem meruBinom_gt (n k : Nat) (h : n < k) : meruBinom n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ j => rfl
  | succ m ih =>
    cases k with
    | zero => omega
    | succ j =>
      unfold meruBinom
      rw [ih j (by omega), ih (j + 1) (by omega)]

private theorem altMeruSum_closed (n k : Nat) :
    altMeruSum (n + 1) k = if k % 2 == 0 then (meruBinom n k : Int) else -(meruBinom n k : Int) := by
  induction k with
  | zero =>
    unfold altMeruSum meruBinom
    simp
  | succ j ih =>
    have hstep : altMeruSum (n + 1) (j + 1) =
        altMeruSum (n + 1) j +
          (if (j + 1) % 2 == 0 then (meruBinom (n + 1) (j + 1) : Int) else -(meruBinom (n + 1) (j + 1) : Int)) := rfl
    rw [hstep, ih]
    have hpas : (meruBinom (n + 1) (j + 1) : Int) = (meruBinom n j : Int) + (meruBinom n (j + 1) : Int) := by
      have hnat : meruBinom (n + 1) (j + 1) = meruBinom n j + meruBinom n (j + 1) := rfl
      rw [hnat]
      omega
    have hpar : j % 2 = 0 ∨ j % 2 = 1 := by omega
    cases hpar with
    | inl h0 =>
      have h1 : (j + 1) % 2 = 1 := by omega
      rw [h0, h1, hpas]
      simp
      omega
    | inr h1 =>
      have h0 : (j + 1) % 2 = 0 := by omega
      rw [h1, h0, hpas]
      simp
      omega

theorem pingala_meru_even_odd_balance (n : Nat) :
    altMeruSum (n + 1) (n + 1) = 0 := by
  rw [altMeruSum_closed n (n + 1), meruBinom_gt n (n + 1) (by omega)]
  simp

end BhashyaSci.Wave7
