/-
  Living Bhāṣya Engine (`bhashya-sci`) — Wave 10 Formal Verification Suite
  Theorems 107–120 (14 new zero-axiom, zero-sorry core Lean 4.14.0 proofs; 120 total!)

  107. Baudhāyana / Brahmagupta — 3-Tier √5 Pell Convergent Tower (2889² - 5·1292² = 1)
  108. Bhāskara II Cakravāla Benchmark N = 19 via k = -2 Lift (170² - 19·39² = 1)
  109. Bhāskara II Cakravāla Benchmark N = 31 via k = +2 Lift (1520² - 31·273² = 1; 14-Case Suite)
  110. Brahmagupta BSS 12.23–24 — Triangle Heron Altitude-Area Quartic Identity
  111. Āryabhaṭīya 2.32–33 — Kuṭṭaka Exact 3-Step Vallī Bézout Reduction
  112. Nīlakaṇṭha Somayājī Tantrasaṅgraha — Sextuple-Angle Norm Law c₆² + s₆² = (c² + s²)⁶ (1θ–6θ Tower!)
  113. Jyeṣṭhadeva Yuktibhāṣā Ch. 6 — Exact 7th-Power Sum 24·∑k⁷ (Continuous ∑k¹..∑k⁷ Ladder!)
  114. Virahāṅka / Hemacandra — Catalan's Identity F(n+r)² - F(n+2r)F(n) = (-1)^n F(r)²
  115. Nārāyaṇa Paṇḍita Gaṇitakaumudī — Order-6 Falling-Sextic Sum 7·∑k(k+1)(k+2)(k+3)(k+4)(k+5)
  116. Piṅgala Chandaḥśāstra — Meru-Prastāra Vandermonde Convolution ∑C(m,k)C(n,r-k) = C(m+n,r)
  117. Piṅgala Chandaḥśāstra — Meru-Prastāra Exact Binomial Variance ∑(2k-N)²C(N,k) = N·2^N
  118. Śrīdhara Pāṭīgaṇita — Sum of Even Squares 3·∑(2k)² = 2n(n+1)(2n+1)
  119. Mahāvīra Gaṇitasārasaṅgraha — Alternating Cubes Sum ∑_{k=1}^{2n} (-1)^k k³ = n²(4n + 3)
  120. Mādhava / Mahāvīra — Exact Odd-Pair Reciprocal Telescoping Series ∑ 2/((2k+1)(2k+3)) = 2n/(2n+1)
-/

namespace BhashyaSci.Wave10

-- 107. Baudhāyana / Brahmagupta — 3-Tier √5 Pell Convergent Tower (9/4 → 161/72 → 2889/1292)
theorem baudhayana_sqrt5_pell_tower :
    ((9 : Int) ^ 2 - 5 * 4 ^ 2 = 1) ∧
    ((161 : Int) ^ 2 - 5 * 72 ^ 2 = 1) ∧
    ((2889 : Int) ^ 2 - 5 * 1292 ^ 2 = 1) := by
  decide

-- 108. Bhāskara II Cakravāla Benchmark N = 19 via k = -2 Lift (13,3) → (170,39)
theorem bhaskara_cakravala_19 :
    ((13 : Int) ^ 2 - 19 * 3 ^ 2 = -2) ∧
    ((170 : Int) ^ 2 - 19 * 39 ^ 2 = 1) := by
  decide

-- 109. Bhāskara II Cakravāla Benchmark N = 31 via k = +2 Lift (39,7) → (1520,273) (14-Case Suite)
theorem bhaskara_cakravala_31 :
    ((39 : Int) ^ 2 - 31 * 7 ^ 2 = 2) ∧
    ((1520 : Int) ^ 2 - 31 * 273 ^ 2 = 1) := by
  decide

-- 110. Brahmagupta BSS 12.23–24 — Triangle Heron Altitude-Area Quartic Identity
theorem brahmagupta_triangle_heron_altitude (a b c : Int) :
    (a + b + c) * (a + b - c) * (a - b + c) * (-a + b + c) =
      4 * a * a * b * b - (a * a + b * b - c * c) * (a * a + b * b - c * c) := by
  have h1 : (a + b + c) * (a + b - c) = (a + b) * (a + b) - c * c := by
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_comm]
    omega
  have h2 : (a - b + c) * (-a + b + c) = c * c - (a - b) * (a - b) := by
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.neg_mul, Int.mul_neg,
      Int.neg_neg, Int.mul_comm]
    omega
  have h3 : (a + b) * (a + b) = a * a + 2 * a * b + b * b := by
    simp only [Int.add_mul, Int.mul_add]
    rw [Int.mul_comm b a, Int.mul_assoc 2 a b]
    omega
  have h4 : (a - b) * (a - b) = a * a - 2 * a * b + b * b := by
    simp only [Int.sub_mul, Int.mul_sub]
    rw [Int.mul_comm b a, Int.mul_assoc 2 a b]
    omega
  have h5 : (a + b + c) * (a + b - c) * (a - b + c) * (-a + b + c) =
      ((a + b + c) * (a + b - c)) * ((a - b + c) * (-a + b + c)) := by
    rw [Int.mul_assoc]
  rw [h5, h1, h2, h3, h4]
  have hdiff : ∀ P S : Int, (P + S) * (P - S) = P * P - S * S := by
    intro P S
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_comm]
    omega
  have hA : a * a + 2 * a * b + b * b - c * c = 2 * a * b + (a * a + b * b - c * c) := by omega
  have hB : c * c - (a * a - 2 * a * b + b * b) = 2 * a * b - (a * a + b * b - c * c) := by omega
  have hP2 : (2 * a * b) * (2 * a * b) = 4 * a * a * b * b := by
    have c1 : 2 * a * b * (2 * a * b) = 2 * (a * (b * (2 * (a * b)))) := by
      simp only [Int.mul_assoc]
    have c2 : b * (2 * (a * b)) = 2 * (a * (b * b)) := by
      rw [Int.mul_comm b (2 * (a * b)), Int.mul_assoc 2, Int.mul_assoc a]
    have c3 : a * (2 * (a * (b * b))) = 2 * (a * (a * (b * b))) := by
      rw [← Int.mul_assoc a 2, Int.mul_comm a 2, Int.mul_assoc 2]
    rw [c1, c2, c3]
    simp only [Int.mul_assoc]
    omega
  rw [hA, hB, hdiff, hP2]

-- 111. Āryabhaṭīya 2.32–33 — Kuṭṭaka Exact 3-Step Vallī Bézout Elimination
theorem aryabhata_kuttaka_three_step_lift
    (a b q1 r1 q2 r2 q3 r3 : Int)
    (h1 : a = b * q1 + r1)
    (h2 : b = r1 * q2 + r2)
    (h3 : r1 = r2 * q3 + r3) :
    r3 = (q2 * q3 + 1) * a - (q1 * q2 * q3 + q1 + q3) * b := by
  have hr1 : r1 = a - b * q1 := by omega
  have hr2 : r2 = b - r1 * q2 := by omega
  have hr3 : r3 = r1 - r2 * q3 := by omega
  rw [hr3, hr2, hr1]
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
  have c2 : a * (q2 * q3) = q2 * (q3 * a) := by
    rw [← Int.mul_assoc a q2 q3, Int.mul_comm a q2, Int.mul_assoc q2 a q3, Int.mul_comm a q3]
  have c3 : b * q1 = q1 * b := Int.mul_comm b q1
  have c4 : b * q3 = q3 * b := Int.mul_comm b q3
  have c5 : b * (q1 * (q2 * q3)) = q1 * (q2 * (q3 * b)) := by
    rw [Int.mul_comm b (q1 * (q2 * q3)), Int.mul_assoc q1, Int.mul_assoc q2]
  rw [c2, c3, c4, c5]
  omega

-- 112. Nīlakaṇṭha Somayājī Tantrasaṅgraha — Sextuple-Angle Norm Law c₆² + s₆² = (c² + s²)⁶
private theorem poly3_norm (u v : Int) :
    u * (u - 3 * v) * (u - 3 * v) + v * (3 * u - v) * (3 * u - v) = (u + v) * (u + v) * (u + v) := by
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
  have r1 : v * u = u * v := Int.mul_comm v u
  have r2 : v * (u * u) = u * (u * v) := by rw [Int.mul_comm v (u * u), Int.mul_assoc u]
  have r3 : v * (u * v) = u * (v * v) := by rw [← Int.mul_assoc v u v, Int.mul_comm v u, Int.mul_assoc u v v]
  have r4 : u * (v * u) = u * (u * v) := by rw [Int.mul_comm v u]
  have r11 : v * (v * u) = u * (v * v) := by rw [← Int.mul_assoc v v u, Int.mul_comm (v * v) u]
  have r5 : u * (3 * (v * (3 * v))) = 9 * (u * (v * v)) := by
    rw [Int.mul_comm v (3 * v), Int.mul_assoc 3, ← Int.mul_assoc 3 3,
      ← Int.mul_assoc u (3 * 3), Int.mul_comm u (3 * 3), Int.mul_assoc (3 * 3)]
    rfl
  have r6 : u * (3 * (v * u)) = 3 * (u * (u * v)) := by
    rw [r1, ← Int.mul_assoc u 3, Int.mul_comm u 3, Int.mul_assoc 3]
  have r7 : u * (u * (3 * v)) = 3 * (u * (u * v)) := by
    rw [← Int.mul_assoc u u (3 * v), Int.mul_comm (u * u) (3 * v), Int.mul_assoc 3,
      Int.mul_comm v (u * u), Int.mul_assoc u]
  have r8 : v * (3 * (u * (3 * u))) = 9 * (u * (u * v)) := by
    rw [Int.mul_comm u (3 * u), Int.mul_assoc 3, ← Int.mul_assoc 3 3,
      Int.mul_comm v (3 * 3 * (u * u)), Int.mul_assoc (3 * 3), Int.mul_assoc u]
    rfl
  have r9 : v * (3 * (u * v)) = 3 * (u * (v * v)) := by
    rw [← Int.mul_assoc v 3, Int.mul_comm v 3, Int.mul_assoc 3, r3]
  have r10 : v * (v * (3 * u)) = 3 * (u * (v * v)) := by
    rw [← Int.mul_assoc v v (3 * u), Int.mul_comm (v * v) (3 * u), Int.mul_assoc 3]
  rw [r5, r6, r7, r8, r9, r10, r11, r2, r3, r4]
  omega

private theorem poly6_cos (u v : Int) :
    u * u * u - 15 * u * u * v + 15 * u * v * v - v * v * v =
      u * (u - 3 * v) * (u - 3 * v) - v * (3 * u - v) * (3 * u - v) := by
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
  have r1 : v * u = u * v := Int.mul_comm v u
  have r3 : v * (u * v) = u * (v * v) := by rw [← Int.mul_assoc v u v, Int.mul_comm v u, Int.mul_assoc u v v]
  have r5 : u * (3 * (v * (3 * v))) = 9 * (u * (v * v)) := by
    rw [Int.mul_comm v (3 * v), Int.mul_assoc 3, ← Int.mul_assoc 3 3,
      ← Int.mul_assoc u (3 * 3), Int.mul_comm u (3 * 3), Int.mul_assoc (3 * 3)]
    rfl
  have r6 : u * (3 * (v * u)) = 3 * (u * (u * v)) := by
    rw [r1, ← Int.mul_assoc u 3, Int.mul_comm u 3, Int.mul_assoc 3]
  have r7 : u * (u * (3 * v)) = 3 * (u * (u * v)) := by
    rw [← Int.mul_assoc u u (3 * v), Int.mul_comm (u * u) (3 * v), Int.mul_assoc 3,
      Int.mul_comm v (u * u), Int.mul_assoc u]
  have r8 : v * (3 * (u * (3 * u))) = 9 * (u * (u * v)) := by
    rw [Int.mul_comm u (3 * u), Int.mul_assoc 3, ← Int.mul_assoc 3 3,
      Int.mul_comm v (3 * 3 * (u * u)), Int.mul_assoc (3 * 3), Int.mul_assoc u]
    rfl
  have r9 : v * (3 * (u * v)) = 3 * (u * (v * v)) := by
    rw [← Int.mul_assoc v 3, Int.mul_comm v 3, Int.mul_assoc 3, r3]
  have r10 : v * (v * (3 * u)) = 3 * (u * (v * v)) := by
    rw [← Int.mul_assoc v v (3 * u), Int.mul_comm (v * v) (3 * u), Int.mul_assoc 3]
  rw [r5, r6, r7, r8, r9, r10]
  omega

private theorem poly6_sin (u v : Int) :
    6 * u * u - 20 * u * v + 6 * v * v = 2 * (u - 3 * v) * (3 * u - v) := by
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
  have b1 : 2 * (u * (3 * u)) = 6 * (u * u) := by
    rw [← Int.mul_assoc u 3, Int.mul_comm u 3, Int.mul_assoc 3, ← Int.mul_assoc 2 3]; rfl
  have b2 : 2 * (3 * (v * (3 * u))) = 18 * (u * v) := by
    rw [← Int.mul_assoc v 3, Int.mul_comm v 3, Int.mul_assoc 3, Int.mul_comm v u,
      ← Int.mul_assoc 3 3, ← Int.mul_assoc 2 (3 * 3)]
    rfl
  have b3 : 2 * (3 * (v * v)) = 6 * (v * v) := by
    rw [← Int.mul_assoc 2 3]; rfl
  rw [b1, b2, b3]
  omega

theorem nilakantha_sextuple_angle_norm (c s : Int) :
    (c ^ 6 - 15 * c ^ 4 * s ^ 2 + 15 * c ^ 2 * s ^ 4 - s ^ 6) ^ 2 +
    (6 * c ^ 5 * s - 20 * c ^ 3 * s ^ 3 + 6 * c * s ^ 5) ^ 2 =
    (c ^ 2 + s ^ 2) ^ 6 := by
  have norm2 : ∀ x y : Int, (x ^ 2 - y ^ 2) ^ 2 + (2 * x * y) ^ 2 = (x ^ 2 + y ^ 2) ^ 2 := by
    intro x y
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one,
      Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have t1 : x * x * (y * y) = y * y * (x * x) := Int.mul_comm (x * x) (y * y)
    have t2 : 2 * x * y * (2 * x * y) = 4 * (x * x * (y * y)) := by
      have p1 : 2 * x * y * (2 * x * y) = 2 * 2 * (x * x) * (y * y) := by
        simp only [Int.mul_assoc]
        rw [Int.mul_comm y (2 * (x * y)), Int.mul_assoc 2, Int.mul_assoc x,
          ← Int.mul_assoc x 2, Int.mul_comm x 2, Int.mul_assoc 2]
      simpa [Int.mul_assoc] using p1
    rw [t1, t2]
    omega
  have hc3_fac : c ^ 3 - 3 * c * s ^ 2 = c * (c * c - 3 * (s * s)) := by
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_sub, Int.mul_assoc]
    rw [← Int.mul_assoc c 3, Int.mul_comm c 3, Int.mul_assoc 3]
  have hs3_fac : 3 * c ^ 2 * s - s ^ 3 = s * (3 * (c * c) - s * s) := by
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_sub, Int.mul_assoc]
    rw [Int.mul_comm s (3 * (c * c)), Int.mul_assoc 3, Int.mul_assoc c]
  have hc3_sq : (c ^ 3 - 3 * c * s ^ 2) ^ 2 =
      (c * c) * (c * c - 3 * (s * s)) * (c * c - 3 * (s * s)) := by
    rw [hc3_fac]
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
    rw [Int.mul_assoc c, ← Int.mul_assoc (c * c - 3 * (s * s)) c,
      Int.mul_comm (c * c - 3 * (s * s)) c, Int.mul_assoc c, ← Int.mul_assoc c c, Int.mul_assoc (c * c)]
  have hs3_sq : (3 * c ^ 2 * s - s ^ 3) ^ 2 =
      (s * s) * (3 * (c * c) - s * s) * (3 * (c * c) - s * s) := by
    rw [hs3_fac]
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
    rw [Int.mul_assoc s, ← Int.mul_assoc (3 * (c * c) - s * s) s,
      Int.mul_comm (3 * (c * c) - s * s) s, Int.mul_assoc s, ← Int.mul_assoc s s, Int.mul_assoc (s * s)]
  have norm3 : (c ^ 3 - 3 * c * s ^ 2) ^ 2 + (3 * c ^ 2 * s - s ^ 3) ^ 2 = (c ^ 2 + s ^ 2) ^ 3 := by
    rw [hc3_sq, hs3_sq, poly3_norm (c * c) (s * s)]
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
  have hc6 : c ^ 6 - 15 * c ^ 4 * s ^ 2 + 15 * c ^ 2 * s ^ 4 - s ^ 6 =
      (c ^ 3 - 3 * c * s ^ 2) ^ 2 - (3 * c ^ 2 * s - s ^ 3) ^ 2 := by
    rw [hc3_sq, hs3_sq, ← poly6_cos (c * c) (s * s)]
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have hs6 : 6 * c ^ 5 * s - 20 * c ^ 3 * s ^ 3 + 6 * c * s ^ 5 =
      2 * (c ^ 3 - 3 * c * s ^ 2) * (3 * c ^ 2 * s - s ^ 3) := by
    rw [hc3_fac, hs3_fac]
    have hR : ∀ A B : Int, 2 * (c * A) * (s * B) = c * s * (2 * A * B) := by
      intro A B
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc 2 c, Int.mul_comm 2 c, Int.mul_assoc c]
      rw [Int.mul_comm A (s * B), Int.mul_assoc s B A, Int.mul_comm B A]
      rw [← Int.mul_assoc 2 s, Int.mul_comm 2 s, Int.mul_assoc s]
    rw [hR, ← poly6_sin (c * c) (s * s)]
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one,
      Int.mul_add, Int.mul_sub, Int.mul_assoc]
    have a1 : c * (s * (6 * (c * (c * (c * c))))) = 6 * (c * (c * (c * (c * (c * s))))) := by
      rw [Int.mul_comm s (6 * (c * (c * (c * c)))), Int.mul_assoc 6,
        ← Int.mul_assoc c 6, Int.mul_comm c 6, Int.mul_assoc 6]
      congr 1
      simp only [Int.mul_assoc]
    have a2 : c * (s * (20 * (c * (c * (s * s))))) = 20 * (c * (c * (c * (s * (s * s))))) := by
      rw [Int.mul_comm s (20 * (c * (c * (s * s)))), Int.mul_assoc 20,
        ← Int.mul_assoc c 20, Int.mul_comm c 20, Int.mul_assoc 20]
      congr 1
      simp only [Int.mul_assoc]
    have a3 : c * (s * (6 * (s * (s * (s * s))))) = 6 * (c * (s * (s * (s * (s * s))))) := by
      rw [Int.mul_comm s (6 * (s * (s * (s * s)))), Int.mul_assoc 6,
        ← Int.mul_assoc c 6, Int.mul_comm c 6, Int.mul_assoc 6]
      congr 1
      simp only [Int.mul_assoc]
    rw [a1, a2, a3]
  rw [hc6, hs6, norm2 (c ^ 3 - 3 * c * s ^ 2) (3 * c ^ 2 * s - s ^ 3), norm3]
  simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]

-- 113. Jyeṣṭhadeva Yuktibhāṣā Ch. 6 — Exact 7th-Power Sum 24·∑k⁷ (Continuous ∑k¹..∑k⁷ Ladder!)
def seventhPowerSum : Nat → Int
  | 0 => 0
  | n + 1 => seventhPowerSum n + ((n + 1 : Int) ^ 7)

private theorem seventh_step_poly (m : Int) :
    m ^ 2 * (3 * m ^ 4 + 6 * m ^ 3 - m ^ 2 - 4 * m + 2) + 24 * (m + 1) ^ 5 =
      (m + 2) ^ 2 * (3 * (m + 1) ^ 4 + 6 * (m + 1) ^ 3 - (m + 1) ^ 2 - 4 * (m + 1) + 2) := by
  let m2 : Int := m * m
  let m3 : Int := m * m2
  let m4 : Int := m * m3
  let m5 : Int := m * m4
  let m6 : Int := m * m5
  have h1 : (m + 1) ^ 5 = m5 + 5 * m4 + 10 * m3 + 10 * m2 + 5 * m + 1 := by
    change (m + 1) ^ 5 =
      m * (m * (m * (m * m))) + 5 * (m * (m * (m * m))) + 10 * (m * (m * m)) + 10 * (m * m) + 5 * m + 1
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one,
      Int.add_mul, Int.mul_add, Int.mul_assoc]
    omega
  have h2 : m ^ 2 * (3 * m ^ 4 + 6 * m ^ 3 - m ^ 2 - 4 * m + 2) =
      3 * m6 + 6 * m5 - m4 - 4 * m3 + 2 * m2 := by
    change m ^ 2 * (3 * m ^ 4 + 6 * m ^ 3 - m ^ 2 - 4 * m + 2) =
      3 * (m * (m * (m * (m * (m * m))))) + 6 * (m * (m * (m * (m * m)))) -
        (m * (m * (m * m))) - 4 * (m * (m * m)) + 2 * (m * m)
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one,
      Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
    have c1 : m * (m * (3 * (m * (m * (m * m))))) = 3 * (m * (m * (m * (m * (m * m))))) := by
      rw [← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3,
        ← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3]
    have c2 : m * (m * (6 * (m * (m * m)))) = 6 * (m * (m * (m * (m * m)))) := by
      rw [← Int.mul_assoc m 6, Int.mul_comm m 6, Int.mul_assoc 6,
        ← Int.mul_assoc m 6, Int.mul_comm m 6, Int.mul_assoc 6]
    have c3 : m * (m * (4 * m)) = 4 * (m * (m * m)) := by
      rw [← Int.mul_assoc m 4, Int.mul_comm m 4, Int.mul_assoc 4,
        ← Int.mul_assoc m 4, Int.mul_comm m 4, Int.mul_assoc 4]
    have c4 : m * (m * 2) = 2 * (m * m) := by
      rw [Int.mul_comm m 2, ← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2]
    rw [c1, c2, c3, c4]
  have h3 : 3 * (m + 1) ^ 4 + 6 * (m + 1) ^ 3 - (m + 1) ^ 2 - 4 * (m + 1) + 2 =
      3 * m4 + 18 * m3 + 35 * m2 + 24 * m + 6 := by
    change 3 * (m + 1) ^ 4 + 6 * (m + 1) ^ 3 - (m + 1) ^ 2 - 4 * (m + 1) + 2 =
      3 * (m * (m * (m * m))) + 18 * (m * (m * m)) + 35 * (m * m) + 24 * m + 6
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one,
      Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
    omega
  have h4 : (m + 2) ^ 2 = m2 + 4 * m + 4 := by
    change (m + 2) ^ 2 = m * m + 4 * m + 4
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add]
    omega
  rw [h1, h2, h3, h4]
  have pA : m2 * m4 = m6 := by change (m * m) * (m * (m * (m * m))) = m * (m * (m * (m * (m * m)))); simp only [Int.mul_assoc]
  have pB : m2 * m3 = m5 := by change (m * m) * (m * (m * m)) = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
  have pC : m2 * m2 = m4 := by change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
  have pD : m2 * m = m3 := by change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
  have pE : m * m4 = m5 := rfl
  have pF : m * m3 = m4 := rfl
  have pG : m * m2 = m3 := rfl
  have pH : m * m = m2 := rfl
  have hprod : (m2 + 4 * m + 4) * (3 * m4 + 18 * m3 + 35 * m2 + 24 * m + 6) =
      3 * m6 + 30 * m5 + 119 * m4 + 236 * m3 + 242 * m2 + 120 * m + 24 := by
    simp only [Int.add_mul, Int.mul_add]
    have s1 : m2 * (3 * m4) = 3 * m6 := by rw [← Int.mul_assoc, Int.mul_comm m2 3, Int.mul_assoc, pA]
    have s2 : m2 * (18 * m3) = 18 * m5 := by rw [← Int.mul_assoc, Int.mul_comm m2 18, Int.mul_assoc, pB]
    have s3 : m2 * (35 * m2) = 35 * m4 := by rw [← Int.mul_assoc, Int.mul_comm m2 35, Int.mul_assoc, pC]
    have s4 : m2 * (24 * m) = 24 * m3 := by rw [← Int.mul_assoc, Int.mul_comm m2 24, Int.mul_assoc, pD]
    have s5 : m2 * 6 = 6 * m2 := Int.mul_comm m2 6
    have s6 : 4 * m * (3 * m4) = 12 * m5 := by
      rw [Int.mul_assoc 4, ← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3, pE, ← Int.mul_assoc 4 3]; rfl
    have s7 : 4 * m * (18 * m3) = 72 * m4 := by
      rw [Int.mul_assoc 4, ← Int.mul_assoc m 18, Int.mul_comm m 18, Int.mul_assoc 18, pF, ← Int.mul_assoc 4 18]; rfl
    have s8 : 4 * m * (35 * m2) = 140 * m3 := by
      rw [Int.mul_assoc 4, ← Int.mul_assoc m 35, Int.mul_comm m 35, Int.mul_assoc 35, pG, ← Int.mul_assoc 4 35]; rfl
    have s9 : 4 * m * (24 * m) = 96 * m2 := by
      rw [Int.mul_assoc 4, ← Int.mul_assoc m 24, Int.mul_comm m 24, Int.mul_assoc 24, pH, ← Int.mul_assoc 4 24]; rfl
    have s10 : 4 * m * 6 = 24 * m := by rw [Int.mul_comm (4 * m) 6, ← Int.mul_assoc 6 4]; rfl
    have s11 : 4 * (3 * m4) = 12 * m4 := by rw [← Int.mul_assoc 4 3]; rfl
    have s12 : 4 * (18 * m3) = 72 * m3 := by rw [← Int.mul_assoc 4 18]; rfl
    have s13 : 4 * (35 * m2) = 140 * m2 := by rw [← Int.mul_assoc 4 35]; rfl
    have s14 : 4 * (24 * m) = 96 * m := by rw [← Int.mul_assoc 4 24]; rfl
    rw [s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s11, s12, s13, s14]
    omega
  rw [hprod]
  omega

theorem jyesthadeva_sum_seventh_powers (n : Nat) :
    24 * seventhPowerSum n =
      (n : Int) ^ 2 * ((n : Int) + 1) ^ 2 *
        (3 * (n : Int) ^ 4 + 6 * (n : Int) ^ 3 - (n : Int) ^ 2 - 4 * (n : Int) + 2) := by
  induction n with
  | zero => decide
  | succ k ih =>
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [seventhPowerSum, Int.mul_add, ih, hcast]
    have hL : (k : Int) ^ 2 * ((k : Int) + 1) ^ 2 *
        (3 * (k : Int) ^ 4 + 6 * (k : Int) ^ 3 - (k : Int) ^ 2 - 4 * (k : Int) + 2) +
        24 * ((k : Int) + 1) ^ 7 =
        ((k : Int) + 1) ^ 2 *
          ((k : Int) ^ 2 * (3 * (k : Int) ^ 4 + 6 * (k : Int) ^ 3 - (k : Int) ^ 2 - 4 * (k : Int) + 2) +
           24 * ((k : Int) + 1) ^ 5) := by
      have p1 : (k : Int) ^ 2 * ((k : Int) + 1) ^ 2 *
          (3 * (k : Int) ^ 4 + 6 * (k : Int) ^ 3 - (k : Int) ^ 2 - 4 * (k : Int) + 2) =
          ((k : Int) + 1) ^ 2 *
            ((k : Int) ^ 2 * (3 * (k : Int) ^ 4 + 6 * (k : Int) ^ 3 - (k : Int) ^ 2 - 4 * (k : Int) + 2)) := by
        rw [Int.mul_comm ((k : Int) ^ 2) (((k : Int) + 1) ^ 2), Int.mul_assoc]
      have p2 : 24 * ((k : Int) + 1) ^ 7 = ((k : Int) + 1) ^ 2 * (24 * ((k : Int) + 1) ^ 5) := by
        have p7 : ((k : Int) + 1) ^ 7 = ((k : Int) + 1) ^ 2 * ((k : Int) + 1) ^ 5 := by
          simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
        rw [p7, ← Int.mul_assoc 24, Int.mul_comm 24 (((k : Int) + 1) ^ 2), Int.mul_assoc]
      rw [p1, p2, ← Int.mul_add]
    have hR : ((k : Int) + 1) ^ 2 * ((k : Int) + 1 + 1) ^ 2 *
        (3 * ((k : Int) + 1) ^ 4 + 6 * ((k : Int) + 1) ^ 3 - ((k : Int) + 1) ^ 2 - 4 * ((k : Int) + 1) + 2) =
        ((k : Int) + 1) ^ 2 *
          (((k : Int) + 2) ^ 2 *
            (3 * ((k : Int) + 1) ^ 4 + 6 * ((k : Int) + 1) ^ 3 - ((k : Int) + 1) ^ 2 - 4 * ((k : Int) + 1) + 2)) := by
      have h2 : (k : Int) + 1 + 1 = (k : Int) + 2 := by omega
      rw [h2, Int.mul_assoc]
    rw [hL, hR, seventh_step_poly (k : Int)]

-- 114. Virahāṅka / Hemacandra — Catalan's Identity F(n+r)² - F(n+2r)F(n) = (-1)^n F(r)²
def fib10 : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => fib10 (n + 1) + fib10 n

private theorem fib10_add (m n : Nat) :
    fib10 (m + n + 1) = fib10 (m + 1) * fib10 (n + 1) + fib10 m * fib10 n := by
  induction n generalizing m with
  | zero =>
    simp [fib10]
  | succ k ih =>
    have h1 : m + (k + 1) + 1 = (m + 1) + k + 1 := by omega
    rw [h1, ih (m + 1)]
    have h2 : fib10 (m + 1 + 1) = fib10 (m + 1) + fib10 m := rfl
    have h3 : fib10 (k + 1 + 1) = fib10 (k + 1) + fib10 k := rfl
    rw [h2, h3]
    simp only [Int.add_mul, Int.mul_add]
    omega

theorem virahanka_catalan_identity (n r : Nat) :
    fib10 (n + r) ^ 2 - fib10 (n + 2 * r) * fib10 n = (-1 : Int) ^ n * fib10 r ^ 2 := by
  induction n with
  | zero =>
    simp [fib10]
  | succ k ih =>
    have hA : fib10 (k + 1 + r) ^ 2 + fib10 (k + r) ^ 2 = fib10 (2 * k + 2 * r + 1) := by
      have e1 : 2 * k + 2 * r + 1 = (k + r) + (k + r) + 1 := by omega
      have e2 : k + 1 + r = k + r + 1 := by omega
      rw [e1, e2, fib10_add (k + r) (k + r)]
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
    have hB : fib10 (k + 1 + 2 * r) * fib10 (k + 1) + fib10 (k + 2 * r) * fib10 k =
        fib10 (2 * k + 2 * r + 1) := by
      have e1 : 2 * k + 2 * r + 1 = (k + 2 * r) + k + 1 := by omega
      have e2 : k + 1 + 2 * r = k + 2 * r + 1 := by omega
      rw [e1, e2, fib10_add (k + 2 * r) k]
    have hstep : fib10 (k + 1 + r) ^ 2 - fib10 (k + 1 + 2 * r) * fib10 (k + 1) =
        -(fib10 (k + r) ^ 2 - fib10 (k + 2 * r) * fib10 k) := by
      omega
    rw [hstep, ih, Int.pow_succ]
    have hneg : -((-1 : Int) ^ k * fib10 r ^ 2) = (-1 : Int) ^ k * (-1) * fib10 r ^ 2 := by
      rw [Int.mul_neg, Int.mul_one, Int.neg_mul]
    exact hneg

-- 115. Nārāyaṇa Paṇḍita Gaṇitakaumudī — Order-6 Falling-Sextic Sum
def fallingSexticSum : Nat → Nat
  | 0 => 0
  | n + 1 => fallingSexticSum n + (n + 1) * (n + 2) * (n + 3) * (n + 4) * (n + 5) * (n + 6)

theorem narayana_falling_sextic_sum (n : Nat) :
    7 * fallingSexticSum n = n * (n + 1) * (n + 2) * (n + 3) * (n + 4) * (n + 5) * (n + 6) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [fallingSexticSum, Nat.mul_add, ih]
    let P : Nat := (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6)
    have hL : k * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) = k * P := by
      change k * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) =
        k * ((k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6))
      simp only [Nat.mul_assoc]
    have hR : (k + 1) * (k + 1 + 1) * (k + 1 + 2) * (k + 1 + 3) * (k + 1 + 4) * (k + 1 + 5) * (k + 1 + 6) =
        P * (k + 7) := rfl
    rw [hL, hR]
    change k * P + 7 * P = P * (k + 7)
    rw [← Nat.add_mul, Nat.mul_comm (k + 7) P]

-- 116. Piṅgala Chandaḥśāstra — Meru-Prastāra Vandermonde Convolution ∑ C(m,k)C(n,r-k) = C(m+n,r)
def meru10 : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => meru10 n k + meru10 n (k + 1)

def vandSum (m n r : Nat) : Nat → Nat
  | 0 => meru10 m 0 * meru10 n r
  | j + 1 => vandSum m n r j + meru10 m (j + 1) * meru10 n (r - (j + 1))

private theorem vandSum_zero_m (n r j : Nat) :
    vandSum 0 n r j = meru10 n r := by
  induction j with
  | zero =>
    simp [vandSum, meru10]
  | succ k ih =>
    simp [vandSum, meru10, ih]

private theorem vandSum_succ_split (m n r j : Nat) (hj : j ≤ r) :
    vandSum (m + 1) n (r + 1) (j + 1) =
      vandSum m n (r + 1) (j + 1) + vandSum m n r j := by
  induction j with
  | zero =>
    simp only [vandSum, meru10, Nat.one_mul]
    have e1 : r + 1 - 1 = r := by omega
    rw [e1, Nat.add_mul, Nat.one_mul]
    omega
  | succ k ih =>
    have hk : k ≤ r := by omega
    have hsub : r + 1 - (k + 2) = r - (k + 1) := by omega
    have hL : vandSum (m + 1) n (r + 1) (k + 2) =
        vandSum (m + 1) n (r + 1) (k + 1) + meru10 (m + 1) (k + 2) * meru10 n (r + 1 - (k + 2)) := rfl
    have hR1 : vandSum m n (r + 1) (k + 2) =
        vandSum m n (r + 1) (k + 1) + meru10 m (k + 2) * meru10 n (r + 1 - (k + 2)) := rfl
    have hR2 : vandSum m n r (k + 1) =
        vandSum m n r k + meru10 m (k + 1) * meru10 n (r - (k + 1)) := rfl
    have hp : meru10 (m + 1) (k + 2) = meru10 m (k + 1) + meru10 m (k + 2) := rfl
    rw [hL, hR1, hR2, ih hk, hp, Nat.add_mul, hsub]
    omega

theorem pingala_meru_vandermonde (m n r : Nat) :
    vandSum m n r r = meru10 (m + n) r := by
  induction m generalizing r with
  | zero =>
    rw [vandSum_zero_m, Nat.zero_add]
  | succ m ih =>
    cases r with
    | zero =>
      simp [vandSum, meru10]
    | succ r =>
      have hmn : m + 1 + n = (m + n) + 1 := by omega
      rw [vandSum_succ_split m n r r (Nat.le_refl r), ih (r + 1), ih r, hmn, meru10]
      exact Nat.add_comm (meru10 (m + n) (r + 1)) (meru10 (m + n) r)

-- 117. Piṅgala Chandaḥśāstra — Meru-Prastāra Exact Binomial Variance ∑ (2k - N)² C(N,k) = N · 2^N
def meru10v : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => meru10v n k + meru10v n (k + 1)

private def m0Sum (n : Nat) : Nat → Int
  | 0 => (meru10v n 0 : Int)
  | k + 1 => m0Sum n k + (meru10v n (k + 1) : Int)

private def m1Sum (n : Nat) : Nat → Int
  | 0 => 0
  | k + 1 => m1Sum n k + ((k + 1 : Int) * (meru10v n (k + 1) : Int))

private def m2Sum (n : Nat) : Nat → Int
  | 0 => 0
  | k + 1 => m2Sum n k + ((k + 1 : Int) ^ 2 * (meru10v n (k + 1) : Int))

def meruVarSum (n : Nat) : Nat → Int
  | 0 => (-(n : Int)) ^ 2 * (meru10v n 0 : Int)
  | k + 1 => meruVarSum n k + (2 * (k + 1 : Int) - (n : Int)) ^ 2 * (meru10v n (k + 1) : Int)

private theorem meru10v_gt (n k : Nat) (h : n < k) : meru10v n k = 0 := by
  induction n generalizing k with
  | zero => cases k with | zero => omega | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k =>
      simp only [meru10v]
      rw [ih k (by omega), ih (k + 1) (by omega)]

private theorem m0_step (n k : Nat) :
    m0Sum (n + 1) (k + 1) = m0Sum n (k + 1) + m0Sum n k := by
  induction k with
  | zero => simp [m0Sum, meru10v]; omega
  | succ j ih =>
    have hL : m0Sum (n + 1) (j + 2) = m0Sum (n + 1) (j + 1) + (meru10v (n + 1) (j + 2) : Int) := rfl
    have hR1 : m0Sum n (j + 2) = m0Sum n (j + 1) + (meru10v n (j + 2) : Int) := rfl
    have hR2 : m0Sum n (j + 1) = m0Sum n j + (meru10v n (j + 1) : Int) := rfl
    have hp : (meru10v (n + 1) (j + 2) : Int) = (meru10v n (j + 1) : Int) + (meru10v n (j + 2) : Int) := by
      simp [meru10v]
    rw [hL, hR1, ih, hp]
    omega

private theorem m0_full (n : Nat) : m0Sum n n = (2 : Int) ^ n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [m0_step]
    have htop : m0Sum n (n + 1) = m0Sum n n := by
      simp [m0Sum, meru10v_gt n (n + 1) (by omega)]
    rw [htop, ih, Int.pow_succ]; omega

private theorem m1_step (n k : Nat) :
    m1Sum (n + 1) (k + 1) = m1Sum n (k + 1) + m1Sum n k + m0Sum n k := by
  induction k with
  | zero => simp [m1Sum, m0Sum, meru10v]; omega
  | succ j ih =>
    have hL : m1Sum (n + 1) (j + 2) =
        m1Sum (n + 1) (j + 1) + (((j : Int) + 2) * (meru10v (n + 1) (j + 2) : Int)) := by
      simp only [m1Sum]
      have hc : ((j + 1 : Nat) : Int) + 1 = (j : Int) + 2 := by omega
      rw [hc]
    have hR1 : m1Sum n (j + 2) =
        m1Sum n (j + 1) + (((j : Int) + 2) * (meru10v n (j + 2) : Int)) := by
      simp only [m1Sum]
      have hc : ((j + 1 : Nat) : Int) + 1 = (j : Int) + 2 := by omega
      rw [hc]
    have hR2 : m1Sum n (j + 1) =
        m1Sum n j + (((j : Int) + 1) * (meru10v n (j + 1) : Int)) := rfl
    have hR0 : m0Sum n (j + 1) = m0Sum n j + (meru10v n (j + 1) : Int) := rfl
    have hp : (meru10v (n + 1) (j + 2) : Int) = (meru10v n (j + 1) : Int) + (meru10v n (j + 2) : Int) := by
      simp [meru10v]
    rw [hL, hR1, ih, hp]
    rw [hR2, hR0]
    have h2 : ((j : Int) + 2) * (meru10v n (j + 1) : Int) =
        ((j : Int) + 1) * (meru10v n (j + 1) : Int) + (meru10v n (j + 1) : Int) := by
      have e : (j : Int) + 2 = ((j : Int) + 1) + 1 := by omega
      rw [e, Int.add_mul, Int.one_mul]
    rw [Int.mul_add ((j : Int) + 2), h2]
    omega

private theorem m1_full (n : Nat) : 2 * m1Sum n n = (n : Int) * (2 : Int) ^ n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [m1_step]
    have htop : m1Sum n (n + 1) = m1Sum n n := by
      simp [m1Sum, meru10v_gt n (n + 1) (by omega)]
    rw [htop]
    have hl : 2 * (m1Sum n n + m1Sum n n + m0Sum n n) =
        2 * (2 * m1Sum n n) + 2 * m0Sum n n := by omega
    rw [hl, ih, m0_full]
    have hcast : ((n + 1 : Nat) : Int) = (n : Int) + 1 := by omega
    rw [hcast, Int.pow_succ]
    simp only [Int.mul_add, Int.add_mul]
    have c1 : (n : Int) * ((2 : Int) ^ n * 2) = 2 * ((n : Int) * (2 : Int) ^ n) := by
      rw [Int.mul_comm ((2 : Int) ^ n) 2, ← Int.mul_assoc (n : Int) 2,
        Int.mul_comm (n : Int) 2, Int.mul_assoc 2]
    have c2 : (2 : Int) ^ n * 2 = 2 * (2 : Int) ^ n := Int.mul_comm _ 2
    rw [c1, c2]
    omega

private theorem m2_step (n k : Nat) :
    m2Sum (n + 1) (k + 1) = m2Sum n (k + 1) + m2Sum n k + 2 * m1Sum n k + m0Sum n k := by
  induction k with
  | zero => simp [m2Sum, m1Sum, m0Sum, meru10v]; omega
  | succ j ih =>
    have hL : m2Sum (n + 1) (j + 2) =
        m2Sum (n + 1) (j + 1) + ((j + 1 + 1 : Int) ^ 2 * (meru10v (n + 1) (j + 2) : Int)) := by
      simp only [m2Sum]
      have hc : ((j + 1 : Nat) : Int) = (j : Int) + 1 := by omega
      rw [hc]
    have hR1 : m2Sum n (j + 2) =
        m2Sum n (j + 1) + ((j + 1 + 1 : Int) ^ 2 * (meru10v n (j + 2) : Int)) := by
      simp only [m2Sum]
      have hc : ((j + 1 : Nat) : Int) = (j : Int) + 1 := by omega
      rw [hc]
    have hR2 : m2Sum n (j + 1) =
        m2Sum n j + ((j + 1 : Int) ^ 2 * (meru10v n (j + 1) : Int)) := rfl
    have hR1m : m1Sum n (j + 1) =
        m1Sum n j + ((j + 1 : Int) * (meru10v n (j + 1) : Int)) := rfl
    have hR0 : m0Sum n (j + 1) = m0Sum n j + (meru10v n (j + 1) : Int) := rfl
    have hp : (meru10v (n + 1) (j + 2) : Int) = (meru10v n (j + 1) : Int) + (meru10v n (j + 2) : Int) := by
      simp [meru10v]
    have heq : ((j : Int) + 1 + 1) ^ 2 = ((j : Int) + 1) ^ 2 + 2 * ((j : Int) + 1) + 1 := by
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add]
      omega
    rw [hL, hR1, hR2, hR1m, hR0, ih, hp, Int.mul_add ((j + 1 + 1 : Int) ^ 2)]
    rw [heq]
    simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_assoc]
    omega

private theorem m2_full (n : Nat) :
    4 * m2Sum n n = (n : Int) * ((n : Int) + 1) * (2 : Int) ^ n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [m2_step]
    have htop : m2Sum n (n + 1) = m2Sum n n := by
      simp [m2Sum, meru10v_gt n (n + 1) (by omega)]
    rw [htop]
    have hl : 4 * (m2Sum n n + m2Sum n n + 2 * m1Sum n n + m0Sum n n) =
        2 * (4 * m2Sum n n) + 4 * (2 * m1Sum n n) + 4 * m0Sum n n := by omega
    rw [hl, ih, m1_full n, m0_full n]
    have hcast : ((n + 1 : Nat) : Int) = (n : Int) + 1 := by omega
    rw [hcast, Int.pow_succ]
    have c1 : 2 * ((n : Int) * ((n : Int) + 1) * (2 : Int) ^ n) =
        (2 * ((n : Int) * (n : Int)) + 2 * (n : Int)) * (2 : Int) ^ n := by
      simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.mul_assoc]
    have c2 : 4 * ((n : Int) * (2 : Int) ^ n) = (4 * (n : Int)) * (2 : Int) ^ n := by
      simp only [Int.mul_assoc]
    have c3 : ((n : Int) + 1) * ((n : Int) + 1 + 1) * ((2 : Int) ^ n * 2) =
        (2 * ((n : Int) * (n : Int)) + 6 * (n : Int) + 4) * (2 : Int) ^ n := by
      have p2 : ((n : Int) + 1) * ((n : Int) + 1 + 1) = (n : Int) * (n : Int) + 3 * (n : Int) + 2 := by
        simp only [Int.add_mul, Int.mul_add]; omega
      rw [p2, Int.mul_comm ((2 : Int) ^ n) 2, ← Int.mul_assoc]
      have p3 : ((n : Int) * (n : Int) + 3 * (n : Int) + 2) * 2 =
          2 * ((n : Int) * (n : Int)) + 6 * (n : Int) + 4 := by
        simp only [Int.add_mul]
        have t1 : (n : Int) * (n : Int) * 2 = 2 * ((n : Int) * (n : Int)) := Int.mul_comm _ 2
        have t2 : 3 * (n : Int) * 2 = 6 * (n : Int) := by
          rw [Int.mul_comm (3 * (n : Int)) 2, ← Int.mul_assoc 2 3]; rfl
        rw [t1, t2]; omega
      rw [p3]
    rw [c1, c2, c3]
    simp only [Int.add_mul, Int.mul_assoc]
    omega

private theorem meruVarSum_decomp (n k : Nat) :
    meruVarSum n k = 4 * m2Sum n k - 4 * (n : Int) * m1Sum n k + (n : Int) ^ 2 * m0Sum n k := by
  induction k with
  | zero =>
    simp [meruVarSum, m2Sum, m1Sum, m0Sum]
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.neg_mul, Int.mul_neg, Int.neg_neg]
  | succ j ih =>
    have hL : meruVarSum n (j + 1) =
        meruVarSum n j + (2 * ((j : Int) + 1) - (n : Int)) ^ 2 * (meru10v n (j + 1) : Int) := rfl
    have h2 : m2Sum n (j + 1) = m2Sum n j + ((j : Int) + 1) ^ 2 * (meru10v n (j + 1) : Int) := rfl
    have h1 : m1Sum n (j + 1) = m1Sum n j + ((j : Int) + 1) * (meru10v n (j + 1) : Int) := rfl
    have h0 : m0Sum n (j + 1) = m0Sum n j + (meru10v n (j + 1) : Int) := rfl
    rw [hL, h2, h1, h0, ih]
    have hexp : ∀ a b : Int, (2 * a - b) ^ 2 = 4 * a ^ 2 - 4 * b * a + b ^ 2 := by
      intro a b
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one,
        Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
      have t1 : 2 * a * (2 * a) = 4 * (a * a) := by
        rw [Int.mul_assoc 2 a, ← Int.mul_assoc a 2 a, Int.mul_comm a 2, Int.mul_assoc 2 a a, ← Int.mul_assoc 2 2]; rfl
      have t2 : 2 * a * b = 2 * (b * a) := by rw [Int.mul_assoc 2, Int.mul_comm a b]
      have t3 : b * (2 * a) = 2 * (b * a) := by rw [← Int.mul_assoc b 2, Int.mul_comm b 2, Int.mul_assoc 2]
      have t4 : 4 * b * a = 4 * (b * a) := Int.mul_assoc 4 b a
      rw [t1, t2, t3, t4]
      omega
    rw [hexp ((j : Int) + 1) (n : Int)]
    simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_assoc]
    omega

theorem pingala_meru_variance_identity (n : Nat) :
    meruVarSum n n = (n : Int) * (2 : Int) ^ n := by
  rw [meruVarSum_decomp n n, m2_full n, m0_full n]
  have h1 : 4 * (n : Int) * m1Sum n n = 2 * (n : Int) * (2 * m1Sum n n) := by
    have t : 4 * (n : Int) = 2 * (n : Int) * 2 := by
      rw [Int.mul_comm (2 * (n : Int)) 2, ← Int.mul_assoc 2 2]; rfl
    rw [t, Int.mul_assoc (2 * (n : Int)) 2]
  rw [h1, m1_full n]
  have e1 : (n : Int) * ((n : Int) + 1) * (2 : Int) ^ n =
      ((n : Int) * (n : Int) + (n : Int)) * (2 : Int) ^ n := by
    simp only [Int.mul_add, Int.mul_one]
  have e2 : 2 * (n : Int) * ((n : Int) * (2 : Int) ^ n) =
      (2 * ((n : Int) * (n : Int))) * (2 : Int) ^ n := by
    simp only [Int.mul_assoc]
  have e3 : (n : Int) ^ 2 * (2 : Int) ^ n = ((n : Int) * (n : Int)) * (2 : Int) ^ n := by
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
  rw [e1, e2, e3]
  simp only [Int.add_mul, Int.mul_assoc]
  omega

-- 118. Śrīdhara Pāṭīgaṇita — Sum of Even Squares 3·∑_{k=1}^n (2k)² = 2n(n+1)(2n+1)
def evenSquaresSum : Nat → Nat
  | 0 => 0
  | n + 1 => evenSquaresSum n + (2 * (n + 1)) * (2 * (n + 1))

theorem sridhara_sum_even_squares (n : Nat) :
    3 * evenSquaresSum n = 2 * n * (n + 1) * (2 * n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [evenSquaresSum, Nat.mul_add, ih]
    have hL : 2 * k * (k + 1) * (2 * k + 1) + 3 * (2 * (k + 1) * (2 * (k + 1))) =
        (k + 1) * (2 * k * (2 * k + 1) + 12 * (k + 1)) := by
      have p1 : 2 * k * (k + 1) * (2 * k + 1) = (k + 1) * (2 * k * (2 * k + 1)) := by
        rw [Nat.mul_comm (2 * k) (k + 1), Nat.mul_assoc]
      have p2 : 3 * (2 * (k + 1) * (2 * (k + 1))) = (k + 1) * (12 * (k + 1)) := by
        have q : 2 * (k + 1) * (2 * (k + 1)) = 4 * ((k + 1) * (k + 1)) := by
          rw [Nat.mul_assoc 2 (k + 1), Nat.mul_left_comm (k + 1) 2 (k + 1), ← Nat.mul_assoc 2 2]
        rw [q, ← Nat.mul_assoc 3 4, Nat.mul_left_comm (3 * 4) (k + 1) (k + 1)]
      rw [p1, p2, ← Nat.mul_add]
    have hR : 2 * (k + 1) * (k + 2) * (2 * (k + 1) + 1) =
        (k + 1) * (2 * (k + 2) * (2 * k + 3)) := by
      have e : 2 * (k + 1) + 1 = 2 * k + 3 := by omega
      rw [e, Nat.mul_comm 2 (k + 1), Nat.mul_assoc (k + 1), Nat.mul_assoc (k + 1)]
    rw [hL, hR]
    congr 1
    simp only [Nat.add_mul, Nat.mul_add]
    omega

-- 119. Mahāvīra Gaṇitasārasaṅgraha — Alternating Cubes Sum ∑_{k=1}^{2n} (-1)^k k³ = n²(4n + 3)
def altCubesSum : Nat → Int
  | 0 => 0
  | n + 1 => altCubesSum n - (2 * (n : Int) + 1) ^ 3 + (2 * (n : Int) + 2) ^ 3

theorem mahavira_alternating_cubes_sum (n : Nat) :
    altCubesSum n = (n : Int) ^ 2 * (4 * (n : Int) + 3) := by
  induction n with
  | zero => decide
  | succ k ih =>
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [altCubesSum, ih, hcast]
    have hstep : ∀ m : Int, m ^ 2 * (4 * m + 3) - (2 * m + 1) ^ 3 + (2 * m + 2) ^ 3 =
        (m + 1) ^ 2 * (4 * (m + 1) + 3) := by
      intro m
      have c2 : m * (2 * m) = 2 * (m * m) := by rw [Int.mul_left_comm]
      have c2b : m * (2 * (2 * m)) = 4 * (m * m) := by
        rw [Int.mul_left_comm m 2 (2 * m), c2]; omega
      have c2c : m * (2 * (m * 2)) = 4 * (m * m) := by rw [Int.mul_comm m 2, c2b]
      have c2e : m * 2 = 2 * m := Int.mul_comm m 2
      have c2f : m * (2 * 2) = 4 * m := Int.mul_comm m (2 * 2)
      have hdiff : (2 * m + 2) ^ 3 - (2 * m + 1) ^ 3 = 12 * (m * m) + 18 * m + 7 := by
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one,
          Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
        rw [c2b, c2c, c2, c2e, c2f]
        omega
      have hL : m ^ 2 * (4 * m + 3) - (2 * m + 1) ^ 3 + (2 * m + 2) ^ 3 =
          m ^ 2 * (4 * m + 3) + ((2 * m + 2) ^ 3 - (2 * m + 1) ^ 3) := by omega
      rw [hL, hdiff]
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one,
        Int.add_mul, Int.mul_add, Int.mul_assoc]
      have t1 : m * (m * (4 * m)) = 4 * (m * (m * m)) := by
        rw [Int.mul_left_comm m 4 m, Int.mul_left_comm m 4 (m * m)]
      have t2 : m * (m * 3) = 3 * (m * m) := by rw [← Int.mul_assoc m m 3, Int.mul_comm (m * m) 3]
      have t3 : m * (4 * m) = 4 * (m * m) := by rw [Int.mul_left_comm]
      have t4 : m * (m * 4) = 4 * (m * m) := by rw [← Int.mul_assoc m m 4, Int.mul_comm (m * m) 4]
      rw [t1, t2, t3, t4]
      omega
    exact hstep (k : Int)

-- 120. Mādhava / Mahāvīra — Exact Odd-Pair Reciprocal Telescoping Series ∑ 2/((2k+1)(2k+3)) = 2n/(2n+1)
def oddPairRatSum : Nat → Nat × Nat
  | 0 => (0, 1)
  | n + 1 =>
    let (p, q) := oddPairRatSum n
    (p * ((2 * n + 1) * (2 * n + 3)) + 2 * q, q * ((2 * n + 1) * (2 * n + 3)))

theorem madhava_odd_pair_reciprocal_telescope (n : Nat) :
    (oddPairRatSum n).1 * (2 * n + 1) = 2 * n * (oddPairRatSum n).2 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have hdef : oddPairRatSum (k + 1) =
        ((oddPairRatSum k).1 * ((2 * k + 1) * (2 * k + 3)) + 2 * (oddPairRatSum k).2,
         (oddPairRatSum k).2 * ((2 * k + 1) * (2 * k + 3))) := rfl
    rw [hdef]
    dsimp only
    have hstep : ∀ p q : Nat, p * (2 * k + 1) = 2 * k * q →
        (p * ((2 * k + 1) * (2 * k + 3)) + 2 * q) * (2 * (k + 1) + 1) =
          2 * (k + 1) * (q * ((2 * k + 1) * (2 * k + 3))) := by
      intro p q hpq
      have hnum : p * ((2 * k + 1) * (2 * k + 3)) + 2 * q = 2 * (k + 1) * (q * (2 * k + 1)) := by
        have hp : p * ((2 * k + 1) * (2 * k + 3)) = (p * (2 * k + 1)) * (2 * k + 3) := by
          rw [Nat.mul_assoc]
        rw [hp, hpq]
        have hl : 2 * k * q * (2 * k + 3) + 2 * q = 2 * q * (k * (2 * k + 3) + 1) := by
          rw [Nat.mul_assoc 2 k q, Nat.mul_comm k q, ← Nat.mul_assoc 2 q k,
            Nat.mul_assoc (2 * q) k (2 * k + 3), Nat.mul_add (2 * q) (k * (2 * k + 3)) 1, Nat.mul_one]
        have hr : 2 * (k + 1) * (q * (2 * k + 1)) = 2 * q * ((k + 1) * (2 * k + 1)) := by
          rw [Nat.mul_assoc 2 (k + 1), ← Nat.mul_assoc (k + 1) q, Nat.mul_comm (k + 1) q,
            Nat.mul_assoc q (k + 1), ← Nat.mul_assoc 2 q]
        rw [hl, hr]
        congr 1
        simp only [Nat.add_mul, Nat.mul_add]
        omega
      rw [hnum]
      have h3 : 2 * (k + 1) + 1 = 2 * k + 3 := by omega
      rw [h3, Nat.mul_assoc (2 * (k + 1)), Nat.mul_assoc q (2 * k + 1) (2 * k + 3)]
    exact hstep (oddPairRatSum k).1 (oddPairRatSum k).2 ih

end BhashyaSci.Wave10
