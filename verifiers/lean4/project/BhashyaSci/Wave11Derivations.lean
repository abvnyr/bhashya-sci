/-
  Living Bhāṣya Engine (`bhashya-sci`) — Wave 11 Formal Verification Suite
  Theorems 121–134 (14 new zero-axiom, zero-sorry core Lean 4.14.0 proofs; 134 total!)

  121. Baudhāyana / Brahmagupta — 3-Tier √7 Pell Convergent Tower (2024² - 7·765² = 1)
  122. Bhāskara II Cakravāla Benchmark N = 46 via k = +2 Lift (24335² - 46·3588² = 1; 15th Case)
  123. Bhāskara II Cakravāla Benchmark N = 59 via k = -2 Lift (530² - 59·69² = 1; 16-Case Suite!)
  124. Brahmagupta BSS 18.64–67 — Universal Negative-Pell Sign-Flip & Odd-Cubic Lift Law
  125. Āryabhaṭīya 2.32–33 — Kuṭṭaka Exact 4-Step Vallī Bézout Elimination
  126. Brahmagupta BSS 12.30–31 — Orthodiagonal Cyclic Quadrilateral Bisecting-Perpendicular & Ptolemy Law
  127. Nīlakaṇṭha Somayājī Tantrasaṅgraha — Septuple-Angle Norm Law c₇² + s₇² = (c² + s²)⁷ (1θ–7θ Tower!)
  128. Jyeṣṭhadeva Yuktibhāṣā Ch. 6 — Exact 8th-Power Sum 90·∑k⁸ (Continuous ∑k¹..∑k⁸ Ladder!)
  129. Virahāṅka / Hemacandra — Vajda's Universal 3-Parameter Fibonacci Identity (9-Theorem Library!)
  130. Nārāyaṇa Paṇḍita Gaṇitakaumudī — Order-7 Falling-Septic Sum 8·∑k(k+1)..(k+6)
  131. Piṅgala Chandaḥśāstra — Meru-Prastāra Central-Binomial Sum-of-Squares ∑C(n,k)² = C(2n,n) (9-Theorem Library!)
  132. Śrīdhara Pāṭīgaṇita — Sum of Even Fourth Powers 15·∑(2k)⁴ = 8n(n+1)(2n+1)(3n²+3n-1)
  133. Mahāvīra Gaṇitasārasaṅgraha — Sum of Products of 3 Consecutive Odds ∑(2k-1)(2k+1)(2k+3)
  134. Bhāskara II Līlāvatī §201 (Khāta-Vyavahāra) — Frustum 2:1 Simpson Weighting & Exact Error Identities
-/

namespace BhashyaSci.Wave11

-- 121. Baudhāyana / Brahmagupta — 3-Tier √7 Pell Convergent Tower (8/3 → 127/48 → 2024/765)
theorem baudhayana_sqrt7_pell_tower :
    ((8 : Int) ^ 2 - 7 * 3 ^ 2 = 1) ∧
    ((127 : Int) ^ 2 - 7 * 48 ^ 2 = 1) ∧
    ((2024 : Int) ^ 2 - 7 * 765 ^ 2 = 1) := by
  decide

-- 122. Bhāskara II Cakravāla Benchmark N = 46 via k = +2 Lift (156,23) → (24335,3588)
theorem bhaskara_cakravala_46 :
    ((156 : Int) ^ 2 - 46 * 23 ^ 2 = 2) ∧
    ((24335 : Int) ^ 2 - 46 * 3588 ^ 2 = 1) := by
  decide

-- 123. Bhāskara II Cakravāla Benchmark N = 59 via k = -2 Lift (23,3) → (530,69) (16-Case Suite!)
theorem bhaskara_cakravala_59 :
    ((23 : Int) ^ 2 - 59 * 3 ^ 2 = -2) ∧
    ((530 : Int) ^ 2 - 59 * 69 ^ 2 = 1) := by
  decide

-- 124. Brahmagupta BSS 18.64–67 — Universal Negative-Pell Sign-Flip & Odd-Cubic Lift Law
theorem brahmagupta_neg_pell_unit_and_cubic_lift
    (N x y : Int) (h : x * x - N * (y * y) = -1) :
    ((x * x + N * (y * y)) * (x * x + N * (y * y)) - N * ((2 * x * y) * (2 * x * y)) = 1) ∧
    ((x * x * x + 3 * N * x * y * y) * (x * x * x + 3 * N * x * y * y) -
      N * ((3 * x * x * y + N * y * y * y) * (3 * x * x * y + N * y * y * y)) = -1) := by
  have h1 : (x * x + N * (y * y)) * (x * x + N * (y * y)) - N * ((2 * x * y) * (2 * x * y)) =
      (x * x - N * (y * y)) * (x * x - N * (y * y)) := by
    let u := x * x
    let v := N * (y * y)
    have hp : N * ((2 * x * y) * (2 * x * y)) = 4 * (u * v) := by
      change N * ((2 * x * y) * (2 * x * y)) = 4 * ((x * x) * (N * (y * y)))
      have a1 : (2 * x * y) * (2 * x * y) = 4 * ((x * x) * (y * y)) := by
        simp only [Int.mul_assoc]
        have s1 : y * (2 * (x * y)) = 2 * (x * (y * y)) := by
          rw [Int.mul_comm y (2 * (x * y)), Int.mul_assoc 2, Int.mul_assoc x]
        have s2 : x * (2 * (x * (y * y))) = 2 * (x * (x * (y * y))) := by
          rw [← Int.mul_assoc x 2, Int.mul_comm x 2, Int.mul_assoc 2]
        rw [s1, s2, ← Int.mul_assoc 2 2]
        rfl
      rw [a1, ← Int.mul_assoc N 4, Int.mul_comm N 4, Int.mul_assoc 4,
        ← Int.mul_assoc N (x * x), Int.mul_comm N (x * x), Int.mul_assoc (x * x)]
    change (u + v) * (u + v) - N * ((2 * x * y) * (2 * x * y)) = (u - v) * (u - v)
    rw [hp]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have c : v * u = u * v := Int.mul_comm v u
    rw [c]
    omega
  have h2 : (x * x * x + 3 * N * x * y * y) * (x * x * x + 3 * N * x * y * y) -
      N * ((3 * x * x * y + N * y * y * y) * (3 * x * x * y + N * y * y * y)) =
      (x * x - N * (y * y)) * ((x * x - N * (y * y)) * (x * x - N * (y * y))) := by
    let u := x * x
    let v := N * (y * y)
    have hA : x * x * x + 3 * N * x * y * y = x * (u + 3 * v) := by
      change x * x * x + 3 * N * x * y * y = x * (x * x + 3 * (N * (y * y)))
      rw [Int.mul_add]
      have t1 : x * x * x = x * (x * x) := Int.mul_assoc x x x
      have t2 : 3 * N * x * y * y = x * (3 * (N * (y * y))) := by
        simp only [Int.mul_assoc]
        rw [Int.mul_comm N (x * (y * y)), Int.mul_assoc x (y * y) N, Int.mul_comm (y * y) N,
          ← Int.mul_assoc 3 x, Int.mul_comm 3 x, Int.mul_assoc x 3]
      rw [t1, t2]
    have hB : 3 * x * x * y + N * y * y * y = y * (3 * u + v) := by
      change 3 * x * x * y + N * y * y * y = y * (3 * (x * x) + N * (y * y))
      rw [Int.mul_add]
      have t1 : 3 * x * x * y = y * (3 * (x * x)) := by
        rw [Int.mul_comm (3 * x * x) y, Int.mul_assoc 3 x x]
      have t2 : N * y * y * y = y * (N * (y * y)) := by
        simp only [Int.mul_assoc]
        rw [← Int.mul_assoc N y, Int.mul_comm N y, Int.mul_assoc y N]
      rw [t1, t2]
    rw [hA, hB]
    have hsq1 : (x * (u + 3 * v)) * (x * (u + 3 * v)) = u * ((u + 3 * v) * (u + 3 * v)) := by
      change (x * (u + 3 * v)) * (x * (u + 3 * v)) = (x * x) * ((u + 3 * v) * (u + 3 * v))
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc (u + 3 * v) x, Int.mul_comm (u + 3 * v) x, Int.mul_assoc x (u + 3 * v)]
    have hsq2 : N * ((y * (3 * u + v)) * (y * (3 * u + v))) = v * ((3 * u + v) * (3 * u + v)) := by
      change N * ((y * (3 * u + v)) * (y * (3 * u + v))) = (N * (y * y)) * ((3 * u + v) * (3 * u + v))
      have ty : (y * (3 * u + v)) * (y * (3 * u + v)) = (y * y) * ((3 * u + v) * (3 * u + v)) := by
        simp only [Int.mul_assoc]
        rw [← Int.mul_assoc (3 * u + v) y, Int.mul_comm (3 * u + v) y, Int.mul_assoc y (3 * u + v)]
      rw [ty, ← Int.mul_assoc N (y * y)]
    rw [hsq1, hsq2]
    change u * ((u + 3 * v) * (u + 3 * v)) - v * ((3 * u + v) * (3 * u + v)) =
      (u - v) * ((u - v) * (u - v))
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
    have r1 : v * u = u * v := Int.mul_comm v u
    have r2 : v * (u * u) = u * (u * v) := by rw [Int.mul_comm v (u * u), Int.mul_assoc u]
    have r3 : v * (u * v) = u * (v * v) := by
      rw [← Int.mul_assoc v u v, Int.mul_comm v u, Int.mul_assoc u v v]
    have r4 : u * (v * u) = u * (u * v) := by rw [Int.mul_comm v u]
    have r5 : v * (v * u) = u * (v * v) := by rw [← Int.mul_assoc v v u, Int.mul_comm (v * v) u]
    have r6 : u * (u * (3 * v)) = 3 * (u * (u * v)) := by
      rw [← Int.mul_assoc u u (3 * v), Int.mul_comm (u * u) (3 * v), Int.mul_assoc 3,
        Int.mul_comm v (u * u), Int.mul_assoc u]
    have r7 : u * (3 * (v * u)) = 3 * (u * (u * v)) := by
      rw [r1, ← Int.mul_assoc u 3, Int.mul_comm u 3, Int.mul_assoc 3]
    have r8 : u * (3 * (v * (3 * v))) = 9 * (u * (v * v)) := by
      rw [Int.mul_comm v (3 * v), Int.mul_assoc 3, ← Int.mul_assoc 3 3,
        ← Int.mul_assoc u (3 * 3), Int.mul_comm u (3 * 3), Int.mul_assoc (3 * 3)]
      rfl
    have r9 : v * (3 * (u * (3 * u))) = 9 * (u * (u * v)) := by
      rw [Int.mul_comm u (3 * u), Int.mul_assoc 3, ← Int.mul_assoc 3 3,
        ← Int.mul_assoc v (3 * 3), Int.mul_comm v (3 * 3), Int.mul_assoc (3 * 3), r2]
      rfl
    have r10 : v * (3 * (u * v)) = 3 * (u * (v * v)) := by
      rw [← Int.mul_assoc v 3, Int.mul_comm v 3, Int.mul_assoc 3, r3]
    have r11 : v * (v * (3 * u)) = 3 * (u * (v * v)) := by
      rw [← Int.mul_assoc v v (3 * u), Int.mul_comm (v * v) (3 * u), Int.mul_assoc 3]
    rw [r6, r7, r8, r9, r10, r11, r2, r3, r4, r5]
    omega
  constructor
  · rw [h1, h]; decide
  · rw [h2, h]; decide

-- 125. Āryabhaṭīya 2.32–33 — Kuṭṭaka Exact 4-Step Vallī Bézout Elimination
theorem aryabhata_kuttaka_four_step_lift
    (a b q1 r1 q2 r2 q3 r3 q4 r4 : Int)
    (h1 : a = b * q1 + r1)
    (h2 : b = r1 * q2 + r2)
    (h3 : r1 = r2 * q3 + r3)
    (h4 : r2 = r3 * q4 + r4) :
    r4 = (q1 * q2 * q3 * q4 + q1 * q2 + q1 * q4 + q3 * q4 + 1) * b -
      (q2 * q3 * q4 + q2 + q4) * a := by
  have hr1 : r1 = a - b * q1 := by omega
  have hr2 : r2 = b - r1 * q2 := by omega
  have hr3 : r3 = r1 - r2 * q3 := by omega
  have hr4 : r4 = r2 - r3 * q4 := by omega
  rw [hr4, hr3, hr2, hr1]
  simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
  have c1 : a * q2 = q2 * a := Int.mul_comm a q2
  have c2 : a * q4 = q4 * a := Int.mul_comm a q4
  have c3 : a * (q2 * (q3 * q4)) = q2 * (q3 * (q4 * a)) := by
    rw [Int.mul_comm a (q2 * (q3 * q4)), Int.mul_assoc q2, Int.mul_assoc q3]
  have c4 : b * (q1 * q2) = q1 * (q2 * b) := by
    rw [Int.mul_comm b (q1 * q2), Int.mul_assoc q1]
  have c5 : b * (q1 * q4) = q1 * (q4 * b) := by
    rw [Int.mul_comm b (q1 * q4), Int.mul_assoc q1]
  have c6 : b * (q3 * q4) = q3 * (q4 * b) := by
    rw [Int.mul_comm b (q3 * q4), Int.mul_assoc q3]
  have c7 : b * (q1 * (q2 * (q3 * q4))) = q1 * (q2 * (q3 * (q4 * b))) := by
    rw [Int.mul_comm b (q1 * (q2 * (q3 * q4))), Int.mul_assoc q1, Int.mul_assoc q2, Int.mul_assoc q3]
  rw [c1, c2, c3, c4, c5, c6, c7]
  omega

-- 126. Brahmagupta BSS 12.30–31 — Orthodiagonal Cyclic Quadrilateral Bisecting-Perpendicular & Ptolemy Law
theorem brahmagupta_orthodiagonal_bisecting_perpendicular
    (u1 u2 v1 v2 : Int) (hpow : u1 * u2 = v1 * v2) :
    ((-u1) * (-u2) + v1 * (-v2) = 0) ∧
    ((u1 * u1 + v1 * v1) + (u2 * u2 + v2 * v2) = (v1 * v1 + u2 * u2) + (v2 * v2 + u1 * u1)) ∧
    ((u1 * u1 + v1 * v1) * (u2 * u2 + v2 * v2) = (u1 * v2 + u2 * v1) * (u1 * v2 + u2 * v1)) ∧
    ((v1 * v1 + u2 * u2) * (v2 * v2 + u1 * u1) = (u1 * v1 + u2 * v2) * (u1 * v1 + u2 * v2)) := by
  have hperp : (-u1) * (-u2) + v1 * (-v2) = 0 := by
    rw [Int.neg_mul_neg, Int.mul_neg, hpow]
    omega
  have hsum : (u1 * u1 + v1 * v1) + (u2 * u2 + v2 * v2) =
      (v1 * v1 + u2 * u2) + (v2 * v2 + u1 * u1) := by
    omega
  have hsq : u1 * u1 * (u2 * u2) = v1 * v1 * (v2 * v2) := by
    have p1 : u1 * u1 * (u2 * u2) = (u1 * u2) * (u1 * u2) := by
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc u1 u2 u2, Int.mul_comm u1 u2, Int.mul_assoc u2 u1 u2, Int.mul_comm u2 u1]
    have p2 : v1 * v1 * (v2 * v2) = (v1 * v2) * (v1 * v2) := by
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc v1 v2 v2, Int.mul_comm v1 v2, Int.mul_assoc v2 v1 v2, Int.mul_comm v2 v1]
    rw [p1, p2, hpow]
  have hcross1 : (u1 * v2) * (u2 * v1) = v1 * v1 * (v2 * v2) := by
    have p1 : (u1 * v2) * (u2 * v1) = (u1 * u2) * (v1 * v2) := by
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc v2 u2 v1, Int.mul_comm v2 u2, Int.mul_assoc u2 v2 v1, Int.mul_comm v2 v1]
    have p2 : v1 * v1 * (v2 * v2) = (v1 * v2) * (v1 * v2) := by
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc v1 v2 v2, Int.mul_comm v1 v2, Int.mul_assoc v2 v1 v2, Int.mul_comm v2 v1]
    rw [p1, p2, hpow]
  have hpt1 : (u1 * u1 + v1 * v1) * (u2 * u2 + v2 * v2) =
      (u1 * v2 + u2 * v1) * (u1 * v2 + u2 * v1) := by
    simp only [Int.add_mul, Int.mul_add]
    have c1 : (u1 * v2) * (u1 * v2) = u1 * u1 * (v2 * v2) := by
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc v2 u1 v2, Int.mul_comm v2 u1, Int.mul_assoc u1 v2 v2]
    have c2 : (u2 * v1) * (u2 * v1) = v1 * v1 * (u2 * u2) := by
      rw [Int.mul_comm u2 v1]
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc u2 v1 u2, Int.mul_comm u2 v1, Int.mul_assoc v1 u2 u2]
    have c3 : (u2 * v1) * (u1 * v2) = (u1 * v2) * (u2 * v1) := Int.mul_comm _ _
    rw [c1, c2, c3, hcross1, hsq]
    omega
  have hcross2 : (u1 * v1) * (u2 * v2) = v1 * v1 * (v2 * v2) := by
    have p1 : (u1 * v1) * (u2 * v2) = (u1 * u2) * (v1 * v2) := by
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc v1 u2 v2, Int.mul_comm v1 u2, Int.mul_assoc u2 v1 v2]
    have p2 : v1 * v1 * (v2 * v2) = (v1 * v2) * (v1 * v2) := by
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc v1 v2 v2, Int.mul_comm v1 v2, Int.mul_assoc v2 v1 v2, Int.mul_comm v2 v1]
    rw [p1, p2, hpow]
  have hpt2 : (v1 * v1 + u2 * u2) * (v2 * v2 + u1 * u1) =
      (u1 * v1 + u2 * v2) * (u1 * v1 + u2 * v2) := by
    simp only [Int.add_mul, Int.mul_add]
    have c1 : (u1 * v1) * (u1 * v1) = v1 * v1 * (u1 * u1) := by
      rw [Int.mul_comm u1 v1]
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc u1 v1 u1, Int.mul_comm u1 v1, Int.mul_assoc v1 u1 u1]
    have c2 : (u2 * v2) * (u2 * v2) = u2 * u2 * (v2 * v2) := by
      simp only [Int.mul_assoc]
      rw [← Int.mul_assoc v2 u2 v2, Int.mul_comm v2 u2, Int.mul_assoc u2 v2 v2]
    have c3 : (u2 * v2) * (u1 * v1) = (u1 * v1) * (u2 * v2) := Int.mul_comm _ _
    have c4 : u2 * u2 * (u1 * u1) = u1 * u1 * (u2 * u2) := Int.mul_comm _ _
    rw [c1, c2, c3, c4, hcross2, hsq]
    omega
  exact ⟨hperp, hsum, hpt1, hpt2⟩

-- 127. Nīlakaṇṭha Somayājī Tantrasaṅgraha — Septuple-Angle Norm Law c₇² + s₇² = (c² + s²)⁷ (1θ–7θ Tower!)
private theorem two_sq_norm11 (a b x y : Int) :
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

theorem nilakantha_septuple_angle_norm (c s : Int) :
    (c * (c ^ 6 - 21 * c ^ 4 * s ^ 2 + 35 * c ^ 2 * s ^ 4 - 7 * s ^ 6)) ^ 2 +
      (s * (7 * c ^ 6 - 35 * c ^ 4 * s ^ 2 + 21 * c ^ 2 * s ^ 4 - s ^ 6)) ^ 2 =
      (c ^ 2 + s ^ 2) ^ 7 := by
  let u := c * c
  let v := s * s
  let c2 := u - v
  let s2 := 2 * c * s
  let c3 := c * (u - 3 * v)
  let s3 := s * (3 * u - v)
  let c4 := c2 * c2 - s2 * s2
  let s4 := 2 * c2 * s2
  have hc2 : c2 * c2 + s2 * s2 = (u + v) * (u + v) := by
    have h := two_sq_norm11 c s c s
    have e1 : c * c - s * s = c2 := rfl
    have e2 : s * c + c * s = s2 := by
      change s * c + c * s = 2 * c * s
      rw [Int.mul_comm s c, Int.mul_assoc 2 c s]
      omega
    rw [e1, e2] at h
    exact h
  have hc3 : c3 * c3 + s3 * s3 = (u + v) * (u + v) * (u + v) := by
    have h := two_sq_norm11 c s c2 s2
    have e1 : c * c2 - s * s2 = c3 := by
      change c * (c * c - s * s) - s * (2 * c * s) = c * (c * c - 3 * (s * s))
      simp only [Int.mul_sub, Int.mul_assoc]
      have t1 : s * (2 * (c * s)) = 2 * (c * (s * s)) := by
        rw [← Int.mul_assoc s 2, Int.mul_comm s 2, Int.mul_assoc 2,
          ← Int.mul_assoc s c s, Int.mul_comm s c, Int.mul_assoc c s s]
      have t2 : c * (3 * (s * s)) = 3 * (c * (s * s)) := by
        rw [← Int.mul_assoc c 3, Int.mul_comm c 3, Int.mul_assoc 3]
      rw [t1, t2]
      omega
    have e2 : s * c2 + c * s2 = s3 := by
      change s * (c * c - s * s) + c * (2 * c * s) = s * (3 * (c * c) - s * s)
      simp only [Int.mul_sub, Int.mul_assoc]
      have t1 : c * (2 * (c * s)) = 2 * (s * (c * c)) := by
        rw [← Int.mul_assoc c 2, Int.mul_comm c 2, Int.mul_assoc 2,
          Int.mul_comm c (c * s), Int.mul_assoc c s c, Int.mul_comm s c,
          ← Int.mul_assoc c c s, Int.mul_comm (c * c) s]
      have t2 : s * (3 * (c * c)) = 3 * (s * (c * c)) := by
        rw [← Int.mul_assoc s 3, Int.mul_comm s 3, Int.mul_assoc 3]
      rw [t1, t2]
      omega
    rw [e1, e2, hc2] at h
    change c3 * c3 + s3 * s3 = (u + v) * (u + v) * (u + v)
    rw [h, Int.mul_assoc]
  have hc4 : c4 * c4 + s4 * s4 = ((u + v) * (u + v)) * ((u + v) * (u + v)) := by
    have h := two_sq_norm11 c2 s2 c2 s2
    have e1 : c2 * c2 - s2 * s2 = c4 := rfl
    have e2 : s2 * c2 + c2 * s2 = s4 := by
      change s2 * c2 + c2 * s2 = 2 * c2 * s2
      rw [Int.mul_comm s2 c2, Int.mul_assoc 2 c2 s2]
      omega
    rw [e1, e2, hc2] at h
    exact h
  have hnorm7 : (c3 * c4 - s3 * s4) * (c3 * c4 - s3 * s4) +
      (s3 * c4 + c3 * s4) * (s3 * c4 + c3 * s4) = (u + v) ^ 7 := by
    rw [two_sq_norm11 c3 s3 c4 s4, hc3, hc4]
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  -- Reduce c4 and s4 in terms of u, v and c, s
  have hc4_uv : c4 = u * u - 6 * (u * v) + v * v := by
    change (u - v) * (u - v) - (2 * c * s) * (2 * c * s) = u * u - 6 * (u * v) + v * v
    have hs2sq : (2 * c * s) * (2 * c * s) = 4 * (u * v) := by
      change (2 * c * s) * (2 * c * s) = 4 * ((c * c) * (s * s))
      simp only [Int.mul_assoc]
      have t1 : s * (2 * (c * s)) = 2 * (c * (s * s)) := by
        rw [← Int.mul_assoc s 2, Int.mul_comm s 2, Int.mul_assoc 2,
          ← Int.mul_assoc s c s, Int.mul_comm s c, Int.mul_assoc c s s]
      have t2 : c * (2 * (c * (s * s))) = 2 * (c * (c * (s * s))) := by
        rw [← Int.mul_assoc c 2, Int.mul_comm c 2, Int.mul_assoc 2]
      rw [t1, t2, ← Int.mul_assoc 2 2]
      rfl
    rw [hs2sq]
    simp only [Int.sub_mul, Int.mul_sub]
    rw [Int.mul_comm v u]
    omega
  have hs4_uv : s4 = 4 * (c * s) * (u - v) := by
    change 2 * (u - v) * (2 * c * s) = 4 * (c * s) * (u - v)
    rw [Int.mul_assoc 2 (u - v), Int.mul_comm (u - v) (2 * c * s),
      ← Int.mul_assoc 2 (2 * c * s), Int.mul_assoc 2 c s, ← Int.mul_assoc 2 2 (c * s)]
    rfl
  have hc7_eq : c3 * c4 - s3 * s4 =
      c * (u * (u * u) - 21 * (u * (u * v)) + 35 * (u * (v * v)) - 7 * (v * (v * v))) := by
    have hL1 : c3 * c4 = c * ((u - 3 * v) * (u * u - 6 * (u * v) + v * v)) := by
      change c * (u - 3 * v) * c4 = _
      rw [hc4_uv, Int.mul_assoc]
    have hL2 : s3 * s4 = c * (4 * v * (3 * u - v) * (u - v)) := by
      change s * (3 * u - v) * s4 = _
      rw [hs4_uv]
      have t : s * (3 * u - v) * (4 * (c * s) * (u - v)) =
          c * (4 * (s * s) * (3 * u - v) * (u - v)) := by
        rw [Int.mul_comm s (3 * u - v), Int.mul_assoc (3 * u - v) s,
          Int.mul_comm 4 (c * s), Int.mul_assoc (c * s) 4 (u - v),
          Int.mul_comm s (c * s * (4 * (u - v))),
          Int.mul_assoc (c * s) (4 * (u - v)) s, Int.mul_comm (4 * (u - v)) s,
          ← Int.mul_assoc (c * s) s (4 * (u - v)), Int.mul_assoc c s s,
          Int.mul_assoc c (s * s), Int.mul_comm (3 * u - v) (c * ((s * s) * (4 * (u - v)))),
          Int.mul_assoc c ((s * s) * (4 * (u - v))) (3 * u - v)]
        congr 1
        rw [Int.mul_comm (s * s) (4 * (u - v)), Int.mul_assoc 4 (u - v) (s * s),
          Int.mul_comm (u - v) (s * s), ← Int.mul_assoc 4 (s * s) (u - v),
          Int.mul_assoc (4 * (s * s)) (u - v) (3 * u - v), Int.mul_comm (u - v) (3 * u - v),
          ← Int.mul_assoc (4 * (s * s)) (3 * u - v) (u - v)]
      exact t
    rw [hL1, hL2, ← Int.mul_sub]
    congr 1
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
    have p1 : v * u = u * v := Int.mul_comm v u
    have p2 : v * (u * u) = u * (u * v) := by rw [Int.mul_comm v (u * u), Int.mul_assoc u]
    have p3 : v * (u * v) = u * (v * v) := by
      rw [← Int.mul_assoc v u v, Int.mul_comm v u, Int.mul_assoc u v v]
    have p4 : u * (6 * (u * v)) = 6 * (u * (u * v)) := by
      rw [← Int.mul_assoc u 6, Int.mul_comm u 6, Int.mul_assoc 6]
    have p5 : 3 * (v * (u * u)) = 3 * (u * (u * v)) := by rw [p2]
    have p6 : 3 * (v * (6 * (u * v))) = 18 * (u * (v * v)) := by
      rw [← Int.mul_assoc v 6, Int.mul_comm v 6, Int.mul_assoc 6, p3, ← Int.mul_assoc 3 6]; rfl
    have p7 : 4 * (v * (3 * (u * u))) = 12 * (u * (u * v)) := by
      rw [← Int.mul_assoc v 3, Int.mul_comm v 3, Int.mul_assoc 3, p2, ← Int.mul_assoc 4 3]; rfl
    have p8 : 4 * (v * (3 * (u * v))) = 12 * (u * (v * v)) := by
      rw [← Int.mul_assoc v 3, Int.mul_comm v 3, Int.mul_assoc 3, p3, ← Int.mul_assoc 4 3]; rfl
    have p9 : 4 * (v * (v * u)) = 4 * (u * (v * v)) := by
      rw [← Int.mul_assoc v v u, Int.mul_comm (v * v) u]
    rw [p4, p5, p6, p7, p8, p9]
    omega
  have hs7_eq : s3 * c4 + c3 * s4 =
      s * (7 * (u * (u * u)) - 35 * (u * (u * v)) + 21 * (u * (v * v)) - v * (v * v)) := by
    have hL1 : s3 * c4 = s * ((3 * u - v) * (u * u - 6 * (u * v) + v * v)) := by
      change s * (3 * u - v) * c4 = _
      rw [hc4_uv, Int.mul_assoc]
    have hL2 : c3 * s4 = s * (4 * u * (u - 3 * v) * (u - v)) := by
      change c * (u - 3 * v) * s4 = _
      rw [hs4_uv]
      have t : c * (u - 3 * v) * (4 * (c * s) * (u - v)) =
          s * (4 * (c * c) * (u - 3 * v) * (u - v)) := by
        rw [Int.mul_comm c (u - 3 * v), Int.mul_assoc (u - 3 * v) c,
          Int.mul_comm c s, Int.mul_comm 4 (s * c), Int.mul_assoc (s * c) 4 (u - v),
          Int.mul_comm c (s * c * (4 * (u - v))),
          Int.mul_assoc (s * c) (4 * (u - v)) c, Int.mul_comm (4 * (u - v)) c,
          ← Int.mul_assoc (s * c) c (4 * (u - v)), Int.mul_assoc s c c,
          Int.mul_assoc s (c * c), Int.mul_comm (u - 3 * v) (s * ((c * c) * (4 * (u - v)))),
          Int.mul_assoc s ((c * c) * (4 * (u - v))) (u - 3 * v)]
        congr 1
        rw [Int.mul_comm (c * c) (4 * (u - v)), Int.mul_assoc 4 (u - v) (c * c),
          Int.mul_comm (u - v) (c * c), ← Int.mul_assoc 4 (c * c) (u - v),
          Int.mul_assoc (4 * (c * c)) (u - v) (u - 3 * v), Int.mul_comm (u - v) (u - 3 * v),
          ← Int.mul_assoc (4 * (c * c)) (u - 3 * v) (u - v)]
      exact t
    rw [hL1, hL2, ← Int.mul_add]
    congr 1
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
    have p2 : v * (u * u) = u * (u * v) := by rw [Int.mul_comm v (u * u), Int.mul_assoc u]
    have p3 : v * (u * v) = u * (v * v) := by
      rw [← Int.mul_assoc v u v, Int.mul_comm v u, Int.mul_assoc u v v]
    have p4 : 3 * (u * (6 * (u * v))) = 18 * (u * (u * v)) := by
      rw [← Int.mul_assoc u 6, Int.mul_comm u 6, Int.mul_assoc 6, ← Int.mul_assoc 3 6]; rfl
    have p5 : v * (6 * (u * v)) = 6 * (u * (v * v)) := by
      rw [← Int.mul_assoc v 6, Int.mul_comm v 6, Int.mul_assoc 6, p3]
    have p6 : 4 * (u * (3 * (v * u))) = 12 * (u * (u * v)) := by
      rw [Int.mul_comm v u, ← Int.mul_assoc u 3, Int.mul_comm u 3, Int.mul_assoc 3,
        ← Int.mul_assoc 4 3]; rfl
    have p7 : 4 * (u * (3 * (v * v))) = 12 * (u * (v * v)) := by
      rw [← Int.mul_assoc u 3, Int.mul_comm u 3, Int.mul_assoc 3, ← Int.mul_assoc 4 3]; rfl
    rw [p2, p4, p5, p6, p7]
    omega
  have hp6 : c ^ 6 = u * (u * u) := by
    change c ^ 6 = (c * c) * ((c * c) * (c * c))
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have hp42 : c ^ 4 * s ^ 2 = u * (u * v) := by
    change c ^ 4 * s ^ 2 = (c * c) * ((c * c) * (s * s))
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have hp24 : c ^ 2 * s ^ 4 = u * (v * v) := by
    change c ^ 2 * s ^ 4 = (c * c) * ((s * s) * (s * s))
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have hp06 : s ^ 6 = v * (v * v) := by
    change s ^ 6 = (s * s) * ((s * s) * (s * s))
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have h2u : c ^ 2 = u := by
    change c ^ 2 = c * c
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
  have h2v : s ^ 2 = v := by
    change s ^ 2 = s * s
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
  have h21 : 21 * c ^ 4 * s ^ 2 = 21 * (c ^ 4 * s ^ 2) := Int.mul_assoc 21 (c ^ 4) (s ^ 2)
  have h35 : 35 * c ^ 2 * s ^ 4 = 35 * (c ^ 2 * s ^ 4) := Int.mul_assoc 35 (c ^ 2) (s ^ 4)
  have h35b : 35 * c ^ 4 * s ^ 2 = 35 * (c ^ 4 * s ^ 2) := Int.mul_assoc 35 (c ^ 4) (s ^ 2)
  have h21b : 21 * c ^ 2 * s ^ 4 = 21 * (c ^ 2 * s ^ 4) := Int.mul_assoc 21 (c ^ 2) (s ^ 4)
  rw [h21, h35, h35b, h21b, hp6, hp42, hp24, hp06, h2u, h2v, ← hc7_eq, ← hs7_eq]
  have hsqL : ∀ x : Int, x ^ 2 = x * x := by
    intro x; simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
  rw [hsqL (c3 * c4 - s3 * s4), hsqL (s3 * c4 + c3 * s4)]
  exact hnorm7

-- 128. Jyeṣṭhadeva Yuktibhāṣā Ch. 6 — Exact 8th-Power Sum 90·∑k⁸ (Continuous ∑k¹..∑k⁸ Ladder!)
def eighthPowerSum : Nat → Int
  | 0 => 0
  | n + 1 => eighthPowerSum n + ((n : Int) + 1) ^ 8

private theorem eighth_step_poly (m : Int) :
    m * (2 * m + 1) * (5 * m ^ 6 + 15 * m ^ 5 + 5 * m ^ 4 - 15 * m ^ 3 - m ^ 2 + 9 * m - 3) +
      90 * (m + 1) ^ 7 =
      (m + 2) * (2 * m + 3) *
        (5 * (m + 1) ^ 6 + 15 * (m + 1) ^ 5 + 5 * (m + 1) ^ 4 - 15 * (m + 1) ^ 3 -
          (m + 1) ^ 2 + 9 * (m + 1) - 3) := by
  let m2 := m * m
  let m3 := m * m2
  let m4 := m * m3
  let m5 := m * m4
  let m6 := m * m5
  let m7 := m * m6
  let m8 := m * m7
  have hL2 : (m + 1) ^ 7 = m7 + 7 * m6 + 21 * m5 + 35 * m4 + 35 * m3 + 21 * m2 + 7 * m + 1 := by
    have h4 : (m + 1) ^ 4 = m4 + 4 * m3 + 6 * m2 + 4 * m + 1 := by
      change (m + 1) ^ 4 = m * (m * (m * m)) + 4 * (m * (m * m)) + 6 * (m * m) + 4 * m + 1
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]
      omega
    have h3 : (m + 1) ^ 3 = m3 + 3 * m2 + 3 * m + 1 := by
      change (m + 1) ^ 3 = m * (m * m) + 3 * (m * m) + 3 * m + 1
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]
      omega
    have h7 : (m + 1) ^ 7 = (m + 1) ^ 4 * (m + 1) ^ 3 := by
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
    rw [h7, h4, h3]
    change (m4 + 4 * m3 + 6 * m2 + 4 * m + 1) * (m3 + 3 * m2 + 3 * m + 1) =
      m7 + 7 * m6 + 21 * m5 + 35 * m4 + 35 * m3 + 21 * m2 + 7 * m + 1
    have q43 : m4 * m3 = m7 := by
      change (m * (m * (m * m))) * (m * (m * m)) = m * (m * (m * (m * (m * (m * m))))); simp only [Int.mul_assoc]
    have q42 : m4 * m2 = m6 := by
      change (m * (m * (m * m))) * (m * m) = m * (m * (m * (m * (m * m)))); simp only [Int.mul_assoc]
    have q41 : m4 * m = m5 := by
      change (m * (m * (m * m))) * m = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
    have q33 : m3 * m3 = m6 := by
      change (m * (m * m)) * (m * (m * m)) = m * (m * (m * (m * (m * m)))); simp only [Int.mul_assoc]
    have q32 : m3 * m2 = m5 := by
      change (m * (m * m)) * (m * m) = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
    have q31 : m3 * m = m4 := by
      change (m * (m * m)) * m = m * (m * (m * m)); simp only [Int.mul_assoc]
    have q23 : m2 * m3 = m5 := by
      change (m * m) * (m * (m * m)) = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
    have q22 : m2 * m2 = m4 := by
      change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
    have q21 : m2 * m = m3 := by
      change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
    have q13 : m * m3 = m4 := rfl
    have q12 : m * m2 = m3 := rfl
    have q11 : m * m = m2 := rfl
    simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
    have a1 : m4 * (3 * m2) = 3 * m6 := by rw [← Int.mul_assoc, Int.mul_comm m4 3, Int.mul_assoc, q42]
    have a2 : m4 * (3 * m) = 3 * m5 := by rw [← Int.mul_assoc, Int.mul_comm m4 3, Int.mul_assoc, q41]
    have a3 : 4 * m3 * m3 = 4 * m6 := by rw [Int.mul_assoc 4, q33]
    have a4 : 4 * m3 * (3 * m2) = 12 * m5 := by
      rw [Int.mul_assoc 4, ← Int.mul_assoc m3 3, Int.mul_comm m3 3, Int.mul_assoc 3, q32, ← Int.mul_assoc 4 3]; rfl
    have a5 : 4 * m3 * (3 * m) = 12 * m4 := by
      rw [Int.mul_assoc 4, ← Int.mul_assoc m3 3, Int.mul_comm m3 3, Int.mul_assoc 3, q31, ← Int.mul_assoc 4 3]; rfl
    have a6 : 6 * m2 * m3 = 6 * m5 := by rw [Int.mul_assoc 6, q23]
    have a7 : 6 * m2 * (3 * m2) = 18 * m4 := by
      rw [Int.mul_assoc 6, ← Int.mul_assoc m2 3, Int.mul_comm m2 3, Int.mul_assoc 3, q22, ← Int.mul_assoc 6 3]; rfl
    have a8 : 6 * m2 * (3 * m) = 18 * m3 := by
      rw [Int.mul_assoc 6, ← Int.mul_assoc m2 3, Int.mul_comm m2 3, Int.mul_assoc 3, q21, ← Int.mul_assoc 6 3]; rfl
    have a9 : 4 * m * m3 = 4 * m4 := by rw [Int.mul_assoc 4, q13]
    have a10 : 4 * m * (3 * m2) = 12 * m3 := by
      rw [Int.mul_assoc 4, ← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3, q12, ← Int.mul_assoc 4 3]; rfl
    have a11 : 4 * m * (3 * m) = 12 * m2 := by
      rw [Int.mul_assoc 4, ← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3, q11, ← Int.mul_assoc 4 3]; rfl
    rw [q43, a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11]
    omega
  have hP0 : 5 * m ^ 6 + 15 * m ^ 5 + 5 * m ^ 4 - 15 * m ^ 3 - m ^ 2 + 9 * m - 3 =
      5 * m6 + 15 * m5 + 5 * m4 - 15 * m3 - m2 + 9 * m - 3 := by
    change 5 * m ^ 6 + 15 * m ^ 5 + 5 * m ^ 4 - 15 * m ^ 3 - m ^ 2 + 9 * m - 3 =
      5 * (m * (m * (m * (m * (m * m))))) + 15 * (m * (m * (m * (m * m)))) +
        5 * (m * (m * (m * m))) - 15 * (m * (m * m)) - (m * m) + 9 * m - 3
    simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
  have hprefL : m * (2 * m + 1) = 2 * m2 + m := by
    change m * (2 * m + 1) = 2 * (m * m) + m
    rw [Int.mul_add, Int.mul_one, ← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2]
  have hL1 : (2 * m2 + m) * (5 * m6 + 15 * m5 + 5 * m4 - 15 * m3 - m2 + 9 * m - 3) =
      10 * m8 + 35 * m7 + 25 * m6 - 25 * m5 - 17 * m4 + 17 * m3 + 3 * m2 - 3 * m := by
    have p26 : m2 * m6 = m8 := by
      change (m * m) * (m * (m * (m * (m * (m * m))))) = m * (m * (m * (m * (m * (m * (m * m)))))); simp only [Int.mul_assoc]
    have p25 : m2 * m5 = m7 := by
      change (m * m) * (m * (m * (m * (m * m)))) = m * (m * (m * (m * (m * (m * m))))); simp only [Int.mul_assoc]
    have p24 : m2 * m4 = m6 := by
      change (m * m) * (m * (m * (m * m))) = m * (m * (m * (m * (m * m)))); simp only [Int.mul_assoc]
    have p23 : m2 * m3 = m5 := by
      change (m * m) * (m * (m * m)) = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
    have p22 : m2 * m2 = m4 := by
      change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
    have p21 : m2 * m = m3 := by
      change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
    have p16 : m * m6 = m7 := rfl
    have p15 : m * m5 = m6 := rfl
    have p14 : m * m4 = m5 := rfl
    have p13 : m * m3 = m4 := rfl
    have p12 : m * m2 = m3 := rfl
    have p11 : m * m = m2 := rfl
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have b1 : 2 * m2 * (5 * m6) = 10 * m8 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 5, Int.mul_comm m2 5, Int.mul_assoc 5, p26, ← Int.mul_assoc 2 5]; rfl
    have b2 : 2 * m2 * (15 * m5) = 30 * m7 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 15, Int.mul_comm m2 15, Int.mul_assoc 15, p25, ← Int.mul_assoc 2 15]; rfl
    have b3 : 2 * m2 * (5 * m4) = 10 * m6 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 5, Int.mul_comm m2 5, Int.mul_assoc 5, p24, ← Int.mul_assoc 2 5]; rfl
    have b4 : 2 * m2 * (15 * m3) = 30 * m5 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 15, Int.mul_comm m2 15, Int.mul_assoc 15, p23, ← Int.mul_assoc 2 15]; rfl
    have b5 : 2 * m2 * m2 = 2 * m4 := by rw [Int.mul_assoc 2, p22]
    have b6 : 2 * m2 * (9 * m) = 18 * m3 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 9, Int.mul_comm m2 9, Int.mul_assoc 9, p21, ← Int.mul_assoc 2 9]; rfl
    have b7 : 2 * m2 * 3 = 6 * m2 := by rw [Int.mul_comm (2 * m2) 3, ← Int.mul_assoc 3 2]; rfl
    have b8 : m * (5 * m6) = 5 * m7 := by rw [← Int.mul_assoc m 5, Int.mul_comm m 5, Int.mul_assoc 5, p16]
    have b9 : m * (15 * m5) = 15 * m6 := by rw [← Int.mul_assoc m 15, Int.mul_comm m 15, Int.mul_assoc 15, p15]
    have b10 : m * (5 * m4) = 5 * m5 := by rw [← Int.mul_assoc m 5, Int.mul_comm m 5, Int.mul_assoc 5, p14]
    have b11 : m * (15 * m3) = 15 * m4 := by rw [← Int.mul_assoc m 15, Int.mul_comm m 15, Int.mul_assoc 15, p13]
    have b12 : m * (9 * m) = 9 * m2 := by rw [← Int.mul_assoc m 9, Int.mul_comm m 9, Int.mul_assoc 9, p11]
    have b13 : m * 3 = 3 * m := Int.mul_comm m 3
    rw [b1, b2, b3, b4, b5, b6, b7, b8, b9, b10, b11, p12, b12, b13]
    omega
  have hP1 : 5 * (m + 1) ^ 6 + 15 * (m + 1) ^ 5 + 5 * (m + 1) ^ 4 - 15 * (m + 1) ^ 3 -
      (m + 1) ^ 2 + 9 * (m + 1) - 3 =
      5 * m6 + 45 * m5 + 155 * m4 + 255 * m3 + 209 * m2 + 87 * m + 15 := by
    have p6 : (m + 1) ^ 6 = m6 + 6 * m5 + 15 * m4 + 20 * m3 + 15 * m2 + 6 * m + 1 := by
      have p3 : (m + 1) ^ 3 = m3 + 3 * m2 + 3 * m + 1 := by
        change (m + 1) ^ 3 = m * (m * m) + 3 * (m * m) + 3 * m + 1
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]
        omega
      have h6 : (m + 1) ^ 6 = (m + 1) ^ 3 * (m + 1) ^ 3 := by
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.mul_assoc]
      rw [h6, p3]
      have q33 : m3 * m3 = m6 := by
        change (m * (m * m)) * (m * (m * m)) = m * (m * (m * (m * (m * m)))); simp only [Int.mul_assoc]
      have q32 : m3 * m2 = m5 := by
        change (m * (m * m)) * (m * m) = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
      have q31 : m3 * m = m4 := by
        change (m * (m * m)) * m = m * (m * (m * m)); simp only [Int.mul_assoc]
      have q23 : m2 * m3 = m5 := by
        change (m * m) * (m * (m * m)) = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
      have q22 : m2 * m2 = m4 := by
        change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
      have q21 : m2 * m = m3 := by
        change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have s1 : m3 * (3 * m2) = 3 * m5 := by rw [← Int.mul_assoc, Int.mul_comm m3 3, Int.mul_assoc, q32]
      have s2 : m3 * (3 * m) = 3 * m4 := by rw [← Int.mul_assoc, Int.mul_comm m3 3, Int.mul_assoc, q31]
      have s3 : 3 * m2 * m3 = 3 * m5 := by rw [Int.mul_assoc 3, q23]
      have s4 : 3 * m2 * (3 * m2) = 9 * m4 := by
        rw [Int.mul_assoc 3, ← Int.mul_assoc m2 3, Int.mul_comm m2 3, Int.mul_assoc 3, q22, ← Int.mul_assoc 3 3]; rfl
      have s5 : 3 * m2 * (3 * m) = 9 * m3 := by
        rw [Int.mul_assoc 3, ← Int.mul_assoc m2 3, Int.mul_comm m2 3, Int.mul_assoc 3, q21, ← Int.mul_assoc 3 3]; rfl
      have s6 : 3 * m * m3 = 3 * m4 := by rw [Int.mul_assoc 3]
      have s7 : 3 * m * (3 * m2) = 9 * m3 := by
        rw [Int.mul_assoc 3, ← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3, ← Int.mul_assoc 3 3]; rfl
      have s8 : 3 * m * (3 * m) = 9 * m2 := by
        rw [Int.mul_assoc 3, ← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3, ← Int.mul_assoc 3 3]; rfl
      rw [q33, s1, s2, s3, s4, s5, s6, s7, s8]
      omega
    have p5 : (m + 1) ^ 5 = m5 + 5 * m4 + 10 * m3 + 10 * m2 + 5 * m + 1 := by
      change (m + 1) ^ 5 = m * (m * (m * (m * m))) + 5 * (m * (m * (m * m))) +
        10 * (m * (m * m)) + 10 * (m * m) + 5 * m + 1
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]
      omega
    have p4 : (m + 1) ^ 4 = m4 + 4 * m3 + 6 * m2 + 4 * m + 1 := by
      change (m + 1) ^ 4 = m * (m * (m * m)) + 4 * (m * (m * m)) + 6 * (m * m) + 4 * m + 1
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]
      omega
    have p3 : (m + 1) ^ 3 = m3 + 3 * m2 + 3 * m + 1 := by
      change (m + 1) ^ 3 = m * (m * m) + 3 * (m * m) + 3 * m + 1
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]
      omega
    have p2 : (m + 1) ^ 2 = m2 + 2 * m + 1 := by
      change (m + 1) ^ 2 = m * m + 2 * m + 1
      simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add]
      omega
    rw [p6, p5, p4, p3, p2]
    omega
  have hprefR : (m + 2) * (2 * m + 3) = 2 * m2 + 7 * m + 6 := by
    change (m + 2) * (2 * m + 3) = 2 * (m * m) + 7 * m + 6
    simp only [Int.add_mul, Int.mul_add]
    have t1 : m * (2 * m) = 2 * (m * m) := by rw [← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2]
    have t2 : m * 3 = 3 * m := Int.mul_comm m 3
    rw [t1, t2]
    omega
  have hR : (2 * m2 + 7 * m + 6) * (5 * m6 + 45 * m5 + 155 * m4 + 255 * m3 + 209 * m2 + 87 * m + 15) =
      10 * m8 + 125 * m7 + 655 * m6 + 1865 * m5 + 3133 * m4 + 3167 * m3 + 1893 * m2 + 627 * m + 90 := by
    have p26 : m2 * m6 = m8 := by
      change (m * m) * (m * (m * (m * (m * (m * m))))) = m * (m * (m * (m * (m * (m * (m * m)))))); simp only [Int.mul_assoc]
    have p25 : m2 * m5 = m7 := by
      change (m * m) * (m * (m * (m * (m * m)))) = m * (m * (m * (m * (m * (m * m))))); simp only [Int.mul_assoc]
    have p24 : m2 * m4 = m6 := by
      change (m * m) * (m * (m * (m * m))) = m * (m * (m * (m * (m * m)))); simp only [Int.mul_assoc]
    have p23 : m2 * m3 = m5 := by
      change (m * m) * (m * (m * m)) = m * (m * (m * (m * m))); simp only [Int.mul_assoc]
    have p22 : m2 * m2 = m4 := by
      change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
    have p21 : m2 * m = m3 := by
      change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
    have p16 : m * m6 = m7 := rfl
    have p15 : m * m5 = m6 := rfl
    have p14 : m * m4 = m5 := rfl
    have p13 : m * m3 = m4 := rfl
    have p12 : m * m2 = m3 := rfl
    have p11 : m * m = m2 := rfl
    simp only [Int.add_mul, Int.mul_add]
    have c1 : 2 * m2 * (5 * m6) = 10 * m8 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 5, Int.mul_comm m2 5, Int.mul_assoc 5, p26, ← Int.mul_assoc 2 5]; rfl
    have c2 : 2 * m2 * (45 * m5) = 90 * m7 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 45, Int.mul_comm m2 45, Int.mul_assoc 45, p25, ← Int.mul_assoc 2 45]; rfl
    have c3 : 2 * m2 * (155 * m4) = 310 * m6 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 155, Int.mul_comm m2 155, Int.mul_assoc 155, p24, ← Int.mul_assoc 2 155]; rfl
    have c4 : 2 * m2 * (255 * m3) = 510 * m5 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 255, Int.mul_comm m2 255, Int.mul_assoc 255, p23, ← Int.mul_assoc 2 255]; rfl
    have c5 : 2 * m2 * (209 * m2) = 418 * m4 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 209, Int.mul_comm m2 209, Int.mul_assoc 209, p22, ← Int.mul_assoc 2 209]; rfl
    have c6 : 2 * m2 * (87 * m) = 174 * m3 := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc m2 87, Int.mul_comm m2 87, Int.mul_assoc 87, p21, ← Int.mul_assoc 2 87]; rfl
    have c7 : 2 * m2 * 15 = 30 * m2 := by rw [Int.mul_comm (2 * m2) 15, ← Int.mul_assoc 15 2]; rfl
    have c8 : 7 * m * (5 * m6) = 35 * m7 := by
      rw [Int.mul_assoc 7, ← Int.mul_assoc m 5, Int.mul_comm m 5, Int.mul_assoc 5, p16, ← Int.mul_assoc 7 5]; rfl
    have c9 : 7 * m * (45 * m5) = 315 * m6 := by
      rw [Int.mul_assoc 7, ← Int.mul_assoc m 45, Int.mul_comm m 45, Int.mul_assoc 45, p15, ← Int.mul_assoc 7 45]; rfl
    have c10 : 7 * m * (155 * m4) = 1085 * m5 := by
      rw [Int.mul_assoc 7, ← Int.mul_assoc m 155, Int.mul_comm m 155, Int.mul_assoc 155, p14, ← Int.mul_assoc 7 155]; rfl
    have c11 : 7 * m * (255 * m3) = 1785 * m4 := by
      rw [Int.mul_assoc 7, ← Int.mul_assoc m 255, Int.mul_comm m 255, Int.mul_assoc 255, p13, ← Int.mul_assoc 7 255]; rfl
    have c12 : 7 * m * (209 * m2) = 1463 * m3 := by
      rw [Int.mul_assoc 7, ← Int.mul_assoc m 209, Int.mul_comm m 209, Int.mul_assoc 209, p12, ← Int.mul_assoc 7 209]; rfl
    have c13 : 7 * m * (87 * m) = 609 * m2 := by
      rw [Int.mul_assoc 7, ← Int.mul_assoc m 87, Int.mul_comm m 87, Int.mul_assoc 87, p11, ← Int.mul_assoc 7 87]; rfl
    have c14 : 7 * m * 15 = 105 * m := by rw [Int.mul_comm (7 * m) 15, ← Int.mul_assoc 15 7]; rfl
    have c15 : 6 * (5 * m6) = 30 * m6 := by rw [← Int.mul_assoc 6 5]; rfl
    have c16 : 6 * (45 * m5) = 270 * m5 := by rw [← Int.mul_assoc 6 45]; rfl
    have c17 : 6 * (155 * m4) = 930 * m4 := by rw [← Int.mul_assoc 6 155]; rfl
    have c18 : 6 * (255 * m3) = 1530 * m3 := by rw [← Int.mul_assoc 6 255]; rfl
    have c19 : 6 * (209 * m2) = 1254 * m2 := by rw [← Int.mul_assoc 6 209]; rfl
    have c20 : 6 * (87 * m) = 522 * m := by rw [← Int.mul_assoc 6 87]; rfl
    rw [c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11, c12, c13, c14, c15, c16, c17, c18, c19, c20]
    omega
  rw [hprefL, hP0, hL1, hL2, hprefR, hP1, hR]
  omega

theorem jyesthadeva_sum_eighth_powers (n : Nat) :
    90 * eighthPowerSum n =
      (n : Int) * ((n : Int) + 1) * (2 * (n : Int) + 1) *
        (5 * (n : Int) ^ 6 + 15 * (n : Int) ^ 5 + 5 * (n : Int) ^ 4 -
          15 * (n : Int) ^ 3 - (n : Int) ^ 2 + 9 * (n : Int) - 3) := by
  induction n with
  | zero => decide
  | succ k ih =>
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [eighthPowerSum, Int.mul_add, ih, hcast]
    have hL : (k : Int) * ((k : Int) + 1) * (2 * (k : Int) + 1) *
        (5 * (k : Int) ^ 6 + 15 * (k : Int) ^ 5 + 5 * (k : Int) ^ 4 -
          15 * (k : Int) ^ 3 - (k : Int) ^ 2 + 9 * (k : Int) - 3) +
        90 * ((k : Int) + 1) ^ 8 =
        ((k : Int) + 1) *
          ((k : Int) * (2 * (k : Int) + 1) *
            (5 * (k : Int) ^ 6 + 15 * (k : Int) ^ 5 + 5 * (k : Int) ^ 4 -
              15 * (k : Int) ^ 3 - (k : Int) ^ 2 + 9 * (k : Int) - 3) +
           90 * ((k : Int) + 1) ^ 7) := by
      have p1 : (k : Int) * ((k : Int) + 1) * (2 * (k : Int) + 1) =
          ((k : Int) + 1) * ((k : Int) * (2 * (k : Int) + 1)) := by
        rw [Int.mul_comm (k : Int) ((k : Int) + 1), Int.mul_assoc]
      have p2 : 90 * ((k : Int) + 1) ^ 8 = ((k : Int) + 1) * (90 * ((k : Int) + 1) ^ 7) := by
        rw [Int.pow_succ, Int.mul_comm (((k : Int) + 1) ^ 7) ((k : Int) + 1),
          ← Int.mul_assoc 90, Int.mul_comm 90 ((k : Int) + 1), Int.mul_assoc]
      rw [p1, Int.mul_assoc ((k : Int) + 1), p2, ← Int.mul_add]
    have hR : ((k : Int) + 1) * ((k : Int) + 1 + 1) * (2 * ((k : Int) + 1) + 1) *
        (5 * ((k : Int) + 1) ^ 6 + 15 * ((k : Int) + 1) ^ 5 + 5 * ((k : Int) + 1) ^ 4 -
          15 * ((k : Int) + 1) ^ 3 - ((k : Int) + 1) ^ 2 + 9 * ((k : Int) + 1) - 3) =
        ((k : Int) + 1) *
          (((k : Int) + 2) * (2 * (k : Int) + 3) *
            (5 * ((k : Int) + 1) ^ 6 + 15 * ((k : Int) + 1) ^ 5 + 5 * ((k : Int) + 1) ^ 4 -
              15 * ((k : Int) + 1) ^ 3 - ((k : Int) + 1) ^ 2 + 9 * ((k : Int) + 1) - 3)) := by
      have e1 : (k : Int) + 1 + 1 = (k : Int) + 2 := by omega
      have e2 : 2 * ((k : Int) + 1) + 1 = 2 * (k : Int) + 3 := by omega
      rw [e1, e2, Int.mul_assoc ((k : Int) + 1), Int.mul_assoc ((k : Int) + 1)]
    rw [hL, hR, eighth_step_poly (k : Int)]

-- 129. Virahāṅka / Hemacandra — Vajda's Universal 3-Parameter Fibonacci Identity (9-Theorem Library!)
def fib11 : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => fib11 (n + 1) + fib11 n

private theorem fib11_add (m n : Nat) :
    fib11 (m + n + 1) = fib11 (m + 1) * fib11 (n + 1) + fib11 m * fib11 n := by
  induction n generalizing m with
  | zero => simp [fib11]
  | succ k ih =>
    have h1 : m + (k + 1) + 1 = (m + 1) + k + 1 := by omega
    rw [h1, ih (m + 1)]
    have h2 : fib11 (m + 1 + 1) = fib11 (m + 1) + fib11 m := rfl
    have h3 : fib11 (k + 1 + 1) = fib11 (k + 1) + fib11 k := rfl
    rw [h2, h3]
    simp only [Int.add_mul, Int.mul_add]
    omega

theorem virahanka_vajda_identity (n i j : Nat) :
    fib11 (n + i) * fib11 (n + j) - fib11 n * fib11 (n + i + j) =
      (-1 : Int) ^ n * fib11 i * fib11 j := by
  induction n with
  | zero =>
    simp [fib11]
  | succ k ih =>
    have hA : fib11 (k + 1 + i) * fib11 (k + 1 + j) + fib11 (k + i) * fib11 (k + j) =
        fib11 (2 * k + i + j + 1) := by
      have e1 : 2 * k + i + j + 1 = (k + i) + (k + j) + 1 := by omega
      have e2 : k + 1 + i = k + i + 1 := by omega
      have e3 : k + 1 + j = k + j + 1 := by omega
      rw [e1, e2, e3, fib11_add (k + i) (k + j)]
    have hB : fib11 (k + 1) * fib11 (k + 1 + i + j) + fib11 k * fib11 (k + i + j) =
        fib11 (2 * k + i + j + 1) := by
      have e1 : 2 * k + i + j + 1 = k + (k + i + j) + 1 := by omega
      have e2 : k + 1 + i + j = k + i + j + 1 := by omega
      rw [e1, e2, fib11_add k (k + i + j)]
    have hstep : fib11 (k + 1 + i) * fib11 (k + 1 + j) - fib11 (k + 1) * fib11 (k + 1 + i + j) =
        -(fib11 (k + i) * fib11 (k + j) - fib11 k * fib11 (k + i + j)) := by
      omega
    rw [hstep, ih, Int.pow_succ]
    have hneg : -((-1 : Int) ^ k * fib11 i * fib11 j) = (-1 : Int) ^ k * (-1) * fib11 i * fib11 j := by
      rw [Int.mul_neg, Int.mul_one, Int.neg_mul, Int.neg_mul]
    exact hneg

-- 130. Nārāyaṇa Paṇḍita Gaṇitakaumudī — Order-7 Falling-Septic Sum
def fallingSepticSum : Nat → Nat
  | 0 => 0
  | n + 1 => fallingSepticSum n + (n + 1) * (n + 2) * (n + 3) * (n + 4) * (n + 5) * (n + 6) * (n + 7)

theorem narayana_falling_septic_sum (n : Nat) :
    8 * fallingSepticSum n = n * (n + 1) * (n + 2) * (n + 3) * (n + 4) * (n + 5) * (n + 6) * (n + 7) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [fallingSepticSum, Nat.mul_add, ih]
    let P : Nat := (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7)
    have hL : k * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) = k * P := by
      change k * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) =
        k * ((k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7))
      simp only [Nat.mul_assoc]
    have hR : (k + 1) * (k + 1 + 1) * (k + 1 + 2) * (k + 1 + 3) * (k + 1 + 4) * (k + 1 + 5) *
        (k + 1 + 6) * (k + 1 + 7) = P * (k + 8) := rfl
    rw [hL, hR]
    change k * P + 8 * P = P * (k + 8)
    rw [← Nat.add_mul, Nat.mul_comm (k + 8) P]

-- 131. Piṅgala Chandaḥśāstra — Meru-Prastāra Central-Binomial Sum-of-Squares ∑ C(n,k)² = C(2n,n) (9-Theorem Library!)
def meru11 : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => meru11 n k + meru11 n (k + 1)

def sqBinomSum (n : Nat) : Nat → Nat
  | 0 => meru11 n 0 * meru11 n 0
  | j + 1 => sqBinomSum n j + meru11 n (j + 1) * meru11 n (j + 1)

private def vandSum11 (m n r : Nat) : Nat → Nat
  | 0 => meru11 m 0 * meru11 n r
  | j + 1 => vandSum11 m n r j + meru11 m (j + 1) * meru11 n (r - (j + 1))

private theorem meru11_self (n : Nat) : meru11 n n = 1 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have hgt : ∀ a b : Nat, a < b → meru11 a b = 0 := by
      intro a
      induction a with
      | zero =>
        intro b hb
        cases b with
        | zero => omega
        | succ _ => rfl
      | succ a iha =>
        intro b hb
        cases b with
        | zero => omega
        | succ b =>
          simp only [meru11, iha b (by omega), iha (b + 1) (by omega)]
    simp only [meru11, ih, hgt k (k + 1) (by omega)]

private theorem meru11_symm (n k : Nat) (hk : k ≤ n) : meru11 n (n - k) = meru11 n k := by
  induction n generalizing k with
  | zero =>
    have hk0 : k = 0 := by omega
    subst hk0
    rfl
  | succ n ih =>
    cases k with
    | zero =>
      rw [Nat.sub_zero, meru11_self]
      rfl
    | succ k =>
      by_cases hkn : k = n
      · subst hkn
        have e : k + 1 - (k + 1) = 0 := by omega
        rw [e, meru11_self]
        rfl
      · have hlt : k < n := by omega
        have e1 : n + 1 - (k + 1) = (n - (k + 1)) + 1 := by omega
        have e2 : n - k = (n - (k + 1)) + 1 := by omega
        rw [e1, meru11, meru11]
        have s1 := ih (k + 1) (by omega)
        have s2 := ih k (by omega)
        rw [e2] at s2
        rw [s1, s2, Nat.add_comm]

private theorem vand11_zero_m (n r j : Nat) : vandSum11 0 n r j = meru11 n r := by
  induction j with
  | zero => simp [vandSum11, meru11]
  | succ k ih => simp [vandSum11, meru11, ih]

private theorem vand11_succ_split (m n r j : Nat) (hj : j ≤ r) :
    vandSum11 (m + 1) n (r + 1) (j + 1) =
      vandSum11 m n (r + 1) (j + 1) + vandSum11 m n r j := by
  induction j with
  | zero =>
    simp only [vandSum11, meru11, Nat.one_mul]
    have e1 : r + 1 - 1 = r := by omega
    rw [e1, Nat.add_mul, Nat.one_mul]
    omega
  | succ k ih =>
    have hk : k ≤ r := by omega
    have hsub : r + 1 - (k + 2) = r - (k + 1) := by omega
    have hL : vandSum11 (m + 1) n (r + 1) (k + 2) =
        vandSum11 (m + 1) n (r + 1) (k + 1) + meru11 (m + 1) (k + 2) * meru11 n (r + 1 - (k + 2)) := rfl
    have hR1 : vandSum11 m n (r + 1) (k + 2) =
        vandSum11 m n (r + 1) (k + 1) + meru11 m (k + 2) * meru11 n (r + 1 - (k + 2)) := rfl
    have hR2 : vandSum11 m n r (k + 1) =
        vandSum11 m n r k + meru11 m (k + 1) * meru11 n (r - (k + 1)) := rfl
    have hp : meru11 (m + 1) (k + 2) = meru11 m (k + 1) + meru11 m (k + 2) := rfl
    rw [hL, hR1, hR2, ih hk, hp, Nat.add_mul, hsub]
    omega

private theorem vand11_eval (m n r : Nat) : vandSum11 m n r r = meru11 (m + n) r := by
  induction m generalizing r with
  | zero => rw [vand11_zero_m, Nat.zero_add]
  | succ m ih =>
    cases r with
    | zero => simp [vandSum11, meru11]
    | succ r =>
      have hmn : m + 1 + n = (m + n) + 1 := by omega
      rw [hmn, meru11, vand11_succ_split m n r r (Nat.le_refl r), ih (r + 1), ih r, Nat.add_comm]

private theorem sqBinomSum_eq_vand (n j : Nat) (hj : j ≤ n) :
    sqBinomSum n j = vandSum11 n n n j := by
  induction j with
  | zero =>
    simp only [sqBinomSum, vandSum11, meru11_self, meru11]
  | succ k ih =>
    have hk : k ≤ n := by omega
    simp only [sqBinomSum, vandSum11, ih hk, meru11_symm n (k + 1) hj]

theorem pingala_central_binomial_sq_sum (n : Nat) :
    sqBinomSum n n = meru11 (2 * n) n := by
  rw [sqBinomSum_eq_vand n n (Nat.le_refl n), vand11_eval n n n]
  have h2 : n + n = 2 * n := by omega
  rw [h2]

-- 132. Śrīdhara Pāṭīgaṇita — Sum of Even Fourth Powers 15·∑_{k=1}^n (2k)⁴ = 8n(n+1)(2n+1)(3n²+3n-1)
def evenFourthSum : Nat → Int
  | 0 => 0
  | n + 1 => evenFourthSum n + (2 * ((n : Int) + 1)) ^ 4

theorem sridhara_sum_even_fourth_powers (n : Nat) :
    15 * evenFourthSum n =
      8 * (n : Int) * ((n : Int) + 1) * (2 * (n : Int) + 1) * (3 * (n : Int) ^ 2 + 3 * (n : Int) - 1) := by
  induction n with
  | zero => decide
  | succ k ih =>
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [evenFourthSum, Int.mul_add, ih, hcast]
    have hstep : ∀ m : Int,
        8 * m * (m + 1) * (2 * m + 1) * (3 * m ^ 2 + 3 * m - 1) + 15 * (2 * (m + 1)) ^ 4 =
          8 * (m + 1) * (m + 1 + 1) * (2 * (m + 1) + 1) * (3 * (m + 1) ^ 2 + 3 * (m + 1) - 1) := by
      intro m
      have h16 : 15 * (2 * (m + 1)) ^ 4 = 8 * (m + 1) * (30 * (m + 1) ^ 3) := by
        have e : (2 * (m + 1)) ^ 4 = 16 * ((m + 1) * (m + 1) ^ 3) := by
          simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one]
          have c1 : (2 * (m + 1)) * (2 * (m + 1)) = 4 * ((m + 1) * (m + 1)) := by
            simp only [Int.mul_assoc]
            rw [← Int.mul_assoc (m + 1) 2, Int.mul_comm (m + 1) 2, Int.mul_assoc 2, ← Int.mul_assoc 2 2]; rfl
          have c2 : ((2 * (m + 1)) * (2 * (m + 1))) * ((2 * (m + 1)) * (2 * (m + 1))) =
              16 * (((m + 1) * (m + 1)) * ((m + 1) * (m + 1))) := by
            rw [c1]
            simp only [Int.mul_assoc]
            rw [← Int.mul_assoc (m + 1) 4, Int.mul_comm (m + 1) 4, Int.mul_assoc 4,
              ← Int.mul_assoc (m + 1) 4, Int.mul_comm (m + 1) 4, Int.mul_assoc 4, ← Int.mul_assoc 4 4]; rfl
          have c3 : (2 * (m + 1)) * (2 * (m + 1)) * (2 * (m + 1)) * (2 * (m + 1)) =
              ((2 * (m + 1)) * (2 * (m + 1))) * ((2 * (m + 1)) * (2 * (m + 1))) := by
            simp only [Int.mul_assoc]
          rw [c3, c2]
          simp only [Int.mul_assoc]
        rw [e]
        have f : 15 * (16 * ((m + 1) * (m + 1) ^ 3)) = 8 * (m + 1) * (30 * (m + 1) ^ 3) := by
          rw [← Int.mul_assoc 15 16]
          have n1 : (15 : Int) * 16 = 8 * 30 := by decide
          rw [n1, Int.mul_assoc 8 30, ← Int.mul_assoc 30 (m + 1), Int.mul_comm 30 (m + 1),
            Int.mul_assoc (m + 1) 30, ← Int.mul_assoc 8 (m + 1)]
        exact f
      have hL : 8 * m * (m + 1) * (2 * m + 1) * (3 * m ^ 2 + 3 * m - 1) + 15 * (2 * (m + 1)) ^ 4 =
          8 * (m + 1) * (m * (2 * m + 1) * (3 * m ^ 2 + 3 * m - 1) + 30 * (m + 1) ^ 3) := by
        rw [h16]
        have p1 : 8 * m * (m + 1) * (2 * m + 1) * (3 * m ^ 2 + 3 * m - 1) =
            8 * (m + 1) * (m * (2 * m + 1) * (3 * m ^ 2 + 3 * m - 1)) := by
          rw [Int.mul_assoc 8 m (m + 1), Int.mul_comm m (m + 1), ← Int.mul_assoc 8 (m + 1) m,
            Int.mul_assoc (8 * (m + 1)), Int.mul_assoc (8 * (m + 1))]
        rw [p1, ← Int.mul_add]
      have hR : 8 * (m + 1) * (m + 1 + 1) * (2 * (m + 1) + 1) * (3 * (m + 1) ^ 2 + 3 * (m + 1) - 1) =
          8 * (m + 1) * ((m + 2) * (2 * m + 3) * (3 * (m + 1) ^ 2 + 3 * (m + 1) - 1)) := by
        have e1 : m + 1 + 1 = m + 2 := by omega
        have e2 : 2 * (m + 1) + 1 = 2 * m + 3 := by omega
        rw [e1, e2, Int.mul_assoc (8 * (m + 1)), Int.mul_assoc (8 * (m + 1))]
      rw [hL, hR]
      congr 1
      let m2 := m * m
      let m3 := m * m2
      let m4 := m * m3
      have pA : m * (2 * m + 1) * (3 * m ^ 2 + 3 * m - 1) = 6 * m4 + 9 * m3 + m2 - m := by
        change m * (2 * m + 1) * (3 * m ^ 2 + 3 * m - 1) =
          6 * (m * (m * (m * m))) + 9 * (m * (m * m)) + (m * m) - m
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one,
          Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
        have s1 : m * (2 * (m * (3 * (m * m)))) = 6 * (m * (m * (m * m))) := by
          rw [← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3,
            ← Int.mul_assoc 2 3, ← Int.mul_assoc m (2 * 3), Int.mul_comm m (2 * 3), Int.mul_assoc (2 * 3)]; rfl
        have s2 : m * (2 * (m * (3 * m))) = 6 * (m * (m * m)) := by
          rw [← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3,
            ← Int.mul_assoc 2 3, ← Int.mul_assoc m (2 * 3), Int.mul_comm m (2 * 3), Int.mul_assoc (2 * 3)]; rfl
        have s3 : m * (2 * m) = 2 * (m * m) := by rw [← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2]
        have s4 : m * (3 * (m * m)) = 3 * (m * (m * m)) := by
          rw [← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3]
        have s5 : m * (3 * m) = 3 * (m * m) := by rw [← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3]
        rw [s1, s2, s3, s4, s5]
        omega
      have pB : 30 * (m + 1) ^ 3 = 30 * m3 + 90 * m2 + 90 * m + 30 := by
        change 30 * (m + 1) ^ 3 = 30 * (m * (m * m)) + 90 * (m * m) + 90 * m + 30
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add, Int.mul_assoc]
        omega
      have pC : (m + 2) * (2 * m + 3) = 2 * m2 + 7 * m + 6 := by
        change (m + 2) * (2 * m + 3) = 2 * (m * m) + 7 * m + 6
        simp only [Int.add_mul, Int.mul_add]
        have t1 : m * (2 * m) = 2 * (m * m) := by rw [← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2]
        have t2 : m * 3 = 3 * m := Int.mul_comm m 3
        rw [t1, t2]; omega
      have pD : 3 * (m + 1) ^ 2 + 3 * (m + 1) - 1 = 3 * m2 + 9 * m + 5 := by
        change 3 * (m + 1) ^ 2 + 3 * (m + 1) - 1 = 3 * (m * m) + 9 * m + 5
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add]
        omega
      have pE : (2 * m2 + 7 * m + 6) * (3 * m2 + 9 * m + 5) = 6 * m4 + 39 * m3 + 91 * m2 + 89 * m + 30 := by
        have q22 : m2 * m2 = m4 := by change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
        have q21 : m2 * m = m3 := by change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
        simp only [Int.add_mul, Int.mul_add]
        have z1 : 2 * m2 * (3 * m2) = 6 * m4 := by
          rw [Int.mul_assoc 2, ← Int.mul_assoc m2 3, Int.mul_comm m2 3, Int.mul_assoc 3, q22, ← Int.mul_assoc 2 3]; rfl
        have z2 : 2 * m2 * (9 * m) = 18 * m3 := by
          rw [Int.mul_assoc 2, ← Int.mul_assoc m2 9, Int.mul_comm m2 9, Int.mul_assoc 9, q21, ← Int.mul_assoc 2 9]; rfl
        have z3 : 2 * m2 * 5 = 10 * m2 := by rw [Int.mul_comm (2 * m2) 5, ← Int.mul_assoc 5 2]; rfl
        have z4 : 7 * m * (3 * m2) = 21 * m3 := by
          rw [Int.mul_assoc 7, ← Int.mul_assoc m 3, Int.mul_comm m 3, Int.mul_assoc 3, ← Int.mul_assoc 7 3]; rfl
        have z5 : 7 * m * (9 * m) = 63 * m2 := by
          rw [Int.mul_assoc 7, ← Int.mul_assoc m 9, Int.mul_comm m 9, Int.mul_assoc 9, ← Int.mul_assoc 7 9]; rfl
        have z6 : 7 * m * 5 = 35 * m := by rw [Int.mul_comm (7 * m) 5, ← Int.mul_assoc 5 7]; rfl
        have z7 : 6 * (3 * m2) = 18 * m2 := by rw [← Int.mul_assoc 6 3]; rfl
        have z8 : 6 * (9 * m) = 54 * m := by rw [← Int.mul_assoc 6 9]; rfl
        rw [z1, z2, z3, z4, z5, z6, z7, z8]
        omega
      rw [pA, pB, pC, pD, pE]
      omega
    exact hstep (k : Int)

-- 133. Mahāvīra Gaṇitasārasaṅgraha — Sum of Products of 3 Consecutive Odds ∑(2k-1)(2k+1)(2k+3)
def threeOddProdSum : Nat → Int
  | 0 => 0
  | n + 1 => threeOddProdSum n + (2 * (n : Int) + 1) * (2 * (n : Int) + 3) * (2 * (n : Int) + 5)

theorem mahavira_sum_three_consecutive_odds (n : Nat) :
    threeOddProdSum n = (n : Int) * ((n : Int) + 2) * (2 * (n : Int) ^ 2 + 4 * (n : Int) - 1) := by
  induction n with
  | zero => decide
  | succ k ih =>
    have hcast : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
    rw [threeOddProdSum, ih, hcast]
    have hstep : ∀ m : Int,
        m * (m + 2) * (2 * m ^ 2 + 4 * m - 1) + (2 * m + 1) * (2 * m + 3) * (2 * m + 5) =
          (m + 1) * (m + 1 + 2) * (2 * (m + 1) ^ 2 + 4 * (m + 1) - 1) := by
      intro m
      let m2 := m * m
      let m3 := m * m2
      let m4 := m * m3
      have h1 : m * (m + 2) * (2 * m ^ 2 + 4 * m - 1) = 2 * m4 + 8 * m3 + 7 * m2 - 2 * m := by
        change m * (m + 2) * (2 * m ^ 2 + 4 * m - 1) =
          2 * (m * (m * (m * m))) + 8 * (m * (m * m)) + 7 * (m * m) - 2 * m
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one,
          Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_assoc]
        have s1 : m * (m * (2 * (m * m))) = 2 * (m * (m * (m * m))) := by
          rw [← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2,
            ← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2]
        have s2 : m * (m * (4 * m)) = 4 * (m * (m * m)) := by
          rw [← Int.mul_assoc m 4, Int.mul_comm m 4, Int.mul_assoc 4,
            ← Int.mul_assoc m 4, Int.mul_comm m 4, Int.mul_assoc 4]
        have s3 : m * (2 * (2 * (m * m))) = 4 * (m * (m * m)) := by
          rw [← Int.mul_assoc 2 2, ← Int.mul_assoc m (2 * 2), Int.mul_comm m (2 * 2), Int.mul_assoc (2 * 2)]; rfl
        have s4 : m * (2 * (4 * m)) = 8 * (m * m) := by
          rw [← Int.mul_assoc 2 4, ← Int.mul_assoc m (2 * 4), Int.mul_comm m (2 * 4), Int.mul_assoc (2 * 4)]; rfl
        have s5 : m * 2 = 2 * m := Int.mul_comm m 2
        rw [s1, s2, s3, s4, s5]
        omega
      have h2 : (2 * m + 1) * (2 * m + 3) * (2 * m + 5) = 8 * m3 + 36 * m2 + 46 * m + 15 := by
        have p12 : (2 * m + 1) * (2 * m + 3) = 4 * m2 + 8 * m + 3 := by
          change (2 * m + 1) * (2 * m + 3) = 4 * (m * m) + 8 * m + 3
          simp only [Int.add_mul, Int.mul_add, Int.mul_assoc]
          have t1 : m * (2 * m) = 2 * (m * m) := by rw [← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2]
          have t2 : 2 * (2 * (m * m)) = 4 * (m * m) := by rw [← Int.mul_assoc 2 2]; rfl
          have t3 : m * 3 = 3 * m := Int.mul_comm m 3
          rw [t1, t2, t3]; omega
        rw [p12]
        simp only [Int.add_mul, Int.mul_add]
        have z1 : 4 * m2 * (2 * m) = 8 * m3 := by
          have q21 : m2 * m = m3 := by change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
          rw [Int.mul_assoc 4, ← Int.mul_assoc m2 2, Int.mul_comm m2 2, Int.mul_assoc 2, q21, ← Int.mul_assoc 4 2]; rfl
        have z2 : 4 * m2 * 5 = 20 * m2 := by rw [Int.mul_comm (4 * m2) 5, ← Int.mul_assoc 5 4]; rfl
        have z3 : 8 * m * (2 * m) = 16 * m2 := by
          rw [Int.mul_assoc 8, ← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2, ← Int.mul_assoc 8 2]; rfl
        have z4 : 8 * m * 5 = 40 * m := by rw [Int.mul_comm (8 * m) 5, ← Int.mul_assoc 5 8]; rfl
        have z5 : 3 * (2 * m) = 6 * m := by rw [← Int.mul_assoc 3 2]; rfl
        rw [z1, z2, z3, z4, z5]
        omega
      have h3 : (m + 1) * (m + 1 + 2) = m2 + 4 * m + 3 := by
        change (m + 1) * (m + 1 + 2) = m * m + 4 * m + 3
        have e : m + 1 + 2 = m + 3 := by omega
        rw [e]
        simp only [Int.add_mul, Int.mul_add]
        rw [Int.mul_comm m 3]
        omega
      have h4 : 2 * (m + 1) ^ 2 + 4 * (m + 1) - 1 = 2 * m2 + 8 * m + 5 := by
        change 2 * (m + 1) ^ 2 + 4 * (m + 1) - 1 = 2 * (m * m) + 8 * m + 5
        simp only [Int.pow_succ, Int.pow_zero, Int.one_mul, Int.mul_one, Int.add_mul, Int.mul_add]
        omega
      have h5 : (m2 + 4 * m + 3) * (2 * m2 + 8 * m + 5) = 2 * m4 + 16 * m3 + 43 * m2 + 44 * m + 15 := by
        have q22 : m2 * m2 = m4 := by change (m * m) * (m * m) = m * (m * (m * m)); simp only [Int.mul_assoc]
        have q21 : m2 * m = m3 := by change (m * m) * m = m * (m * m); rw [Int.mul_assoc]
        simp only [Int.add_mul, Int.mul_add]
        have z1 : m2 * (2 * m2) = 2 * m4 := by rw [← Int.mul_assoc, Int.mul_comm m2 2, Int.mul_assoc, q22]
        have z2 : m2 * (8 * m) = 8 * m3 := by rw [← Int.mul_assoc, Int.mul_comm m2 8, Int.mul_assoc, q21]
        have z3 : m2 * 5 = 5 * m2 := Int.mul_comm m2 5
        have z4 : 4 * m * (2 * m2) = 8 * m3 := by
          rw [Int.mul_assoc 4, ← Int.mul_assoc m 2, Int.mul_comm m 2, Int.mul_assoc 2, ← Int.mul_assoc 4 2]; rfl
        have z5 : 4 * m * (8 * m) = 32 * m2 := by
          rw [Int.mul_assoc 4, ← Int.mul_assoc m 8, Int.mul_comm m 8, Int.mul_assoc 8, ← Int.mul_assoc 4 8]; rfl
        have z6 : 4 * m * 5 = 20 * m := by rw [Int.mul_comm (4 * m) 5, ← Int.mul_assoc 5 4]; rfl
        have z7 : 3 * (2 * m2) = 6 * m2 := by rw [← Int.mul_assoc 3 2]; rfl
        have z8 : 3 * (8 * m) = 24 * m := by rw [← Int.mul_assoc 3 8]; rfl
        rw [z1, z2, z3, z4, z5, z6, z7, z8]
        omega
      rw [h1, h2, h3, h4, h5]
      omega
    exact hstep (k : Int)

-- 134. Bhāskara II Līlāvatī §201 (Khāta-Vyavahāra) — Frustum 2:1 Simpson Weighting & Exact Error Identities
theorem bhaskara_lilavati_khata_frustum_weighting (a b h : Int) :
    (4 * ((a * a + a * b + b * b) * h) =
      2 * ((a + b) * (a + b) * h) + 2 * ((a * a + b * b) * h)) ∧
    (6 * ((a * a + b * b) * h) - 4 * ((a * a + a * b + b * b) * h) = 2 * ((a - b) * (a - b) * h)) ∧
    (4 * ((a * a + a * b + b * b) * h) - 3 * ((a + b) * (a + b) * h) = (a - b) * (a - b) * h) := by
  have hp : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
    simp only [Int.add_mul, Int.mul_add]
    rw [Int.mul_comm b a]
    omega
  have hm : (a - b) * (a - b) = a * a - 2 * (a * b) + b * b := by
    simp only [Int.sub_mul, Int.mul_sub]
    rw [Int.mul_comm b a]
    omega
  have e1 : 4 * (a * a + a * b + b * b) = 2 * ((a + b) * (a + b)) + 2 * (a * a + b * b) := by
    rw [hp]
    omega
  have e2 : 6 * (a * a + b * b) - 4 * (a * a + a * b + b * b) = 2 * ((a - b) * (a - b)) := by
    rw [hm]
    omega
  have e3 : 4 * (a * a + a * b + b * b) - 3 * ((a + b) * (a + b)) = (a - b) * (a - b) := by
    rw [hp, hm]
    omega
  refine ⟨?_, ?_, ?_⟩
  · have t1 : 4 * ((a * a + a * b + b * b) * h) = (4 * (a * a + a * b + b * b)) * h := by
      rw [Int.mul_assoc]
    have t2 : 2 * ((a + b) * (a + b) * h) + 2 * ((a * a + b * b) * h) =
        (2 * ((a + b) * (a + b)) + 2 * (a * a + b * b)) * h := by
      rw [Int.add_mul (2 * ((a + b) * (a + b))) (2 * (a * a + b * b)) h,
        Int.mul_assoc 2 ((a + b) * (a + b)) h, Int.mul_assoc 2 (a * a + b * b) h]
    rw [t1, t2, e1]
  · have t1 : 6 * ((a * a + b * b) * h) - 4 * ((a * a + a * b + b * b) * h) =
        (6 * (a * a + b * b) - 4 * (a * a + a * b + b * b)) * h := by
      rw [Int.sub_mul, Int.mul_assoc 6, Int.mul_assoc 4]
    have t2 : 2 * ((a - b) * (a - b) * h) = (2 * ((a - b) * (a - b))) * h := by
      rw [Int.mul_assoc 2]
    rw [t1, t2, e2]
  · have t1 : 4 * ((a * a + a * b + b * b) * h) - 3 * ((a + b) * (a + b) * h) =
        (4 * (a * a + a * b + b * b) - 3 * ((a + b) * (a + b))) * h := by
      rw [Int.sub_mul, Int.mul_assoc 4, Int.mul_assoc 3]
    rw [t1, e3]

end BhashyaSci.Wave11
