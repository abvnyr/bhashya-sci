/-
  Living Bhāṣya Engine (bhashya-sci) — Wave 14 Formal Derivations (166–180)
  Zero external axioms, zero sorry, 100% self-contained per theorem section.
  Milestones:
    • All prime √p Pell towers for p ≤ 17 (√2, √3, √5, √7, √11, √13, √17!)
    • 22-Case Bhāskara II Cakravāla Benchmark Suite (N = 83 & N = 107)
    • Complete 1θ–10θ Nīlakaṇṭha Trigonometric Norm Decade (degree-20!)
    • Complete 10-Order Nārāyaṇa Falling-Product Decade (orders 1–10!)
    • 15-Theorem Virahāṅka Library & 12-Theorem Piṅgala Library
    • 180th Zero-Axiom Theorem: Jyeṣṭhadeva Yuktibhāṣā 11th-Power Sum 24·∑k¹¹!
-/

namespace BhashyaSci.Wave14

-- 166. Baudhāyana Śulbasūtra — √17 Negative-to-Positive Pell Tower (All Primes ≤ 17!)
theorem baudhayana_sqrt17_pell_tower :
    (4 : Int) * 4 - 17 * (1 * 1) = -1 ∧
    (33 : Int) * 33 - 17 * (8 * 8) = 1 ∧
    (2177 : Int) * 2177 - 17 * (528 * 528) = 1 ∧
    (∀ x y : Int, x * x - 17 * (y * y) = -1 →
      (x * x + 17 * (y * y)) * (x * x + 17 * (y * y)) - 17 * ((2 * x * y) * (2 * x * y)) = 1) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  intro x y h
  have h1 :
      (x * x + 17 * (y * y)) * (x * x + 17 * (y * y)) - 17 * ((2 * x * y) * (2 * x * y)) =
      (x * x - 17 * (y * y)) * (x * x - 17 * (y * y)) := by
    let a := x * x
    let b := 17 * (y * y)
    have hmid : 17 * ((2 * x * y) * (2 * x * y)) = 4 * (a * b) := by
      have ht : (2 * x * y) * (2 * x * y) = 4 * (a * (y * y)) := by
        have hxy : 2 * x * y = 2 * (x * y) := Int.mul_assoc 2 x y
        rw [hxy]
        have hp : (x * y) * (x * y) = a * (y * y) := by
          dsimp only [a]
          rw [Int.mul_assoc x y, ← Int.mul_assoc y x y, Int.mul_comm y x,
              Int.mul_assoc x y y, ← Int.mul_assoc x x (y * y)]
        rw [Int.mul_assoc 2, ← Int.mul_assoc (x * y) 2, Int.mul_comm (x * y) 2,
            Int.mul_assoc 2 (x * y), hp, ← Int.mul_assoc 2 2]; rfl
      rw [ht]
      dsimp only [b]
      rw [← Int.mul_assoc 17 4, Int.mul_comm 17 4, Int.mul_assoc 4 17,
          ← Int.mul_assoc 17 a, Int.mul_comm 17 a, Int.mul_assoc a 17]
    rw [hmid]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have hba : (17 * (y * y)) * (x * x) = (x * x) * (17 * (y * y)) := Int.mul_comm _ _
    dsimp only [a, b] at *
    rw [hba]; omega
  rw [h1, h]; decide

-- 167. Bhāskara II Bījagaṇita — Cakravāla Benchmark N = 83 (21st Case)
theorem bhaskara2_cakravala_83 :
    (82 : Int) * 82 - 83 * (9 * 9) = 1 ∧
    (13447 : Int) * 13447 - 83 * (1476 * 1476) = 1 ∧
    (∀ x y : Int, x * x - 83 * (y * y) = 1 →
      (x * x + 83 * (y * y)) * (x * x + 83 * (y * y)) - 83 * ((2 * x * y) * (2 * x * y)) = 1) := by
  refine ⟨by decide, by decide, ?_⟩
  intro x y h
  have h1 :
      (x * x + 83 * (y * y)) * (x * x + 83 * (y * y)) - 83 * ((2 * x * y) * (2 * x * y)) =
      (x * x - 83 * (y * y)) * (x * x - 83 * (y * y)) := by
    let a := x * x
    let b := 83 * (y * y)
    have hmid : 83 * ((2 * x * y) * (2 * x * y)) = 4 * (a * b) := by
      have ht : (2 * x * y) * (2 * x * y) = 4 * (a * (y * y)) := by
        have hxy : 2 * x * y = 2 * (x * y) := Int.mul_assoc 2 x y
        rw [hxy]
        have hp : (x * y) * (x * y) = a * (y * y) := by
          dsimp only [a]
          rw [Int.mul_assoc x y, ← Int.mul_assoc y x y, Int.mul_comm y x,
              Int.mul_assoc x y y, ← Int.mul_assoc x x (y * y)]
        rw [Int.mul_assoc 2, ← Int.mul_assoc (x * y) 2, Int.mul_comm (x * y) 2,
            Int.mul_assoc 2 (x * y), hp, ← Int.mul_assoc 2 2]; rfl
      rw [ht]
      dsimp only [b]
      rw [← Int.mul_assoc 83 4, Int.mul_comm 83 4, Int.mul_assoc 4 83,
          ← Int.mul_assoc 83 a, Int.mul_comm 83 a, Int.mul_assoc a 83]
    rw [hmid]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have hba : (83 * (y * y)) * (x * x) = (x * x) * (83 * (y * y)) := Int.mul_comm _ _
    dsimp only [a, b] at *
    rw [hba]; omega
  rw [h1, h]; decide

-- 168. Bhāskara II Bījagaṇita — Cakravāla Benchmark N = 107 (22-Case Cakravāla Suite!)
theorem bhaskara2_cakravala_107 :
    (962 : Int) * 962 - 107 * (93 * 93) = 1 ∧
    (1850887 : Int) * 1850887 - 107 * (178932 * 178932) = 1 ∧
    (∀ x y : Int, x * x - 107 * (y * y) = 1 →
      (x * x + 107 * (y * y)) * (x * x + 107 * (y * y)) - 107 * ((2 * x * y) * (2 * x * y)) = 1) := by
  refine ⟨by decide, by decide, ?_⟩
  intro x y h
  have h1 :
      (x * x + 107 * (y * y)) * (x * x + 107 * (y * y)) - 107 * ((2 * x * y) * (2 * x * y)) =
      (x * x - 107 * (y * y)) * (x * x - 107 * (y * y)) := by
    let a := x * x
    let b := 107 * (y * y)
    have hmid : 107 * ((2 * x * y) * (2 * x * y)) = 4 * (a * b) := by
      have ht : (2 * x * y) * (2 * x * y) = 4 * (a * (y * y)) := by
        have hxy : 2 * x * y = 2 * (x * y) := Int.mul_assoc 2 x y
        rw [hxy]
        have hp : (x * y) * (x * y) = a * (y * y) := by
          dsimp only [a]
          rw [Int.mul_assoc x y, ← Int.mul_assoc y x y, Int.mul_comm y x,
              Int.mul_assoc x y y, ← Int.mul_assoc x x (y * y)]
        rw [Int.mul_assoc 2, ← Int.mul_assoc (x * y) 2, Int.mul_comm (x * y) 2,
            Int.mul_assoc 2 (x * y), hp, ← Int.mul_assoc 2 2]; rfl
      rw [ht]
      dsimp only [b]
      rw [← Int.mul_assoc 107 4, Int.mul_comm 107 4, Int.mul_assoc 4 107,
          ← Int.mul_assoc 107 a, Int.mul_comm 107 a, Int.mul_assoc a 107]
    rw [hmid]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have hba : (107 * (y * y)) * (x * x) = (x * x) * (107 * (y * y)) := Int.mul_comm _ _
    dsimp only [a, b] at *
    rw [hba]; omega
  rw [h1, h]; decide

-- 169. Brahmagupta BSS 18.64–66 — Universal Cubic Samāsabhāvanā Norm & Negative-Pell Preservation
theorem brahmagupta_pell_cube_bhavana (D x y : Int) :
    let x3 := x * (x * x + 3 * D * (y * y))
    let y3 := y * (3 * (x * x) + D * (y * y))
    (x3 * x3 - D * (y3 * y3) = (x * x - D * (y * y)) * (x * x - D * (y * y)) * (x * x - D * (y * y))) ∧
    (x * x - D * (y * y) = -1 → x3 * x3 - D * (y3 * y3) = -1) := by
  dsimp only
  have hnorm :
      (x * (x * x + 3 * D * (y * y))) * (x * (x * x + 3 * D * (y * y))) -
      D * ((y * (3 * (x * x) + D * (y * y))) * (y * (3 * (x * x) + D * (y * y)))) =
      (x * x - D * (y * y)) * (x * x - D * (y * y)) * (x * x - D * (y * y)) := by
    let a := x * x
    let b := D * (y * y)
    have h3d : 3 * D * (y * y) = 3 * b := Int.mul_assoc 3 D (y * y)
    rw [h3d]
    have hx3 : (x * (a + 3 * b)) * (x * (a + 3 * b)) = a * ((a + 3 * b) * (a + 3 * b)) := by
      dsimp only [a]
      rw [Int.mul_assoc x, ← Int.mul_assoc (a + 3 * b) x, Int.mul_comm (a + 3 * b) x,
          Int.mul_assoc x (a + 3 * b), ← Int.mul_assoc x x]
    have hy3 : D * ((y * (3 * a + b)) * (y * (3 * a + b))) = b * ((3 * a + b) * (3 * a + b)) := by
      have hy : (y * (3 * a + b)) * (y * (3 * a + b)) = (y * y) * ((3 * a + b) * (3 * a + b)) := by
        rw [Int.mul_assoc y, ← Int.mul_assoc (3 * a + b) y, Int.mul_comm (3 * a + b) y,
            Int.mul_assoc y (3 * a + b), ← Int.mul_assoc y y]
      rw [hy, ← Int.mul_assoc D (y * y)]
    change (x * (a + 3 * b)) * (x * (a + 3 * b)) -
        D * ((y * (3 * a + b)) * (y * (3 * a + b))) = (a - b) * (a - b) * (a - b)
    rw [hx3, hy3]
    have hml : ∀ u v k : Int, (k * u) * v = k * (u * v) := fun u v k => Int.mul_assoc k u v
    have hmr : ∀ u v k : Int, u * (k * v) = k * (u * v) := by
      intro u v k; rw [← Int.mul_assoc, Int.mul_comm u k, Int.mul_assoc]
    have hba : b * a = a * b := Int.mul_comm b a
    have h1 : (a + 3 * b) * (a + 3 * b) = a * a + 6 * (a * b) + 9 * (b * b) := by
      simp only [Int.add_mul, Int.mul_add]
      have t1 : a * (3 * b) = 3 * (a * b) := hmr a b 3
      have t2 : 3 * b * a = 3 * (a * b) := by rw [hml b a 3, hba]
      have t3 : 3 * b * (3 * b) = 9 * (b * b) := by
        rw [hml b (3 * b) 3, hmr b b 3, ← Int.mul_assoc 3 3]; rfl
      rw [t1, t2, t3]; omega
    have h2 : (3 * a + b) * (3 * a + b) = 9 * (a * a) + 6 * (a * b) + b * b := by
      simp only [Int.add_mul, Int.mul_add]
      have t1 : 3 * a * (3 * a) = 9 * (a * a) := by
        rw [hml a (3 * a) 3, hmr a a 3, ← Int.mul_assoc 3 3]; rfl
      have t2 : 3 * a * b = 3 * (a * b) := hml a b 3
      have t3 : b * (3 * a) = 3 * (a * b) := by rw [hmr b a 3, hba]
      rw [t1, t2, t3]; omega
    have h3 : (a - b) * (a - b) = a * a - 2 * (a * b) + b * b := by
      simp only [Int.sub_mul, Int.mul_sub]
      rw [hba]; omega
    rw [h1, h2, h3]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have haab1 : a * (6 * (a * b)) = 6 * (a * a * b) := by rw [hmr, ← Int.mul_assoc a a b]
    have habb1 : a * (9 * (b * b)) = 9 * (a * b * b) := by rw [hmr, ← Int.mul_assoc a b b]
    have haab2 : b * (9 * (a * a)) = 9 * (a * a * b) := by rw [hmr, Int.mul_comm b (a * a)]
    have habb2 : b * (6 * (a * b)) = 6 * (a * b * b) := by
      rw [hmr, ← Int.mul_assoc b a b, hba]
    have hca1 : a * (a * a) = a * a * a := (Int.mul_assoc a a a).symm
    have hcb1 : b * (b * b) = b * b * b := (Int.mul_assoc b b b).symm
    have hca2 : 2 * (a * b) * a = 2 * (a * a * b) := by
      rw [hml, Int.mul_assoc a b a, Int.mul_comm b a, ← Int.mul_assoc a a b]
    have hcb2 : b * b * a = a * b * b := by rw [Int.mul_comm (b * b) a, ← Int.mul_assoc a b b]
    have hca3 : 2 * (a * b) * b = 2 * (a * b * b) := by rw [hml]
    rw [haab1, habb1, haab2, habb2, hca1, hcb1, hca2, hcb2, hca3]
    omega
  refine ⟨hnorm, ?_⟩
  intro hneg
  rw [hnorm, hneg]; decide

-- 170. Āryabhaṭīya 2.32–33 — Kuṭṭaka Exact 7-Step Vallī Convergent Determinant (-1)
theorem aryabhata_kuttaka_seven_step (q1 q2 q3 q4 q5 q6 q7 : Int) :
    let p0 : Int := 1; let r0 : Int := 0
    let p1 : Int := q1; let r1 : Int := 1
    let p2 : Int := q2 * p1 + p0; let r2 : Int := q2 * r1 + r0
    let p3 : Int := q3 * p2 + p1; let r3 : Int := q3 * r2 + r1
    let p4 : Int := q4 * p3 + p2; let r4 : Int := q4 * r3 + r2
    let p5 : Int := q5 * p4 + p3; let r5 : Int := q5 * r4 + r3
    let p6 : Int := q6 * p5 + p4; let r6 : Int := q6 * r5 + r4
    let p7 : Int := q7 * p6 + p5; let r7 : Int := q7 * r6 + r5
    p7 * r6 - p6 * r7 = -1 := by
  intro p0 r0 p1 r1 p2 r2 p3 r3 p4 r4 p5 r5 p6 r6 p7 r7
  have step : ∀ q pa ra pb rb : Int,
      (q * pb + pa) * rb - pb * (q * rb + ra) = -(pb * ra - pa * rb) := by
    intro q pa ra pb rb
    simp only [Int.add_mul, Int.mul_add]
    have hc : q * pb * rb = pb * (q * rb) := by
      rw [Int.mul_assoc q pb rb, Int.mul_comm q (pb * rb),
          Int.mul_assoc pb rb q, Int.mul_comm rb q]
    rw [hc]; omega
  have d1 : p1 * r0 - p0 * r1 = -1 := by dsimp only [p0, r0, p1, r1]; simp
  have d2 : p2 * r1 - p1 * r2 = 1 := by have := step q2 p0 r0 p1 r1; dsimp only [p2, r2]; omega
  have d3 : p3 * r2 - p2 * r3 = -1 := by have := step q3 p1 r1 p2 r2; dsimp only [p3, r3]; omega
  have d4 : p4 * r3 - p3 * r4 = 1 := by have := step q4 p2 r2 p3 r3; dsimp only [p4, r4]; omega
  have d5 : p5 * r4 - p4 * r5 = -1 := by have := step q5 p3 r3 p4 r4; dsimp only [p5, r5]; omega
  have d6 : p6 * r5 - p5 * r6 = 1 := by have := step q6 p4 r4 p5 r5; dsimp only [p6, r6]; omega
  have := step q7 p5 r5 p6 r6
  dsimp only [p7, r7]; omega

-- 171. Nīlakaṇṭha Somayājī Tantrasaṅgraha — Decuple-Angle Norm (1θ–10θ Complete Decade!)
theorem nilakantha_decuple_angle_norm (c s : Int) :
    let u := c * c; let v := s * s
    let u2 := u * u; let v2 := v * v
    let u3 := u2 * u; let v3 := v2 * v
    let u4 := u3 * u; let v4 := v3 * v
    let u5 := u4 * u; let v5 := v4 * v
    let cos10 := u5 - 45 * (u4 * v) + 210 * (u3 * v2) - 210 * (u2 * v3) + 45 * (u * v4) - v5
    let sin10 := c * s * (10 * u4 - 120 * (u3 * v) + 252 * (u2 * v2) - 120 * (u * v3) + 10 * v4)
    let n2 := u + v
    let n5 := n2 * n2 * n2 * n2 * n2
    cos10 * cos10 + sin10 * sin10 = n5 * n5 := by
  intro u v u2 v2 u3 v3 u4 v4 u5 v5 cos10 sin10 n2 n5
  have hml : ∀ a b k : Int, (k * a) * b = k * (a * b) := fun a b k => Int.mul_assoc k a b
  have hmr : ∀ a b k : Int, a * (k * b) = k * (a * b) := by
    intro a b k; rw [← Int.mul_assoc, Int.mul_comm a k, Int.mul_assoc]
  have hcc : ∀ k1 k2 x : Int, k1 * (k2 * x) = (k1 * k2) * x := fun k1 k2 x => (Int.mul_assoc k1 k2 x).symm
  -- Norm multiplicativity (Brahmagupta–Fibonacci)
  have hbf : ∀ x1 y1 x2 y2 : Int,
      (x1 * x2 - y1 * y2) * (x1 * x2 - y1 * y2) + (x1 * y2 + y1 * x2) * (x1 * y2 + y1 * x2) =
      (x1 * x1 + y1 * y1) * (x2 * x2 + y2 * y2) := by
    intro x1 y1 x2 y2
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have t1 : x1 * x2 * (x1 * x2) = x1 * x1 * (x2 * x2) := by
      rw [Int.mul_assoc x1 x2, ← Int.mul_assoc x2 x1 x2, Int.mul_comm x2 x1,
          Int.mul_assoc x1 x2 x2, ← Int.mul_assoc x1 x1]
    have t2 : y1 * y2 * (y1 * y2) = y1 * y1 * (y2 * y2) := by
      rw [Int.mul_assoc y1 y2, ← Int.mul_assoc y2 y1 y2, Int.mul_comm y2 y1,
          Int.mul_assoc y1 y2 y2, ← Int.mul_assoc y1 y1]
    have t3 : x1 * y2 * (x1 * y2) = x1 * x1 * (y2 * y2) := by
      rw [Int.mul_assoc x1 y2, ← Int.mul_assoc y2 x1 y2, Int.mul_comm y2 x1,
          Int.mul_assoc x1 y2 y2, ← Int.mul_assoc x1 x1]
    have t4 : y1 * x2 * (y1 * x2) = y1 * y1 * (x2 * x2) := by
      rw [Int.mul_assoc y1 x2, ← Int.mul_assoc x2 y1 x2, Int.mul_comm x2 y1,
          Int.mul_assoc y1 x2 x2, ← Int.mul_assoc y1 y1]
    have c1 : x1 * x2 * (y1 * y2) = x1 * y1 * (x2 * y2) := by
      rw [Int.mul_assoc x1 x2, ← Int.mul_assoc x2 y1 y2, Int.mul_comm x2 y1,
          Int.mul_assoc y1 x2 y2, ← Int.mul_assoc x1 y1]
    have c2 : y1 * y2 * (x1 * x2) = x1 * y1 * (x2 * y2) := by rw [Int.mul_comm (y1 * y2), c1]
    have c3 : x1 * y2 * (y1 * x2) = x1 * y1 * (x2 * y2) := by
      rw [Int.mul_assoc x1 y2, ← Int.mul_assoc y2 y1 x2, Int.mul_comm y2 y1,
          Int.mul_assoc y1 y2 x2, Int.mul_comm y2 x2, ← Int.mul_assoc x1 y1]
    have c4 : y1 * x2 * (x1 * y2) = x1 * y1 * (x2 * y2) := by rw [Int.mul_comm (y1 * x2), c3]
    rw [t1, t2, t3, t4, c1, c2, c3, c4]; omega
  -- Quintuple-angle pair (a5, b5)
  let a5 := c * (u2 - 10 * (u * v) + 5 * v2)
  let b5 := s * (5 * u2 - 10 * (u * v) + v2)
  have hu22 : u2 * u2 = u4 := by dsimp only [u4, u3, u2]; rw [← Int.mul_assoc]
  have hv22 : v2 * v2 = v4 := by dsimp only [v4, v3, v2]; rw [← Int.mul_assoc]
  have hp1 : u2 * (u * v) = u3 * v := by dsimp only [u3]; rw [← Int.mul_assoc]
  have hp2 : (u * v) * u2 = u3 * v := by rw [Int.mul_comm, hp1]
  have hp3 : (u * v) * (u * v) = u2 * v2 := by
    dsimp only [u2, v2]
    rw [Int.mul_assoc u v, ← Int.mul_assoc v u v, Int.mul_comm v u, Int.mul_assoc u v v, ← Int.mul_assoc u u]
  have hp4 : (u * v) * v2 = u * v3 := by dsimp only [v3]; rw [Int.mul_assoc u v v2, Int.mul_comm v v2]
  have hp5 : v2 * (u * v) = u * v3 := by rw [Int.mul_comm, hp4]
  have hp6 : v2 * u2 = u2 * v2 := Int.mul_comm v2 u2
  have htrinom : ∀ p1 q1 r1 p2 q2 r2 : Int,
      (p1 * u2 + q1 * (u * v) + r1 * v2) * (p2 * u2 + q2 * (u * v) + r2 * v2) =
      (p1 * p2) * u4 + (p1 * q2 + q1 * p2) * (u3 * v) +
      (p1 * r2 + q1 * q2 + r1 * p2) * (u2 * v2) +
      (q1 * r2 + r1 * q2) * (u * v3) + (r1 * r2) * v4 := by
    intro p1 q1 r1 p2 q2 r2
    have hkx : ∀ a b x y : Int, (a * x) * (b * y) = (a * b) * (x * y) := by
      intro a b x y
      rw [Int.mul_assoc a x (b * y), ← Int.mul_assoc x b y, Int.mul_comm x b,
          Int.mul_assoc b x y, ← Int.mul_assoc a b (x * y)]
    simp only [Int.add_mul, Int.mul_add]
    rw [hkx p1 p2 u2 u2, hkx p1 q2 u2 (u * v), hkx p1 r2 u2 v2,
        hkx q1 p2 (u * v) u2, hkx q1 q2 (u * v) (u * v), hkx q1 r2 (u * v) v2,
        hkx r1 p2 v2 u2, hkx r1 q2 v2 (u * v), hkx r1 r2 v2 v2,
        hu22, hv22, hp1, hp2, hp3, hp4, hp5, hp6]
    omega
  have ha5_sq : a5 * a5 = u5 - 20 * (u4 * v) + 110 * (u3 * v2) - 100 * (u2 * v3) + 25 * (u * v4) := by
    have hsplit : a5 * a5 = u * ((u2 - 10 * (u * v) + 5 * v2) * (u2 - 10 * (u * v) + 5 * v2)) := by
      dsimp only [a5, u]
      rw [Int.mul_assoc c, ← Int.mul_assoc _ c, Int.mul_comm _ c, Int.mul_assoc c, ← Int.mul_assoc c c]
    have hfmt : u2 - 10 * (u * v) + 5 * v2 = 1 * u2 + (-10) * (u * v) + 5 * v2 := by omega
    have hpoly : (u2 - 10 * (u * v) + 5 * v2) * (u2 - 10 * (u * v) + 5 * v2) =
        u4 - 20 * (u3 * v) + 110 * (u2 * v2) - 100 * (u * v3) + 25 * v4 := by
      rw [hfmt, htrinom 1 (-10) 5 1 (-10) 5]; omega
    rw [hsplit, hpoly]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have m1 : u * u4 = u5 := by dsimp only [u5]; rw [Int.mul_comm]
    have m2 : u * (20 * (u3 * v)) = 20 * (u4 * v) := by
      rw [hmr u (u3 * v) 20]; dsimp only [u4]; rw [← Int.mul_assoc u u3 v, Int.mul_comm u u3]
    have m3 : u * (110 * (u2 * v2)) = 110 * (u3 * v2) := by
      rw [hmr u (u2 * v2) 110]; dsimp only [u3]; rw [← Int.mul_assoc u u2 v2, Int.mul_comm u u2]
    have m4 : u * (100 * (u * v3)) = 100 * (u2 * v3) := by
      rw [hmr u (u * v3) 100]; dsimp only [u2]; rw [← Int.mul_assoc u u v3]
    have m5 : u * (25 * v4) = 25 * (u * v4) := hmr u v4 25
    rw [m1, m2, m3, m4, m5]
  have hb5_sq : b5 * b5 = 25 * (u4 * v) - 100 * (u3 * v2) + 110 * (u2 * v3) - 20 * (u * v4) + v5 := by
    have hsplit : b5 * b5 = v * ((5 * u2 - 10 * (u * v) + v2) * (5 * u2 - 10 * (u * v) + v2)) := by
      dsimp only [b5, v]
      rw [Int.mul_assoc s, ← Int.mul_assoc _ s, Int.mul_comm _ s, Int.mul_assoc s, ← Int.mul_assoc s s]
    have hfmt : 5 * u2 - 10 * (u * v) + v2 = 5 * u2 + (-10) * (u * v) + 1 * v2 := by omega
    have hpoly : (5 * u2 - 10 * (u * v) + v2) * (5 * u2 - 10 * (u * v) + v2) =
        25 * u4 - 100 * (u3 * v) + 110 * (u2 * v2) - 20 * (u * v3) + v4 := by
      rw [hfmt, htrinom 5 (-10) 1 5 (-10) 1]; omega
    rw [hsplit, hpoly]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have m1 : v * (25 * u4) = 25 * (u4 * v) := by rw [hmr, Int.mul_comm v u4]
    have m2 : v * (100 * (u3 * v)) = 100 * (u3 * v2) := by
      rw [hmr]; dsimp only [v2]; rw [Int.mul_comm v, Int.mul_assoc]
    have m3 : v * (110 * (u2 * v2)) = 110 * (u2 * v3) := by
      rw [hmr]; dsimp only [v3]; rw [Int.mul_comm v, Int.mul_assoc]
    have m4 : v * (20 * (u * v3)) = 20 * (u * v4) := by
      rw [hmr]; dsimp only [v4]; rw [Int.mul_comm v, Int.mul_assoc]
    have m5 : v * v4 = v5 := by dsimp only [v5]; rw [Int.mul_comm]
    rw [m1, m2, m3, m4, m5]
  have h5 : a5 * a5 + b5 * b5 = n5 := by
    have hn2 : (u + v) * (u + v) = u2 + 2 * (u * v) + v2 := by
      simp only [Int.add_mul, Int.mul_add]; dsimp only [u2, v2]; rw [Int.mul_comm v u]; omega
    have hn3 : (u + v) * (u + v) * (u + v) = u3 + 3 * (u2 * v) + 3 * (u * v2) + v3 := by
      rw [hn2]; simp only [Int.add_mul, Int.mul_add]
      have e1 : 2 * (u * v) * u = 2 * (u2 * v) := by
        rw [hml, Int.mul_comm (u * v) u, ← Int.mul_assoc u u v]
      have e2 : 2 * (u * v) * v = 2 * (u * v2) := by rw [hml, Int.mul_assoc u v v]
      have e3 : v2 * u = u * v2 := Int.mul_comm v2 u
      dsimp only [u3, v3]; rw [e1, e2, e3]; omega
    have hn4 : (u + v) * (u + v) * (u + v) * (u + v) =
        u4 + 4 * (u3 * v) + 6 * (u2 * v2) + 4 * (u * v3) + v4 := by
      rw [hn3]; simp only [Int.add_mul, Int.mul_add]
      have e1 : 3 * (u2 * v) * u = 3 * (u3 * v) := by
        rw [hml, Int.mul_comm (u2 * v) u, ← Int.mul_assoc u u2 v, Int.mul_comm u u2]
      have e2 : 3 * (u * v2) * u = 3 * (u2 * v2) := by
        rw [hml, Int.mul_comm (u * v2) u, ← Int.mul_assoc u u v2]
      have e3 : v3 * u = u * v3 := Int.mul_comm v3 u
      have e4 : 3 * (u2 * v) * v = 3 * (u2 * v2) := by rw [hml, Int.mul_assoc u2 v v]
      have e5 : 3 * (u * v2) * v = 3 * (u * v3) := by rw [hml, Int.mul_assoc u v2 v]
      dsimp only [u4, v4]; rw [e1, e2, e3, e4, e5]; omega
    have hn5 : n5 = u5 + 5 * (u4 * v) + 10 * (u3 * v2) + 10 * (u2 * v3) + 5 * (u * v4) + v5 := by
      dsimp only [n5, n2]; rw [hn4]; simp only [Int.add_mul, Int.mul_add]
      have e1 : 4 * (u3 * v) * u = 4 * (u4 * v) := by
        rw [hml, Int.mul_comm (u3 * v) u, ← Int.mul_assoc u u3 v, Int.mul_comm u u3]
      have e2 : 6 * (u2 * v2) * u = 6 * (u3 * v2) := by
        rw [hml, Int.mul_comm (u2 * v2) u, ← Int.mul_assoc u u2 v2, Int.mul_comm u u2]
      have e3 : 4 * (u * v3) * u = 4 * (u2 * v3) := by
        rw [hml, Int.mul_comm (u * v3) u, ← Int.mul_assoc u u v3]
      have e4 : v4 * u = u * v4 := Int.mul_comm v4 u
      have e5 : 4 * (u3 * v) * v = 4 * (u3 * v2) := by rw [hml, Int.mul_assoc u3 v v]
      have e6 : 6 * (u2 * v2) * v = 6 * (u2 * v3) := by rw [hml, Int.mul_assoc u2 v2 v]
      have e7 : 4 * (u * v3) * v = 4 * (u * v4) := by rw [hml, Int.mul_assoc u v3 v]
      dsimp only [u5, v5]; rw [e1, e2, e3, e4, e5, e6, e7]; omega
    rw [ha5_sq, hb5_sq, hn5]; omega
  have hcos : cos10 = a5 * a5 - b5 * b5 := by
    dsimp only [cos10]; rw [ha5_sq, hb5_sq]; omega
  have hsin : sin10 = a5 * b5 + b5 * a5 := by
    have hab : a5 * b5 = c * s * (5 * u4 - 60 * (u3 * v) + 126 * (u2 * v2) - 60 * (u * v3) + 5 * v4) := by
      have hsp : a5 * b5 = (c * s) * ((u2 - 10 * (u * v) + 5 * v2) * (5 * u2 - 10 * (u * v) + v2)) := by
        dsimp only [a5, b5]
        rw [Int.mul_assoc c, ← Int.mul_assoc _ s, Int.mul_comm _ s, Int.mul_assoc s, ← Int.mul_assoc c s]
      have hfmt1 : u2 - 10 * (u * v) + 5 * v2 = 1 * u2 + (-10) * (u * v) + 5 * v2 := by omega
      have hfmt2 : 5 * u2 - 10 * (u * v) + v2 = 5 * u2 + (-10) * (u * v) + 1 * v2 := by omega
      have hpoly : (u2 - 10 * (u * v) + 5 * v2) * (5 * u2 - 10 * (u * v) + v2) =
          5 * u4 - 60 * (u3 * v) + 126 * (u2 * v2) - 60 * (u * v3) + 5 * v4 := by
        rw [hfmt1, hfmt2, htrinom 1 (-10) 5 5 (-10) 1]; omega
      rw [hsp, hpoly]
    have hcomm : b5 * a5 = a5 * b5 := Int.mul_comm b5 a5
    rw [hcomm, hab, ← Int.mul_add]
    dsimp only [sin10]
    congr 1; omega
  rw [hcos, hsin, hbf a5 b5 a5 b5, h5]

-- 172. Virahāṅka–Hemacandra — Exact Fibonacci & Lucas Doubling Laws (14th Virahāṅka Theorem!)
def fib14D : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => fib14D (n + 1) + fib14D n

def luc14D : Nat → Int
  | 0 => 2
  | 1 => 1
  | n + 2 => luc14D (n + 1) + luc14D n

def sign14D : Nat → Int
  | 0 => 1
  | n + 1 => -sign14D n

theorem virahanka_fib_lucas_doubling (n : Nat) :
    fib14D (2 * n) = fib14D n * luc14D n ∧
    luc14D (2 * n) = luc14D n * luc14D n - 2 * sign14D n := by
  have hrel : ∀ k : Nat,
      luc14D (k + 1) = 2 * fib14D k + fib14D (k + 1) ∧
      luc14D k = 2 * fib14D (k + 1) - fib14D k ∧
      fib14D (k + 1) * fib14D (k + 1) - fib14D k * fib14D (k + 2) = sign14D k := by
    intro k
    induction k with
    | zero => simp only [fib14D, luc14D, sign14D]; omega
    | succ m ih =>
      rcases ih with ⟨h1, h2, hcas⟩
      refine ⟨?_, ?_, ?_⟩
      · change luc14D (m + 1) + luc14D m = 2 * fib14D (m + 1) + (fib14D (m + 1) + fib14D m)
        omega
      · change luc14D (m + 1) = 2 * (fib14D (m + 1) + fib14D m) - fib14D (m + 1)
        omega
      · have hs : sign14D (m + 1) = -sign14D m := rfl
        have hf3 : fib14D (m + 3) = fib14D (m + 2) + fib14D (m + 1) := rfl
        have hf2 : fib14D (m + 2) = fib14D (m + 1) + fib14D m := rfl
        rw [hs, hf3, hf2]
        rw [hf2] at hcas
        simp only [Int.add_mul, Int.mul_add] at hcas ⊢
        have hc : fib14D (m + 1) * fib14D m = fib14D m * fib14D (m + 1) := Int.mul_comm _ _
        rw [hc]
        omega
  have hadd : ∀ m k : Nat,
      fib14D (m + k + 1) = fib14D (m + 1) * fib14D (k + 1) + fib14D m * fib14D k ∧
      fib14D (m + k + 2) = fib14D (m + 2) * fib14D (k + 1) + fib14D (m + 1) * fib14D k := by
    intro m k
    induction k with
    | zero =>
      simp only [Nat.add_zero, fib14D]; omega
    | succ t ih =>
      rcases ih with ⟨h1, h2⟩
      have hidx1 : m + (t + 1) + 1 = m + t + 2 := by omega
      have hidx2 : m + (t + 1) + 2 = m + t + 3 := by omega
      have hstep : fib14D (m + t + 3) = fib14D (m + t + 2) + fib14D (m + t + 1) := rfl
      have hft2 : fib14D (t + 2) = fib14D (t + 1) + fib14D t := rfl
      have hfm2 : fib14D (m + 2) = fib14D (m + 1) + fib14D m := rfl
      refine ⟨?_, ?_⟩
      · rw [hidx1, h2, hfm2, hft2]
        simp only [Int.add_mul, Int.mul_add]
        omega
      · rw [hidx2, hstep, h2, h1, hft2, hfm2]
        simp only [Int.add_mul, Int.mul_add]
        omega
  cases n with
  | zero => simp only [Nat.mul_zero, fib14D, luc14D, sign14D]; omega
  | succ m =>
    have h2m1 : 2 * (m + 1) = m + m + 2 := by omega
    have h2m2 : 2 * (m + 1) + 1 = (m + 1) + (m + 1) + 1 := by omega
    have ha := (hadd m m).2
    have hb := (hadd (m + 1) (m + 1)).1
    rcases hrel m with ⟨hl1, _, _⟩
    rcases hrel (m + 1) with ⟨_, _, hcas1⟩
    rcases hrel (2 * (m + 1)) with ⟨_, hl2n, _⟩
    have hfm2 : fib14D (m + 2) = fib14D (m + 1) + fib14D m := rfl
    have hfm3 : fib14D (m + 3) = fib14D (m + 2) + fib14D (m + 1) := rfl
    have hfib2n : fib14D (2 * (m + 1)) = fib14D (m + 1) * luc14D (m + 1) := by
      rw [h2m1, ha, hfm2, hl1]
      simp only [Int.add_mul, Int.mul_add]
      have hmr : fib14D (m + 1) * (2 * fib14D m) = 2 * (fib14D m * fib14D (m + 1)) := by
        rw [← Int.mul_assoc, Int.mul_comm (fib14D (m + 1)) 2, Int.mul_assoc, Int.mul_comm (fib14D (m + 1)) (fib14D m)]
      have hc : fib14D (m + 1) * fib14D m = fib14D m * fib14D (m + 1) := Int.mul_comm _ _
      rw [hmr, hc]; omega
    refine ⟨hfib2n, ?_⟩
    rw [hl2n, h2m2, hb, hfib2n]
    rw [hfm3, hfm2] at hcas1
    rw [hfm2, hl1]
    let a := fib14D m
    let b := fib14D (m + 1)
    change 2 * ((b + a) * (b + a) + b * b) - b * (2 * a + b) =
      (2 * a + b) * (2 * a + b) - 2 * sign14D (m + 1)
    have hcas_ab : (b + a) * (b + a) - b * ((b + a) + b) = sign14D (m + 1) := hcas1
    have hba : b * a = a * b := Int.mul_comm b a
    have ht1 : (2 * a) * (2 * a) = 4 * (a * a) := by
      rw [Int.mul_assoc 2, ← Int.mul_assoc a 2 a, Int.mul_comm a 2, Int.mul_assoc 2 a a, ← Int.mul_assoc 2 2]; rfl
    have ht2 : (2 * a) * b = 2 * (a * b) := Int.mul_assoc 2 a b
    have ht3 : b * (2 * a) = 2 * (a * b) := by
      rw [← Int.mul_assoc, Int.mul_comm b 2, Int.mul_assoc, hba]
    simp only [Int.add_mul, Int.mul_add] at hcas_ab ⊢
    rw [hba] at hcas_ab
    rw [ht1, ht2, ht3, hba]
    omega

-- 173. Virahāṅka–Hemacandra — Sum of Squares of Lucas Numbers (15-Theorem Virahāṅka Library!)
def luc14S : Nat → Nat
  | 0 => 2
  | 1 => 1
  | n + 2 => luc14S (n + 1) + luc14S n

def sumLucSq14 : Nat → Nat
  | 0 => luc14S 0 * luc14S 0
  | n + 1 => sumLucSq14 n + luc14S (n + 1) * luc14S (n + 1)

theorem virahanka_sum_lucas_squares (n : Nat) :
    sumLucSq14 n = luc14S n * luc14S (n + 1) + 2 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    change sumLucSq14 k + luc14S (k + 1) * luc14S (k + 1) =
      luc14S (k + 1) * (luc14S (k + 1) + luc14S k) + 2
    rw [ih]
    rw [Nat.mul_add, Nat.mul_comm (luc14S (k + 1)) (luc14S k)]
    omega

-- 174. Nārāyaṇa Paṇḍita Gaṇitakaumudī — Order-10 Falling-Decic Sum (Complete Orders 1–10 Decade!)
def falling10Sum14 : Nat → Nat
  | 0 => 0
  | n + 1 =>
      falling10Sum14 n +
      (n + 1) * (n + 2) * (n + 3) * (n + 4) * (n + 5) * (n + 6) * (n + 7) * (n + 8) * (n + 9) * (n + 10)

theorem narayana_vara_sankalita_order10 (n : Nat) :
    11 * falling10Sum14 n =
      n * (n + 1) * (n + 2) * (n + 3) * (n + 4) * (n + 5) * (n + 6) * (n + 7) * (n + 8) * (n + 9) * (n + 10) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    let P := (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9) * (k + 10)
    have hL : 11 * falling10Sum14 (k + 1) = 11 * falling10Sum14 k + 11 * P := Nat.mul_add 11 _ P
    have hih : 11 * falling10Sum14 k = k * P := by
      rw [ih]; dsimp only [P]; simp only [Nat.mul_assoc]
    have hR : (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9) * (k + 10) * (k + 11) =
        (k + 11) * P := by
      dsimp only [P]; rw [Nat.mul_comm]
    rw [hL, hih, hR, Nat.add_mul]

-- 175. Piṅgala Chandaḥśāstra — Meru-Prastāra Alternating Third-Moment Vanishing (12-Theorem Library!)
def bin14 : Nat → Nat → Int
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => bin14 n k + bin14 n (k + 1)

def altS14 : Nat → Int
  | 0 => 1
  | k + 1 => -altS14 k

def altM0_14 (n : Nat) : Nat → Int
  | 0 => bin14 n 0
  | k + 1 => altM0_14 n k + altS14 (k + 1) * bin14 n (k + 1)

def altM1_14 (n : Nat) : Nat → Int
  | 0 => 0
  | k + 1 => altM1_14 n k + altS14 (k + 1) * ((k + 1 : Int)) * bin14 n (k + 1)

def altM2_14 (n : Nat) : Nat → Int
  | 0 => 0
  | k + 1 => altM2_14 n k + altS14 (k + 1) * ((k + 1 : Int) * (k + 1 : Int)) * bin14 n (k + 1)

def altM3_14 (n : Nat) : Nat → Int
  | 0 => 0
  | k + 1 =>
      altM3_14 n k +
      altS14 (k + 1) * ((k + 1 : Int) * (k + 1 : Int) * (k + 1 : Int)) * bin14 n (k + 1)

theorem pingala_meru_alternating_third_moment (n : Nat) :
    altM3_14 (n + 4) (n + 4) = 0 := by
  have hgt : ∀ a b : Nat, a < b → bin14 a b = 0 := by
    intro a
    induction a with
    | zero => intro b hb; cases b with | zero => omega | succ _ => rfl
    | succ m ih =>
      intro b hb; cases b with | zero => omega | succ j =>
        change bin14 m j + bin14 m (j + 1) = 0
        rw [ih j (by omega), ih (j + 1) (by omega)]; rfl
  have h0rec : ∀ m k : Nat, altM0_14 (m + 1) (k + 1) = altM0_14 m (k + 1) - altM0_14 m k := by
    intro m k
    induction k with
    | zero =>
      change bin14 (m + 1) 0 + (-1) * (bin14 m 0 + bin14 m 1) =
        (bin14 m 0 + (-1) * bin14 m 1) - bin14 m 0
      have hb1 : bin14 (m + 1) 0 = 1 := rfl
      have hb0 : bin14 m 0 = 1 := by cases m <;> rfl
      rw [hb1, hb0]; omega
    | succ j ih =>
      change altM0_14 (m + 1) (j + 1) + altS14 (j + 2) * (bin14 m (j + 1) + bin14 m (j + 2)) =
        (altM0_14 m (j + 1) + altS14 (j + 2) * bin14 m (j + 2)) -
        (altM0_14 m j + altS14 (j + 1) * bin14 m (j + 1))
      rw [ih]
      have hs : altS14 (j + 2) = -altS14 (j + 1) := rfl
      rw [hs, Int.mul_add, Int.neg_mul]; omega
  have h0van : ∀ m : Nat, altM0_14 (m + 1) (m + 1) = 0 := by
    intro m; rw [h0rec m m]
    change altM0_14 m m + altS14 (m + 1) * bin14 m (m + 1) - altM0_14 m m = 0
    rw [hgt m (m + 1) (by omega)]; omega
  have h1rec : ∀ m k : Nat,
      altM1_14 (m + 1) (k + 1) = altM1_14 m (k + 1) - altM1_14 m k - altM0_14 m k := by
    intro m k
    induction k with
    | zero =>
      change 0 + (-1) * (1 : Int) * (bin14 m 0 + bin14 m 1) =
        (0 + (-1) * (1 : Int) * bin14 m 1) - 0 - bin14 m 0
      omega
    | succ j ih =>
      change altM1_14 (m + 1) (j + 1) +
        altS14 (j + 2) * ((j + 2 : Int)) * (bin14 m (j + 1) + bin14 m (j + 2)) =
        (altM1_14 m (j + 1) + altS14 (j + 2) * ((j + 2 : Int)) * bin14 m (j + 2)) -
        (altM1_14 m j + altS14 (j + 1) * ((j + 1 : Int)) * bin14 m (j + 1)) -
        (altM0_14 m j + altS14 (j + 1) * bin14 m (j + 1))
      rw [ih]
      have hs : altS14 (j + 2) = -altS14 (j + 1) := rfl
      rw [hs]
      have h2e : (j + 2 : Int) = (j + 1 : Int) + 1 := by omega
      rw [Int.mul_add, Int.neg_mul, Int.neg_mul]
      have hterm : altS14 (j + 1) * (j + 2 : Int) * bin14 m (j + 1) =
          altS14 (j + 1) * (j + 1 : Int) * bin14 m (j + 1) + altS14 (j + 1) * bin14 m (j + 1) := by
        rw [h2e, Int.mul_add, Int.mul_one, Int.add_mul]
      rw [hterm]; omega
  have h1van : ∀ m : Nat, altM1_14 (m + 2) (m + 2) = 0 := by
    intro m; rw [h1rec (m + 1) (m + 1)]
    have htail : altM1_14 (m + 1) (m + 2) = altM1_14 (m + 1) (m + 1) := by
      change altM1_14 (m + 1) (m + 1) +
        altS14 (m + 2) * ((m + 2 : Int)) * bin14 (m + 1) (m + 2) = altM1_14 (m + 1) (m + 1)
      rw [hgt (m + 1) (m + 2) (by omega)]; omega
    rw [htail, h0van m]; omega
  have h2rec : ∀ m k : Nat,
      altM2_14 (m + 1) (k + 1) =
        altM2_14 m (k + 1) - altM2_14 m k - 2 * altM1_14 m k - altM0_14 m k := by
    intro m k
    induction k with
    | zero =>
      change 0 + (-1) * (1 * 1) * (bin14 m 0 + bin14 m 1) =
        (0 + (-1) * (1 * 1) * bin14 m 1) - 0 - 2 * 0 - bin14 m 0
      omega
    | succ j ih =>
      change altM2_14 (m + 1) (j + 1) +
        altS14 (j + 2) * (((j + 2 : Int)) * ((j + 2 : Int))) * (bin14 m (j + 1) + bin14 m (j + 2)) =
        (altM2_14 m (j + 1) + altS14 (j + 2) * (((j + 2 : Int)) * ((j + 2 : Int))) * bin14 m (j + 2)) -
        (altM2_14 m j + altS14 (j + 1) * (((j + 1 : Int)) * ((j + 1 : Int))) * bin14 m (j + 1)) -
        2 * (altM1_14 m j + altS14 (j + 1) * ((j + 1 : Int)) * bin14 m (j + 1)) -
        (altM0_14 m j + altS14 (j + 1) * bin14 m (j + 1))
      rw [ih]
      have hs : altS14 (j + 2) = -altS14 (j + 1) := rfl
      rw [hs, Int.mul_add, Int.neg_mul, Int.neg_mul]
      let u : Int := (j + 1 : Int)
      have hsq : (j + 2 : Int) * (j + 2 : Int) = u * u + 2 * u + 1 := by
        have h2e : (j + 2 : Int) = u + 1 := by dsimp only [u]; omega
        rw [h2e]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]; omega
      have hterm : altS14 (j + 1) * ((j + 2 : Int) * (j + 2 : Int)) * bin14 m (j + 1) =
          altS14 (j + 1) * (u * u) * bin14 m (j + 1) +
          2 * (altS14 (j + 1) * u * bin14 m (j + 1)) +
          altS14 (j + 1) * bin14 m (j + 1) := by
        rw [hsq, Int.mul_add, Int.mul_add, Int.mul_one, Int.add_mul, Int.add_mul]
        have h2t : altS14 (j + 1) * (2 * u) * bin14 m (j + 1) = 2 * (altS14 (j + 1) * u * bin14 m (j + 1)) := by
          rw [← Int.mul_assoc (altS14 (j + 1)) 2 u, Int.mul_comm (altS14 (j + 1)) 2,
              Int.mul_assoc 2, Int.mul_assoc 2]
        rw [h2t]
      rw [hterm]; dsimp only [u]; omega
  have h2van : ∀ m : Nat, altM2_14 (m + 3) (m + 3) = 0 := by
    intro m; rw [h2rec (m + 2) (m + 2)]
    have htail : altM2_14 (m + 2) (m + 3) = altM2_14 (m + 2) (m + 2) := by
      change altM2_14 (m + 2) (m + 2) +
        altS14 (m + 3) * (((m + 3 : Int)) * ((m + 3 : Int))) * bin14 (m + 2) (m + 3) =
        altM2_14 (m + 2) (m + 2)
      rw [hgt (m + 2) (m + 3) (by omega)]; omega
    rw [htail, h1van m, h0van (m + 1)]; omega
  have h3rec : ∀ m k : Nat,
      altM3_14 (m + 1) (k + 1) =
        altM3_14 m (k + 1) - altM3_14 m k - 3 * altM2_14 m k - 3 * altM1_14 m k - altM0_14 m k := by
    intro m k
    induction k with
    | zero =>
      change 0 + (-1) * (1 * 1 * 1) * (bin14 m 0 + bin14 m 1) =
        (0 + (-1) * (1 * 1 * 1) * bin14 m 1) - 0 - 3 * 0 - 3 * 0 - bin14 m 0
      omega
    | succ j ih =>
      change altM3_14 (m + 1) (j + 1) +
        altS14 (j + 2) * (((j + 2 : Int)) * ((j + 2 : Int)) * ((j + 2 : Int))) *
          (bin14 m (j + 1) + bin14 m (j + 2)) =
        (altM3_14 m (j + 1) +
          altS14 (j + 2) * (((j + 2 : Int)) * ((j + 2 : Int)) * ((j + 2 : Int))) * bin14 m (j + 2)) -
        (altM3_14 m j +
          altS14 (j + 1) * (((j + 1 : Int)) * ((j + 1 : Int)) * ((j + 1 : Int))) * bin14 m (j + 1)) -
        3 * (altM2_14 m j + altS14 (j + 1) * (((j + 1 : Int)) * ((j + 1 : Int))) * bin14 m (j + 1)) -
        3 * (altM1_14 m j + altS14 (j + 1) * ((j + 1 : Int)) * bin14 m (j + 1)) -
        (altM0_14 m j + altS14 (j + 1) * bin14 m (j + 1))
      rw [ih]
      have hs : altS14 (j + 2) = -altS14 (j + 1) := rfl
      rw [hs, Int.mul_add, Int.neg_mul, Int.neg_mul]
      let u : Int := (j + 1 : Int)
      have hcub : (j + 2 : Int) * (j + 2 : Int) * (j + 2 : Int) =
          u * u * u + 3 * (u * u) + 3 * u + 1 := by
        have h2e : (j + 2 : Int) = u + 1 := by dsimp only [u]; omega
        rw [h2e]
        have hsq : (u + 1) * (u + 1) = u * u + 2 * u + 1 := by
          simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]; omega
        rw [hsq]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        have h2u : 2 * u * u = 2 * (u * u) := Int.mul_assoc 2 u u
        rw [h2u]; omega
      have hterm : altS14 (j + 1) * ((j + 2 : Int) * (j + 2 : Int) * (j + 2 : Int)) * bin14 m (j + 1) =
          altS14 (j + 1) * (u * u * u) * bin14 m (j + 1) +
          3 * (altS14 (j + 1) * (u * u) * bin14 m (j + 1)) +
          3 * (altS14 (j + 1) * u * bin14 m (j + 1)) +
          altS14 (j + 1) * bin14 m (j + 1) := by
        rw [hcub, Int.mul_add, Int.mul_add, Int.mul_add, Int.mul_one, Int.add_mul, Int.add_mul, Int.add_mul]
        have h3a : altS14 (j + 1) * (3 * (u * u)) * bin14 m (j + 1) =
            3 * (altS14 (j + 1) * (u * u) * bin14 m (j + 1)) := by
          rw [← Int.mul_assoc (altS14 (j + 1)) 3, Int.mul_comm (altS14 (j + 1)) 3,
              Int.mul_assoc 3, Int.mul_assoc 3]
        have h3b : altS14 (j + 1) * (3 * u) * bin14 m (j + 1) =
            3 * (altS14 (j + 1) * u * bin14 m (j + 1)) := by
          rw [← Int.mul_assoc (altS14 (j + 1)) 3, Int.mul_comm (altS14 (j + 1)) 3,
              Int.mul_assoc 3, Int.mul_assoc 3]
        rw [h3a, h3b]
      rw [hterm]; dsimp only [u]; omega
  rw [h3rec (n + 3) (n + 3)]
  have htail : altM3_14 (n + 3) (n + 4) = altM3_14 (n + 3) (n + 3) := by
    change altM3_14 (n + 3) (n + 3) +
      altS14 (n + 4) * (((n + 4 : Int)) * ((n + 4 : Int)) * ((n + 4 : Int))) * bin14 (n + 3) (n + 4) =
      altM3_14 (n + 3) (n + 3)
    rw [hgt (n + 3) (n + 4) (by omega)]; omega
  rw [htail, h2van n, h1van (n + 1), h0van (n + 2)]; omega

-- 176. Śrīdhara Pāṭīgaṇita — Even & Odd Cubes Parity Decomposition & Triangular-Square Bridge
def sumEvenCub14 : Nat → Int
  | 0 => 0
  | n + 1 => sumEvenCub14 n + (2 * (n + 1 : Int)) * (2 * (n + 1 : Int)) * (2 * (n + 1 : Int))

def sumOddCub14 : Nat → Int
  | 0 => 0
  | n + 1 => sumOddCub14 n + (2 * (n : Int) + 1) * (2 * (n : Int) + 1) * (2 * (n : Int) + 1)

theorem sridhara_sum_odd_even_cubes_triangular_bridge (n : Nat) :
    sumEvenCub14 n = 2 * ((n : Int) * ((n : Int) + 1)) * ((n : Int) * ((n : Int) + 1)) ∧
    sumOddCub14 n = (n : Int) * (n : Int) * (2 * ((n : Int) * (n : Int)) - 1) ∧
    4 * (sumEvenCub14 n + sumOddCub14 n) = ((2 * (n : Int)) * (2 * (n : Int) + 1)) * ((2 * (n : Int)) * (2 * (n : Int) + 1)) := by
  have hml : ∀ a b k : Int, (k * a) * b = k * (a * b) := fun a b k => Int.mul_assoc k a b
  have hmr : ∀ a b k : Int, a * (k * b) = k * (a * b) := by
    intro a b k; rw [← Int.mul_assoc, Int.mul_comm a k, Int.mul_assoc]
  have hcc : ∀ k1 k2 x : Int, k1 * (k2 * x) = (k1 * k2) * x := fun k1 k2 x => (Int.mul_assoc k1 k2 x).symm
  have heven : ∀ k : Nat,
      sumEvenCub14 k = 2 * ((k : Int) * ((k : Int) + 1)) * ((k : Int) * ((k : Int) + 1)) := by
    intro k
    induction k with
    | zero => rfl
    | succ m ih =>
      change sumEvenCub14 m + (2 * ((m + 1 : Nat) : Int)) * (2 * ((m + 1 : Nat) : Int)) * (2 * ((m + 1 : Nat) : Int)) =
        2 * (((m + 1 : Nat) : Int) * (((m + 1 : Nat) : Int) + 1)) * (((m + 1 : Nat) : Int) * (((m + 1 : Nat) : Int) + 1))
      rw [ih]
      have hcast : ((m + 1 : Nat) : Int) = (m : Int) + 1 := by omega
      rw [hcast]
      let u : Int := (m : Int) + 1
      let t : Int := (m : Int)
      have hut : u = t + 1 := rfl
      have hl : 2 * (t * u) * (t * u) = 2 * (u * u) * (t * t) := by
        rw [Int.mul_assoc 2, Int.mul_assoc t u, ← Int.mul_assoc u t u, Int.mul_comm u t,
            Int.mul_assoc t u u, ← Int.mul_assoc t t, Int.mul_comm (t * t) (u * u), ← Int.mul_assoc 2]
      have h8 : (2 * u) * (2 * u) * (2 * u) = 2 * (u * u) * (4 * u) := by
        have h2u : (2 * u) * (2 * u) = 4 * (u * u) := by
          rw [hml u (2 * u) 2, hmr u u 2, ← Int.mul_assoc 2 2]; rfl
        rw [h2u, hml (u * u) (2 * u) 4, hmr (u * u) u 2, ← Int.mul_assoc 4 2]
        rw [hmr (2 * (u * u)) u 4, hml (u * u) u 2, ← Int.mul_assoc 4 2]
      have hr : 2 * (u * (u + 1)) * (u * (u + 1)) = 2 * (u * u) * ((u + 1) * (u + 1)) := by
        rw [Int.mul_assoc 2, Int.mul_assoc u (u + 1), ← Int.mul_assoc (u + 1) u (u + 1),
            Int.mul_comm (u + 1) u, Int.mul_assoc u (u + 1) (u + 1), ← Int.mul_assoc u u, ← Int.mul_assoc 2]
      have hfac : t * t + 4 * u = (u + 1) * (u + 1) := by
        have hup : u + 1 = t + 2 := by dsimp only [u, t]; omega
        rw [hup, hut]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        have h2t : t * 2 = 2 * t := Int.mul_comm t 2
        rw [h2t]; omega
      change 2 * (t * u) * (t * u) + (2 * u) * (2 * u) * (2 * u) = 2 * (u * (u + 1)) * (u * (u + 1))
      rw [hl, h8, hr, ← Int.mul_add, hfac]
  have hodd : ∀ k : Nat,
      sumOddCub14 k = (k : Int) * (k : Int) * (2 * ((k : Int) * (k : Int)) - 1) := by
    intro k
    induction k with
    | zero => rfl
    | succ m ih =>
      change sumOddCub14 m + (2 * (m : Int) + 1) * (2 * (m : Int) + 1) * (2 * (m : Int) + 1) =
        ((m + 1 : Nat) : Int) * ((m + 1 : Nat) : Int) * (2 * (((m + 1 : Nat) : Int) * ((m + 1 : Nat) : Int)) - 1)
      rw [ih]
      have hcast : ((m + 1 : Nat) : Int) = (m : Int) + 1 := by omega
      rw [hcast]
      let t : Int := (m : Int)
      let t2 := t * t; let t3 := t2 * t; let t4 := t3 * t
      have h22 : t2 * t2 = t4 := by dsimp only [t4, t3, t2]; rw [← Int.mul_assoc]
      have hkx : ∀ a b x y : Int, (a * x) * (b * y) = (a * b) * (x * y) := by
        intro a b x y
        rw [Int.mul_assoc a x (b * y), ← Int.mul_assoc x b y, Int.mul_comm x b,
            Int.mul_assoc b x y, ← Int.mul_assoc a b (x * y)]
      have hsq : (t + 1) * (t + 1) = t2 + 2 * t + 1 := by
        dsimp only [t2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]; omega
      have h2sq : (2 * t + 1) * (2 * t + 1) = 4 * t2 + 4 * t + 1 := by
        simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        rw [hkx 2 2 t t]; dsimp only [t2]; omega
      have h2cb : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) = 8 * t3 + 12 * t2 + 6 * t + 1 := by
        rw [h2sq]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        rw [hkx 4 2 t2 t, hkx 4 2 t t]; dsimp only [t3, t2]; omega
      have h4 : (t2 + 2 * t + 1) * (t2 + 2 * t + 1) = t4 + 4 * t3 + 6 * t2 + 4 * t + 1 := by
        simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        have ha : t2 * (2 * t) = 2 * t3 := by rw [hmr]
        have hb : 2 * t * t2 = 2 * t3 := by rw [hml, Int.mul_comm t t2]
        have hc : 2 * t * (2 * t) = 4 * t2 := by rw [hkx 2 2 t t]; rfl
        rw [h22, ha, hb, hc]; omega
      change t2 * (2 * t2 - 1) + (2 * t + 1) * (2 * t + 1) * (2 * t + 1) =
        ((t + 1) * (t + 1)) * (2 * ((t + 1) * (t + 1)) - 1)
      rw [hsq, h2cb]
      have hl1 : t2 * (2 * t2 - 1) = 2 * t4 - t2 := by rw [Int.mul_sub, Int.mul_one, hmr, h22]
      have hr1 : (t2 + 2 * t + 1) * (2 * (t2 + 2 * t + 1) - 1) =
          2 * ((t2 + 2 * t + 1) * (t2 + 2 * t + 1)) - (t2 + 2 * t + 1) := by
        rw [Int.mul_sub, Int.mul_one, hmr]
      rw [hl1, hr1, h4]; omega
  refine ⟨heven n, hodd n, ?_⟩
  rw [heven n, hodd n]
  let t : Int := (n : Int)
  let t2 := t * t; let t3 := t2 * t; let t4 := t3 * t
  have h22 : t2 * t2 = t4 := by dsimp only [t4, t3, t2]; rw [← Int.mul_assoc]
  have hkx : ∀ a b x y : Int, (a * x) * (b * y) = (a * b) * (x * y) := by
    intro a b x y
    rw [Int.mul_assoc a x (b * y), ← Int.mul_assoc x b y, Int.mul_comm x b,
        Int.mul_assoc b x y, ← Int.mul_assoc a b (x * y)]
  have he1 : 2 * (t * (t + 1)) * (t * (t + 1)) = 2 * t4 + 4 * t3 + 2 * t2 := by
    have hp : (t * (t + 1)) * (t * (t + 1)) = t2 * ((t + 1) * (t + 1)) := by
      dsimp only [t2]
      rw [Int.mul_assoc t, ← Int.mul_assoc (t + 1) t, Int.mul_comm (t + 1) t,
          Int.mul_assoc t (t + 1), ← Int.mul_assoc t t]
    rw [Int.mul_assoc 2, hp]
    have hsq : (t + 1) * (t + 1) = t2 + 2 * t + 1 := by
      dsimp only [t2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]; omega
    rw [hsq]; simp only [Int.mul_add, Int.mul_one]
    have ha : t2 * (2 * t) = 2 * t3 := by rw [hmr]
    rw [h22, ha]; omega
  have ho1 : t2 * (2 * t2 - 1) = 2 * t4 - t2 := by rw [Int.mul_sub, Int.mul_one, hmr, h22]
  have hr1 : ((2 * t) * (2 * t + 1)) * ((2 * t) * (2 * t + 1)) = 16 * t4 + 16 * t3 + 4 * t2 := by
    have hp : ((2 * t) * (2 * t + 1)) * ((2 * t) * (2 * t + 1)) =
        (4 * t2) * ((2 * t + 1) * (2 * t + 1)) := by
      have h4t : (2 * t) * (2 * t) = 4 * t2 := by rw [hkx 2 2 t t]; rfl
      rw [Int.mul_assoc (2 * t), ← Int.mul_assoc (2 * t + 1) (2 * t), Int.mul_comm (2 * t + 1) (2 * t),
          Int.mul_assoc (2 * t) (2 * t + 1), ← Int.mul_assoc (2 * t) (2 * t), h4t]
    have h2sq : (2 * t + 1) * (2 * t + 1) = 4 * t2 + 4 * t + 1 := by
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [hkx 2 2 t t]; dsimp only [t2]; omega
    rw [hp, h2sq]; simp only [Int.mul_add, Int.mul_one]
    rw [hkx 4 4 t2 t2, hkx 4 4 t2 t, h22]; dsimp only [t3]; omega
  change 4 * (2 * (t * (t + 1)) * (t * (t + 1)) + t2 * (2 * t2 - 1)) =
    ((2 * t) * (2 * t + 1)) * ((2 * t) * (2 * t + 1))
  rw [he1, ho1, hr1]; omega

-- 177. Mahāvīra Gaṇitasārasaṅgraha — Alternating 6th-Power Paired Sum (Degrees 2–6 Complete!)
def pow6_14 (x : Int) : Int :=
  let x2 := x * x
  let x3 := x2 * x
  x3 * x3

def altSixthSum14 : Nat → Int
  | 0 => 0
  | n + 1 => altSixthSum14 n + pow6_14 (2 * (n : Int) + 2) - pow6_14 (2 * (n : Int) + 1)

theorem mahavira_alternating_sixth_powers_sum (n : Nat) :
    let t : Int := (n : Int)
    let t2 := t * t; let t3 := t2 * t; let t5 := t3 * t2; let t6 := t3 * t3
    altSixthSum14 n = 32 * t6 + 48 * t5 - 20 * t3 + 3 * t := by
  induction n with
  | zero => rfl
  | succ k ih =>
    dsimp only at ih ⊢
    let t : Int := (k : Int)
    let t2 := t * t; let t3 := t2 * t; let t4 := t3 * t; let t5 := t4 * t; let t6 := t5 * t
    have hcast : ((k + 1 : Nat) : Int) = t + 1 := by dsimp only [t]; omega
    have hml : ∀ a b c : Int, (c * a) * b = c * (a * b) := fun a b c => Int.mul_assoc c a b
    have hmr : ∀ a b c : Int, a * (c * b) = c * (a * b) := by
      intro a b c; rw [← Int.mul_assoc, Int.mul_comm a c, Int.mul_assoc]
    have hcc : ∀ k1 k2 x : Int, k1 * (k2 * x) = (k1 * k2) * x := fun k1 k2 x => (Int.mul_assoc k1 k2 x).symm
    have hkx : ∀ a b x y : Int, (a * x) * (b * y) = (a * b) * (x * y) := by
      intro a b x y
      rw [Int.mul_assoc a x (b * y), ← Int.mul_assoc x b y, Int.mul_comm x b,
          Int.mul_assoc b x y, ← Int.mul_assoc a b (x * y)]
    have h32 : t3 * t2 = t5 := by dsimp only [t5, t4, t2]; rw [← Int.mul_assoc]
    have h33 : t3 * t3 = t6 := by dsimp only [t6, t3]; rw [← Int.mul_assoc, h32]
    have hih : altSixthSum14 k = 32 * t6 + 48 * t5 - 20 * t3 + 3 * t := by
      rw [ih]; dsimp only [t, t2, t3] at *; rw [h32, h33]
    -- Binomial ladder (t+1)^p for p=2..6 with exact left-scalar association
    have hc2 : (t + 1) * (t + 1) = t2 + 2 * t + 1 := by
      dsimp only [t2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]; omega
    have hc3 : (t + 1) * (t + 1) * (t + 1) = t3 + 3 * t2 + 3 * t + 1 := by
      rw [hc2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [Int.mul_assoc (2 : Int)]; dsimp only [t3, t2]; omega
    have hc4 : (t + 1) * (t + 1) * (t + 1) * (t + 1) = t4 + 4 * t3 + 6 * t2 + 4 * t + 1 := by
      rw [hc3]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [Int.mul_assoc (3 : Int) t2 t, Int.mul_assoc (3 : Int) t t]; dsimp only [t4, t3, t2]; omega
    have hc5 : (t + 1) * (t + 1) * (t + 1) * (t + 1) * (t + 1) =
        t5 + 5 * t4 + 10 * t3 + 10 * t2 + 5 * t + 1 := by
      rw [hc4]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [Int.mul_assoc (4 : Int) t3 t, Int.mul_assoc (6 : Int) t2 t, Int.mul_assoc (4 : Int) t t]
      dsimp only [t5, t4, t3, t2]; omega
    have hc6 : (t + 1) * (t + 1) * (t + 1) * (t + 1) * (t + 1) * (t + 1) =
        t6 + 6 * t5 + 15 * t4 + 20 * t3 + 15 * t2 + 6 * t + 1 := by
      rw [hc5]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [Int.mul_assoc (5 : Int) t4 t, Int.mul_assoc (10 : Int) t3 t,
          Int.mul_assoc (10 : Int) t2 t, Int.mul_assoc (5 : Int) t t]
      dsimp only [t6, t5, t4, t3, t2]; omega
    have hr5 : ((t + 1) * (t + 1) * (t + 1)) * ((t + 1) * (t + 1)) =
        t5 + 5 * t4 + 10 * t3 + 10 * t2 + 5 * t + 1 := by
      rw [← hc5]; simp only [Int.mul_assoc]
    have hr6 : ((t + 1) * (t + 1) * (t + 1)) * ((t + 1) * (t + 1) * (t + 1)) =
        t6 + 6 * t5 + 15 * t4 + 20 * t3 + 15 * t2 + 6 * t + 1 := by
      rw [← hc6]; simp only [Int.mul_assoc]
    have hp2 : pow6_14 (2 * t + 2) = 64 * t6 + 384 * t5 + 960 * t4 + 1280 * t3 + 960 * t2 + 384 * t + 64 := by
      have hf : 2 * t + 2 = 2 * (t + 1) := by rw [Int.mul_add, Int.mul_one]
      have h6f : pow6_14 (2 * (t + 1)) = 64 * (((t + 1) * (t + 1) * (t + 1)) * ((t + 1) * (t + 1) * (t + 1))) := by
        let u := t + 1
        change ((2 * u) * (2 * u) * (2 * u)) * ((2 * u) * (2 * u) * (2 * u)) = 64 * ((u * u * u) * (u * u * u))
        have h3u : (2 * u) * (2 * u) * (2 * u) = 8 * (u * u * u) := by
          rw [hkx 2 2 u u, hkx (2 * 2) 2 (u * u) u]; rfl
        rw [h3u, hkx 8 8 (u * u * u) (u * u * u)]; rfl
      rw [hf, h6f, hr6]; omega
    -- Ladder for (2t+1)^p for p=2..6
    have o2 : (2 * t + 1) * (2 * t + 1) = 4 * t2 + 4 * t + 1 := by
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [hkx 2 2 t t]; dsimp only [t2]; omega
    have o3 : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) = 8 * t3 + 12 * t2 + 6 * t + 1 := by
      rw [o2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [hkx 4 2 t2 t, hkx 4 2 t t]; dsimp only [t3, t2]; omega
    have o4 : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) = 16 * t4 + 32 * t3 + 24 * t2 + 8 * t + 1 := by
      rw [o3]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [hkx 8 2 t3 t, hkx 12 2 t2 t, hkx 6 2 t t]; dsimp only [t4, t3, t2]; omega
    have o5 : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) =
        32 * t5 + 80 * t4 + 80 * t3 + 40 * t2 + 10 * t + 1 := by
      rw [o4]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [hkx 16 2 t4 t, hkx 32 2 t3 t, hkx 24 2 t2 t, hkx 8 2 t t]; dsimp only [t5, t4, t3, t2]; omega
    have o6 : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) =
        64 * t6 + 192 * t5 + 240 * t4 + 160 * t3 + 60 * t2 + 12 * t + 1 := by
      rw [o5]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      rw [hkx 32 2 t5 t, hkx 80 2 t4 t, hkx 80 2 t3 t, hkx 40 2 t2 t, hkx 10 2 t t]
      dsimp only [t6, t5, t4, t3, t2]; omega
    have hp1 : pow6_14 (2 * t + 1) = 64 * t6 + 192 * t5 + 240 * t4 + 160 * t3 + 60 * t2 + 12 * t + 1 := by
      dsimp only [pow6_14]; rw [← o6]; simp only [Int.mul_assoc]
    change altSixthSum14 k + pow6_14 (2 * t + 2) - pow6_14 (2 * t + 1) =
      32 * ((((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int)) *
            (((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int))) +
      48 * ((((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int)) *
            (((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int))) -
      20 * (((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int) * ((k + 1 : Nat) : Int)) +
      3 * ((k + 1 : Nat) : Int)
    rw [hcast, hih, hp2, hp1, hr6, hr5, hc3]
    omega

-- 178. Mādhava–Nīlakaṇṭha–Śaṅkara Vāriyar — Quintic-Denominator Rational Acceleration Telescope O(n⁻⁴)
def q5Tel14 : Nat → Int × Int
  | 0 => (0, 1)
  | n + 1 =>
      let prev := q5Tel14 n
      let k : Int := (n + 1 : Int)
      let termDen := k * (k + 1) * (k + 2) * (k + 3) * (k + 4)
      (prev.1 * termDen + 96 * prev.2, prev.2 * termDen)

theorem kerala_madhava_quintic_reciprocal_telescope (n : Nat) :
    let res := q5Tel14 n
    let m : Int := (n : Int)
    let Q := (m + 1) * (m + 2) * (m + 3) * (m + 4)
    Q * res.1 + 24 * res.2 = Q * res.2 := by
  induction n with
  | zero => decide
  | succ k ih =>
    dsimp only at ih ⊢
    let p := q5Tel14 k
    let t : Int := (k : Int)
    let M := (t + 2) * (t + 3) * (t + 4)
    let Qk := (t + 1) * M
    let Qk1 := M * (t + 5)
    let D := (t + 1) * Qk1
    have hD : (t + 1) * (t + 1 + 1) * (t + 1 + 2) * (t + 1 + 3) * (t + 1 + 4) = D := by
      dsimp only [D, Qk1, M]
      simp only [Int.mul_assoc]
      have h2 : t + 1 + 1 = t + 2 := by omega
      have h3 : t + 1 + 2 = t + 3 := by omega
      have h4 : t + 1 + 3 = t + 4 := by omega
      have h5 : t + 1 + 4 = t + 5 := by omega
      rw [h2, h3, h4, h5]
    have hQk1 : (((k + 1 : Nat) : Int) + 1) * (((k + 1 : Nat) : Int) + 2) *
        (((k + 1 : Nat) : Int) + 3) * (((k + 1 : Nat) : Int) + 4) = Qk1 := by
      dsimp only [Qk1, M, t]
      have hc : ((k + 1 : Nat) : Int) = (k : Int) + 1 := by omega
      rw [hc]
      have h2 : (k : Int) + 1 + 1 = (k : Int) + 2 := by omega
      have h3 : (k : Int) + 1 + 2 = (k : Int) + 3 := by omega
      have h4 : (k : Int) + 1 + 3 = (k : Int) + 4 := by omega
      have h5 : (k : Int) + 1 + 4 = (k : Int) + 5 := by omega
      rw [h2, h3, h4, h5]
    have hih : Qk * p.1 + 24 * p.2 = Qk * p.2 := by
      dsimp only [Qk, M, p, t]
      simpa only [Int.mul_assoc] using ih
    have hstep : Qk1 * (p.1 * D + 96 * p.2) + 24 * (p.2 * D) = Qk1 * (p.2 * D) := by
      have h1 : Qk1 * (p.1 * D) = (t + 5) * M * (Qk * p.1) * (t + 5) := by
        dsimp only [D, Qk1, Qk, M]
        simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have h2 : Qk1 * (p.2 * D) = (t + 5) * M * (Qk * p.2) * (t + 5) := by
        dsimp only [D, Qk1, Qk, M]
        simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      have hdiff : Qk * p.2 - Qk * p.1 = 24 * p.2 := by omega
      have hlin : (t + 5) * M * (24 * p.2) * (t + 5) = Qk1 * (96 * p.2) + 24 * (p.2 * D) := by
        have h96 : Qk1 * (96 * p.2) = 96 * (t + 5) * M * p.2 := by
          dsimp only [Qk1, M]
          simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        have h24 : 24 * (p.2 * D) = 24 * (t + 1) * (t + 5) * M * p.2 := by
          dsimp only [D, Qk1, M]
          simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        rw [h96, h24]
        have hfac : 24 * (t + 5) = 96 + 24 * (t + 1) := by omega
        have hl : (t + 5) * M * (24 * p.2) * (t + 5) = (24 * (t + 5)) * ((t + 5) * M * p.2) := by
          simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        have hr : 96 * (t + 5) * M * p.2 + 24 * (t + 1) * (t + 5) * M * p.2 =
            (96 + 24 * (t + 1)) * ((t + 5) * M * p.2) := by
          rw [Int.add_mul]
          simp only [Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
        rw [hl, hr, hfac]
      rw [Int.mul_add, h1, h2]
      have hmul : (t + 5) * M * (Qk * p.2) * (t + 5) - (t + 5) * M * (Qk * p.1) * (t + 5) =
          (t + 5) * M * (24 * p.2) * (t + 5) := by
        rw [← hdiff]
        simp only [Int.mul_sub, Int.sub_mul, Int.mul_assoc, Int.mul_left_comm, Int.mul_comm]
      omega
    change (((k + 1 : Nat) : Int) + 1) * (((k + 1 : Nat) : Int) + 2) *
        (((k + 1 : Nat) : Int) + 3) * (((k + 1 : Nat) : Int) + 4) *
        ((q5Tel14 k).1 * (((k + 1 : Int)) * ((k + 1 : Int) + 1) * ((k + 1 : Int) + 2) * ((k + 1 : Int) + 3) * ((k + 1 : Int) + 4)) + 96 * (q5Tel14 k).2) +
        24 * ((q5Tel14 k).2 * (((k + 1 : Int)) * ((k + 1 : Int) + 1) * ((k + 1 : Int) + 2) * ((k + 1 : Int) + 3) * ((k + 1 : Int) + 4))) =
      (((k + 1 : Nat) : Int) + 1) * (((k + 1 : Nat) : Int) + 2) *
        (((k + 1 : Nat) : Int) + 3) * (((k + 1 : Nat) : Int) + 4) *
        ((q5Tel14 k).2 * (((k + 1 : Int)) * ((k + 1 : Int) + 1) * ((k + 1 : Int) + 2) * ((k + 1 : Int) + 3) * ((k + 1 : Int) + 4)))
    rw [hQk1]
    have hD2 : ((k + 1 : Int)) * ((k + 1 : Int) + 1) * ((k + 1 : Int) + 2) * ((k + 1 : Int) + 3) * ((k + 1 : Int) + 4) = D := hD
    rw [hD2]
    exact hstep

-- 179. Bhāskara II Līlāvatī §135–145 — Rational Right-Triangle Inradius & Area–Perimeter Master Law
theorem bhaskara2_lilavati_right_triangle_inradius_law (a b c r m n : Int)
    (hpyth : a * a + b * b = c * c)
    (hinr : 2 * r = a + b - c) :
    r * (a + b + c) = a * b ∧
    ((m * m - n * n) * (m * m - n * n) + (2 * m * n) * (2 * m * n) = (m * m + n * n) * (m * m + n * n)) ∧
    ((m * m - n * n) + (2 * m * n) - (m * m + n * n) = 2 * (n * (m - n))) := by
  refine ⟨?_, ?_, ?_⟩
  · have h2 : 2 * (r * (a + b + c)) = 2 * (a * b) := by
      have hassoc : 2 * (r * (a + b + c)) = (2 * r) * (a + b + c) := (Int.mul_assoc 2 r _).symm
      rw [hassoc, hinr]
      have hexp : (a + b - c) * (a + b + c) = a * a + 2 * (a * b) + b * b - c * c := by
        simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
        have hab : b * a = a * b := Int.mul_comm b a
        have hac : c * a = a * c := Int.mul_comm c a
        have hbc : c * b = b * c := Int.mul_comm c b
        rw [hab, hac, hbc]; omega
      rw [hexp]; omega
    omega
  · have hmid : (2 * m * n) * (2 * m * n) = 4 * ((m * m) * (n * n)) := by
      have hmn : 2 * m * n = 2 * (m * n) := Int.mul_assoc 2 m n
      rw [hmn]
      have hp : (m * n) * (m * n) = (m * m) * (n * n) := by
        rw [Int.mul_assoc m n, ← Int.mul_assoc n m n, Int.mul_comm n m,
            Int.mul_assoc m n n, ← Int.mul_assoc m m]
      rw [Int.mul_assoc 2, ← Int.mul_assoc (m * n) 2, Int.mul_comm (m * n) 2,
          Int.mul_assoc 2 (m * n), hp, ← Int.mul_assoc 2 2]; rfl
    rw [hmid]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have hnm : (n * n) * (m * m) = (m * m) * (n * n) := Int.mul_comm _ _
    rw [hnm]; omega
  · rw [Int.mul_sub, Int.mul_sub]
    have hmn : 2 * m * n = 2 * (n * m) := by rw [Int.mul_assoc 2 m n, Int.mul_comm m n]
    rw [hmn]; omega

-- 180. Jyeṣṭhadeva Yuktibhāṣā Ch. 6 — Exact 11th-Power Sum 24·∑k¹¹ (180TH ZERO-AXIOM LEAN 4 THEOREM!)
def pow11_14 (x : Int) : Int :=
  let x2 := x * x
  let x4 := x2 * x2
  let x8 := x4 * x4
  x8 * x2 * x

def sumEleventh14 : Nat → Int
  | 0 => 0
  | n + 1 => sumEleventh14 n + pow11_14 (n + 1 : Int)

private theorem kerala14_p2 (t t2 : Int) (d2 : t * t = t2) :
    (t + 1) * (t + 1) = t2 + 2 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one, d2]; omega

private theorem kerala14_p3 (t t2 t3 : Int) (d2 : t * t = t2) (d3 : t2 * t = t3) :
    (t2 + 2 * t + 1) * (t + 1) = t3 + 3 * t2 + 3 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
  rw [Int.mul_assoc 2 t t, d3, d2]; omega

private theorem kerala14_p4 (t t2 t3 t4 : Int) (d2 : t * t = t2) (d3 : t2 * t = t3) (d4 : t3 * t = t4) :
    (t3 + 3 * t2 + 3 * t + 1) * (t + 1) = t4 + 4 * t3 + 6 * t2 + 4 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
  rw [Int.mul_assoc 3 t2 t, Int.mul_assoc 3 t t, d4, d3, d2]; omega

private theorem kerala14_p5 (t t2 t3 t4 t5 : Int)
    (d2 : t * t = t2) (d3 : t2 * t = t3) (d4 : t3 * t = t4) (d5 : t4 * t = t5) :
    (t4 + 4 * t3 + 6 * t2 + 4 * t + 1) * (t + 1) =
      t5 + 5 * t4 + 10 * t3 + 10 * t2 + 5 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
  rw [Int.mul_assoc 4 t3 t, Int.mul_assoc 6 t2 t, Int.mul_assoc 4 t t, d5, d4, d3, d2]; omega

private theorem kerala14_p6 (t t2 t3 t4 t5 t6 : Int)
    (d2 : t * t = t2) (d3 : t2 * t = t3) (d4 : t3 * t = t4) (d5 : t4 * t = t5) (d6 : t5 * t = t6) :
    (t5 + 5 * t4 + 10 * t3 + 10 * t2 + 5 * t + 1) * (t + 1) =
      t6 + 6 * t5 + 15 * t4 + 20 * t3 + 15 * t2 + 6 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
  rw [Int.mul_assoc 5 t4 t, Int.mul_assoc 10 t3 t, Int.mul_assoc 10 t2 t, Int.mul_assoc 5 t t,
      d6, d5, d4, d3, d2]; omega

private theorem kerala14_p7 (t t2 t3 t4 t5 t6 t7 : Int)
    (d2 : t * t = t2) (d3 : t2 * t = t3) (d4 : t3 * t = t4) (d5 : t4 * t = t5)
    (d6 : t5 * t = t6) (d7 : t6 * t = t7) :
    (t6 + 6 * t5 + 15 * t4 + 20 * t3 + 15 * t2 + 6 * t + 1) * (t + 1) =
      t7 + 7 * t6 + 21 * t5 + 35 * t4 + 35 * t3 + 21 * t2 + 7 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
  rw [Int.mul_assoc 6 t5 t, Int.mul_assoc 15 t4 t, Int.mul_assoc 20 t3 t,
      Int.mul_assoc 15 t2 t, Int.mul_assoc 6 t t, d7, d6, d5, d4, d3, d2]; omega

private theorem kerala14_p8 (t t2 t3 t4 t5 t6 t7 t8 : Int)
    (d2 : t * t = t2) (d3 : t2 * t = t3) (d4 : t3 * t = t4) (d5 : t4 * t = t5)
    (d6 : t5 * t = t6) (d7 : t6 * t = t7) (d8 : t7 * t = t8) :
    (t7 + 7 * t6 + 21 * t5 + 35 * t4 + 35 * t3 + 21 * t2 + 7 * t + 1) * (t + 1) =
      t8 + 8 * t7 + 28 * t6 + 56 * t5 + 70 * t4 + 56 * t3 + 28 * t2 + 8 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
  rw [Int.mul_assoc 7 t6 t, Int.mul_assoc 21 t5 t, Int.mul_assoc 35 t4 t,
      Int.mul_assoc 35 t3 t, Int.mul_assoc 21 t2 t, Int.mul_assoc 7 t t,
      d8, d7, d6, d5, d4, d3, d2]; omega

private theorem kerala14_p9 (t t2 t3 t4 t5 t6 t7 t8 t9 : Int)
    (d2 : t * t = t2) (d3 : t2 * t = t3) (d4 : t3 * t = t4) (d5 : t4 * t = t5)
    (d6 : t5 * t = t6) (d7 : t6 * t = t7) (d8 : t7 * t = t8) (d9 : t8 * t = t9) :
    (t8 + 8 * t7 + 28 * t6 + 56 * t5 + 70 * t4 + 56 * t3 + 28 * t2 + 8 * t + 1) * (t + 1) =
      t9 + 9 * t8 + 36 * t7 + 84 * t6 + 126 * t5 + 126 * t4 + 84 * t3 + 36 * t2 + 9 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
  rw [Int.mul_assoc 8 t7 t, Int.mul_assoc 28 t6 t, Int.mul_assoc 56 t5 t,
      Int.mul_assoc 70 t4 t, Int.mul_assoc 56 t3 t, Int.mul_assoc 28 t2 t,
      Int.mul_assoc 8 t t, d9, d8, d7, d6, d5, d4, d3, d2]; omega

private theorem kerala14_p10 (t t2 t3 t4 t5 t6 t7 t8 t9 t10 : Int)
    (d2 : t * t = t2) (d3 : t2 * t = t3) (d4 : t3 * t = t4) (d5 : t4 * t = t5)
    (d6 : t5 * t = t6) (d7 : t6 * t = t7) (d8 : t7 * t = t8) (d9 : t8 * t = t9) (d10 : t9 * t = t10) :
    (t9 + 9 * t8 + 36 * t7 + 84 * t6 + 126 * t5 + 126 * t4 + 84 * t3 + 36 * t2 + 9 * t + 1) * (t + 1) =
      t10 + 10 * t9 + 45 * t8 + 120 * t7 + 210 * t6 + 252 * t5 + 210 * t4 + 120 * t3 + 45 * t2 + 10 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
  rw [Int.mul_assoc 9 t8 t, Int.mul_assoc 36 t7 t, Int.mul_assoc 84 t6 t,
      Int.mul_assoc 126 t5 t, Int.mul_assoc 126 t4 t, Int.mul_assoc 84 t3 t,
      Int.mul_assoc 36 t2 t, Int.mul_assoc 9 t t, d10, d9, d8, d7, d6, d5, d4, d3, d2]; omega

private theorem kerala14_p11 (t t2 t3 t4 t5 t6 t7 t8 t9 t10 t11 : Int)
    (d2 : t * t = t2) (d3 : t2 * t = t3) (d4 : t3 * t = t4) (d5 : t4 * t = t5)
    (d6 : t5 * t = t6) (d7 : t6 * t = t7) (d8 : t7 * t = t8) (d9 : t8 * t = t9)
    (d10 : t9 * t = t10) (d11 : t10 * t = t11) :
    (t10 + 10 * t9 + 45 * t8 + 120 * t7 + 210 * t6 + 252 * t5 + 210 * t4 + 120 * t3 + 45 * t2 + 10 * t + 1) * (t + 1) =
      t11 + 11 * t10 + 55 * t9 + 165 * t8 + 330 * t7 + 462 * t6 + 462 * t5 + 330 * t4 + 165 * t3 + 55 * t2 + 11 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
  rw [Int.mul_assoc 10 t9 t, Int.mul_assoc 45 t8 t, Int.mul_assoc 120 t7 t,
      Int.mul_assoc 210 t6 t, Int.mul_assoc 252 t5 t, Int.mul_assoc 210 t4 t,
      Int.mul_assoc 120 t3 t, Int.mul_assoc 45 t2 t, Int.mul_assoc 10 t t,
      d11, d10, d9, d8, d7, d6, d5, d4, d3, d2]; omega

private theorem kerala14_p12 (t t2 t3 t4 t5 t6 t7 t8 t9 t10 t11 t12 : Int)
    (d2 : t * t = t2) (d3 : t2 * t = t3) (d4 : t3 * t = t4) (d5 : t4 * t = t5)
    (d6 : t5 * t = t6) (d7 : t6 * t = t7) (d8 : t7 * t = t8) (d9 : t8 * t = t9)
    (d10 : t9 * t = t10) (d11 : t10 * t = t11) (d12 : t11 * t = t12) :
    (t11 + 11 * t10 + 55 * t9 + 165 * t8 + 330 * t7 + 462 * t6 + 462 * t5 + 330 * t4 + 165 * t3 + 55 * t2 + 11 * t + 1) * (t + 1) =
      t12 + 12 * t11 + 66 * t10 + 220 * t9 + 495 * t8 + 792 * t7 + 924 * t6 + 792 * t5 + 495 * t4 + 220 * t3 + 66 * t2 + 12 * t + 1 := by
  simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
  rw [Int.mul_assoc 11 t10 t, Int.mul_assoc 55 t9 t, Int.mul_assoc 165 t8 t,
      Int.mul_assoc 330 t7 t, Int.mul_assoc 462 t6 t, Int.mul_assoc 462 t5 t,
      Int.mul_assoc 330 t4 t, Int.mul_assoc 165 t3 t, Int.mul_assoc 55 t2 t,
      Int.mul_assoc 11 t t, d12, d11, d10, d9, d8, d7, d6, d5, d4, d3, d2]; omega

private theorem kerala14_pow11_lin (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Int) :
    2 * x12 + 12 * x11 + 22 * x10 - 33 * x8 + 44 * x6 - 33 * x4 + 10 * x2 +
    24 * (x11 + 11 * x10 + 55 * x9 + 165 * x8 + 330 * x7 + 462 * x6 + 462 * x5 + 330 * x4 + 165 * x3 + 55 * x2 + 11 * x1 + 1) =
    2 * (x12 + 12 * x11 + 66 * x10 + 220 * x9 + 495 * x8 + 792 * x7 + 924 * x6 + 792 * x5 + 495 * x4 + 220 * x3 + 66 * x2 + 12 * x1 + 1) +
    12 * (x11 + 11 * x10 + 55 * x9 + 165 * x8 + 330 * x7 + 462 * x6 + 462 * x5 + 330 * x4 + 165 * x3 + 55 * x2 + 11 * x1 + 1) +
    22 * (x10 + 10 * x9 + 45 * x8 + 120 * x7 + 210 * x6 + 252 * x5 + 210 * x4 + 120 * x3 + 45 * x2 + 10 * x1 + 1) -
    33 * (x8 + 8 * x7 + 28 * x6 + 56 * x5 + 70 * x4 + 56 * x3 + 28 * x2 + 8 * x1 + 1) +
    44 * (x6 + 6 * x5 + 15 * x4 + 20 * x3 + 15 * x2 + 6 * x1 + 1) -
    33 * (x4 + 4 * x3 + 6 * x2 + 4 * x1 + 1) +
    10 * (x2 + 2 * x1 + 1) := by
  omega

theorem kerala_yuktibhasa_sum_eleventh_powers (n : Nat) :
    let t : Int := (n : Int)
    let t2 := t * t; let t4 := t2 * t2; let t6 := t4 * t2
    let t8 := t4 * t4; let t10 := t8 * t2; let t11 := t10 * t; let t12 := t8 * t4
    24 * sumEleventh14 n = 2 * t12 + 12 * t11 + 22 * t10 - 33 * t8 + 44 * t6 - 33 * t4 + 10 * t2 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    dsimp only at ih ⊢
    let t : Int := (k : Int)
    let t2 := t * t; let t3 := t2 * t; let t4 := t3 * t; let t5 := t4 * t
    let t6 := t5 * t; let t7 := t6 * t; let t8 := t7 * t; let t9 := t8 * t
    let t10 := t9 * t; let t11 := t10 * t; let t12 := t11 * t
    let u : Int := t + 1
    let u2 := u * u; let u3 := u2 * u; let u4 := u3 * u; let u5 := u4 * u
    let u6 := u5 * u; let u7 := u6 * u; let u8 := u7 * u; let u9 := u8 * u
    let u10 := u9 * u; let u11 := u10 * u; let u12 := u11 * u
    have hcast : ((k + 1 : Nat) : Int) = u := by dsimp only [u, t]; omega
    -- Zero-simp tree-to-linear power bridges for t and u
    have g4 : t2 * t2 = t4 := by dsimp only [t4, t3, t2]; rw [← Int.mul_assoc]
    have g6 : t2 * t2 * t2 = t6 := by rw [g4]; dsimp only [t6, t5, t2]; rw [← Int.mul_assoc]
    have g8 : t2 * t2 * (t2 * t2) = t8 := by
      rw [← Int.mul_assoc (t2 * t2) t2 t2, g6]; dsimp only [t8, t7, t2]; rw [← Int.mul_assoc]
    have g10 : t2 * t2 * (t2 * t2) * t2 = t10 := by rw [g8]; dsimp only [t10, t9, t2]; rw [← Int.mul_assoc]
    have g11 : t2 * t2 * (t2 * t2) * t2 * t = t11 := by rw [g10]
    have g12 : t2 * t2 * (t2 * t2) * (t2 * t2) = t12 := by
      rw [← Int.mul_assoc (t2 * t2 * (t2 * t2)) t2 t2, g10]; dsimp only [t12, t11, t2]; rw [← Int.mul_assoc]
    have hih : 24 * sumEleventh14 k = 2 * t12 + 12 * t11 + 22 * t10 - 33 * t8 + 44 * t6 - 33 * t4 + 10 * t2 := by
      rw [ih]; dsimp only [t, t2] at *; rw [g12, g11, g10, g8, g6, g4]
    have ju4 : u2 * u2 = u4 := by dsimp only [u4, u3, u2]; rw [← Int.mul_assoc]
    have ju6 : u4 * u2 = u6 := by dsimp only [u6, u5, u2]; rw [← Int.mul_assoc]
    have ju8 : u4 * u4 = u8 := by
      rw [show u4 * u4 = u4 * (u2 * u2) from congrArg (u4 * ·) ju4.symm,
          ← Int.mul_assoc u4 u2 u2, ju6]; dsimp only [u8, u7, u2]; rw [← Int.mul_assoc]
    have ju10 : u8 * u2 = u10 := by dsimp only [u10, u9, u2]; rw [← Int.mul_assoc]
    have ju12 : u8 * u4 = u12 := by
      rw [← ju4, ← Int.mul_assoc u8 u2 u2, ju10]; dsimp only [u12, u11, u2]; rw [← Int.mul_assoc]
    -- Opaque-variable binomial expansions u2..u12 (milliseconds each!)
    have p2 : u2 = t2 + 2 * t + 1 := kerala14_p2 t t2 rfl
    have p3 : u3 = t3 + 3 * t2 + 3 * t + 1 := by
      change u2 * u = _; rw [p2]; exact kerala14_p3 t t2 t3 rfl rfl
    have p4 : u4 = t4 + 4 * t3 + 6 * t2 + 4 * t + 1 := by
      change u3 * u = _; rw [p3]; exact kerala14_p4 t t2 t3 t4 rfl rfl rfl
    have p5 : u5 = t5 + 5 * t4 + 10 * t3 + 10 * t2 + 5 * t + 1 := by
      change u4 * u = _; rw [p4]; exact kerala14_p5 t t2 t3 t4 t5 rfl rfl rfl rfl
    have p6 : u6 = t6 + 6 * t5 + 15 * t4 + 20 * t3 + 15 * t2 + 6 * t + 1 := by
      change u5 * u = _; rw [p5]; exact kerala14_p6 t t2 t3 t4 t5 t6 rfl rfl rfl rfl rfl
    have p7 : u7 = t7 + 7 * t6 + 21 * t5 + 35 * t4 + 35 * t3 + 21 * t2 + 7 * t + 1 := by
      change u6 * u = _; rw [p6]; exact kerala14_p7 t t2 t3 t4 t5 t6 t7 rfl rfl rfl rfl rfl rfl
    have p8 : u8 = t8 + 8 * t7 + 28 * t6 + 56 * t5 + 70 * t4 + 56 * t3 + 28 * t2 + 8 * t + 1 := by
      change u7 * u = _; rw [p7]; exact kerala14_p8 t t2 t3 t4 t5 t6 t7 t8 rfl rfl rfl rfl rfl rfl rfl
    have p9 : u9 = t9 + 9 * t8 + 36 * t7 + 84 * t6 + 126 * t5 + 126 * t4 + 84 * t3 + 36 * t2 + 9 * t + 1 := by
      change u8 * u = _; rw [p8]; exact kerala14_p9 t t2 t3 t4 t5 t6 t7 t8 t9 rfl rfl rfl rfl rfl rfl rfl rfl
    have p10 : u10 = t10 + 10 * t9 + 45 * t8 + 120 * t7 + 210 * t6 + 252 * t5 + 210 * t4 + 120 * t3 + 45 * t2 + 10 * t + 1 := by
      change u9 * u = _; rw [p9]; exact kerala14_p10 t t2 t3 t4 t5 t6 t7 t8 t9 t10 rfl rfl rfl rfl rfl rfl rfl rfl rfl
    have p11 : u11 = t11 + 11 * t10 + 55 * t9 + 165 * t8 + 330 * t7 + 462 * t6 + 462 * t5 + 330 * t4 + 165 * t3 + 55 * t2 + 11 * t + 1 := by
      change u10 * u = _; rw [p10]; exact kerala14_p11 t t2 t3 t4 t5 t6 t7 t8 t9 t10 t11 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl
    have p12 : u12 = t12 + 12 * t11 + 66 * t10 + 220 * t9 + 495 * t8 + 792 * t7 + 924 * t6 + 792 * t5 + 495 * t4 + 220 * t3 + 66 * t2 + 12 * t + 1 := by
      change u11 * u = _; rw [p11]; exact kerala14_p12 t t2 t3 t4 t5 t6 t7 t8 t9 t10 t11 t12 rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl
    have hstepL : 24 * sumEleventh14 (k + 1) = 24 * sumEleventh14 k + 24 * u11 := by
      change 24 * (sumEleventh14 k + pow11_14 ((k + 1 : Nat) : Int)) = 24 * sumEleventh14 k + 24 * u11
      rw [hcast, Int.mul_add]
      have hpu : pow11_14 u = u11 := by
        dsimp only [pow11_14]; change ((u2 * u2) * (u2 * u2)) * u2 * u = u11
        rw [ju4, ju8, ju10]
      rw [hpu]
    rw [hstepL, hih, hcast]
    change 2 * t12 + 12 * t11 + 22 * t10 - 33 * t8 + 44 * t6 - 33 * t4 + 10 * t2 + 24 * u11 =
      2 * ((u2 * u2) * (u2 * u2) * (u2 * u2)) + 12 * ((u2 * u2) * (u2 * u2) * u2 * u) +
      22 * ((u2 * u2) * (u2 * u2) * u2) - 33 * ((u2 * u2) * (u2 * u2)) +
      44 * ((u2 * u2) * u2) - 33 * (u2 * u2) + 10 * u2
    rw [ju4, ju8, ju12, ju10, ju6]
    change 2 * t12 + 12 * t11 + 22 * t10 - 33 * t8 + 44 * t6 - 33 * t4 + 10 * t2 + 24 * u11 =
      2 * u12 + 12 * u11 + 22 * u10 - 33 * u8 + 44 * u6 - 33 * u4 + 10 * u2
    rw [p12, p11, p10, p8, p6, p4, p2]
    exact kerala14_pow11_lin t t2 t3 t4 t5 t6 t7 t8 t9 t10 t11 t12

end BhashyaSci.Wave14
