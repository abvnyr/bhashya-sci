/-
  Living Bhāṣya Engine (`bhashya-sci`) — Wave 12 Formal Verification Suite
  Theorems 135–150 (16 new zero-axiom, zero-sorry core Lean 4.14.0 proofs; 150 total — SESQUICENTENNIAL MILESTONE!)

  135. Baudhāyana / Brahmagupta — 3-Tier √11 Pell Convergent Tower (3970² - 11·1197² = 1)
  136. Bhāskara II Cakravāla Benchmark N = 71 via k = +2 Lift (3480² - 71·413² = 1; 17th Case)
  137. Bhāskara II Cakravāla Benchmark N = 94 via k = +2 Lift (2143295² - 94·221064² = 1; 18-Case Suite!)
  138. Brahmagupta BSS 18.68 — Universal Pell k = +4 Odd-x Cubic Unit Lift
  139. Āryabhaṭīya 2.32–33 — Kuṭṭaka Exact 5-Step Vallī Bézout Elimination
  140. Brahmagupta BSS 12.28 / Parameśvara — Orthodiagonal Cyclic Quadrilateral Dual Circumdiameter-Chord Law
  141. Nīlakaṇṭha Somayājī Tantrasaṅgraha — Octuple-Angle Norm Law c₈² + s₈² = (c² + s²)⁸ (1θ–8θ Tower!)
  142. Jyeṣṭhadeva Yuktibhāṣā Ch. 6 — Exact 9th-Power Sum 20·∑k⁹ (Continuous ∑k¹..∑k⁹ Ladder!)
  143. Virahāṅka / Nārāyaṇa — Triple-Index Cubic Fibonacci Identity F(n+2)³ + F(n+1)³ - F(n)³ = F(3n+3)
  144. Virahāṅka / Hemacandra — Cumulative & Alternating-Sign Fibonacci Summation Laws (11-Theorem Library!)
  145. Nārāyaṇa Paṇḍita Gaṇitakaumudī — Order-8 Falling-Octic Sum 9·∑k(k+1)..(k+7) (Orders 1–8!)
  146. Piṅgala Chandaḥśāstra — Meru-Prastāra Alternating Row & Weighted First-Moment Vanishing (10-Theorem Library!)
  147. Śrīdhara Pāṭīgaṇita — Sum of Odd Fourth Powers 15·∑(2k-1)⁴ = n(48n⁴ - 40n² + 7)
  148. Mahāvīra Gaṇitasārasaṅgraha — Alternating Fourth-Power Sum ∑_{k=1}^{2n} (-1)^k k⁴ = n(2n+1)(4n²+2n-1)
  149. Mādhava / Nīlakaṇṭha — Exact Rational Cubic-Denominator Telescoping Series ∑ 2/(k(k+1)(k+2))
  150. Bhāskara II Līlāvatī §128 (Guṇottara Śreṇī) — Exact Geometric-Square & Geometric-Cube Summations (150TH PROOF!)
-/

namespace BhashyaSci.Wave12

-- 135. Baudhāyana / Brahmagupta — 3-Tier √11 Pell Convergent Tower (10/3 → 199/60 → 3970/1197)
theorem baudhayana_sqrt11_pell_tower :
    ((10 : Int) ^ 2 - 11 * 3 ^ 2 = 1) ∧
    ((199 : Int) ^ 2 - 11 * 60 ^ 2 = 1) ∧
    ((3970 : Int) ^ 2 - 11 * 1197 ^ 2 = 1) := by
  decide

-- 136. Bhāskara II Cakravāla Benchmark N = 71 via k = +2 Lift (59,7) → (3480,413) (17th Case)
theorem bhaskara_cakravala_71 :
    ((59 : Int) ^ 2 - 71 * 7 ^ 2 = 2) ∧
    ((3480 : Int) ^ 2 - 71 * 413 ^ 2 = 1) := by
  decide

-- 137. Bhāskara II Cakravāla Benchmark N = 94 via k = +2 Lift (1464,151) → (2143295,221064) (18-Case Suite!)
theorem bhaskara_cakravala_94 :
    ((1464 : Int) ^ 2 - 94 * 151 ^ 2 = 2) ∧
    ((2143295 : Int) ^ 2 - 94 * 221064 ^ 2 = 1) := by
  decide

-- 138. Brahmagupta BSS 18.68 — Universal Pell k = +4 Odd-x Cubic Unit Lift
theorem brahmagupta_pell_k_plus4_odd_lift
    (N m y : Int) (h : (2 * m + 1) * (2 * m + 1) - N * (y * y) = 4) :
    ((2 * m + 1) * (2 * m * m + 2 * m - 1)) * ((2 * m + 1) * (2 * m * m + 2 * m - 1)) -
      N * ((y * (2 * m * (m + 1))) * (y * (2 * m * (m + 1)))) = 1 := by
  -- Let t = m * (m + 1), so (2m+1)^2 = 4t + 1, N*y^2 = 4t - 3, 2m^2+2m-1 = 2t - 1, 2m(m+1) = 2t!
  let t : Int := m * (m + 1)
  have ht1 : (2 * m + 1) * (2 * m + 1) = 4 * t + 1 := by
    change (2 * m + 1) * (2 * m + 1) = 4 * (m * (m + 1)) + 1
    simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one, Int.mul_assoc]
    have c1 : m * (2 * m) = 2 * (m * m) := by rw [← Int.mul_assoc, Int.mul_comm m 2, Int.mul_assoc]
    have c2 : 2 * (2 * (m * m)) = 4 * (m * m) := by rw [← Int.mul_assoc 2 2]; rfl
    rw [c1, c2]; omega
  have ht2 : 2 * m * m + 2 * m - 1 = 2 * t - 1 := by
    change 2 * m * m + 2 * m - 1 = 2 * (m * (m + 1)) - 1
    simp only [Int.mul_add, Int.mul_one, Int.mul_assoc]
  have hNy : N * (y * y) = 4 * t - 3 := by omega
  have hL : ((2 * m + 1) * (2 * t - 1)) * ((2 * m + 1) * (2 * t - 1)) =
      (4 * t + 1) * ((2 * t - 1) * (2 * t - 1)) := by
    have p : ((2 * m + 1) * (2 * t - 1)) * ((2 * m + 1) * (2 * t - 1)) =
        ((2 * m + 1) * (2 * m + 1)) * ((2 * t - 1) * (2 * t - 1)) := by
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc (2 * t - 1) (2 * m + 1), Int.mul_comm (2 * t - 1) (2 * m + 1),
        Int.mul_assoc (2 * m + 1) (2 * t - 1)]
    rw [p, ht1]
  have hR : N * ((y * (2 * t)) * (y * (2 * t))) = (4 * t - 3) * ((2 * t) * (2 * t)) := by
    have p : (y * (2 * t)) * (y * (2 * t)) = (y * y) * ((2 * t) * (2 * t)) := by
      rw [Int.mul_assoc y (2 * t), ← Int.mul_assoc (2 * t) y (2 * t), Int.mul_comm (2 * t) y,
        Int.mul_assoc y (2 * t) (2 * t), ← Int.mul_assoc y y]
    rw [p, ← Int.mul_assoc N (y * y), hNy]
  have ht3 : 2 * m * (m + 1) = 2 * t := Int.mul_assoc 2 m (m + 1)
  rw [ht2, ht3, hL, hR]
  have s1 : (2 * t - 1) * (2 * t - 1) = 4 * (t * t) - 4 * t + 1 := by
    simp only [Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one, Int.mul_assoc]
    have e1 : t * (2 * t) = 2 * (t * t) := by rw [← Int.mul_assoc, Int.mul_comm t 2, Int.mul_assoc]
    have e2 : 2 * (2 * (t * t)) = 4 * (t * t) := by rw [← Int.mul_assoc 2 2]; rfl
    rw [e1, e2]; omega
  have s2 : (2 * t) * (2 * t) = 4 * (t * t) := by
    simp only [Int.mul_assoc]
    have e1 : t * (2 * t) = 2 * (t * t) := by rw [← Int.mul_assoc, Int.mul_comm t 2, Int.mul_assoc]
    have e2 : 2 * (2 * (t * t)) = 4 * (t * t) := by rw [← Int.mul_assoc 2 2]; rfl
    rw [e1, e2]
  rw [s1, s2]
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have e44 : t * (4 * (t * t)) = 4 * (t * (t * t)) := by rw [← Int.mul_assoc, Int.mul_comm t 4, Int.mul_assoc]
  have e4t : t * (4 * t) = 4 * (t * t) := by rw [← Int.mul_assoc, Int.mul_comm t 4, Int.mul_assoc]
  have e16 : 4 * (4 * (t * (t * t))) = 16 * (t * (t * t)) := by rw [← Int.mul_assoc 4 4]; rfl
  have e16b : 4 * (4 * (t * t)) = 16 * (t * t) := by rw [← Int.mul_assoc 4 4]; rfl
  have e12 : 3 * (4 * (t * t)) = 12 * (t * t) := by rw [← Int.mul_assoc 3 4]; rfl
  rw [e44, e4t, e16, e16b, e12]
  omega

-- 139. Āryabhaṭīya 2.32–33 — Kuṭṭaka Exact 5-Step Vallī Bézout Elimination
theorem aryabhata_kuttaka_five_step_lift
    (a b q1 r1 q2 r2 q3 r3 q4 r4 q5 r5 : Int)
    (h1 : a = b * q1 + r1)
    (h2 : b = r1 * q2 + r2)
    (h3 : r1 = r2 * q3 + r3)
    (h4 : r2 = r3 * q4 + r4)
    (h5 : r3 = r4 * q5 + r5) :
    r5 = (q2 * q3 * q4 * q5 + q2 * q3 + q2 * q5 + q4 * q5 + 1) * a -
      (q1 * q2 * q3 * q4 * q5 + q1 * q2 * q3 + q1 * q2 * q5 + q1 * q4 * q5 +
        q3 * q4 * q5 + q1 + q3 + q5) * b := by
  have hr1 : r1 = 1 * a - q1 * b := by rw [Int.one_mul, Int.mul_comm q1 b]; omega
  have hr2 : r2 = (q1 * q2 + 1) * b - q2 * a := by
    have e : r2 = b - r1 * q2 := by omega
    rw [e, hr1, Int.sub_mul, Int.one_mul, Int.add_mul, Int.one_mul, Int.mul_comm a q2]
    have m : q1 * b * q2 = q1 * q2 * b := by rw [Int.mul_assoc q1 b q2, Int.mul_comm b q2, ← Int.mul_assoc]
    rw [m]; omega
  have hr3 : r3 = (q2 * q3 + 1) * a - (q1 * q2 * q3 + q1 + q3) * b := by
    have e : r3 = r1 - r2 * q3 := by omega
    rw [e, hr1, hr2, Int.sub_mul]
    have m1 : (q1 * q2 + 1) * b * q3 = (q1 * q2 * q3 + q3) * b := by
      rw [Int.mul_assoc (q1 * q2 + 1) b q3, Int.mul_comm b q3, ← Int.mul_assoc, Int.add_mul, Int.one_mul]
    have m2 : q2 * a * q3 = q2 * q3 * a := by rw [Int.mul_assoc q2 a q3, Int.mul_comm a q3, ← Int.mul_assoc]
    rw [m1, m2]
    simp only [Int.add_mul, Int.one_mul]; omega
  have hr4 : r4 = (q1 * q2 * q3 * q4 + q1 * q2 + q1 * q4 + q3 * q4 + 1) * b -
      (q2 * q3 * q4 + q2 + q4) * a := by
    have e : r4 = r2 - r3 * q4 := by omega
    rw [e, hr2, hr3, Int.sub_mul]
    have m1 : (q2 * q3 + 1) * a * q4 = (q2 * q3 * q4 + q4) * a := by
      rw [Int.mul_assoc (q2 * q3 + 1) a q4, Int.mul_comm a q4, ← Int.mul_assoc, Int.add_mul, Int.one_mul]
    have m2 : (q1 * q2 * q3 + q1 + q3) * b * q4 = (q1 * q2 * q3 * q4 + q1 * q4 + q3 * q4) * b := by
      rw [Int.mul_assoc (q1 * q2 * q3 + q1 + q3) b q4, Int.mul_comm b q4, ← Int.mul_assoc]
      congr 1; simp only [Int.add_mul]
    rw [m1, m2]
    simp only [Int.add_mul, Int.one_mul]; omega
  have hr5 : r5 = r3 - r4 * q5 := by omega
  rw [hr5, hr3, hr4, Int.sub_mul]
  have m1 : (q1 * q2 * q3 * q4 + q1 * q2 + q1 * q4 + q3 * q4 + 1) * b * q5 =
      (q1 * q2 * q3 * q4 * q5 + q1 * q2 * q5 + q1 * q4 * q5 + q3 * q4 * q5 + q5) * b := by
    rw [Int.mul_assoc _ b q5, Int.mul_comm b q5, ← Int.mul_assoc]
    simp only [Int.add_mul, Int.one_mul]
  have m2 : (q2 * q3 * q4 + q2 + q4) * a * q5 = (q2 * q3 * q4 * q5 + q2 * q5 + q4 * q5) * a := by
    rw [Int.mul_assoc _ a q5, Int.mul_comm a q5, ← Int.mul_assoc]
    simp only [Int.add_mul]
  rw [m1, m2]
  simp only [Int.add_mul, Int.one_mul]
  omega

-- 140. Brahmagupta BSS 12.28 / Parameśvara — Orthodiagonal Cyclic Quadrilateral Dual Circumdiameter-Chord Law
theorem brahmagupta_orthodiagonal_circumdiameter_sum
    (u1 u2 v1 v2 : Int) (hpow : u1 * u2 = v1 * v2) :
    ((u1 + u2) * (u1 + u2) + (v1 - v2) * (v1 - v2) =
      (u1 * u1 + v1 * v1) + (u2 * u2 + v2 * v2)) ∧
    ((v1 + v2) * (v1 + v2) + (u1 - u2) * (u1 - u2) =
      (u1 * u1 + v2 * v2) + (u2 * u2 + v1 * v1)) := by
  constructor
  · simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    rw [Int.mul_comm u2 u1, Int.mul_comm v2 v1, hpow]; omega
  · simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    rw [Int.mul_comm u2 u1, Int.mul_comm v2 v1, hpow]; omega

-- 141. Nīlakaṇṭha Somayājī Tantrasaṅgraha — Octuple-Angle Norm Law c₈² + s₈² = (c² + s²)⁸ (1θ–8θ Tower!)
private theorem two_sq_norm12 (a b x y : Int) :
    (a * x - b * y) * (a * x - b * y) + (b * x + a * y) * (b * x + a * y) =
      (a * a + b * b) * (x * x + y * y) := by
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
  have h1 : a * x * (a * x) = a * a * (x * x) := by
    simp only [Int.mul_assoc]
    rw [← Int.mul_assoc x a x, Int.mul_comm x a, Int.mul_assoc a x x]
  have h2 : b * y * (b * y) = b * b * (y * y) := by
    simp only [Int.mul_assoc]
    rw [← Int.mul_assoc y b y, Int.mul_comm y b, Int.mul_assoc b y y]
  have h3 : b * x * (b * x) = b * b * (x * x) := by
    simp only [Int.mul_assoc]
    rw [← Int.mul_assoc x b x, Int.mul_comm x b, Int.mul_assoc b x x]
  have h4 : a * y * (a * y) = a * a * (y * y) := by
    simp only [Int.mul_assoc]
    rw [← Int.mul_assoc y a y, Int.mul_comm y a, Int.mul_assoc a y y]
  have h5 : b * y * (a * x) = a * x * (b * y) := Int.mul_comm _ _
  have h6 : b * x * (a * y) = a * x * (b * y) := by
    simp only [Int.mul_assoc]
    rw [Int.mul_comm b (x * (a * y)), ← Int.mul_assoc x a y, Int.mul_comm x a,
      Int.mul_assoc a x y, Int.mul_comm (a * (x * y)) b, ← Int.mul_assoc b a,
      Int.mul_comm b a, Int.mul_assoc a b, ← Int.mul_assoc b x y, Int.mul_comm b x, Int.mul_assoc x b y]
  have h7 : a * y * (b * x) = a * x * (b * y) := by
    rw [Int.mul_comm (a * y) (b * x), h6]
  rw [h1, h2, h3, h4, h5, h6, h7]
  omega

theorem nilakantha_octuple_angle_norm (c s : Int) :
    (c ^ 8 - 28 * c ^ 6 * s ^ 2 + 70 * c ^ 4 * s ^ 4 - 28 * c ^ 2 * s ^ 6 + s ^ 8) ^ 2 +
      (c * s * (8 * c ^ 6 - 56 * c ^ 4 * s ^ 2 + 56 * c ^ 2 * s ^ 4 - 8 * s ^ 6)) ^ 2 =
      (c ^ 2 + s ^ 2) ^ 8 := by
  let u := c * c
  let v := s * s
  let c2 := u - v
  let s2 := 2 * (c * s)
  let c4 := c2 * c2 - s2 * s2
  let s4 := 2 * (c2 * s2)
  have hc2 : c2 * c2 + s2 * s2 = (u + v) * (u + v) := by
    have h := two_sq_norm12 c s c s
    have e1 : c * c - s * s = c2 := rfl
    have e2 : s * c + c * s = s2 := by
      change s * c + c * s = 2 * (c * s)
      rw [Int.mul_comm s c]; omega
    rw [e1, e2] at h; exact h
  have hc4 : c4 * c4 + s4 * s4 = ((u + v) * (u + v)) * ((u + v) * (u + v)) := by
    have h := two_sq_norm12 c2 s2 c2 s2
    have e1 : c2 * c2 - s2 * s2 = c4 := rfl
    have e2 : s2 * c2 + c2 * s2 = s4 := by
      change s2 * c2 + c2 * s2 = 2 * (c2 * s2)
      rw [Int.mul_comm s2 c2]; omega
    rw [e1, e2, hc2] at h; exact h
  have hnorm8 : (c4 * c4 - s4 * s4) * (c4 * c4 - s4 * s4) +
      (2 * (c4 * s4)) * (2 * (c4 * s4)) = (u + v) ^ 8 := by
    have h := two_sq_norm12 c4 s4 c4 s4
    have e2 : s4 * c4 + c4 * s4 = 2 * (c4 * s4) := by rw [Int.mul_comm s4 c4]; omega
    rw [e2, hc4] at h
    rw [h]
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have hs2sq : s2 * s2 = 4 * (u * v) := by
    change (2 * (c * s)) * (2 * (c * s)) = 4 * ((c * c) * (s * s))
    have t1 : (c * s) * (c * s) = (c * c) * (s * s) := by
      simp only [Int.mul_assoc]; rw [← Int.mul_assoc s c s, Int.mul_comm s c, Int.mul_assoc c s s]
    rw [Int.mul_assoc 2 (c * s), ← Int.mul_assoc (c * s) 2 (c * s), Int.mul_comm (c * s) 2,
      Int.mul_assoc 2 (c * s) (c * s), ← Int.mul_assoc 2 2, t1]; rfl
  have hc4_uv : c4 = u * u - 6 * (u * v) + v * v := by
    change (u - v) * (u - v) - s2 * s2 = u * u - 6 * (u * v) + v * v
    rw [hs2sq]
    simp only [Int.sub_mul, Int.mul_sub]
    rw [Int.mul_comm v u]; omega
  have hs4_uv : s4 = 4 * (c * s) * (u - v) := by
    change 2 * ((u - v) * (2 * (c * s))) = 4 * (c * s) * (u - v)
    rw [← Int.mul_assoc (u - v) 2 (c * s), Int.mul_comm (u - v) 2, Int.mul_assoc 2 (u - v) (c * s),
      ← Int.mul_assoc 2 2, Int.mul_comm (u - v) (c * s), ← Int.mul_assoc (2 * 2) (c * s) (u - v)]; rfl
  have hs4sq : s4 * s4 = 16 * (u * v) * ((u - v) * (u - v)) := by
    rw [hs4_uv]
    have p1 : (4 * (c * s) * (u - v)) * (4 * (c * s) * (u - v)) =
        ((4 * (c * s)) * (4 * (c * s))) * ((u - v) * (u - v)) := by
      rw [Int.mul_assoc (4 * (c * s)) (u - v), ← Int.mul_assoc (u - v) (4 * (c * s)),
        Int.mul_comm (u - v) (4 * (c * s)), Int.mul_assoc (4 * (c * s)) (u - v),
        ← Int.mul_assoc (4 * (c * s)) (4 * (c * s))]
    have p2 : (4 * (c * s)) * (4 * (c * s)) = 16 * (u * v) := by
      change (4 * (c * s)) * (4 * (c * s)) = 16 * ((c * c) * (s * s))
      have t1 : (c * s) * (c * s) = (c * c) * (s * s) := by
        simp only [Int.mul_assoc]; rw [← Int.mul_assoc s c s, Int.mul_comm s c, Int.mul_assoc c s s]
      rw [Int.mul_assoc 4 (c * s), ← Int.mul_assoc (c * s) 4 (c * s), Int.mul_comm (c * s) 4,
        Int.mul_assoc 4 (c * s) (c * s), ← Int.mul_assoc 4 4, t1]; rfl
    rw [p1, p2]
  -- Now reduce c4*c4 - s4*s4 and 2*(c4*s4) in terms of u, v (pure degree 4!)
  let u2 := u * u
  let u3 := u * u2
  let u4 := u * u3
  let v2 := v * v
  let v3 := v * v2
  let v4 := v * v3
  have hc8_eq : c4 * c4 - s4 * s4 =
      u4 - 28 * (u3 * v) + 70 * (u2 * v2) - 28 * (u * v3) + v4 := by
    rw [hc4_uv, hs4sq]
    have hsq1 : (u * u - 6 * (u * v) + v * v) * (u * u - 6 * (u * v) + v * v) =
        u4 - 12 * (u3 * v) + 38 * (u2 * v2) - 12 * (u * v3) + v4 := by
      simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
      have a1 : u * u * (u * u) = u4 := by change u * u * (u * u) = u * (u * (u * u)); simp only [Int.mul_assoc]
      have a2 : v * v * (v * v) = v4 := by change v * v * (v * v) = v * (v * (v * v)); simp only [Int.mul_assoc]
      have a3 : u * u * (v * v) = u2 * v2 := rfl
      have a4 : v * v * (u * u) = u2 * v2 := Int.mul_comm (v * v) (u * u)
      have a5 : u * u * (6 * (u * v)) = 6 * (u3 * v) := by
        rw [← Int.mul_assoc (u * u) 6, Int.mul_comm (u * u) 6, Int.mul_assoc 6]
        change 6 * (u * u * (u * v)) = 6 * (u * (u * u) * v); simp only [Int.mul_assoc]
      have a6 : 6 * (u * v) * (u * u) = 6 * (u3 * v) := by rw [Int.mul_comm (6 * (u * v)) (u * u), a5]
      have a7 : 6 * (u * v) * (6 * (u * v)) = 36 * (u2 * v2) := by
        have p : (u * v) * (u * v) = u2 * v2 := by
          change (u * v) * (u * v) = (u * u) * (v * v)
          simp only [Int.mul_assoc]; rw [← Int.mul_assoc v u v, Int.mul_comm v u, Int.mul_assoc u v v]
        rw [Int.mul_assoc 6 (u * v), ← Int.mul_assoc (u * v) 6, Int.mul_comm (u * v) 6,
          Int.mul_assoc 6 (u * v), ← Int.mul_assoc 6 6, p]; rfl
      have a8 : v * v * (6 * (u * v)) = 6 * (u * v3) := by
        rw [← Int.mul_assoc (v * v) 6, Int.mul_comm (v * v) 6, Int.mul_assoc 6]
        change 6 * (v * v * (u * v)) = 6 * (u * (v * (v * v)))
        congr 1
        rw [Int.mul_comm (v * v) (u * v), Int.mul_assoc u v (v * v)]
      have a9 : 6 * (u * v) * (v * v) = 6 * (u * v3) := by rw [Int.mul_comm (6 * (u * v)) (v * v), a8]
      rw [a1, a2, a3, a4, a5, a6, a7, a8, a9]; omega
    have hsq2 : 16 * (u * v) * ((u - v) * (u - v)) =
        16 * (u3 * v) - 32 * (u2 * v2) + 16 * (u * v3) := by
      have d : (u - v) * (u - v) = u2 - 2 * (u * v) + v2 := by
        simp only [Int.sub_mul, Int.mul_sub]; rw [Int.mul_comm v u]; omega
      rw [d]
      simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
      have b1 : 16 * (u * v) * u2 = 16 * (u3 * v) := by
        rw [Int.mul_assoc 16 (u * v) u2]
        congr 1; change u * v * (u * u) = u * (u * u) * v
        rw [Int.mul_comm (u * v) (u * u), ← Int.mul_assoc (u * u) u v, Int.mul_assoc u u u]
      have b2 : 16 * (u * v) * (2 * (u * v)) = 32 * (u2 * v2) := by
        have p : (u * v) * (u * v) = u2 * v2 := by
          change (u * v) * (u * v) = (u * u) * (v * v)
          simp only [Int.mul_assoc]; rw [← Int.mul_assoc v u v, Int.mul_comm v u, Int.mul_assoc u v v]
        rw [Int.mul_assoc 16 (u * v), ← Int.mul_assoc (u * v) 2, Int.mul_comm (u * v) 2,
          Int.mul_assoc 2 (u * v), ← Int.mul_assoc 16 2, p]; rfl
      have b3 : 16 * (u * v) * v2 = 16 * (u * v3) := by
        rw [Int.mul_assoc 16 (u * v) v2]
        congr 1; change u * v * (v * v) = u * (v * (v * v)); rw [Int.mul_assoc u v (v * v)]
      rw [b1, b2, b3]
    rw [hsq1, hsq2]; omega
  have hs8_eq : 2 * (c4 * s4) =
      c * s * (8 * u3 - 56 * (u2 * v) + 56 * (u * v2) - 8 * v3) := by
    rw [hc4_uv, hs4_uv]
    have hfac : 2 * ((u * u - 6 * (u * v) + v * v) * (4 * (c * s) * (u - v))) =
        c * s * (8 * ((u * u - 6 * (u * v) + v * v) * (u - v))) := by
      have p : (u * u - 6 * (u * v) + v * v) * (4 * (c * s) * (u - v)) =
          4 * (c * s) * ((u * u - 6 * (u * v) + v * v) * (u - v)) := by
        rw [Int.mul_comm (u * u - 6 * (u * v) + v * v) (4 * (c * s) * (u - v)),
          Int.mul_assoc (4 * (c * s)) (u - v), Int.mul_comm (u - v)]
      rw [p, ← Int.mul_assoc 2 (4 * (c * s)), ← Int.mul_assoc 2 4 (c * s)]
      have t : 2 * 4 * (c * s) * ((u * u - 6 * (u * v) + v * v) * (u - v)) =
          c * s * (8 * ((u * u - 6 * (u * v) + v * v) * (u - v))) := by
        rw [Int.mul_comm (2 * 4) (c * s), Int.mul_assoc (c * s)]; rfl
      exact t
    rw [hfac]; congr 1
    have hpoly : (u * u - 6 * (u * v) + v * v) * (u - v) =
        u3 - 7 * (u2 * v) + 7 * (u * v2) - v3 := by
      simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
      have a0 : u * u * v = u2 * v := rfl
      have a1 : u * u * u = u3 := by change u * u * u = u * (u * u); rw [Int.mul_assoc]
      have a2 : v * v * v = v3 := by change v * v * v = v * (v * v); rw [Int.mul_assoc]
      have a3 : 6 * (u * v) * u = 6 * (u2 * v) := by
        rw [Int.mul_assoc 6 (u * v) u]
        congr 1; change u * v * u = u * u * v
        rw [Int.mul_assoc u v u, Int.mul_comm v u, ← Int.mul_assoc u u v]
      have a4 : 6 * (u * v) * v = 6 * (u * v2) := by
        rw [Int.mul_assoc 6 (u * v) v]; congr 1; exact Int.mul_assoc u v v
      have a5 : v * v * u = u * v2 := Int.mul_comm (v * v) u
      rw [a0, a1, a2, a3, a4, a5]; omega
    rw [hpoly]
    simp only [Int.mul_add, Int.mul_sub]
    have h87a : 8 * (7 * (u2 * v)) = 56 * (u2 * v) := by rw [← Int.mul_assoc 8 7]; rfl
    have h87b : 8 * (7 * (u * v2)) = 56 * (u * v2) := by rw [← Int.mul_assoc 8 7]; rfl
    rw [h87a, h87b]
  -- Convert powers of c, s into u, v
  have h2u : c ^ 2 = u := by change c ^ 2 = c * c; simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
  have h2v : s ^ 2 = v := by change s ^ 2 = s * s; simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
  have h4u : c ^ 4 = u2 := by change c ^ 4 = (c * c) * (c * c); simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have h4v : s ^ 4 = v2 := by change s ^ 4 = (s * s) * (s * s); simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have h6u : c ^ 6 = u3 := by change c ^ 6 = (c * c) * ((c * c) * (c * c)); simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have h6v : s ^ 6 = v3 := by change s ^ 6 = (s * s) * ((s * s) * (s * s)); simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have h8u : c ^ 8 = u4 := by change c ^ 8 = (c * c) * ((c * c) * ((c * c) * (c * c))); simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have h8v : s ^ 8 = v4 := by change s ^ 8 = (s * s) * ((s * s) * ((s * s) * (s * s))); simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  rw [Int.mul_assoc 28 (c ^ 6) (s ^ 2), Int.mul_assoc 70 (c ^ 4) (s ^ 4), Int.mul_assoc 28 (c ^ 2) (s ^ 6),
    Int.mul_assoc 56 (c ^ 4) (s ^ 2), Int.mul_assoc 56 (c ^ 2) (s ^ 4),
    h8u, h8v, h6u, h6v, h4u, h4v, h2u, h2v, ← hc8_eq, ← hs8_eq]
  have hsq : ∀ x : Int, x ^ 2 = x * x := by intro x; simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
  rw [hsq (c4 * c4 - s4 * s4), hsq (2 * (c4 * s4))]
  exact hnorm8

-- 142. Jyeṣṭhadeva Yuktibhāṣā Ch. 6 — Exact 9th-Power Sum 20·∑k⁹ (Continuous ∑k¹..∑k⁹ Ladder!)
def ninthSumZ : Nat → Int
  | 0 => 0
  | k + 1 => ninthSumZ k + ((k : Int) + 1) ^ 9

private theorem pow_add_one_eq (m : Int) :
    let m2 := m * m; let m3 := m * m2; let m4 := m * m3
    let m5 := m * m4; let m6 := m * m5; let m7 := m * m6
    ((m + 1) ^ 2 = m2 + 2 * m + 1) ∧
    ((m + 1) ^ 3 = m3 + 3 * m2 + 3 * m + 1) ∧
    ((m + 1) ^ 4 = m4 + 4 * m3 + 6 * m2 + 4 * m + 1) ∧
    ((m + 1) ^ 7 = m7 + 7 * m6 + 21 * m5 + 35 * m4 + 35 * m3 + 21 * m2 + 7 * m + 1) := by
  let m2 := m * m; let m3 := m * m2; let m4 := m * m3
  let m5 := m * m4; let m6 := m * m5; let m7 := m * m6
  have h2 : (m + 1) ^ 2 = m2 + 2 * m + 1 := by
    change (m + 1) ^ 2 = m * m + 2 * m + 1
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add]; omega
  have h3 : (m + 1) ^ 3 = m3 + 3 * m2 + 3 * m + 1 := by
    change (m + 1) ^ 3 = m * (m * m) + 3 * (m * m) + 3 * m + 1
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]; omega
  have h4 : (m + 1) ^ 4 = m4 + 4 * m3 + 6 * m2 + 4 * m + 1 := by
    change (m + 1) ^ 4 = m * (m * (m * m)) + 4 * (m * (m * m)) + 6 * (m * m) + 4 * m + 1
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]; omega
  have h7 : (m + 1) ^ 7 = m7 + 7 * m6 + 21 * m5 + 35 * m4 + 35 * m3 + 21 * m2 + 7 * m + 1 := by
    have spl : (m + 1) ^ 7 = (m + 1) ^ 4 * (m + 1) ^ 3 := by
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
    rw [spl, h4, h3]
    have q43 : m4 * m3 = m7 := by change (m * (m * (m * m))) * (m * (m * m)) = m * (m * (m * (m * (m * (m * m))))); simp only [Int.mul_assoc]
    have q42 : m4 * m2 = m6 := by change (m * (m * (m * m))) * (m * m) = m * (m * (m * (m * (m * m)))); simp only [Int.mul_assoc]
    have q41 : m4 * m = m5 := by change (m * (m * (m * m))) * m = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
    have q33 : m3 * m3 = m6 := by change (m * (m * m)) * (m * (m * m)) = m * (m * (m * (m * (m * m)))); simp only [Int.mul_assoc]
    have q32 : m3 * m2 = m5 := by change (m * (m * m)) * (m * m) = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
    have q31 : m3 * m = m4 := by change (m * (m * m)) * m = m * (m * (m * m)); simp only [Int.mul_assoc]
    have q23 : m2 * m3 = m5 := by change (m * m) * (m * (m * m)) = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
    have q22 : m2 * m2 = m4 := by change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
    have q21 : m2 * m = m3 := by change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
    have q13 : m * m3 = m4 := rfl
    have q12 : m * m2 = m3 := rfl
    have q11 : m * m = m2 := rfl
    simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
    have a1 : m4 * (3 * m2) = 3 * m6 := by rw [← Int.mul_assoc, Int.mul_comm m4 3, Int.mul_assoc, q42]
    have a2 : m4 * (3 * m) = 3 * m5 := by rw [← Int.mul_assoc, Int.mul_comm m4 3, Int.mul_assoc, q41]
    have a3 : 4 * m3 * m3 = 4 * m6 := by rw [Int.mul_assoc 4, q33]
    have a4 : 4 * m3 * (3 * m2) = 12 * m5 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m3 3, Int.mul_comm m3 3, Int.mul_assoc 3, q32, ← Int.mul_assoc 4 3]; rfl
    have a5 : 4 * m3 * (3 * m) = 12 * m4 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m3 3, Int.mul_comm m3 3, Int.mul_assoc 3, q31, ← Int.mul_assoc 4 3]; rfl
    have a6 : 6 * m2 * m3 = 6 * m5 := by rw [Int.mul_assoc 6, q23]
    have a7 : 6 * m2 * (3 * m2) = 18 * m4 := by rw [Int.mul_assoc 6, ← Int.mul_assoc m2 3, Int.mul_comm m2 3, Int.mul_assoc 3, q22, ← Int.mul_assoc 6 3]; rfl
    have a8 : 6 * m2 * (3 * m) = 18 * m3 := by rw [Int.mul_assoc 6, ← Int.mul_assoc m2 3, Int.mul_comm m2 3, Int.mul_assoc 3, q21, ← Int.mul_assoc 6 3]; rfl
    have a9 : 4 * m * m3 = 4 * m4 := by rw [Int.mul_assoc 4, q13]
    have a10 : 4 * m * (3 * m2) = 12 * m3 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3, q12, ← Int.mul_assoc 4 3]; rfl
    have a11 : 4 * m * (3 * m) = 12 * m2 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3, q11, ← Int.mul_assoc 4 3]; rfl
    rw [q43, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11]; omega
  exact ⟨h2, h3, h4, h7⟩

private theorem ninth_step_poly (m : Int) :
    m ^ 2 * (m ^ 2 + m - 1) * (2 * m ^ 4 + 4 * m ^ 3 - m ^ 2 - 3 * m + 3) + 20 * (m + 1) ^ 7 =
      (m + 2) ^ 2 * ((m + 1) ^ 2 + (m + 1) - 1) *
        (2 * (m + 1) ^ 4 + 4 * (m + 1) ^ 3 - (m + 1) ^ 2 - 3 * (m + 1) + 3) := by
  let m2 := m * m; let m3 := m * m2; let m4 := m * m3
  let m5 := m * m4; let m6 := m * m5; let m7 := m * m6; let m8 := m * m7
  have hp := pow_add_one_eq m
  have hp2 : (m + 1) ^ 2 = m2 + 2 * m + 1 := hp.1
  have hp3 : (m + 1) ^ 3 = m3 + 3 * m2 + 3 * m + 1 := hp.2.1
  have hp4 : (m + 1) ^ 4 = m4 + 4 * m3 + 6 * m2 + 4 * m + 1 := hp.2.2.1
  have hp7 : (m + 1) ^ 7 = m7 + 7 * m6 + 21 * m5 + 35 * m4 + 35 * m3 + 21 * m2 + 7 * m + 1 := hp.2.2.2
  have hm2 : m ^ 2 = m2 := by change m ^ 2 = m * m; simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
  have hm3 : m ^ 3 = m3 := by change m ^ 3 = m * (m * m); simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have hm4 : m ^ 4 = m4 := by change m ^ 4 = m * (m * (m * m)); simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have h2m2 : (m + 2) ^ 2 = m2 + 4 * m + 4 := by
    change (m + 2) ^ 2 = m * m + 4 * m + 4
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add]
    rw [Int.mul_comm m 2]; omega
  -- Power multiplication table
  have q44 : m4 * m4 = m8 := by change (m * (m * (m * m))) * (m * (m * (m * m))) = m * (m * (m * (m * (m * (m * (m * m)))))); simp only [Int.mul_assoc]
  have q43 : m4 * m3 = m7 := by change (m * (m * (m * m))) * (m * (m * m)) = m * (m * (m * (m * (m * (m * m))))); simp only [Int.mul_assoc]
  have q42 : m4 * m2 = m6 := by change (m * (m * (m * m))) * (m * m) = m * (m * (m * (m * (m * m)))); simp only [Int.mul_assoc]
  have q41 : m4 * m = m5 := by change (m * (m * (m * m))) * m = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
  have q34 : m3 * m4 = m7 := by rw [Int.mul_comm m3 m4, q43]
  have q33 : m3 * m3 = m6 := by change (m * (m * m)) * (m * (m * m)) = m * (m * (m * (m * (m * m)))); simp only [Int.mul_assoc]
  have q32 : m3 * m2 = m5 := by change (m * (m * m)) * (m * m) = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
  have q31 : m3 * m = m4 := by change (m * (m * m)) * m = m * (m * (m * m)); simp only [Int.mul_assoc]
  have q24 : m2 * m4 = m6 := by rw [Int.mul_comm m2 m4, q42]
  have q23 : m2 * m3 = m5 := by rw [Int.mul_comm m2 m3, q32]
  have q22 : m2 * m2 = m4 := by change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
  have q21 : m2 * m = m3 := by change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
  have q14 : m * m4 = m5 := rfl
  have q13 : m * m3 = m4 := rfl
  have q12 : m * m2 = m3 := rfl
  have q11 : m * m = m2 := rfl
  -- Helper: expand (a4*m4 + a3*m3 + a2*m2 + a1*m + a0) * (b4*m4 + b3*m3 + b2*m2 + b1*m + b0)
  have hL : m ^ 2 * (m ^ 2 + m - 1) * (2 * m ^ 4 + 4 * m ^ 3 - m ^ 2 - 3 * m + 3) =
      2 * m8 + 6 * m7 + m6 - 8 * m5 + m4 + 6 * m3 - 3 * m2 := by
    rw [hm2, hm3, hm4]
    have f1 : m2 * (m2 + m - 1) = m4 + m3 - m2 := by
      simp only [Int.mul_add, Int.mul_sub, Int.mul_one, q22, q21]
    rw [f1]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have r1 : m4 * (2 * m4) = 2 * m8 := by rw [← Int.mul_assoc, Int.mul_comm m4 2, Int.mul_assoc, q44]
    have r2 : m4 * (4 * m3) = 4 * m7 := by rw [← Int.mul_assoc, Int.mul_comm m4 4, Int.mul_assoc, q43]
    have r3 : m4 * (3 * m) = 3 * m5 := by rw [← Int.mul_assoc, Int.mul_comm m4 3, Int.mul_assoc, q41]
    have r4 : m4 * 3 = 3 * m4 := Int.mul_comm m4 3
    have r5 : m3 * (2 * m4) = 2 * m7 := by rw [← Int.mul_assoc, Int.mul_comm m3 2, Int.mul_assoc, q34]
    have r6 : m3 * (4 * m3) = 4 * m6 := by rw [← Int.mul_assoc, Int.mul_comm m3 4, Int.mul_assoc, q33]
    have r7 : m3 * (3 * m) = 3 * m4 := by rw [← Int.mul_assoc, Int.mul_comm m3 3, Int.mul_assoc, q31]
    have r8 : m3 * 3 = 3 * m3 := Int.mul_comm m3 3
    have r9 : m2 * (2 * m4) = 2 * m6 := by rw [← Int.mul_assoc, Int.mul_comm m2 2, Int.mul_assoc, q24]
    have r10 : m2 * (4 * m3) = 4 * m5 := by rw [← Int.mul_assoc, Int.mul_comm m2 4, Int.mul_assoc, q23]
    have r11 : m2 * (3 * m) = 3 * m3 := by rw [← Int.mul_assoc, Int.mul_comm m2 3, Int.mul_assoc, q21]
    have r12 : m2 * 3 = 3 * m2 := Int.mul_comm m2 3
    rw [r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, q42, q32, q22]; omega
  have hR : (m + 2) ^ 2 * ((m + 1) ^ 2 + (m + 1) - 1) *
      (2 * (m + 1) ^ 4 + 4 * (m + 1) ^ 3 - (m + 1) ^ 2 - 3 * (m + 1) + 3) =
      2 * m8 + 26 * m7 + 141 * m6 + 412 * m5 + 701 * m4 + 706 * m3 + 417 * m2 + 140 * m + 20 := by
    rw [h2m2, hp2, hp3, hp4]
    have g1 : (m2 + 4 * m + 4) * (m2 + 2 * m + 1 + (m + 1) - 1) =
        m4 + 7 * m3 + 17 * m2 + 16 * m + 4 := by
      have c : m2 + 2 * m + 1 + (m + 1) - 1 = m2 + 3 * m + 1 := by omega
      rw [c]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have b1 : m2 * (3 * m) = 3 * m3 := by rw [← Int.mul_assoc, Int.mul_comm m2 3, Int.mul_assoc, q21]
      have b2 : 4 * m * m2 = 4 * m3 := by rw [Int.mul_assoc 4, q12]
      have b3 : 4 * m * (3 * m) = 12 * m2 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3, q11, ← Int.mul_assoc 4 3]; rfl
      have b4 : 4 * (3 * m) = 12 * m := by rw [← Int.mul_assoc 4 3]; rfl
      rw [q22, b1, b2, b3, b4]; omega
    have g2 : 2 * (m4 + 4 * m3 + 6 * m2 + 4 * m + 1) + 4 * (m3 + 3 * m2 + 3 * m + 1) -
        (m2 + 2 * m + 1) - 3 * (m + 1) + 3 =
        2 * m4 + 12 * m3 + 23 * m2 + 15 * m + 5 := by
      simp only [Int.mul_add, Int.mul_one, ← Int.mul_assoc]; omega
    rw [g1, g2]
    simp only [Int.add_mul, Int.mul_add]
    have t1 : m4 * (2 * m4) = 2 * m8 := by rw [← Int.mul_assoc, Int.mul_comm m4 2, Int.mul_assoc, q44]
    have t2 : m4 * (12 * m3) = 12 * m7 := by rw [← Int.mul_assoc, Int.mul_comm m4 12, Int.mul_assoc, q43]
    have t3 : m4 * (23 * m2) = 23 * m6 := by rw [← Int.mul_assoc, Int.mul_comm m4 23, Int.mul_assoc, q42]
    have t4 : m4 * (15 * m) = 15 * m5 := by rw [← Int.mul_assoc, Int.mul_comm m4 15, Int.mul_assoc, q41]
    have t5 : m4 * 5 = 5 * m4 := Int.mul_comm m4 5
    have t6 : 7 * m3 * (2 * m4) = 14 * m7 := by rw [Int.mul_assoc 7, ← Int.mul_assoc m3 2, Int.mul_comm m3 2, Int.mul_assoc 2, q34, ← Int.mul_assoc 7 2]; rfl
    have t7 : 7 * m3 * (12 * m3) = 84 * m6 := by rw [Int.mul_assoc 7, ← Int.mul_assoc m3 12, Int.mul_comm m3 12, Int.mul_assoc 12, q33, ← Int.mul_assoc 7 12]; rfl
    have t8 : 7 * m3 * (23 * m2) = 161 * m5 := by rw [Int.mul_assoc 7, ← Int.mul_assoc m3 23, Int.mul_comm m3 23, Int.mul_assoc 23, q32, ← Int.mul_assoc 7 23]; rfl
    have t9 : 7 * m3 * (15 * m) = 105 * m4 := by rw [Int.mul_assoc 7, ← Int.mul_assoc m3 15, Int.mul_comm m3 15, Int.mul_assoc 15, q31, ← Int.mul_assoc 7 15]; rfl
    have t10 : 7 * m3 * 5 = 35 * m3 := by rw [Int.mul_comm (7 * m3) 5, ← Int.mul_assoc 5 7]; rfl
    have t11 : 17 * m2 * (2 * m4) = 34 * m6 := by rw [Int.mul_assoc 17, ← Int.mul_assoc m2 2, Int.mul_comm m2 2, Int.mul_assoc 2, q24, ← Int.mul_assoc 17 2]; rfl
    have t12 : 17 * m2 * (12 * m3) = 204 * m5 := by rw [Int.mul_assoc 17, ← Int.mul_assoc m2 12, Int.mul_comm m2 12, Int.mul_assoc 12, q23, ← Int.mul_assoc 17 12]; rfl
    have t13 : 17 * m2 * (23 * m2) = 391 * m4 := by rw [Int.mul_assoc 17, ← Int.mul_assoc m2 23, Int.mul_comm m2 23, Int.mul_assoc 23, q22, ← Int.mul_assoc 17 23]; rfl
    have t14 : 17 * m2 * (15 * m) = 255 * m3 := by rw [Int.mul_assoc 17, ← Int.mul_assoc m2 15, Int.mul_comm m2 15, Int.mul_assoc 15, q21, ← Int.mul_assoc 17 15]; rfl
    have t15 : 17 * m2 * 5 = 85 * m2 := by rw [Int.mul_comm (17 * m2) 5, ← Int.mul_assoc 5 17]; rfl
    have t16 : 16 * m * (2 * m4) = 32 * m5 := by rw [Int.mul_assoc 16, ← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2, q14, ← Int.mul_assoc 16 2]; rfl
    have t17 : 16 * m * (12 * m3) = 192 * m4 := by rw [Int.mul_assoc 16, ← Int.mul_assoc m 12, Int.mul_comm m 12, Int.mul_assoc 12, q13, ← Int.mul_assoc 16 12]; rfl
    have t18 : 16 * m * (23 * m2) = 368 * m3 := by rw [Int.mul_assoc 16, ← Int.mul_assoc m 23, Int.mul_comm m 23, Int.mul_assoc 23, q12, ← Int.mul_assoc 16 23]; rfl
    have t19 : 16 * m * (15 * m) = 240 * m2 := by rw [Int.mul_assoc 16, ← Int.mul_assoc m 15, Int.mul_comm m 15, Int.mul_assoc 15, q11, ← Int.mul_assoc 16 15]; rfl
    have t20 : 16 * m * 5 = 80 * m := by rw [Int.mul_comm (16 * m) 5, ← Int.mul_assoc 5 16]; rfl
    have t21 : 4 * (2 * m4) = 8 * m4 := by rw [← Int.mul_assoc 4 2]; rfl
    have t22 : 4 * (12 * m3) = 48 * m3 := by rw [← Int.mul_assoc 4 12]; rfl
    have t23 : 4 * (23 * m2) = 92 * m2 := by rw [← Int.mul_assoc 4 23]; rfl
    have t24 : 4 * (15 * m) = 60 * m := by rw [← Int.mul_assoc 4 15]; rfl
    rw [t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t11, t12, t13, t14, t15, t16, t17, t18, t19, t20, t21, t22, t23, t24]
    omega
  rw [hL, hR, hp7]
  simp only [Int.mul_add, Int.mul_one, ← Int.mul_assoc]
  omega

theorem jyesthadeva_sum_ninth_powers (n : Nat) :
    let z : Int := (n : Int)
    20 * ninthSumZ n =
      z ^ 2 * (z + 1) ^ 2 * (z ^ 2 + z - 1) *
        (2 * z ^ 4 + 4 * z ^ 3 - z ^ 2 - 3 * z + 3) := by
  induction n with
  | zero => decide
  | succ k ih =>
    dsimp only at ih ⊢
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [ninthSumZ, Int.mul_add, ih, hcast]
    let m : Int := (k : Int)
    have hpow9 : (m + 1) ^ 9 = (m + 1) ^ 2 * (m + 1) ^ 7 := by
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
    have hstep := ninth_step_poly m
    have e2 : m + 1 + 1 = m + 2 := by omega
    change m ^ 2 * (m + 1) ^ 2 * (m ^ 2 + m - 1) * (2 * m ^ 4 + 4 * m ^ 3 - m ^ 2 - 3 * m + 3) +
        20 * (m + 1) ^ 9 =
      (m + 1) ^ 2 * (m + 1 + 1) ^ 2 * ((m + 1) ^ 2 + (m + 1) - 1) *
        (2 * (m + 1) ^ 4 + 4 * (m + 1) ^ 3 - (m + 1) ^ 2 - 3 * (m + 1) + 3)
    rw [e2, hpow9]
    have hLfac :
        m ^ 2 * (m + 1) ^ 2 * (m ^ 2 + m - 1) * (2 * m ^ 4 + 4 * m ^ 3 - m ^ 2 - 3 * m + 3) +
          20 * ((m + 1) ^ 2 * (m + 1) ^ 7) =
        (m + 1) ^ 2 *
          (m ^ 2 * (m ^ 2 + m - 1) * (2 * m ^ 4 + 4 * m ^ 3 - m ^ 2 - 3 * m + 3) +
            20 * (m + 1) ^ 7) := by
      rw [Int.mul_add ((m + 1) ^ 2)]
      congr 1
      · rw [Int.mul_comm (m ^ 2) ((m + 1) ^ 2), Int.mul_assoc ((m + 1) ^ 2) (m ^ 2),
          Int.mul_assoc ((m + 1) ^ 2) (m ^ 2 * (m ^ 2 + m - 1))]
      · rw [← Int.mul_assoc 20 ((m + 1) ^ 2), Int.mul_comm 20 ((m + 1) ^ 2), Int.mul_assoc ((m + 1) ^ 2)]
    have hRfac :
        (m + 1) ^ 2 * (m + 2) ^ 2 * ((m + 1) ^ 2 + (m + 1) - 1) *
          (2 * (m + 1) ^ 4 + 4 * (m + 1) ^ 3 - (m + 1) ^ 2 - 3 * (m + 1) + 3) =
        (m + 1) ^ 2 *
          ((m + 2) ^ 2 * ((m + 1) ^ 2 + (m + 1) - 1) *
            (2 * (m + 1) ^ 4 + 4 * (m + 1) ^ 3 - (m + 1) ^ 2 - 3 * (m + 1) + 3)) := by
      simp only [Int.mul_assoc]
    rw [hLfac, hRfac, hstep]

-- 143. Virahāṅka / Nārāyaṇa — Triple-Index Cubic Fibonacci Identity F(n+2)³ + F(n+1)³ - F(n)³ = F(3n+3)
def vFib12 : Nat → Int
  | 0 => 0
  | 1 => 1
  | k + 2 => vFib12 (k + 1) + vFib12 k

private theorem vFib12_add (m n : Nat) :
    vFib12 (m + n + 1) = vFib12 (m + 1) * vFib12 (n + 1) + vFib12 m * vFib12 n := by
  induction n generalizing m with
  | zero => simp [vFib12]
  | succ k ih =>
    have h1 : m + (k + 1) + 1 = (m + 1) + k + 1 := by omega
    rw [h1, ih (m + 1)]
    change vFib12 (m + 2) * vFib12 (k + 1) + vFib12 (m + 1) * vFib12 k =
      vFib12 (m + 1) * vFib12 (k + 2) + vFib12 m * vFib12 (k + 1)
    rw [vFib12, vFib12]
    simp only [Int.add_mul, Int.mul_add]; omega

theorem virahanka_triple_index_cube_sum (n : Nat) :
    vFib12 (n + 2) * vFib12 (n + 2) * vFib12 (n + 2) +
      vFib12 (n + 1) * vFib12 (n + 1) * vFib12 (n + 1) -
      vFib12 n * vFib12 n * vFib12 n = vFib12 (3 * n + 3) := by
  have hidx1 : 3 * n + 3 = (2 * n + 2) + n + 1 := by omega
  have hidx2 : 2 * n + 2 + 1 = (n + 1) + (n + 1) + 1 := by omega
  have hidx3 : 2 * n + 2 = (n + 1) + n + 1 := by omega
  rw [hidx1, vFib12_add (2 * n + 2) n, hidx2, vFib12_add (n + 1) (n + 1), hidx3, vFib12_add (n + 1) n]
  have hf2 : vFib12 (n + 2) = vFib12 (n + 1) + vFib12 n := rfl
  rw [hf2]
  let a := vFib12 (n + 1)
  let b := vFib12 n
  change (a + b) * (a + b) * (a + b) + a * a * a - b * b * b =
    ((a + b) * (a + b) + a * a) * a + ((a + b) * a + a * b) * b
  simp only [Int.add_mul, Int.mul_add, Int.mul_assoc]
  have c1 : b * (a * a) = a * (a * b) := by rw [Int.mul_comm b (a * a), Int.mul_assoc a]
  have c2 : b * (a * b) = a * (b * b) := by rw [← Int.mul_assoc b a b, Int.mul_comm b a, Int.mul_assoc a b b]
  have c3 : a * (b * a) = a * (a * b) := by rw [Int.mul_comm b a]
  have c4 : b * (b * a) = a * (b * b) := by rw [← Int.mul_assoc b b a, Int.mul_comm (b * b) a]
  rw [c1, c2, c3, c4]; omega

-- 144. Virahāṅka / Hemacandra — Cumulative & Alternating-Sign Fibonacci Summation Laws (11-Theorem Library!)
def vFib12Alt : Nat → Int
  | 0 => 0
  | 1 => 1
  | k + 2 => vFib12Alt (k + 1) + vFib12Alt k

def fibSum12 : Nat → Int
  | 0 => vFib12Alt 0
  | k + 1 => fibSum12 k + vFib12Alt (k + 1)

def fibAltEvenSum12 : Nat → Int
  | 0 => vFib12Alt 2
  | k + 1 => fibAltEvenSum12 k - vFib12Alt (2 * k + 3) + vFib12Alt (2 * k + 4)

theorem virahanka_cumulative_and_alt_sum (n : Nat) :
    (fibSum12 n + 1 = vFib12Alt (n + 2)) ∧ (fibAltEvenSum12 n = vFib12Alt (2 * n + 1)) := by
  constructor
  · induction n with
    | zero => decide
    | succ k ih =>
      rw [fibSum12]
      have hstep : vFib12Alt (k + 1 + 2) = vFib12Alt (k + 2) + vFib12Alt (k + 1) := rfl
      omega
  · induction n with
    | zero => decide
    | succ k ih =>
      rw [fibAltEvenSum12, ih]
      have h1 : vFib12Alt (2 * k + 3) = vFib12Alt (2 * k + 2) + vFib12Alt (2 * k + 1) := rfl
      have h2 : vFib12Alt (2 * k + 4) = vFib12Alt (2 * k + 3) + vFib12Alt (2 * k + 2) := rfl
      have h3 : 2 * (k + 1) + 1 = 2 * k + 3 := by omega
      rw [h3]; omega

-- 145. Nārāyaṇa Paṇḍita Gaṇitakaumudī — Order-8 Falling-Octic Sum 9·∑k(k+1)..(k+7) (Orders 1–8!)
def fallOcticSum : Nat → Nat
  | 0 => 0
  | k + 1 =>
    fallOcticSum k +
      (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8)

theorem narayana_falling_octic_sum (n : Nat) :
    9 * fallOcticSum n =
      n * (n + 1) * (n + 2) * (n + 3) * (n + 4) * (n + 5) * (n + 6) * (n + 7) * (n + 8) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [fallOcticSum, Nat.mul_add, ih]
    let B := (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8)
    have hL : k * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) =
        k * B := by
      dsimp [B]; simp only [Nat.mul_assoc]
    have hR : (k + 1) * (k + 1 + 1) * (k + 1 + 2) * (k + 1 + 3) * (k + 1 + 4) *
        (k + 1 + 5) * (k + 1 + 6) * (k + 1 + 7) * (k + 1 + 8) = (k + 9) * B := by
      dsimp [B]
      have e2 : k + 1 + 1 = k + 2 := by omega
      have e3 : k + 1 + 2 = k + 3 := by omega
      have e4 : k + 1 + 3 = k + 4 := by omega
      have e5 : k + 1 + 4 = k + 5 := by omega
      have e6 : k + 1 + 5 = k + 6 := by omega
      have e7 : k + 1 + 6 = k + 7 := by omega
      have e8 : k + 1 + 7 = k + 8 := by omega
      have e9 : k + 1 + 8 = k + 9 := by omega
      rw [e2, e3, e4, e5, e6, e7, e8, e9, Nat.mul_comm _ (k + 9)]
    change k * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) +
        9 * B = (k + 1) * (k + 1 + 1) * (k + 1 + 2) * (k + 1 + 3) * (k + 1 + 4) *
        (k + 1 + 5) * (k + 1 + 6) * (k + 1 + 7) * (k + 1 + 8)
    rw [hL, hR, ← Nat.add_mul]

-- 146. Piṅgala Chandaḥśāstra — Meru-Prastāra Alternating Row & Weighted First-Moment Vanishing (10-Theorem Library!)
def meru12 : Nat → Nat → Int
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => meru12 n k + meru12 n (k + 1)

def altSign : Nat → Int
  | 0 => 1
  | k + 1 => -(altSign k)

def meruAltSum (n : Nat) : Nat → Int
  | 0 => meru12 n 0
  | k + 1 => meruAltSum n k + altSign (k + 1) * meru12 n (k + 1)

def meruAltWeightedSum (n : Nat) : Nat → Int
  | 0 => 0
  | k + 1 => meruAltWeightedSum n k + altSign (k + 1) * ((k + 1 : Int) * meru12 n (k + 1))

private theorem meru12_oob (n k : Nat) (h : n < k) : meru12 n k = 0 := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => omega
    | succ j => rfl
  | succ m ih =>
    cases k with
    | zero => omega
    | succ j =>
      rw [meru12, ih j (by omega), ih (j + 1) (by omega)]; rfl

private theorem meruAltSum_telescope (n k : Nat) :
    meruAltSum (n + 1) k = altSign k * meru12 n k := by
  induction k with
  | zero => simp [meruAltSum, meru12, altSign]
  | succ j ih =>
    rw [meruAltSum, ih, meru12, altSign]
    simp only [Int.mul_add, Int.neg_mul]; omega

private theorem meru12_absorb (n k : Nat) :
    ((k + 1 : Nat) : Int) * meru12 (n + 1) (k + 1) = ((n + 1 : Nat) : Int) * meru12 n k := by
  induction n generalizing k with
  | zero =>
    cases k with
    | zero => decide
    | succ j => simp [meru12, meru12_oob 0 (j + 1) (by omega)]
  | succ m ih =>
    cases k with
    | zero =>
      have h1 : meru12 (m + 1) 1 = (m + 1 : Int) := by
        clear ih
        induction m with
        | zero => decide
        | succ r ihr => rw [meru12, meru12, ihr]; omega
      have h2 : meru12 (m + 2) 1 = (m + 2 : Int) := by rw [meru12, meru12, h1]; omega
      rw [h2, meru12]; omega
    | succ j =>
      have hA := ih j
      have hB := ih (j + 1)
      have hrec1 : meru12 (m + 1 + 1) (j + 1 + 1) = meru12 (m + 1) (j + 1) + meru12 (m + 1) (j + 1 + 1) := rfl
      have hrec2 : meru12 (m + 1) (j + 1) = meru12 m j + meru12 m (j + 1) := rfl
      rw [hrec1, Int.mul_add]
      have e1 : ((j + 1 + 1 : Nat) : Int) * meru12 (m + 1) (j + 1) =
          meru12 (m + 1) (j + 1) + ((j + 1 : Nat) : Int) * meru12 (m + 1) (j + 1) := by
        have hc : ((j + 1 + 1 : Nat) : Int) = 1 + ((j + 1 : Nat) : Int) := by omega
        rw [hc, Int.add_mul, Int.one_mul]
      rw [e1, hA, hB, hrec2]
      have hc2 : ((m + 1 + 1 : Nat) : Int) = ((m + 1 : Nat) : Int) + 1 := by omega
      rw [hc2]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul]; omega

private theorem meruAltWeighted_eq (n k : Nat) :
    meruAltWeightedSum (n + 2) (k + 1) = -(((n + 2 : Nat) : Int) * meruAltSum (n + 1) k) := by
  induction k with
  | zero =>
    rw [meruAltWeightedSum, meruAltWeightedSum, meruAltSum, altSign, altSign]
    have hab := meru12_absorb (n + 1) 0
    have h1 : ((0 + 1 : Nat) : Int) = 1 := by omega
    rw [h1, Int.one_mul] at hab
    have h0 : ((0 : Nat) : Int) + 1 = 1 := by omega
    rw [h0, Int.one_mul]
    change 0 + -1 * meru12 (n + 1 + 1) (0 + 1) = -(((n + 1 + 1 : Nat) : Int) * meru12 (n + 1) 0)
    rw [hab]
    simp only [Int.neg_mul, Int.one_mul, Int.zero_add]
  | succ j ih =>
    rw [meruAltWeightedSum, ih, meruAltSum, altSign]
    have hab := meru12_absorb (n + 1) (j + 1)
    have hcast : ((j + 1 + 1 : Nat) : Int) = ((j + 1 : Nat) : Int) + 1 := by omega
    change -(((n + 2 : Nat) : Int) * meruAltSum (n + 1) j) +
        -altSign (j + 1) * ((((j + 1 : Nat) : Int) + 1) * meru12 (n + 1 + 1) (j + 1 + 1)) =
      -(((n + 2 : Nat) : Int) * (meruAltSum (n + 1) j + altSign (j + 1) * meru12 (n + 1) (j + 1)))
    rw [← hcast, hab]
    have c : -altSign (j + 1) * (((n + 1 + 1 : Nat) : Int) * meru12 (n + 1) (j + 1)) =
        -(((n + 2 : Nat) : Int) * (altSign (j + 1) * meru12 (n + 1) (j + 1))) := by
      have hn : ((n + 1 + 1 : Nat) : Int) = ((n + 2 : Nat) : Int) := rfl
      rw [hn, Int.neg_mul, ← Int.mul_assoc (altSign (j + 1)), Int.mul_comm (altSign (j + 1)) ((n + 2 : Nat) : Int),
        Int.mul_assoc ((n + 2 : Nat) : Int)]
    rw [c, Int.mul_add]; omega

theorem pingala_meru_alternating_weighted_sum (n : Nat) :
    (meruAltSum (n + 1) (n + 1) = 0) ∧ (meruAltWeightedSum (n + 2) (n + 2) = 0) := by
  constructor
  · rw [meruAltSum_telescope, meru12_oob n (n + 1) (by omega), Int.mul_zero]
  · rw [meruAltWeighted_eq n (n + 1), meruAltSum_telescope, meru12_oob n (n + 1) (by omega),
      Int.mul_zero, Int.mul_zero, Int.neg_zero]

-- 147. Śrīdhara Pāṭīgaṇita — Sum of Odd Fourth Powers 15·∑(2k-1)⁴ = n(48n⁴ - 40n² + 7)
def oddFourthSumZ : Nat → Int
  | 0 => 0
  | k + 1 => oddFourthSumZ k + (2 * (k : Int) + 1) ^ 4

theorem sridhara_sum_odd_fourth_powers (n : Nat) :
    let z : Int := (n : Int)
    15 * oddFourthSumZ n = z * (48 * z ^ 4 - 40 * z ^ 2 + 7) := by
  induction n with
  | zero => decide
  | succ k ih =>
    dsimp only at ih ⊢
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [oddFourthSumZ, Int.mul_add, ih, hcast]
    let m : Int := (k : Int)
    let m2 := m * m; let m3 := m * m2; let m4 := m * m3; let m5 := m * m4
    have h2 : (m + 1) ^ 2 = m2 + 2 * m + 1 := by
      change (m + 1) ^ 2 = m * m + 2 * m + 1
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add]; omega
    have h4 : (m + 1) ^ 4 = m4 + 4 * m3 + 6 * m2 + 4 * m + 1 := by
      change (m + 1) ^ 4 = m * (m * (m * m)) + 4 * (m * (m * m)) + 6 * (m * m) + 4 * m + 1
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]; omega
    have hm2 : m ^ 2 = m2 := by change m ^ 2 = m * m; simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
    have hm4 : m ^ 4 = m4 := by change m ^ 4 = m * (m * (m * m)); simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
    have h2m4 : (2 * m + 1) ^ 4 = 16 * m4 + 32 * m3 + 24 * m2 + 8 * m + 1 := by
      have s1 : (2 * m + 1) * (2 * m + 1) = 4 * m2 + 4 * m + 1 := by
        simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        have e : 2 * m * (2 * m) = 4 * m2 := by
          change 2 * m * (2 * m) = 4 * (m * m)
          rw [Int.mul_assoc 2 m, ← Int.mul_assoc m 2 m, Int.mul_comm m 2, Int.mul_assoc 2 m m, ← Int.mul_assoc 2 2]; rfl
        rw [e]; omega
      have spl : (2 * m + 1) ^ 4 = ((2 * m + 1) * (2 * m + 1)) * ((2 * m + 1) * (2 * m + 1)) := by
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
      rw [spl, s1]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have q22 : m2 * m2 = m4 := by change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
      have q21 : m2 * m = m3 := by change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
      have q12 : m * m2 = m3 := rfl
      have q11 : m * m = m2 := rfl
      have e1 : 4 * m2 * (4 * m2) = 16 * m4 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m2 4, Int.mul_comm m2 4, Int.mul_assoc 4, q22, ← Int.mul_assoc 4 4]; rfl
      have e2 : 4 * m2 * (4 * m) = 16 * m3 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m2 4, Int.mul_comm m2 4, Int.mul_assoc 4, q21, ← Int.mul_assoc 4 4]; rfl
      have e3 : 4 * m * (4 * m2) = 16 * m3 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m 4, Int.mul_comm m 4, Int.mul_assoc 4, q12, ← Int.mul_assoc 4 4]; rfl
      have e4 : 4 * m * (4 * m) = 16 * m2 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m 4, Int.mul_comm m 4, Int.mul_assoc 4, q11, ← Int.mul_assoc 4 4]; rfl
      rw [e1, e2, e3, e4]; omega
    change m * (48 * m ^ 4 - 40 * m ^ 2 + 7) + 15 * (2 * m + 1) ^ 4 =
      (m + 1) * (48 * (m + 1) ^ 4 - 40 * (m + 1) ^ 2 + 7)
    rw [hm2, hm4, h2, h4, h2m4]
    have rL : m * (48 * m4 - 40 * m2 + 7) = 48 * m5 - 40 * m3 + 7 * m := by
      simp only [Int.mul_add, Int.mul_sub]
      have a1 : m * (48 * m4) = 48 * m5 := by rw [← Int.mul_assoc, Int.mul_comm m 48, Int.mul_assoc]
      have a2 : m * (40 * m2) = 40 * m3 := by rw [← Int.mul_assoc, Int.mul_comm m 40, Int.mul_assoc]
      have a3 : m * 7 = 7 * m := Int.mul_comm m 7
      rw [a1, a2, a3]
    have rR : (m + 1) * (48 * (m4 + 4 * m3 + 6 * m2 + 4 * m + 1) - 40 * (m2 + 2 * m + 1) + 7) =
        48 * m5 + 240 * m4 + 440 * m3 + 360 * m2 + 127 * m + 15 := by
      have inner : 48 * (m4 + 4 * m3 + 6 * m2 + 4 * m + 1) - 40 * (m2 + 2 * m + 1) + 7 =
          48 * m4 + 192 * m3 + 248 * m2 + 112 * m + 15 := by
        simp only [Int.mul_add, Int.mul_one, ← Int.mul_assoc]; omega
      rw [inner, Int.add_mul, Int.one_mul]
      simp only [Int.mul_add]
      have a1 : m * (48 * m4) = 48 * m5 := by rw [← Int.mul_assoc, Int.mul_comm m 48, Int.mul_assoc]
      have a2 : m * (192 * m3) = 192 * m4 := by rw [← Int.mul_assoc, Int.mul_comm m 192, Int.mul_assoc]
      have a3 : m * (248 * m2) = 248 * m3 := by rw [← Int.mul_assoc, Int.mul_comm m 248, Int.mul_assoc]
      have a4 : m * (112 * m) = 112 * m2 := by rw [← Int.mul_assoc, Int.mul_comm m 112, Int.mul_assoc]
      have a5 : m * 15 = 15 * m := Int.mul_comm m 15
      rw [a1, a2, a3, a4, a5]; omega
    rw [rL, rR]
    simp only [Int.mul_add, Int.mul_one, ← Int.mul_assoc]; omega

-- 148. Mahāvīra Gaṇitasārasaṅgraha — Alternating Fourth-Power Sum ∑_{k=1}^{2n} (-1)^k k⁴ = n(2n+1)(4n²+2n-1)
def altFourthSumZ : Nat → Int
  | 0 => 0
  | k + 1 => altFourthSumZ k + ((2 * (k : Int) + 2) ^ 4 - (2 * (k : Int) + 1) ^ 4)

theorem mahavira_alternating_fourth_powers_sum (n : Nat) :
    let z : Int := (n : Int)
    altFourthSumZ n = z * (2 * z + 1) * (4 * z ^ 2 + 2 * z - 1) := by
  induction n with
  | zero => decide
  | succ k ih =>
    dsimp only at ih ⊢
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [altFourthSumZ, ih, hcast]
    let m : Int := (k : Int)
    let m2 := m * m; let m3 := m * m2; let m4 := m * m3
    have hdiff : (2 * m + 2) ^ 4 - (2 * m + 1) ^ 4 = 32 * m3 + 72 * m2 + 56 * m + 15 := by
      have h4p : (m + 1) ^ 4 = m4 + 4 * m3 + 6 * m2 + 4 * m + 1 := by
        change (m + 1) ^ 4 = m * (m * (m * m)) + 4 * (m * (m * m)) + 6 * (m * m) + 4 * m + 1
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]; omega
      have h22 : (2 * m + 2) ^ 4 = 16 * (m + 1) ^ 4 := by
        have e : 2 * m + 2 = 2 * (m + 1) := by omega
        rw [e]
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
        have f : ∀ x : Int, (2 * x) * (2 * x) = 4 * (x * x) := by
          intro x; rw [Int.mul_assoc 2 x, ← Int.mul_assoc x 2 x, Int.mul_comm x 2, Int.mul_assoc 2 x x, ← Int.mul_assoc 2 2]; rfl
        have spl : 2 * (m + 1) * (2 * (m + 1)) * (2 * (m + 1)) * (2 * (m + 1)) =
            (2 * (m + 1) * (2 * (m + 1))) * (2 * (m + 1) * (2 * (m + 1))) := by simp only [Int.mul_assoc]
        rw [spl, f (m + 1)]
        have g4 : ∀ u : Int, (4 * u) * (4 * u) = 16 * (u * u) := by
          intro u; rw [Int.mul_assoc 4 u, ← Int.mul_assoc u 4 u, Int.mul_comm u 4, Int.mul_assoc 4 u u, ← Int.mul_assoc 4 4]; rfl
        rw [g4 ((m + 1) * (m + 1))]
        congr 1; simp only [Int.mul_assoc]
      have h21 : (2 * m + 1) ^ 4 = 16 * m4 + 32 * m3 + 24 * m2 + 8 * m + 1 := by
        have s1 : (2 * m + 1) * (2 * m + 1) = 4 * m2 + 4 * m + 1 := by
          simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
          have e : 2 * m * (2 * m) = 4 * m2 := by
            change 2 * m * (2 * m) = 4 * (m * m)
            rw [Int.mul_assoc 2 m, ← Int.mul_assoc m 2 m, Int.mul_comm m 2, Int.mul_assoc 2 m m, ← Int.mul_assoc 2 2]; rfl
          rw [e]; omega
        have spl : (2 * m + 1) ^ 4 = ((2 * m + 1) * (2 * m + 1)) * ((2 * m + 1) * (2 * m + 1)) := by
          simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
        rw [spl, s1]
        simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        have q22 : m2 * m2 = m4 := by change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
        have q21 : m2 * m = m3 := by change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
        have e1 : 4 * m2 * (4 * m2) = 16 * m4 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m2 4, Int.mul_comm m2 4, Int.mul_assoc 4, q22, ← Int.mul_assoc 4 4]; rfl
        have e2 : 4 * m2 * (4 * m) = 16 * m3 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m2 4, Int.mul_comm m2 4, Int.mul_assoc 4, q21, ← Int.mul_assoc 4 4]; rfl
        have e3 : 4 * m * (4 * m2) = 16 * m3 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m 4, Int.mul_comm m 4, Int.mul_assoc 4, ← Int.mul_assoc 4 4]; rfl
        have e4 : 4 * m * (4 * m) = 16 * m2 := by rw [Int.mul_assoc 4, ← Int.mul_assoc m 4, Int.mul_comm m 4, Int.mul_assoc 4, ← Int.mul_assoc 4 4]; rfl
        rw [e1, e2, e3, e4]; omega
      rw [h22, h4p, h21]
      simp only [Int.mul_add, Int.mul_one, ← Int.mul_assoc]; omega
    have hm2 : m ^ 2 = m2 := by change m ^ 2 = m * m; simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
    have hp2 : (m + 1) ^ 2 = m2 + 2 * m + 1 := by
      change (m + 1) ^ 2 = m * m + 2 * m + 1
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add]; omega
    have hL : m * (2 * m + 1) * (4 * m ^ 2 + 2 * m - 1) = 8 * m4 + 8 * m3 - m := by
      rw [hm2]
      have f1 : m * (2 * m + 1) = 2 * m2 + m := by
        rw [Int.mul_add, Int.mul_one, ← Int.mul_assoc, Int.mul_comm m 2, Int.mul_assoc]
      rw [f1]
      simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_one]
      have q22 : m2 * m2 = m4 := by change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
      have q21 : m2 * m = m3 := by change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
      have a1 : 2 * m2 * (4 * m2) = 8 * m4 := by rw [Int.mul_assoc 2, ← Int.mul_assoc m2 4, Int.mul_comm m2 4, Int.mul_assoc 4, q22, ← Int.mul_assoc 2 4]; rfl
      have a2 : 2 * m2 * (2 * m) = 4 * m3 := by rw [Int.mul_assoc 2, ← Int.mul_assoc m2 2, Int.mul_comm m2 2, Int.mul_assoc 2, q21, ← Int.mul_assoc 2 2]; rfl
      have a3 : m * (4 * m2) = 4 * m3 := by rw [← Int.mul_assoc, Int.mul_comm m 4, Int.mul_assoc]
      have a4 : m * (2 * m) = 2 * m2 := by rw [← Int.mul_assoc, Int.mul_comm m 2, Int.mul_assoc]
      rw [a1, a2, a3, a4]; omega
    have hR : (m + 1) * (2 * (m + 1) + 1) * (4 * (m + 1) ^ 2 + 2 * (m + 1) - 1) =
        8 * m4 + 40 * m3 + 72 * m2 + 55 * m + 15 := by
      rw [hp2]
      have f1 : (m + 1) * (2 * (m + 1) + 1) = 2 * m2 + 5 * m + 3 := by
        have e : 2 * (m + 1) + 1 = 2 * m + 3 := by omega
        rw [e]; simp only [Int.add_mul, Int.mul_add, Int.one_mul]
        have a1 : m * (2 * m) = 2 * m2 := by rw [← Int.mul_assoc, Int.mul_comm m 2, Int.mul_assoc]
        have a2 : m * 3 = 3 * m := Int.mul_comm m 3
        rw [a1, a2]; omega
      have f2 : 4 * (m2 + 2 * m + 1) + 2 * (m + 1) - 1 = 4 * m2 + 10 * m + 5 := by
        simp only [Int.mul_add, Int.mul_one, ← Int.mul_assoc]; omega
      rw [f1, f2]
      simp only [Int.add_mul, Int.mul_add]
      have q22 : m2 * m2 = m4 := by change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
      have q21 : m2 * m = m3 := by change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
      have b1 : 2 * m2 * (4 * m2) = 8 * m4 := by rw [Int.mul_assoc 2, ← Int.mul_assoc m2 4, Int.mul_comm m2 4, Int.mul_assoc 4, q22, ← Int.mul_assoc 2 4]; rfl
      have b2 : 2 * m2 * (10 * m) = 20 * m3 := by rw [Int.mul_assoc 2, ← Int.mul_assoc m2 10, Int.mul_comm m2 10, Int.mul_assoc 10, q21, ← Int.mul_assoc 2 10]; rfl
      have b3 : 2 * m2 * 5 = 10 * m2 := by rw [Int.mul_comm (2 * m2) 5, ← Int.mul_assoc 5 2]; rfl
      have b4 : 5 * m * (4 * m2) = 20 * m3 := by rw [Int.mul_assoc 5, ← Int.mul_assoc m 4, Int.mul_comm m 4, Int.mul_assoc 4, ← Int.mul_assoc 5 4]; rfl
      have b5 : 5 * m * (10 * m) = 50 * m2 := by rw [Int.mul_assoc 5, ← Int.mul_assoc m 10, Int.mul_comm m 10, Int.mul_assoc 10, ← Int.mul_assoc 5 10]; rfl
      have b6 : 5 * m * 5 = 25 * m := by rw [Int.mul_comm (5 * m) 5, ← Int.mul_assoc 5 5]; rfl
      have b7 : 3 * (4 * m2) = 12 * m2 := by rw [← Int.mul_assoc 3 4]; rfl
      have b8 : 3 * (10 * m) = 30 * m := by rw [← Int.mul_assoc 3 10]; rfl
      rw [b1, b2, b3, b4, b5, b6, b7, b8]; omega
    change m * (2 * m + 1) * (4 * m ^ 2 + 2 * m - 1) + ((2 * m + 2) ^ 4 - (2 * m + 1) ^ 4) =
      (m + 1) * (2 * (m + 1) + 1) * (4 * (m + 1) ^ 2 + 2 * (m + 1) - 1)
    rw [hL, hdiff, hR]; omega

-- 149. Mādhava / Nīlakaṇṭha — Exact Rational Cubic-Denominator Telescoping Series ∑_{k=1}^n 2/(k(k+1)(k+2))
def cubicTeleDen : Nat → Nat
  | 0 => 1
  | k + 1 => cubicTeleDen k * ((k + 1) * (k + 2) * (k + 3))

def cubicTeleNum : Nat → Nat
  | 0 => 0
  | k + 1 => cubicTeleNum k * ((k + 1) * (k + 2) * (k + 3)) + 2 * cubicTeleDen k

theorem madhava_cubic_reciprocal_telescope (n : Nat) :
    2 * cubicTeleNum n * ((n + 1) * (n + 2)) = cubicTeleDen n * (n * (n + 3)) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [cubicTeleNum, cubicTeleDen]
    let D := cubicTeleDen k
    let N := cubicTeleNum k
    let c1 := k + 1
    let c2 := k + 2
    let c3 := k + 3
    have hscale :
        2 * (N * (c1 * c2 * c3)) * (c2 * c3) = D * (k * c3) * (c2 * (c3 * c3)) := by
      have hih : 2 * N * (c1 * c2) = D * (k * c3) := ih
      have p1 : 2 * (N * (c1 * c2 * c3)) * (c2 * c3) = (2 * N * (c1 * c2)) * (c3 * (c2 * c3)) := by
        simp only [Nat.mul_assoc]
      have p2 : c3 * (c2 * c3) = c2 * (c3 * c3) := by
        rw [← Nat.mul_assoc c3 c2 c3, Nat.mul_comm c3 c2, Nat.mul_assoc c2 c3 c3]
      rw [p1, hih, p2]
    have e1 : k + 1 + 1 = c2 := by omega
    have e2 : k + 1 + 2 = c3 := by omega
    have e3 : k + 1 + 3 = k + 4 := by omega
    change 2 * (N * (c1 * c2 * c3) + 2 * D) * ((k + 1 + 1) * (k + 1 + 2)) =
      D * (c1 * c2 * c3) * ((k + 1) * (k + 1 + 3))
    rw [e1, e2, e3, Nat.mul_add, Nat.add_mul, hscale]
    -- Factor out c2 * c3!
    have hpoly : k * (c3 * c3) + 4 = c1 * (c1 * (k + 4)) := by
      dsimp [c1, c3]
      simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
      have a1 : k * (k * k) = k * k * k := (Nat.mul_assoc k k k).symm
      have a2 : k * (3 * k) = 3 * (k * k) := by rw [← Nat.mul_assoc, Nat.mul_comm k 3, Nat.mul_assoc]
      have a3 : k * (k * 3) = 3 * (k * k) := by rw [Nat.mul_comm k 3, a2]
      have a4 : k * (4 * k) = 4 * (k * k) := by rw [← Nat.mul_assoc, Nat.mul_comm k 4, Nat.mul_assoc]
      have a5 : k * (k * 4) = 4 * (k * k) := by rw [Nat.mul_comm k 4, a4]
      have a6 : k * (3 * 3) = 9 * k := by rw [Nat.mul_comm k (3 * 3)]
      have a7 : k * 4 = 4 * k := Nat.mul_comm k 4
      rw [a1, a2, a3, a5, a6, a7]; omega
    have hL1 : D * (k * c3) * (c2 * (c3 * c3)) = D * (c2 * c3) * (k * (c3 * c3)) := by
      rw [Nat.mul_assoc D (k * c3), Nat.mul_assoc D (c2 * c3)]
      congr 1
      rw [Nat.mul_comm (k * c3) (c2 * (c3 * c3)), Nat.mul_assoc c2 (c3 * c3) (k * c3),
        Nat.mul_comm (c3 * c3) (k * c3), Nat.mul_assoc k c3 (c3 * c3),
        Nat.mul_comm k (c3 * (c3 * c3)), Nat.mul_assoc c3 (c3 * c3) k,
        Nat.mul_comm (c3 * c3) k, ← Nat.mul_assoc c2 c3 (k * (c3 * c3))]
    have hL2 : 2 * (2 * D) * (c2 * c3) = D * (c2 * c3) * 4 := by
      rw [← Nat.mul_assoc 2 2 D, Nat.mul_comm (2 * 2) D, Nat.mul_assoc D 4 (c2 * c3),
        Nat.mul_comm 4 (c2 * c3), ← Nat.mul_assoc D (c2 * c3) 4]
    have hR : D * (c1 * c2 * c3) * (c1 * (k + 4)) = D * (c2 * c3) * (c1 * (c1 * (k + 4))) := by
      rw [Nat.mul_assoc D (c1 * c2 * c3), Nat.mul_assoc D (c2 * c3)]
      congr 1
      rw [Nat.mul_assoc c1 c2 c3, Nat.mul_comm c1 (c2 * c3), Nat.mul_assoc (c2 * c3) c1 (c1 * (k + 4))]
    rw [hL1, hL2, ← Nat.mul_add, hpoly, ← hR]

-- 150. Bhāskara II Līlāvatī §128 (Guṇottara Śreṇī) — Exact Geometric-Square & Geometric-Cube Summations (150TH PROOF!)
def geomSqSum (a r : Int) : Nat → Int
  | 0 => 0
  | k + 1 => geomSqSum a r k + (a * r ^ k) * (a * r ^ k)

def geomCubeSum (a r : Int) : Nat → Int
  | 0 => 0
  | k + 1 => geomCubeSum a r k + (a * r ^ k) * (a * r ^ k) * (a * r ^ k)

private theorem int_pow_mul_two (r : Int) (k : Nat) :
    r ^ k * r ^ k = r ^ (2 * k) := by
  induction k with
  | zero => simp [Int.pow_zero]
  | succ m ih =>
    have h2 : 2 * (m + 1) = 2 * m + 2 := by omega
    rw [h2, Int.pow_succ, Int.pow_succ, Int.pow_succ, ← ih]
    rw [Int.mul_assoc (r ^ m) r (r ^ m * r), ← Int.mul_assoc r (r ^ m) r,
      Int.mul_comm r (r ^ m), Int.mul_assoc (r ^ m) r r, ← Int.mul_assoc (r ^ m) (r ^ m) (r * r),
      ← Int.mul_assoc (r ^ m * r ^ m) r r]

private theorem int_pow_mul_three (r : Int) (k : Nat) :
    r ^ k * r ^ k * r ^ k = r ^ (3 * k) := by
  induction k with
  | zero => simp [Int.pow_zero]
  | succ m ih =>
    have h3 : 3 * (m + 1) = 3 * m + 3 := by omega
    rw [h3, Int.pow_succ, Int.pow_succ, Int.pow_succ, Int.pow_succ, ← ih]
    have p1 : (r ^ m * r) * (r ^ m * r) = r ^ m * r ^ m * (r * r) := by
      rw [Int.mul_assoc (r ^ m) r (r ^ m * r), ← Int.mul_assoc r (r ^ m) r,
        Int.mul_comm r (r ^ m), Int.mul_assoc (r ^ m) r r, ← Int.mul_assoc (r ^ m) (r ^ m) (r * r)]
    rw [p1, Int.mul_assoc (r ^ m * r ^ m) (r * r) (r ^ m * r),
      ← Int.mul_assoc (r * r) (r ^ m) r, Int.mul_comm (r * r) (r ^ m),
      Int.mul_assoc (r ^ m) (r * r) r, ← Int.mul_assoc (r ^ m * r ^ m) (r ^ m) ((r * r) * r),
      ← Int.mul_assoc (r ^ m * r ^ m * r ^ m) (r * r) r, ← Int.mul_assoc (r ^ m * r ^ m * r ^ m) r r]

theorem bhaskara_lilavati_sreni_geom_squares_and_cubes (a r : Int) (n : Nat) :
    ((r * r - 1) * geomSqSum a r n = a * a * (r ^ (2 * n) - 1)) ∧
    ((r * r * r - 1) * geomCubeSum a r n = a * a * a * (r ^ (3 * n) - 1)) := by
  constructor
  · induction n with
    | zero => simp [geomSqSum, Int.pow_zero]
    | succ k ih =>
      rw [geomSqSum, Int.mul_add, ih]
      have hpow : (a * r ^ k) * (a * r ^ k) = a * a * r ^ (2 * k) := by
        rw [← int_pow_mul_two r k, Int.mul_assoc a (r ^ k), ← Int.mul_assoc (r ^ k) a,
          Int.mul_comm (r ^ k) a, Int.mul_assoc a (r ^ k), ← Int.mul_assoc a a]
      have hsucc : r ^ (2 * (k + 1)) = r ^ (2 * k) * (r * r) := by
        have e : 2 * (k + 1) = 2 * k + 2 := by omega
        rw [e, Int.pow_succ, Int.pow_succ, Int.mul_assoc]
      rw [hpow, hsucc]
      let A := a * a
      let P := r ^ (2 * k)
      let R := r * r
      change A * (P - 1) + (R - 1) * (A * P) = A * (P * R - 1)
      rw [Int.mul_comm (R - 1) (A * P), Int.mul_assoc A P (R - 1), ← Int.mul_add A (P - 1) (P * (R - 1))]
      congr 1
      rw [Int.mul_sub, Int.mul_one]; omega
  · induction n with
    | zero => simp [geomCubeSum, Int.pow_zero]
    | succ k ih =>
      rw [geomCubeSum, Int.mul_add, ih]
      have hpow : (a * r ^ k) * (a * r ^ k) * (a * r ^ k) = a * a * a * r ^ (3 * k) := by
        have p1 : (a * r ^ k) * (a * r ^ k) = a * a * (r ^ k * r ^ k) := by
          rw [Int.mul_assoc a (r ^ k), ← Int.mul_assoc (r ^ k) a, Int.mul_comm (r ^ k) a,
            Int.mul_assoc a (r ^ k), ← Int.mul_assoc a a]
        rw [p1, ← int_pow_mul_three r k, Int.mul_assoc (a * a) (r ^ k * r ^ k),
          ← Int.mul_assoc (r ^ k * r ^ k) a, Int.mul_comm (r ^ k * r ^ k) a,
          Int.mul_assoc a (r ^ k * r ^ k), ← Int.mul_assoc (a * a) a]
      have hsucc : r ^ (3 * (k + 1)) = r ^ (3 * k) * (r * r * r) := by
        have e : 3 * (k + 1) = 3 * k + 3 := by omega
        rw [e, Int.pow_succ, Int.pow_succ, Int.pow_succ, Int.mul_assoc (r ^ (3 * k)) r r,
          Int.mul_assoc (r ^ (3 * k)) (r * r) r]
      rw [hpow, hsucc]
      let A := a * a * a
      let P := r ^ (3 * k)
      let R := r * r * r
      change A * (P - 1) + (R - 1) * (A * P) = A * (P * R - 1)
      rw [Int.mul_comm (R - 1) (A * P), Int.mul_assoc A P (R - 1), ← Int.mul_add A (P - 1) (P * (R - 1))]
      congr 1
      rw [Int.mul_sub, Int.mul_one]; omega

end BhashyaSci.Wave12
