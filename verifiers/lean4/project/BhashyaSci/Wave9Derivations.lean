/-
  Living Bhāṣya Engine (`bhashya-sci`) — Wave 9 Zero-Axiom Formal Derivations (Theorems 93–106).
  Crosses the 100+ zero-axiom Lean 4 theorem milestone!
  Zero external axioms, zero `sorry`, pure Lean 4.14.0 core proofs covering:
    93. Baudhāyana / Āpastamba Śulbasūtra √3 Pell convergent tower (2,1) → (7,4) → (26,15) → (97,56)
    94. Brahmagupta BSS 18.64–65 (628 CE) unit-Pell cubic Chebyshev lift (4x³-3x)² - N(4x²y-y)² = 1
    95. Bhāskara II Cakravāla N = 41 minimal Pell solution (32² - 41·5² = -1 ∧ 2049² - 41·320² = 1)
    96. Bhāskara II Cakravāla N = 43 minimal Pell solution via k = -2 lift (59² - 43·9² = -2 ∧ 3482² - 43·531² = 1)
    97. Āryabhaṭīya 2.32–33 (499 CE) Kuṭṭaka exact 2-step Vallī Bézout reduction r₂ = (q₁q₂+1)b - q₂a
    98. Brahmagupta BSS 12.23 (628 CE) triangle Ābādhā base-segment projection theorem 2bp = b² + a² - c²
    99. Nīlakaṇṭha Somayājī Tantrasaṅgraha (1501 CE) quintuple-angle norm (c₅² + s₅² = (c² + s²)⁵)
   100. Jyeṣṭhadeva Yuktibhāṣā Ch. 6 (1530 CE) exact 6th-power sum 42·∑k⁶ = n(n+1)(2n+1)(3n⁴+6n³-3n+1)
   101. Virahāṅka / Hemacandra Chandaḥśāstra d'Ocagne identity F(m+n)F(n+1) - F(m+n+1)F(n) = (-1)^n F(m)
   102. Nārāyaṇa Paṇḍita Gaṇitakaumudī (1356 CE) order-5 falling-quintic sum 6·∑k(k+1)(k+2)(k+3)(k+4)
   103. Piṅgala Chandaḥśāstra (c. 300 BCE) Meru-prastāra 2nd-moment sum ∑k²·C(n+2,k) = (n+2)(n+3)·2ⁿ
   104. Śrīdhara Pāṭīgaṇita (c. 750 CE) sum of odd squares 3·∑(2k+1)² + n = 4n³
   105. Mahāvīra Gaṇitasārasaṅgraha (850 CE) odd-even product sum 3·∑(2k-1)(2k) = n(n+1)(4n-1)
   106. Bhāskara II Līlāvatī §178 / Brahmagupta BSS 12.22 isosceles cyclic trapezium diagonal law d² = ac + b²
-/

namespace BhashyaSci.Wave9

-- 93. Baudhāyana / Āpastamba Śulbasūtra √3 Pell Convergent Tower (97² - 3·56² = 1)
theorem baudhayana_sqrt3_pell_tower :
    2 * 2 - 3 * (1 * 1) = 1 ∧
      7 * 7 - 3 * (4 * 4) = 1 ∧
      26 * 26 - 3 * (15 * 15) = 1 ∧
      97 * 97 - 3 * (56 * 56) = 1 := by
  decide

-- 94. Brahmagupta BSS 18.64–65 (628 CE): Unit-Pell Cubic Chebyshev Lift
theorem brahmagupta_pell_unit_cubic_lift (N x y : Int) (h : x * x - N * (y * y) = 1) :
    (4 * x * x * x - 3 * x) * (4 * x * x * x - 3 * x) -
      N * ((4 * x * x * y - y) * (4 * x * x * y - y)) = 1 := by
  have hNy2 : N * (y * y) = x * x - 1 := by omega
  have hX : 4 * x * x * x - 3 * x = x * (4 * (x * x) - 3) := by
    rw [Int.mul_sub]
    have c1 : x * (4 * (x * x)) = 4 * x * x * x := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have c2 : x * 3 = 3 * x := Int.mul_comm x 3
    rw [c1, c2]
  have hY : 4 * x * x * y - y = y * (4 * (x * x) - 1) := by
    rw [Int.mul_sub, Int.mul_one]
    have c1 : y * (4 * (x * x)) = 4 * x * x * y := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [c1]
  have hgen : ∀ A : Int,
      A * ((4 * A - 3) * (4 * A - 3)) - (A - 1) * ((4 * A - 1) * (4 * A - 1)) = 1 := by
    intro A
    have s1 : (4 * A - 3) * (4 * A - 3) = 16 * (A * A) - 24 * A + 9 := by
      simp only [Int.sub_mul, Int.mul_sub]
      have t1 : 4 * A * (4 * A) = 16 * (A * A) := by
        have h16 : (4 : Int) * 4 = 16 := rfl
        calc 4 * A * (4 * A) = (4 * 4) * (A * A) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 16 * (A * A) := by rw [h16]
      have t2 : 4 * A * 3 = 12 * A := by
        have h12 : (4 : Int) * 3 = 12 := rfl
        calc 4 * A * 3 = (4 * 3) * A := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 12 * A := by rw [h12]
      have t3 : 3 * (4 * A) = 12 * A := by
        have h12 : (3 : Int) * 4 = 12 := rfl
        calc 3 * (4 * A) = (3 * 4) * A := (Int.mul_assoc 3 4 A).symm
          _ = 12 * A := by rw [h12]
      have t4 : (3 : Int) * 3 = 9 := rfl
      rw [t1, t2, t3, t4]
      omega
    have s2 : (4 * A - 1) * (4 * A - 1) = 16 * (A * A) - 8 * A + 1 := by
      simp only [Int.sub_mul, Int.mul_sub, Int.mul_one, Int.one_mul]
      have t1 : 4 * A * (4 * A) = 16 * (A * A) := by
        have h16 : (4 : Int) * 4 = 16 := rfl
        calc 4 * A * (4 * A) = (4 * 4) * (A * A) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 16 * (A * A) := by rw [h16]
      rw [t1]
      omega
    rw [s1, s2]
    simp only [Int.mul_add, Int.mul_sub, Int.sub_mul, Int.one_mul]
    have e1 : A * (16 * (A * A)) = 16 * (A * A * A) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have e2 : A * (24 * A) = 24 * (A * A) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have e3 : A * 9 = 9 * A := Int.mul_comm A 9
    have e4 : A * (8 * A) = 8 * (A * A) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have e5 : A * 1 = A := Int.mul_one A
    rw [e1, e2, e3, e4, e5]
    omega
  rw [hX, hY]
  have p1 : (x * (4 * (x * x) - 3)) * (x * (4 * (x * x) - 3)) =
      (x * x) * ((4 * (x * x) - 3) * (4 * (x * x) - 3)) := by
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have p2 : N * ((y * (4 * (x * x) - 1)) * (y * (4 * (x * x) - 1))) =
      (N * (y * y)) * ((4 * (x * x) - 1) * (4 * (x * x) - 1)) := by
    simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  rw [p1, p2, hNy2]
  exact hgen (x * x)

-- 95. Bhāskara II Cakravāla Benchmark N = 41
theorem bhaskara_cakravala_41 :
    let x0 : Int := 32
    let y0 : Int := 5
    let x : Int := x0 * x0 + 41 * y0 * y0
    let y : Int := 2 * x0 * y0
    x0 * x0 - 41 * y0 * y0 = -1 ∧
      x = 2049 ∧
      y = 320 ∧
      x * x - 41 * y * y = 1 := by
  decide

-- 96. Bhāskara II Cakravāla Benchmark N = 43 (via Brahmagupta k = -2 direct lift)
theorem bhaskara_cakravala_43 :
    let x0 : Int := 59
    let y0 : Int := 9
    let x : Int := x0 * x0 + 1
    let y : Int := x0 * y0
    x0 * x0 - 43 * y0 * y0 = -2 ∧
      x = 3482 ∧
      y = 531 ∧
      x * x - 43 * y * y = 1 := by
  decide

-- 97. Āryabhaṭīya 2.32–33 (499 CE): Kuṭṭaka Exact 2-Step Vallī Bézout Reduction
theorem aryabhata_kuttaka_two_step_lift
    (a b q1 r1 q2 r2 : Int)
    (h1 : a = b * q1 + r1)
    (h2 : b = r1 * q2 + r2) :
    r2 = (q1 * q2 + 1) * b - q2 * a := by
  have hr1 : r1 = a - b * q1 := by omega
  have hr2 : r2 = b - r1 * q2 := by omega
  rw [hr2, hr1]
  simp only [Int.sub_mul, Int.add_mul, Int.one_mul]
  have c1 : b * q1 * q2 = q1 * q2 * b := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  have c2 : a * q2 = q2 * a := Int.mul_comm a q2
  rw [c1, c2]
  omega

-- 98. Brahmagupta BSS 12.23 (628 CE): Triangle Ābādhā Base-Segment Projection Theorem
theorem brahmagupta_triangle_abadha_projection
    (a b c p q : Int)
    (hbase : p + q = b)
    (halt : a * a - p * p = c * c - q * q) :
    2 * b * p = b * b + a * a - c * c ∧
      2 * b * q = b * b + c * c - a * a := by
  have hdiff : q * q - p * p = c * c - a * a := by omega
  have hfac : (q - p) * (p + q) = q * q - p * p := by
    simp only [Int.sub_mul, Int.mul_add]
    have hc : p * q = q * p := Int.mul_comm p q
    rw [hc]
    omega
  have hlin : (q - p) * b = c * c - a * a := by
    rw [← hbase, hfac, hdiff]
  have hb2 : b * b = (p + q) * b := by rw [hbase]
  have he1 : (p + q) * b - (q - p) * b = 2 * b * p := by
    simp only [Int.add_mul, Int.sub_mul]
    have c1 : p * b = b * p := Int.mul_comm p b
    have c2 : 2 * b * p = 2 * (b * p) := Int.mul_assoc 2 b p
    rw [c1, c2]
    omega
  have he2 : (p + q) * b + (q - p) * b = 2 * b * q := by
    simp only [Int.add_mul, Int.sub_mul]
    have c1 : q * b = b * q := Int.mul_comm q b
    have c2 : 2 * b * q = 2 * (b * q) := Int.mul_assoc 2 b q
    rw [c1, c2]
    omega
  constructor
  · omega
  · omega

-- 99. Nīlakaṇṭha Somayājī Tantrasaṅgraha (1501 CE): Quintuple-Angle Norm Law (5θ)
theorem nilakantha_quintuple_angle_norm (c s : Int) :
    let c5 := c * c * c * c * c - 10 * (c * c * c * s * s) + 5 * (c * s * s * s * s)
    let s5 := 5 * (c * c * c * c * s) - 10 * (c * c * s * s * s) + s * s * s * s * s
    c5 * c5 + s5 * s5 =
      (c * c + s * s) * (c * c + s * s) * (c * c + s * s) * (c * c + s * s) * (c * c + s * s) := by
  -- Factor via Brahmagupta two-squares: (c5, s5) = (c4, s4) ∘ (c, s) where (c4, s4) = (c2, s2)²
  have htwo : ∀ u v x y : Int,
      (u * x - v * y) * (u * x - v * y) + (u * y + v * x) * (u * y + v * x) =
        (u * u + v * v) * (x * x + y * y) := by
    intro u v x y
    simp only [Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add]
    have t1 : u * x * (u * x) = (u * u) * (x * x) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t2 : v * y * (v * y) = (v * v) * (y * y) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t3 : u * y * (u * y) = (u * u) * (y * y) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t4 : v * x * (v * x) = (v * v) * (x * x) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t5 : v * y * (u * x) = u * x * (v * y) := Int.mul_comm _ _
    have t6 : u * y * (v * x) = u * x * (v * y) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have t7 : v * x * (u * y) = u * x * (v * y) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [t1, t2, t3, t4, t5, t6, t7]
    omega
  let c2 := c * c - s * s
  let s2 := 2 * (c * s)
  let c4 := c2 * c2 - s2 * s2
  let s4 := 2 * (c2 * s2)
  have hnorm2 : c2 * c2 + s2 * s2 = (c * c + s * s) * (c * c + s * s) := by
    have h := htwo c s c s
    have hs2 : c * s + s * c = 2 * (c * s) := by
      rw [Int.mul_comm s c]
      omega
    rw [hs2] at h
    exact h
  have hnorm4 : c4 * c4 + s4 * s4 = (c2 * c2 + s2 * s2) * (c2 * c2 + s2 * s2) := by
    have h := htwo c2 s2 c2 s2
    have hs4 : c2 * s2 + s2 * c2 = 2 * (c2 * s2) := by
      rw [Int.mul_comm s2 c2]
      omega
    rw [hs4] at h
    exact h
  have hnorm5 :
      (c4 * c - s4 * s) * (c4 * c - s4 * s) + (c4 * s + s4 * c) * (c4 * s + s4 * c) =
        (c4 * c4 + s4 * s4) * (c * c + s * s) := htwo c4 s4 c s
  have hc4_exp : c4 = c * c * c * c - 6 * (c * c * s * s) + s * s * s * s := by
    change (c * c - s * s) * (c * c - s * s) - (2 * (c * s)) * (2 * (c * s)) = _
    simp only [Int.sub_mul, Int.mul_sub]
    have e1 : c * c * (c * c) = c * c * c * c := by simp only [Int.mul_assoc]
    have e2 : s * s * (c * c) = c * c * s * s := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have e3 : c * c * (s * s) = c * c * s * s := by simp only [Int.mul_assoc]
    have e4 : s * s * (s * s) = s * s * s * s := by simp only [Int.mul_assoc]
    have e5 : 2 * (c * s) * (2 * (c * s)) = 4 * (c * c * s * s) := by
      have h4 : (2 : Int) * 2 = 4 := rfl
      calc 2 * (c * s) * (2 * (c * s)) = (2 * 2) * (c * c * s * s) := by
            simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        _ = 4 * (c * c * s * s) := by rw [h4]
    rw [e1, e2, e3, e4, e5]
    omega
  have hs4_exp : s4 = 4 * (c * c * c * s) - 4 * (c * s * s * s) := by
    change 2 * ((c * c - s * s) * (2 * (c * s))) = _
    simp only [Int.sub_mul, Int.mul_sub]
    have e1 : 2 * (c * c * (2 * (c * s))) = 4 * (c * c * c * s) := by
      have h4 : (2 : Int) * 2 = 4 := rfl
      calc 2 * (c * c * (2 * (c * s))) = (2 * 2) * (c * c * c * s) := by
            simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        _ = 4 * (c * c * c * s) := by rw [h4]
    have e2 : 2 * (s * s * (2 * (c * s))) = 4 * (c * s * s * s) := by
      have h4 : (2 : Int) * 2 = 4 := rfl
      calc 2 * (s * s * (2 * (c * s))) = (2 * 2) * (c * s * s * s) := by
            simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        _ = 4 * (c * s * s * s) := by rw [h4]
    rw [e1, e2]
  have hc5_eq : c4 * c - s4 * s =
      c * c * c * c * c - 10 * (c * c * c * s * s) + 5 * (c * s * s * s * s) := by
    rw [hc4_exp, hs4_exp]
    simp only [Int.add_mul, Int.sub_mul]
    have f1 : 6 * (c * c * s * s) * c = 6 * (c * c * c * s * s) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have f2 : s * s * s * s * c = c * s * s * s * s := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have f3 : 4 * (c * c * c * s) * s = 4 * (c * c * c * s * s) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have f4 : 4 * (c * s * s * s) * s = 4 * (c * s * s * s * s) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [f1, f2, f3, f4]
    omega
  have hs5_eq : c4 * s + s4 * c =
      5 * (c * c * c * c * s) - 10 * (c * c * s * s * s) + s * s * s * s * s := by
    rw [hc4_exp, hs4_exp]
    simp only [Int.add_mul, Int.sub_mul]
    have f1 : 6 * (c * c * s * s) * s = 6 * (c * c * s * s * s) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have f2 : 4 * (c * c * c * s) * c = 4 * (c * c * c * c * s) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    have f3 : 4 * (c * s * s * s) * c = 4 * (c * c * s * s * s) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
    rw [f1, f2, f3]
    omega
  dsimp only
  rw [← hc5_eq, ← hs5_eq, hnorm5, hnorm4, hnorm2]
  simp only [Int.mul_assoc]

-- 100. Jyeṣṭhadeva Yuktibhāṣā Ch. 6 (1530 CE): Exact 6th-Power Sum (100TH ZERO-AXIOM THEOREM!)
def sixthPowerSum : Nat → Int
  | 0 => 0
  | n + 1 =>
    let k : Int := (n + 1 : Nat)
    sixthPowerSum n + k * k * k * k * k * k

theorem jyesthadeva_sum_sixth_powers (n : Nat) :
    let m : Int := (n : Int)
    42 * sixthPowerSum n =
      m * (m + 1) * (2 * m + 1) * (3 * m * m * m * m + 6 * m * m * m - 3 * m + 1) := by
  induction n with
  | zero => decide
  | succ k ih =>
    dsimp only at ih ⊢
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    change 42 * (sixthPowerSum k + ((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int)) = _
    rw [Int.mul_add, ih, hcast]
    -- Factor out (m + 1) cleanly on both sides with m = (k : Int)
    generalize (k : Int) = m
    have hpoly :
        m * (2 * m + 1) * (3 * m * m * m * m + 6 * m * m * m - 3 * m + 1) +
          42 * ((m + 1) * (m + 1) * (m + 1) * (m + 1) * (m + 1)) =
        (m + 2) * (2 * (m + 1) + 1) *
          (3 * (m + 1) * (m + 1) * (m + 1) * (m + 1) +
            6 * (m + 1) * (m + 1) * (m + 1) - 3 * (m + 1) + 1) := by
      -- Expand both degree-6 polynomials in m in canonical powers m, m2, m3, m4, m5, m6
      have pA : m * (2 * m + 1) * (3 * m * m * m * m + 6 * m * m * m - 3 * m + 1) =
          6 * (m * m * m * m * m * m) + 15 * (m * m * m * m * m) + 6 * (m * m * m * m) -
            6 * (m * m * m) - m * m + m := by
        have h1 : m * (2 * m + 1) = 2 * (m * m) + m := by
          rw [Int.mul_add, Int.mul_one]
          have c : m * (2 * m) = 2 * (m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          rw [c]
        rw [h1]
        simp only [Int.add_mul, Int.mul_add, Int.mul_sub, Int.mul_one]
        have t1 : 2 * (m * m) * (3 * m * m * m * m) = 6 * (m * m * m * m * m * m) := by
          have h6 : (2 : Int) * 3 = 6 := rfl
          calc 2 * (m * m) * (3 * m * m * m * m) = (2 * 3) * (m * m * m * m * m * m) := by
                simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
            _ = 6 * (m * m * m * m * m * m) := by rw [h6]
        have t2 : 2 * (m * m) * (6 * m * m * m) = 12 * (m * m * m * m * m) := by
          have h12 : (2 : Int) * 6 = 12 := rfl
          calc 2 * (m * m) * (6 * m * m * m) = (2 * 6) * (m * m * m * m * m) := by
                simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
            _ = 12 * (m * m * m * m * m) := by rw [h12]
        have t3 : 2 * (m * m) * (3 * m) = 6 * (m * m * m) := by
          have h6 : (2 : Int) * 3 = 6 := rfl
          calc 2 * (m * m) * (3 * m) = (2 * 3) * (m * m * m) := by
                simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
            _ = 6 * (m * m * m) := by rw [h6]
        have t4 : m * (3 * m * m * m * m) = 3 * (m * m * m * m * m) := by
          simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        have t5 : m * (6 * m * m * m) = 6 * (m * m * m * m) := by
          simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        have t6 : m * (3 * m) = 3 * (m * m) := by
          simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        rw [t1, t2, t3, t4, t5, t6]
        omega
      have pB : (m + 1) * (m + 1) * (m + 1) = m * m * m + 3 * (m * m) + 3 * m + 1 := by
        simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
        omega
      have pC : (m + 1) * (m + 1) * (m + 1) * (m + 1) =
          m * m * m * m + 4 * (m * m * m) + 6 * (m * m) + 4 * m + 1 := by
        rw [pB]
        simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
        have c1 : 3 * (m * m) * m = 3 * (m * m * m) := by simp only [Int.mul_assoc]
        have c2 : 3 * m * m = 3 * (m * m) := Int.mul_assoc 3 m m
        rw [c1, c2]
        omega
      have pD : (m + 1) * (m + 1) * (m + 1) * (m + 1) * (m + 1) =
          m * m * m * m * m + 5 * (m * m * m * m) + 10 * (m * m * m) + 10 * (m * m) + 5 * m + 1 := by
        rw [pC]
        simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
        have c1 : 4 * (m * m * m) * m = 4 * (m * m * m * m) := by simp only [Int.mul_assoc]
        have c2 : 6 * (m * m) * m = 6 * (m * m * m) := by simp only [Int.mul_assoc]
        have c3 : 4 * m * m = 4 * (m * m) := Int.mul_assoc 4 m m
        rw [c1, c2, c3]
        omega
      have pQ : 3 * (m + 1) * (m + 1) * (m + 1) * (m + 1) +
            6 * (m + 1) * (m + 1) * (m + 1) - 3 * (m + 1) + 1 =
          3 * (m * m * m * m) + 18 * (m * m * m) + 36 * (m * m) + 27 * m + 7 := by
        have a4 : 3 * (m + 1) * (m + 1) * (m + 1) * (m + 1) =
            3 * ((m + 1) * (m + 1) * (m + 1) * (m + 1)) := by simp only [Int.mul_assoc]
        have a3 : 6 * (m + 1) * (m + 1) * (m + 1) =
            6 * ((m + 1) * (m + 1) * (m + 1)) := by simp only [Int.mul_assoc]
        rw [a4, a3, pC, pB]
        simp only [Int.mul_add, Int.mul_one]
        have r1 : 3 * (4 * (m * m * m)) = 12 * (m * m * m) := by
          have h12 : (3 : Int) * 4 = 12 := rfl
          rw [← Int.mul_assoc, h12]
        have r2 : 3 * (6 * (m * m)) = 18 * (m * m) := by
          have h18 : (3 : Int) * 6 = 18 := rfl
          rw [← Int.mul_assoc, h18]
        have r3 : 3 * (4 * m) = 12 * m := by
          have h12 : (3 : Int) * 4 = 12 := rfl
          rw [← Int.mul_assoc, h12]
        have r4 : 6 * (3 * (m * m)) = 18 * (m * m) := by
          have h18 : (6 : Int) * 3 = 18 := rfl
          rw [← Int.mul_assoc, h18]
        have r5 : 6 * (3 * m) = 18 * m := by
          have h18 : (6 : Int) * 3 = 18 := rfl
          rw [← Int.mul_assoc, h18]
        rw [r1, r2, r3, r4, r5]
        omega
      have pLin : (m + 2) * (2 * (m + 1) + 1) = 2 * (m * m) + 7 * m + 6 := by
        simp only [Int.add_mul, Int.mul_add, Int.mul_one]
        have c1 : m * (2 * m) = 2 * (m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        have c2 : 2 * (2 * m) = 4 * m := by
          have h4 : (2 : Int) * 2 = 4 := rfl
          rw [← Int.mul_assoc, h4]
        rw [c1, c2]
        omega
      rw [pA, pD, pQ, pLin]
      simp only [Int.add_mul, Int.mul_add]
      have z1 : 42 * (5 * (m * m * m * m)) = 210 * (m * m * m * m) := by
        have h : (42 : Int) * 5 = 210 := rfl
        rw [← Int.mul_assoc, h]
      have z2 : 42 * (10 * (m * m * m)) = 420 * (m * m * m) := by
        have h : (42 : Int) * 10 = 420 := rfl
        rw [← Int.mul_assoc, h]
      have z3 : 42 * (10 * (m * m)) = 420 * (m * m) := by
        have h : (42 : Int) * 10 = 420 := rfl
        rw [← Int.mul_assoc, h]
      have z4 : 42 * (5 * m) = 210 * m := by
        have h : (42 : Int) * 5 = 210 := rfl
        rw [← Int.mul_assoc, h]
      have w1 : 2 * (m * m) * (3 * (m * m * m * m)) = 6 * (m * m * m * m * m * m) := by
        have h : (2 : Int) * 3 = 6 := rfl
        calc 2 * (m * m) * (3 * (m * m * m * m)) = (2 * 3) * (m * m * m * m * m * m) := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 6 * (m * m * m * m * m * m) := by rw [h]
      have w2 : 2 * (m * m) * (18 * (m * m * m)) = 36 * (m * m * m * m * m) := by
        have h : (2 : Int) * 18 = 36 := rfl
        calc 2 * (m * m) * (18 * (m * m * m)) = (2 * 18) * (m * m * m * m * m) := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 36 * (m * m * m * m * m) := by rw [h]
      have w3 : 2 * (m * m) * (36 * (m * m)) = 72 * (m * m * m * m) := by
        have h : (2 : Int) * 36 = 72 := rfl
        calc 2 * (m * m) * (36 * (m * m)) = (2 * 36) * (m * m * m * m) := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 72 * (m * m * m * m) := by rw [h]
      have w4 : 2 * (m * m) * (27 * m) = 54 * (m * m * m) := by
        have h : (2 : Int) * 27 = 54 := rfl
        calc 2 * (m * m) * (27 * m) = (2 * 27) * (m * m * m) := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 54 * (m * m * m) := by rw [h]
      have w5 : 2 * (m * m) * 7 = 14 * (m * m) := by
        have h : (2 : Int) * 7 = 14 := rfl
        calc 2 * (m * m) * 7 = (2 * 7) * (m * m) := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 14 * (m * m) := by rw [h]
      have w6 : 7 * m * (3 * (m * m * m * m)) = 21 * (m * m * m * m * m) := by
        have h : (7 : Int) * 3 = 21 := rfl
        calc 7 * m * (3 * (m * m * m * m)) = (7 * 3) * (m * m * m * m * m) := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 21 * (m * m * m * m * m) := by rw [h]
      have w7 : 7 * m * (18 * (m * m * m)) = 126 * (m * m * m * m) := by
        have h : (7 : Int) * 18 = 126 := rfl
        calc 7 * m * (18 * (m * m * m)) = (7 * 18) * (m * m * m * m) := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 126 * (m * m * m * m) := by rw [h]
      have w8 : 7 * m * (36 * (m * m)) = 252 * (m * m * m) := by
        have h : (7 : Int) * 36 = 252 := rfl
        calc 7 * m * (36 * (m * m)) = (7 * 36) * (m * m * m) := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 252 * (m * m * m) := by rw [h]
      have w9 : 7 * m * (27 * m) = 189 * (m * m) := by
        have h : (7 : Int) * 27 = 189 := rfl
        calc 7 * m * (27 * m) = (7 * 27) * (m * m) := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 189 * (m * m) := by rw [h]
      have w10 : 7 * m * 7 = 49 * m := by
        have h : (7 : Int) * 7 = 49 := rfl
        calc 7 * m * 7 = (7 * 7) * m := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = 49 * m := by rw [h]
      have w11 : 6 * (3 * (m * m * m * m)) = 18 * (m * m * m * m) := by
        have h : (6 : Int) * 3 = 18 := rfl
        rw [← Int.mul_assoc, h]
      have w12 : 6 * (18 * (m * m * m)) = 108 * (m * m * m) := by
        have h : (6 : Int) * 18 = 108 := rfl
        rw [← Int.mul_assoc, h]
      have w13 : 6 * (36 * (m * m)) = 216 * (m * m) := by
        have h : (6 : Int) * 36 = 216 := rfl
        rw [← Int.mul_assoc, h]
      have w14 : 6 * (27 * m) = 162 * m := by
        have h : (6 : Int) * 27 = 162 := rfl
        rw [← Int.mul_assoc, h]
      rw [z1, z2, z3, z4, w1, w2, w3, w4, w5, w6, w7, w8, w9, w10, w11, w12, w13, w14]
      omega
    have hL :
        m * (m + 1) * (2 * m + 1) * (3 * m * m * m * m + 6 * m * m * m - 3 * m + 1) +
          42 * ((m + 1) * (m + 1) * (m + 1) * (m + 1) * (m + 1) * (m + 1)) =
        (m + 1) * (m * (2 * m + 1) * (3 * m * m * m * m + 6 * m * m * m - 3 * m + 1) +
          42 * ((m + 1) * (m + 1) * (m + 1) * (m + 1) * (m + 1))) := by
      have a1 : (m + 1) * (m * (2 * m + 1) * (3 * m * m * m * m + 6 * m * m * m - 3 * m + 1)) =
          m * (m + 1) * (2 * m + 1) * (3 * m * m * m * m + 6 * m * m * m - 3 * m + 1) := by
        simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have a2 : (m + 1) * (42 * ((m + 1) * (m + 1) * (m + 1) * (m + 1) * (m + 1))) =
          42 * ((m + 1) * (m + 1) * (m + 1) * (m + 1) * (m + 1) * (m + 1)) := by
        simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      rw [← a1, ← a2, ← Int.mul_add]
    have hR :
        (m + 1) * (m + 1 + 1) * (2 * (m + 1) + 1) *
          (3 * (m + 1) * (m + 1) * (m + 1) * (m + 1) +
            6 * (m + 1) * (m + 1) * (m + 1) - 3 * (m + 1) + 1) =
        (m + 1) * ((m + 2) * (2 * (m + 1) + 1) *
          (3 * (m + 1) * (m + 1) * (m + 1) * (m + 1) +
            6 * (m + 1) * (m + 1) * (m + 1) - 3 * (m + 1) + 1)) := by
      have hm2 : m + 1 + 1 = m + 2 := by omega
      rw [hm2]
      simp only [Int.mul_assoc]
    rw [hL, hR, hpoly]

-- 101. Virahāṅka / Hemacandra Chandaḥśāstra: d'Ocagne's Identity (Generalizing Cassini)
def wFib : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => wFib (n + 1) + wFib n

theorem virahanka_docagne_identity (m n : Nat) :
    wFib (m + n) * wFib (n + 1) - wFib (m + n + 1) * wFib n = (-1 : Int) ^ n * wFib m := by
  induction n with
  | zero =>
    simp [wFib]
  | succ k ih =>
    have hf1 : wFib (m + (k + 1) + 1) = wFib (m + k + 1) + wFib (m + k) := by
      have hidx : m + (k + 1) + 1 = (m + k) + 2 := by omega
      rw [hidx]
      rfl
    have hf2 : wFib (k + 1 + 1) = wFib (k + 1) + wFib k := rfl
    have hm1 : m + (k + 1) = m + k + 1 := by omega
    rw [hf1, hf2, hm1]
    have hstep :
        wFib (m + k + 1) * (wFib (k + 1) + wFib k) -
          (wFib (m + k + 1) + wFib (m + k)) * wFib (k + 1) =
        -(wFib (m + k) * wFib (k + 1) - wFib (m + k + 1) * wFib k) := by
      simp only [Int.mul_add, Int.add_mul]
      omega
    rw [hstep, ih]
    rw [Int.pow_succ]
    have hneg : (-1 : Int) ^ k * (-1) * wFib m = -((-1 : Int) ^ k * wFib m) := by
      simp only [Int.mul_neg, Int.neg_mul, Int.mul_one]
    rw [hneg]

-- 102. Nārāyaṇa Paṇḍita Gaṇitakaumudī (1356 CE): Order-5 Falling-Quintic Sum
def fallQuinticSum : Nat → Nat
  | 0 => 0
  | n + 1 => fallQuinticSum n + (n + 1) * (n + 2) * (n + 3) * (n + 4) * (n + 5)

theorem narayana_falling_quintic_sum (n : Nat) :
    6 * fallQuinticSum n = n * (n + 1) * (n + 2) * (n + 3) * (n + 4) * (n + 5) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    change 6 * (fallQuinticSum k + (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5)) =
      (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6)
    rw [Nat.mul_add, ih]
    have hL : k * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) =
        k * ((k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5)) := by
      simp only [Nat.mul_assoc]
    rw [hL, ← Nat.add_mul, Nat.mul_comm]

-- 103. Piṅgala Chandaḥśāstra (c. 300 BCE): Meru-Prastāra 2nd-Moment Sum ∑ k²·C(n+2,k) = (n+2)(n+3)·2ⁿ
def meru9 : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => meru9 n k + meru9 n (k + 1)

def meruSum0 (n : Nat) : Nat → Nat
  | 0 => meru9 n 0
  | k + 1 => meruSum0 n k + meru9 n (k + 1)

def meruSum1 (n : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => meruSum1 n k + (k + 1) * meru9 n (k + 1)

def meruSum2 (n : Nat) : Nat → Nat
  | 0 => 0
  | k + 1 => meruSum2 n k + (k + 1) * (k + 1) * meru9 n (k + 1)

private theorem meru9_zero_of_lt : ∀ (n k : Nat), n < k → meru9 n k = 0
  | 0, k + 1, _ => rfl
  | n + 1, k + 1, h => by
    have h1 : n < k := Nat.lt_of_succ_lt_succ h
    have h2 : n < k + 1 := Nat.lt_trans h1 (Nat.lt_succ_self k)
    change meru9 n k + meru9 n (k + 1) = 0
    rw [meru9_zero_of_lt n k h1, meru9_zero_of_lt n (k + 1) h2]

private theorem meru9_diag (n : Nat) : meru9 n n = 1 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    change meru9 k k + meru9 k (k + 1) = 1
    rw [ih, meru9_zero_of_lt k (k + 1) (Nat.lt_succ_self k)]

private theorem meruSum0_step (n : Nat) :
    ∀ k : Nat, meruSum0 (n + 1) (k + 1) = meruSum0 n k + meruSum0 n (k + 1)
  | 0 => by
    change meru9 (n + 1) 0 + meru9 (n + 1) 1 = meru9 n 0 + (meru9 n 0 + meru9 n 1)
    change 1 + (meru9 n 0 + meru9 n 1) = meru9 n 0 + (meru9 n 0 + meru9 n 1)
    have h0 : meru9 n 0 = 1 := by cases n <;> rfl
    rw [h0]
  | k + 1 => by
    change meruSum0 (n + 1) (k + 1) + meru9 (n + 1) (k + 2) =
      (meruSum0 n k + meru9 n (k + 1)) + (meruSum0 n (k + 1) + meru9 n (k + 2))
    rw [meruSum0_step n k]
    change (meruSum0 n k + meruSum0 n (k + 1)) + (meru9 n (k + 1) + meru9 n (k + 2)) =
      (meruSum0 n k + meru9 n (k + 1)) + (meruSum0 n (k + 1) + meru9 n (k + 2))
    omega

private theorem meruSum0_full (n : Nat) : meruSum0 n n = 2 ^ n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [meruSum0_step k k]
    have hextra : meruSum0 k (k + 1) = meruSum0 k k := by
      change meruSum0 k k + meru9 k (k + 1) = meruSum0 k k
      rw [meru9_zero_of_lt k (k + 1) (Nat.lt_succ_self k)]
      omega
    rw [hextra, ih, Nat.pow_succ]
    omega

private theorem meruSum1_step (n : Nat) :
    ∀ k : Nat, meruSum1 (n + 1) (k + 1) =
      meruSum1 n k + meruSum0 n k + meruSum1 n (k + 1)
  | 0 => by
    change 0 + 1 * (meru9 n 0 + meru9 n 1) = 0 + meru9 n 0 + (0 + 1 * meru9 n 1)
    omega
  | k + 1 => by
    change meruSum1 (n + 1) (k + 1) + (k + 2) * (meru9 n (k + 1) + meru9 n (k + 2)) =
      (meruSum1 n k + (k + 1) * meru9 n (k + 1)) +
        (meruSum0 n k + meru9 n (k + 1)) +
        (meruSum1 n (k + 1) + (k + 2) * meru9 n (k + 2))
    rw [meruSum1_step n k]
    rw [Nat.mul_add]
    have hsplit : (k + 2) * meru9 n (k + 1) = (k + 1) * meru9 n (k + 1) + meru9 n (k + 1) := by
      rw [Nat.succ_mul]
    rw [hsplit]
    omega

private theorem meruSum1_full (n : Nat) : meruSum1 (n + 1) (n + 1) = (n + 1) * 2 ^ n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [meruSum1_step (k + 1) (k + 1)]
    have hextra : meruSum1 (k + 1) (k + 2) = meruSum1 (k + 1) (k + 1) := by
      change meruSum1 (k + 1) (k + 1) + (k + 2) * meru9 (k + 1) (k + 2) = meruSum1 (k + 1) (k + 1)
      rw [meru9_zero_of_lt (k + 1) (k + 2) (Nat.lt_succ_self (k + 1))]
      omega
    rw [hextra, ih, meruSum0_full (k + 1), Nat.pow_succ]
    have hmul : (k + 2) * (2 ^ k * 2) = (k + 1) * 2 ^ k + 2 ^ k * 2 + (k + 1) * 2 ^ k := by
      have c1 : (k + 2) * (2 ^ k * 2) = (k + 1 + 1) * (2 * 2 ^ k) := by rw [Nat.mul_comm (2 ^ k) 2]
      rw [c1, Nat.add_mul, Nat.one_mul]
      have c2 : (k + 1) * (2 * 2 ^ k) = (k + 1) * 2 ^ k + (k + 1) * 2 ^ k := by
        have h2 : 2 * 2 ^ k = 2 ^ k + 2 ^ k := by omega
        rw [h2, Nat.mul_add]
      rw [c2, Nat.mul_comm 2 (2 ^ k)]
      omega
    exact hmul.symm

private theorem meruSum2_step (n : Nat) :
    ∀ k : Nat, meruSum2 (n + 1) (k + 1) =
      meruSum2 n k + 2 * meruSum1 n k + meruSum0 n k + meruSum2 n (k + 1)
  | 0 => by
    change 0 + 1 * 1 * (meru9 n 0 + meru9 n 1) =
      0 + 2 * 0 + meru9 n 0 + (0 + 1 * 1 * meru9 n 1)
    omega
  | k + 1 => by
    change meruSum2 (n + 1) (k + 1) + (k + 2) * (k + 2) * (meru9 n (k + 1) + meru9 n (k + 2)) =
      (meruSum2 n k + (k + 1) * (k + 1) * meru9 n (k + 1)) +
        2 * (meruSum1 n k + (k + 1) * meru9 n (k + 1)) +
        (meruSum0 n k + meru9 n (k + 1)) +
        (meruSum2 n (k + 1) + (k + 2) * (k + 2) * meru9 n (k + 2))
    rw [meruSum2_step n k]
    have hsq : (k + 2) * (k + 2) = (k + 1) * (k + 1) + 2 * (k + 1) + 1 := by
      simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
      omega
    have hterm : (k + 2) * (k + 2) * meru9 n (k + 1) =
        (k + 1) * (k + 1) * meru9 n (k + 1) + 2 * ((k + 1) * meru9 n (k + 1)) + meru9 n (k + 1) := by
      rw [hsq, Nat.add_mul, Nat.add_mul, Nat.one_mul, Nat.mul_assoc 2 (k + 1)]
    rw [Nat.mul_add ((k + 2) * (k + 2)), hterm, Nat.mul_add 2]
    omega

theorem pingala_meru_second_moment_sum (n : Nat) :
    meruSum2 (n + 2) (n + 2) = (n + 2) * (n + 3) * 2 ^ n := by
  induction n with
  | zero => decide
  | succ k ih =>
    rw [meruSum2_step (k + 2) (k + 2)]
    have hextra : meruSum2 (k + 2) (k + 3) = meruSum2 (k + 2) (k + 2) := by
      change meruSum2 (k + 2) (k + 2) + (k + 3) * (k + 3) * meru9 (k + 2) (k + 3) = meruSum2 (k + 2) (k + 2)
      rw [meru9_zero_of_lt (k + 2) (k + 3) (Nat.lt_succ_self (k + 2))]
      omega
    rw [hextra, ih, meruSum1_full (k + 1), meruSum0_full (k + 2)]
    have hp1 : 2 ^ (k + 1) = 2 * 2 ^ k := by rw [Nat.pow_succ, Nat.mul_comm]
    have hp2 : 2 ^ (k + 2) = 4 * 2 ^ k := by
      rw [Nat.pow_succ, Nat.pow_succ]
      have h4 : 2 * 2 = 4 := rfl
      calc 2 ^ k * 2 * 2 = 2 ^ k * (2 * 2) := Nat.mul_assoc _ 2 2
        _ = 4 * 2 ^ k := by rw [h4, Nat.mul_comm]
    rw [hp1, hp2]
    have hL :
        (k + 2) * (k + 3) * 2 ^ k + 2 * ((k + 2) * (2 * 2 ^ k)) + 4 * 2 ^ k + (k + 2) * (k + 3) * 2 ^ k =
        (2 * ((k + 2) * (k + 3)) + 4 * (k + 2) + 4) * 2 ^ k := by
      have c1 : 2 * ((k + 2) * (2 * 2 ^ k)) = (4 * (k + 2)) * 2 ^ k := by
        have h4 : 2 * 2 = 4 := rfl
        calc 2 * ((k + 2) * (2 * 2 ^ k)) = ((2 * 2) * (k + 2)) * 2 ^ k := by
              simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
          _ = (4 * (k + 2)) * 2 ^ k := by rw [h4]
      have c2 : (2 * ((k + 2) * (k + 3))) * 2 ^ k =
          (k + 2) * (k + 3) * 2 ^ k + (k + 2) * (k + 3) * 2 ^ k := by
        have h2 : 2 * ((k + 2) * (k + 3)) = (k + 2) * (k + 3) + (k + 2) * (k + 3) := by omega
        rw [h2, Nat.add_mul]
      rw [c1, Nat.add_mul (2 * ((k + 2) * (k + 3)) + 4 * (k + 2)) 4,
          Nat.add_mul (2 * ((k + 2) * (k + 3))) (4 * (k + 2)), c2]
      omega
    have hR : (k + 3) * (k + 4) * (2 * 2 ^ k) = (2 * ((k + 3) * (k + 4))) * 2 ^ k := by
      simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
    have hcoef : 2 * ((k + 2) * (k + 3)) + 4 * (k + 2) + 4 = 2 * ((k + 3) * (k + 4)) := by
      simp only [Nat.add_mul, Nat.mul_add]
      omega
    rw [hL, hR, hcoef]

-- 104. Śrīdhara Pāṭīgaṇita (c. 750 CE): Sum of Squares of Odd Numbers 3·∑(2k+1)² + n = 4n³
def oddSqSum : Nat → Nat
  | 0 => 0
  | n + 1 => oddSqSum n + (2 * n + 1) * (2 * n + 1)

theorem sridhara_sum_odd_squares (n : Nat) :
    3 * oddSqSum n + n = 4 * (n * n * n) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    change 3 * (oddSqSum k + (2 * k + 1) * (2 * k + 1)) + (k + 1) =
      4 * ((k + 1) * (k + 1) * (k + 1))
    rw [Nat.mul_add]
    have hstep : 3 * oddSqSum k + 3 * ((2 * k + 1) * (2 * k + 1)) + (k + 1) =
        (3 * oddSqSum k + k) + 3 * ((2 * k + 1) * (2 * k + 1)) + 1 := by omega
    rw [hstep, ih]
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one, Nat.one_mul]
    have c1 : 2 * k * (2 * k) = 4 * (k * k) := by
      have h4 : 2 * 2 = 4 := rfl
      calc 2 * k * (2 * k) = (2 * 2) * (k * k) := by simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
        _ = 4 * (k * k) := by rw [h4]
    have c2 : 3 * (4 * (k * k)) = 12 * (k * k) := by
      have h12 : 3 * 4 = 12 := rfl
      rw [← Nat.mul_assoc, h12]
    have c3 : 3 * (2 * k) = 6 * k := by
      have h6 : 3 * 2 = 6 := rfl
      rw [← Nat.mul_assoc, h6]
    rw [c1, c2, c3]
    omega

-- 105. Mahāvīra Gaṇitasārasaṅgraha (850 CE): Sum of Consecutive Odd-Even Products
def oddEvenProdSum : Nat → Int
  | 0 => 0
  | n + 1 =>
    let k : Int := (n + 1 : Nat)
    oddEvenProdSum n + (2 * k - 1) * (2 * k)

theorem mahavira_odd_even_product_sum (n : Nat) :
    let m : Int := (n : Int)
    3 * oddEvenProdSum n = m * (m + 1) * (4 * m - 1) := by
  induction n with
  | zero => decide
  | succ k ih =>
    dsimp only at ih ⊢
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    change 3 * (oddEvenProdSum k + (2 * ((k + 1 : Nat) : Int) - 1) * (2 * ((k + 1 : Nat) : Int))) = _
    rw [Int.mul_add, ih, hcast]
    generalize (k : Int) = m
    have hL :
        m * (m + 1) * (4 * m - 1) + 3 * ((2 * (m + 1) - 1) * (2 * (m + 1))) =
        (m + 1) * (m * (4 * m - 1) + 6 * (2 * m + 1)) := by
      have a1 : (m + 1) * (m * (4 * m - 1)) = m * (m + 1) * (4 * m - 1) := by
        simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have a2 : 3 * ((2 * (m + 1) - 1) * (2 * (m + 1))) = (m + 1) * (6 * (2 * m + 1)) := by
        have h2m : 2 * (m + 1) - 1 = 2 * m + 1 := by omega
        rw [h2m]
        have h6 : (3 : Int) * 2 = 6 := rfl
        calc 3 * ((2 * m + 1) * (2 * (m + 1))) = (m + 1) * ((3 * 2) * (2 * m + 1)) := by
              simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
          _ = (m + 1) * (6 * (2 * m + 1)) := by rw [h6]
      rw [Int.mul_add (m + 1), a1, a2]
    have hR :
        (m + 1) * (m + 1 + 1) * (4 * (m + 1) - 1) =
        (m + 1) * ((m + 2) * (4 * m + 3)) := by
      have e1 : m + 1 + 1 = m + 2 := by omega
      have e2 : 4 * (m + 1) - 1 = 4 * m + 3 := by omega
      rw [e1, e2, Int.mul_assoc]
    have hmid : m * (4 * m - 1) + 6 * (2 * m + 1) = (m + 2) * (4 * m + 3) := by
      simp only [Int.mul_sub, Int.mul_add, Int.add_mul, Int.mul_one]
      have c1 : m * (4 * m) = 4 * (m * m) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have c2 : 6 * (2 * m) = 12 * m := by
        have h12 : (6 : Int) * 2 = 12 := rfl
        rw [← Int.mul_assoc, h12]
      have c3 : 2 * (4 * m) = 8 * m := by
        have h8 : (2 : Int) * 4 = 8 := rfl
        rw [← Int.mul_assoc, h8]
      have c4 : m * 3 = 3 * m := Int.mul_comm m 3
      rw [c1, c2, c3, c4]
      omega
    rw [hL, hR, hmid]

-- 106. Bhāskara II Līlāvatī §178 / Brahmagupta BSS 12.22: Isosceles Cyclic Trapezium Diagonal Law
theorem bhaskara_lilavati_cyclic_trapezium_diagonal
    (a b c h p d : Int)
    (hbase : a = c + 2 * p)
    (hleg : h * h + p * p = b * b)
    (hdiag : d * d = h * h + (c + p) * (c + p)) :
    d * d = a * c + b * b := by
  rw [hdiag, hbase]
  simp only [Int.add_mul, Int.mul_add]
  have c1 : p * c = c * p := Int.mul_comm p c
  have c2 : 2 * p * c = 2 * (c * p) := by simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
  rw [c1, c2]
  omega

end BhashyaSci.Wave9
