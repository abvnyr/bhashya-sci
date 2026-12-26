/-
  Living Bhāṣya Engine — Wave 13 (v1.3 — Century-Dossier & 165-Theorem Edition)
  Formalized Classical Indian Mathematics Derivations (#151–#165)
  Every section is 100% self-contained with zero `sorry`, zero `admit`, and zero external axioms.
-/

namespace BhashyaSci.Wave13

-- 151. Baudhāyana Śulbasūtra — √13 Negative-to-Positive Pell Tower (all primes ≤ 13 complete!)
theorem baudhayana_sqrt13_pell_tower :
    (18 : Int) * 18 - 13 * (5 * 5) = -1 ∧
    (649 : Int) * 649 - 13 * (180 * 180) = 1 ∧
    (∀ x y : Int, x * x - 13 * (y * y) = -1 →
      (x * x + 13 * (y * y)) * (x * x + 13 * (y * y)) -
        13 * ((2 * x * y) * (2 * x * y)) = 1) := by
  refine ⟨by decide, by decide, ?_⟩
  intro x y h
  have hid :
      (x * x + 13 * (y * y)) * (x * x + 13 * (y * y)) -
          13 * ((2 * x * y) * (2 * x * y)) =
        (x * x - 13 * (y * y)) * (x * x - 13 * (y * y)) := by
    have h1 : (x * x + 13 * (y * y)) * (x * x + 13 * (y * y)) =
        x * x * (x * x) + 26 * (x * x * (y * y)) + 169 * (y * y * (y * y)) := by
      simp only [Int.add_mul, Int.mul_add]
      have ha : x * x * (13 * (y * y)) = 13 * (x * x * (y * y)) := by
        rw [← Int.mul_assoc, Int.mul_comm (x * x) 13, Int.mul_assoc]
      have hb : 13 * (y * y) * (x * x) = 13 * (x * x * (y * y)) := by
        rw [Int.mul_assoc, Int.mul_comm (y * y) (x * x)]
      have hc : 13 * (y * y) * (13 * (y * y)) = 169 * (y * y * (y * y)) := by
        rw [Int.mul_assoc, ← Int.mul_assoc (y * y) 13, Int.mul_comm (y * y) 13,
            Int.mul_assoc 13 (y * y), ← Int.mul_assoc 13 13]
        rfl
      rw [ha, hb, hc]; omega
    have h2 : 13 * ((2 * x * y) * (2 * x * y)) = 52 * (x * x * (y * y)) := by
      have ht : (2 * x * y) * (2 * x * y) = 4 * (x * x * (y * y)) := by
        have hxy : 2 * x * y = 2 * (x * y) := Int.mul_assoc 2 x y
        rw [hxy]
        have hp : (x * y) * (x * y) = x * x * (y * y) := by
          rw [Int.mul_assoc x y, ← Int.mul_assoc y x y, Int.mul_comm y x,
              Int.mul_assoc x y y, ← Int.mul_assoc x x (y * y)]
        rw [Int.mul_assoc 2, ← Int.mul_assoc (x * y) 2, Int.mul_comm (x * y) 2,
            Int.mul_assoc 2 (x * y), hp, ← Int.mul_assoc 2 2]
        rfl
      rw [ht, ← Int.mul_assoc 13 4]; rfl
    have h3 : (x * x - 13 * (y * y)) * (x * x - 13 * (y * y)) =
        x * x * (x * x) - 26 * (x * x * (y * y)) + 169 * (y * y * (y * y)) := by
      simp only [Int.sub_mul, Int.mul_sub]
      have ha : x * x * (13 * (y * y)) = 13 * (x * x * (y * y)) := by
        rw [← Int.mul_assoc, Int.mul_comm (x * x) 13, Int.mul_assoc]
      have hb : 13 * (y * y) * (x * x) = 13 * (x * x * (y * y)) := by
        rw [Int.mul_assoc, Int.mul_comm (y * y) (x * x)]
      have hc : 13 * (y * y) * (13 * (y * y)) = 169 * (y * y * (y * y)) := by
        rw [Int.mul_assoc, ← Int.mul_assoc (y * y) 13, Int.mul_comm (y * y) 13,
            Int.mul_assoc 13 (y * y), ← Int.mul_assoc 13 13]
        rfl
      rw [ha, hb, hc]; omega
    rw [h1, h2, h3]; omega
  rw [hid, h]; decide

-- 152. Bhāskara II — Cakravāla Solution for N = 79 (80² - 79·9² = 1) + Squaring Tower
theorem bhaskara2_cakravala_79 :
    (80 : Int) * 80 - 79 * (9 * 9) = 1 ∧
    (12799 : Int) * 12799 - 79 * (1440 * 1440) = 1 ∧
    (∀ x y : Int, x * x - 79 * (y * y) = 1 →
      (x * x + 79 * (y * y)) * (x * x + 79 * (y * y)) -
        79 * ((2 * x * y) * (2 * x * y)) = 1) := by
  refine ⟨by decide, by decide, ?_⟩
  intro x y h
  have hid :
      (x * x + 79 * (y * y)) * (x * x + 79 * (y * y)) -
          79 * ((2 * x * y) * (2 * x * y)) =
        (x * x - 79 * (y * y)) * (x * x - 79 * (y * y)) := by
    have h1 : (x * x + 79 * (y * y)) * (x * x + 79 * (y * y)) =
        x * x * (x * x) + 158 * (x * x * (y * y)) + 6241 * (y * y * (y * y)) := by
      simp only [Int.add_mul, Int.mul_add]
      have ha : x * x * (79 * (y * y)) = 79 * (x * x * (y * y)) := by
        rw [← Int.mul_assoc, Int.mul_comm (x * x) 79, Int.mul_assoc]
      have hb : 79 * (y * y) * (x * x) = 79 * (x * x * (y * y)) := by
        rw [Int.mul_assoc, Int.mul_comm (y * y) (x * x)]
      have hc : 79 * (y * y) * (79 * (y * y)) = 6241 * (y * y * (y * y)) := by
        rw [Int.mul_assoc, ← Int.mul_assoc (y * y) 79, Int.mul_comm (y * y) 79,
            Int.mul_assoc 79 (y * y), ← Int.mul_assoc 79 79]
        rfl
      rw [ha, hb, hc]; omega
    have h2 : 79 * ((2 * x * y) * (2 * x * y)) = 316 * (x * x * (y * y)) := by
      have ht : (2 * x * y) * (2 * x * y) = 4 * (x * x * (y * y)) := by
        have hxy : 2 * x * y = 2 * (x * y) := Int.mul_assoc 2 x y
        rw [hxy]
        have hp : (x * y) * (x * y) = x * x * (y * y) := by
          rw [Int.mul_assoc x y, ← Int.mul_assoc y x y, Int.mul_comm y x,
              Int.mul_assoc x y y, ← Int.mul_assoc x x (y * y)]
        rw [Int.mul_assoc 2, ← Int.mul_assoc (x * y) 2, Int.mul_comm (x * y) 2,
            Int.mul_assoc 2 (x * y), hp, ← Int.mul_assoc 2 2]
        rfl
      rw [ht, ← Int.mul_assoc 79 4]; rfl
    have h3 : (x * x - 79 * (y * y)) * (x * x - 79 * (y * y)) =
        x * x * (x * x) - 158 * (x * x * (y * y)) + 6241 * (y * y * (y * y)) := by
      simp only [Int.sub_mul, Int.mul_sub]
      have ha : x * x * (79 * (y * y)) = 79 * (x * x * (y * y)) := by
        rw [← Int.mul_assoc, Int.mul_comm (x * x) 79, Int.mul_assoc]
      have hb : 79 * (y * y) * (x * x) = 79 * (x * x * (y * y)) := by
        rw [Int.mul_assoc, Int.mul_comm (y * y) (x * x)]
      have hc : 79 * (y * y) * (79 * (y * y)) = 6241 * (y * y * (y * y)) := by
        rw [Int.mul_assoc, ← Int.mul_assoc (y * y) 79, Int.mul_comm (y * y) 79,
            Int.mul_assoc 79 (y * y), ← Int.mul_assoc 79 79]
        rfl
      rw [ha, hb, hc]; omega
    rw [h1, h2, h3]; omega
  rw [hid, h]; decide

-- 153. Bhāskara II — Cakravāla Solution for N = 106 (20-Case Cakravāla Suite Milestone!)
theorem bhaskara2_cakravala_106 :
    (4005 : Int) * 4005 - 106 * (389 * 389) = -1 ∧
    (32080051 : Int) * 32080051 - 106 * (3115890 * 3115890) = 1 ∧
    (∀ x y : Int, x * x - 106 * (y * y) = -1 →
      (x * x + 106 * (y * y)) * (x * x + 106 * (y * y)) -
        106 * ((2 * x * y) * (2 * x * y)) = 1) := by
  refine ⟨by decide, by decide, ?_⟩
  intro x y h
  have hid :
      (x * x + 106 * (y * y)) * (x * x + 106 * (y * y)) -
          106 * ((2 * x * y) * (2 * x * y)) =
        (x * x - 106 * (y * y)) * (x * x - 106 * (y * y)) := by
    have h1 : (x * x + 106 * (y * y)) * (x * x + 106 * (y * y)) =
        x * x * (x * x) + 212 * (x * x * (y * y)) + 11236 * (y * y * (y * y)) := by
      simp only [Int.add_mul, Int.mul_add]
      have ha : x * x * (106 * (y * y)) = 106 * (x * x * (y * y)) := by
        rw [← Int.mul_assoc, Int.mul_comm (x * x) 106, Int.mul_assoc]
      have hb : 106 * (y * y) * (x * x) = 106 * (x * x * (y * y)) := by
        rw [Int.mul_assoc, Int.mul_comm (y * y) (x * x)]
      have hc : 106 * (y * y) * (106 * (y * y)) = 11236 * (y * y * (y * y)) := by
        rw [Int.mul_assoc, ← Int.mul_assoc (y * y) 106, Int.mul_comm (y * y) 106,
            Int.mul_assoc 106 (y * y), ← Int.mul_assoc 106 106]
        rfl
      rw [ha, hb, hc]; omega
    have h2 : 106 * ((2 * x * y) * (2 * x * y)) = 424 * (x * x * (y * y)) := by
      have ht : (2 * x * y) * (2 * x * y) = 4 * (x * x * (y * y)) := by
        have hxy : 2 * x * y = 2 * (x * y) := Int.mul_assoc 2 x y
        rw [hxy]
        have hp : (x * y) * (x * y) = x * x * (y * y) := by
          rw [Int.mul_assoc x y, ← Int.mul_assoc y x y, Int.mul_comm y x,
              Int.mul_assoc x y y, ← Int.mul_assoc x x (y * y)]
        rw [Int.mul_assoc 2, ← Int.mul_assoc (x * y) 2, Int.mul_comm (x * y) 2,
            Int.mul_assoc 2 (x * y), hp, ← Int.mul_assoc 2 2]
        rfl
      rw [ht, ← Int.mul_assoc 106 4]; rfl
    have h3 : (x * x - 106 * (y * y)) * (x * x - 106 * (y * y)) =
        x * x * (x * x) - 212 * (x * x * (y * y)) + 11236 * (y * y * (y * y)) := by
      simp only [Int.sub_mul, Int.mul_sub]
      have ha : x * x * (106 * (y * y)) = 106 * (x * x * (y * y)) := by
        rw [← Int.mul_assoc, Int.mul_comm (x * x) 106, Int.mul_assoc]
      have hb : 106 * (y * y) * (x * x) = 106 * (x * x * (y * y)) := by
        rw [Int.mul_assoc, Int.mul_comm (y * y) (x * x)]
      have hc : 106 * (y * y) * (106 * (y * y)) = 11236 * (y * y * (y * y)) := by
        rw [Int.mul_assoc, ← Int.mul_assoc (y * y) 106, Int.mul_comm (y * y) 106,
            Int.mul_assoc 106 (y * y), ← Int.mul_assoc 106 106]
        rfl
      rw [ha, hb, hc]; omega
    rw [h1, h2, h3]; omega
  rw [hid, h]; decide

-- 154. Brahmagupta (BSS 18.68) — Universal k = -4 Odd-x Pell Lift (completing ALL k ∈ {-1, ±2, ±4}!)
theorem brahmagupta_pell_k_neg4_odd_lift (D k y : Int)
    (h : (2 * k + 1) * (2 * k + 1) - D * (y * y) = -4) :
    let x := 2 * k + 1
    let x1 := x * (2 * k * k + 2 * k + 2)
    let y1 := y * (2 * k * k + 2 * k + 1)
    x1 * x1 - D * (y1 * y1) = -1 ∧
    (x1 * x1 + D * (y1 * y1)) * (x1 * x1 + D * (y1 * y1)) -
      D * ((2 * x1 * y1) * (2 * x1 * y1)) = 1 := by
  intro x x1 y1
  have hDy : D * (y * y) = x * x + 4 := by dsimp only [x]; omega
  have h2x1 : 2 * x1 = x * (x * x + 3) := by
    have hxq : x * x + 3 = 2 * (2 * k * k + 2 * k + 2) := by
      dsimp only [x]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have h4 : 2 * k * (2 * k) = 4 * (k * k) := by
        rw [Int.mul_assoc, ← Int.mul_assoc k 2 k, Int.mul_comm k 2,
            Int.mul_assoc 2 k k, ← Int.mul_assoc 2 2]; rfl
      have h2m : 2 * (2 * k * k) = 4 * (k * k) := by
        rw [Int.mul_assoc 2 k k, ← Int.mul_assoc 2 2 (k * k)]; rfl
      have h2k : 2 * (2 * k) = 4 * k := by rw [← Int.mul_assoc 2 2 k]; rfl
      rw [h4, h2m, h2k]; omega
    dsimp only [x1]
    rw [hxq, ← Int.mul_assoc, Int.mul_comm 2 x, Int.mul_assoc]
  have h2y1 : 2 * y1 = y * (x * x + 1) := by
    have hxq : x * x + 1 = 2 * (2 * k * k + 2 * k + 1) := by
      dsimp only [x]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have h4 : 2 * k * (2 * k) = 4 * (k * k) := by
        rw [Int.mul_assoc, ← Int.mul_assoc k 2 k, Int.mul_comm k 2,
            Int.mul_assoc 2 k k, ← Int.mul_assoc 2 2]; rfl
      have h2m : 2 * (2 * k * k) = 4 * (k * k) := by
        rw [Int.mul_assoc 2 k k, ← Int.mul_assoc 2 2 (k * k)]; rfl
      have h2k : 2 * (2 * k) = 4 * k := by rw [← Int.mul_assoc 2 2 k]; rfl
      rw [h4, h2m, h2k]; omega
    dsimp only [y1]
    rw [hxq, ← Int.mul_assoc, Int.mul_comm 2 y, Int.mul_assoc]
  have hneg1 : x1 * x1 - D * (y1 * y1) = -1 := by
    have hscale : 4 * (x1 * x1 - D * (y1 * y1)) =
        (2 * x1) * (2 * x1) - D * ((2 * y1) * (2 * y1)) := by
      have ha : (2 * x1) * (2 * x1) = 4 * (x1 * x1) := by
        rw [Int.mul_assoc, ← Int.mul_assoc x1 2, Int.mul_comm x1 2,
            Int.mul_assoc 2 x1, ← Int.mul_assoc 2 2]; rfl
      have hb : (2 * y1) * (2 * y1) = 4 * (y1 * y1) := by
        rw [Int.mul_assoc, ← Int.mul_assoc y1 2, Int.mul_comm y1 2,
            Int.mul_assoc 2 y1, ← Int.mul_assoc 2 2]; rfl
      have hc : D * (4 * (y1 * y1)) = 4 * (D * (y1 * y1)) := by
        rw [← Int.mul_assoc, Int.mul_comm D 4, Int.mul_assoc]
      rw [ha, hb, hc, Int.mul_sub]
    have h4 : 4 * (x1 * x1 - D * (y1 * y1)) = -4 := by
      rw [hscale, h2x1, h2y1]
      let u := x * x
      have hl : (x * (u + 3)) * (x * (u + 3)) = u * ((u + 3) * (u + 3)) := by
        rw [Int.mul_assoc x (u + 3), ← Int.mul_assoc (u + 3) x (u + 3),
            Int.mul_comm (u + 3) x, Int.mul_assoc x (u + 3) (u + 3),
            ← Int.mul_assoc x x ((u + 3) * (u + 3))]
      have hr : D * ((y * (u + 1)) * (y * (u + 1))) = (u + 4) * ((u + 1) * (u + 1)) := by
        have hy : (y * (u + 1)) * (y * (u + 1)) = (y * y) * ((u + 1) * (u + 1)) := by
          rw [Int.mul_assoc y (u + 1), ← Int.mul_assoc (u + 1) y (u + 1),
              Int.mul_comm (u + 1) y, Int.mul_assoc y (u + 1) (u + 1),
              ← Int.mul_assoc y y ((u + 1) * (u + 1))]
        rw [hy, ← Int.mul_assoc D (y * y), hDy]
      rw [hl, hr]
      have hpoly : u * ((u + 3) * (u + 3)) - (u + 4) * ((u + 1) * (u + 1)) = -4 := by
        have hu1 : (u + 3) * (u + 3) = u * u + 6 * u + 9 := by
          simp only [Int.add_mul, Int.mul_add]; omega
        have hu2 : (u + 1) * (u + 1) = u * u + 2 * u + 1 := by
          simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]; omega
        rw [hu1, hu2]
        simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        have h6 : u * (6 * u) = 6 * (u * u) := by
          rw [← Int.mul_assoc, Int.mul_comm u 6, Int.mul_assoc]
        have h2u : u * (2 * u) = 2 * (u * u) := by
          rw [← Int.mul_assoc, Int.mul_comm u 2, Int.mul_assoc]
        have h42 : 4 * (2 * u) = 8 * u := by rw [← Int.mul_assoc 4 2 u]; rfl
        rw [h6, h2u, h42]; omega
      exact hpoly
    omega
  refine ⟨hneg1, ?_⟩
  have hsq :
      (x1 * x1 + D * (y1 * y1)) * (x1 * x1 + D * (y1 * y1)) -
          D * ((2 * x1 * y1) * (2 * x1 * y1)) =
        (x1 * x1 - D * (y1 * y1)) * (x1 * x1 - D * (y1 * y1)) := by
    let a := x1 * x1
    let b := D * (y1 * y1)
    have hmid : D * ((2 * x1 * y1) * (2 * x1 * y1)) = 4 * (a * b) := by
      have ht : (2 * x1 * y1) * (2 * x1 * y1) = 4 * (a * (y1 * y1)) := by
        have hxy : 2 * x1 * y1 = 2 * (x1 * y1) := Int.mul_assoc 2 x1 y1
        rw [hxy]
        have hp : (x1 * y1) * (x1 * y1) = a * (y1 * y1) := by
          dsimp only [a]
          rw [Int.mul_assoc x1 y1, ← Int.mul_assoc y1 x1 y1, Int.mul_comm y1 x1,
              Int.mul_assoc x1 y1 y1, ← Int.mul_assoc x1 x1 (y1 * y1)]
        rw [Int.mul_assoc 2, ← Int.mul_assoc (x1 * y1) 2, Int.mul_comm (x1 * y1) 2,
            Int.mul_assoc 2 (x1 * y1), hp, ← Int.mul_assoc 2 2]; rfl
      rw [ht]
      dsimp only [b]
      rw [← Int.mul_assoc D 4, Int.mul_comm D 4, Int.mul_assoc 4 D,
          ← Int.mul_assoc D a, Int.mul_comm D a, Int.mul_assoc a D]
    rw [hmid]
    simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
    have hba : (D * (y1 * y1)) * (x1 * x1) = (x1 * x1) * (D * (y1 * y1)) := Int.mul_comm _ _
    dsimp only [a, b] at *
    rw [hba]; omega
  rw [hsq, hneg1]; decide

-- 155. Āryabhaṭa I (AB 2.32–33) — 6-Step Vallī Kuṭṭaka Convergent Determinant (+1)
theorem aryabhata_kuttaka_six_step (q1 q2 q3 q4 q5 q6 : Int) :
    let p0 : Int := 1; let r0 : Int := 0
    let p1 : Int := q1; let r1 : Int := 1
    let p2 : Int := q2 * p1 + p0; let r2 : Int := q2 * r1 + r0
    let p3 : Int := q3 * p2 + p1; let r3 : Int := q3 * r2 + r1
    let p4 : Int := q4 * p3 + p2; let r4 : Int := q4 * r3 + r2
    let p5 : Int := q5 * p4 + p3; let r5 : Int := q5 * r4 + r3
    let p6 : Int := q6 * p5 + p4; let r6 : Int := q6 * r5 + r4
    p6 * r5 - p5 * r6 = 1 := by
  intro p0 r0 p1 r1 p2 r2 p3 r3 p4 r4 p5 r5 p6 r6
  have step : ∀ q pa ra pb rb : Int,
      (q * pb + pa) * rb - pb * (q * rb + ra) = -(pb * ra - pa * rb) := by
    intro q pa ra pb rb
    simp only [Int.add_mul, Int.mul_add]
    have hc : q * pb * rb = pb * (q * rb) := by
      rw [Int.mul_assoc q pb rb, Int.mul_comm q (pb * rb),
          Int.mul_assoc pb rb q, Int.mul_comm rb q]
    rw [hc]; omega
  have d1 : p1 * r0 - p0 * r1 = -1 := by dsimp only [p0, r0, p1, r1]; simp
  have d2 : p2 * r1 - p1 * r2 = 1 := by
    have := step q2 p0 r0 p1 r1; dsimp only [p2, r2]; omega
  have d3 : p3 * r2 - p2 * r3 = -1 := by
    have := step q3 p1 r1 p2 r2; dsimp only [p3, r3]; omega
  have d4 : p4 * r3 - p3 * r4 = 1 := by
    have := step q4 p2 r2 p3 r3; dsimp only [p4, r4]; omega
  have d5 : p5 * r4 - p4 * r5 = -1 := by
    have := step q5 p3 r3 p4 r4; dsimp only [p5, r5]; omega
  have := step q6 p4 r4 p5 r5
  dsimp only [p6, r6]
  omega

-- 156. Jyeṣṭhadeva (Yuktibhāṣā) — Exact 10th-Power Sum (Completing the Full 10-Order Quadrature Decade ∑k¹..∑k¹⁰!)
def pow10Sum : Nat → Int
  | 0 => 0
  | n + 1 =>
    let k : Int := (n + 1 : Nat)
    let k2 := k * k
    let k5 := k2 * k2 * k
    pow10Sum n + k5 * k5

theorem kerala_yuktibhasa_sum_tenth_powers (n : Nat) :
    let m : Int := (n : Int)
    let m2 := m * m
    let m3 := m2 * m
    let m5 := m3 * m2
    let m7 := m5 * m2
    let m9 := m7 * m2
    let m10 := m9 * m
    let m11 := m10 * m
    66 * pow10Sum n =
      6 * m11 + 33 * m10 + 55 * m9 - 66 * m7 + 66 * m5 - 33 * m3 + 5 * m := by
  induction n with
  | zero => decide
  | succ k ih =>
    dsimp only at ih ⊢
    let t : Int := (k : Int)
    have hsucc : ((k + 1 : Nat) : Int) = t + 1 := by omega
    have hstep : pow10Sum (k + 1) =
        pow10Sum k + ((t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1)) *
                     ((t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1)) := by
      simp only [pow10Sum, hsucc]
    rw [hstep, Int.mul_add, ih, hsucc]
    let t2 := t * t
    let t3 := t2 * t
    let t4 := t3 * t
    let t5 := t4 * t
    let t6 := t5 * t
    let t7 := t6 * t
    let t8 := t7 * t
    let t9 := t8 * t
    let t10 := t9 * t
    let t11 := t10 * t
    -- Express left-hand powers using our canonical t^j chain
    have h_m5 : t2 * t * t2 = t5 := by
      dsimp only [t5, t4, t3, t2]; rw [← Int.mul_assoc]
    have h_m7 : t2 * t * t2 * t2 = t7 := by
      rw [h_m5]; dsimp only [t7, t6, t2]; rw [← Int.mul_assoc]
    have h_m9 : t2 * t * t2 * t2 * t2 = t9 := by
      rw [h_m7]; dsimp only [t9, t8, t2]; rw [← Int.mul_assoc]
    have h_m10 : t2 * t * t2 * t2 * t2 * t = t10 := by
      rw [h_m9]
    have h_m11 : t2 * t * t2 * t2 * t2 * t * t = t11 := by
      rw [h_m10]
    rw [h_m11, h_m10, h_m9, h_m7, h_m5]
    -- Binomial expansions of (t+1)^p in terms of t, t2, ..., t11
    have hp2 : (t + 1) * (t + 1) = t2 + 2 * t + 1 := by
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]; dsimp only [t2]; omega
    have hp3 : (t + 1) * (t + 1) * (t + 1) = t3 + 3 * t2 + 3 * t + 1 := by
      rw [hp2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have h1 : 2 * t * t = 2 * t2 := by dsimp only [t2]; rw [Int.mul_assoc]
      dsimp only [t3]; rw [h1]; omega
    have hp4 : (t + 1) * (t + 1) * ((t + 1) * (t + 1)) = t4 + 4 * t3 + 6 * t2 + 4 * t + 1 := by
      rw [hp2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have ha : t2 * t2 = t4 := by dsimp only [t4, t3, t2]; rw [← Int.mul_assoc]
      have hb : t2 * (2 * t) = 2 * t3 := by
        dsimp only [t3]; rw [← Int.mul_assoc, Int.mul_comm t2 2, Int.mul_assoc]
      have hc : 2 * t * t2 = 2 * t3 := by
        dsimp only [t3]; rw [Int.mul_assoc, Int.mul_comm t t2]
      have hd : 2 * t * (2 * t) = 4 * t2 := by
        dsimp only [t2]; rw [Int.mul_assoc, ← Int.mul_assoc t 2 t, Int.mul_comm t 2,
            Int.mul_assoc 2 t t, ← Int.mul_assoc 2 2]; rfl
      rw [ha, hb, hc, hd]; omega
    have hp5 : (t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1) =
        t5 + 5 * t4 + 10 * t3 + 10 * t2 + 5 * t + 1 := by
      rw [hp4]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have ha : 4 * t3 * t = 4 * t4 := by dsimp only [t4]; rw [Int.mul_assoc]
      have hb : 6 * t2 * t = 6 * t3 := by dsimp only [t3]; rw [Int.mul_assoc]
      have hc : 4 * t * t = 4 * t2 := by dsimp only [t2]; rw [Int.mul_assoc]
      dsimp only [t5]; rw [ha, hb, hc]; omega
    have hmul : ∀ a b : Int, ∀ c : Int, (c * a) * b = c * (a * b) := fun a b c => Int.mul_assoc c a b
    have hmulr : ∀ a b c : Int, a * (c * b) = c * (a * b) := by
      intro a b c; rw [← Int.mul_assoc, Int.mul_comm a c, Int.mul_assoc]
    have hp5_alt : (t + 1) * (t + 1) * (t + 1) * ((t + 1) * (t + 1)) =
        t5 + 5 * t4 + 10 * t3 + 10 * t2 + 5 * t + 1 := by
      rw [← hp5, Int.mul_assoc ((t + 1) * (t + 1)), Int.mul_comm (t + 1) ((t + 1) * (t + 1)),
          ← Int.mul_assoc ((t + 1) * (t + 1))]
    have hmul_pow : ∀ (x : Int),
        t5 * t5 = t10 ∧ t5 * t4 = t9 ∧ t5 * t3 = t8 ∧ t5 * t2 = t7 ∧ t5 * t = t6 ∧
        t4 * t4 = t8 ∧ t4 * t3 = t7 ∧ t4 * t2 = t6 ∧ t4 * t = t5 ∧
        t3 * t3 = t6 ∧ t3 * t2 = t5 ∧ t3 * t = t4 ∧ t2 * t2 = t4 := by
      intro _
      have p22 : t2 * t2 = t4 := by dsimp only [t4, t3, t2]; rw [← Int.mul_assoc]
      have p32 : t3 * t2 = t5 := by dsimp only [t5, t4, t2]; rw [← Int.mul_assoc]
      have p33 : t3 * t3 = t6 := by dsimp only [t6, t3]; rw [← Int.mul_assoc, p32]
      have p42 : t4 * t2 = t6 := by dsimp only [t6, t5, t2]; rw [← Int.mul_assoc]
      have p43 : t4 * t3 = t7 := by dsimp only [t7, t3]; rw [← Int.mul_assoc, p42]
      have p44 : t4 * t4 = t8 := by dsimp only [t8, t4]; rw [← Int.mul_assoc, p43]
      have p52 : t5 * t2 = t7 := by dsimp only [t7, t6, t2]; rw [← Int.mul_assoc]
      have p53 : t5 * t3 = t8 := by dsimp only [t8, t3]; rw [← Int.mul_assoc, p52]
      have p54 : t5 * t4 = t9 := by dsimp only [t9, t4]; rw [← Int.mul_assoc, p53]
      have p55 : t5 * t5 = t10 := by dsimp only [t10, t5]; rw [← Int.mul_assoc, p54]
      exact ⟨p55, p54, p53, p52, rfl, p44, p43, p42, rfl, p33, p32, rfl, p22⟩
    obtain ⟨p55, p54, p53, p52, p51, p44, p43, p42, p41, p33, p32, p31, p22⟩ := hmul_pow 0
    have p72 : t7 * t2 = t9 := by dsimp only [t9, t8, t2]; rw [← Int.mul_assoc]
    have p62 : t6 * t2 = t8 := by dsimp only [t8, t7, t2]; rw [← Int.mul_assoc]
    have hp7 : (t + 1) * (t + 1) * (t + 1) * ((t + 1) * (t + 1)) * ((t + 1) * (t + 1)) =
        t7 + 7 * t6 + 21 * t5 + 35 * t4 + 35 * t3 + 21 * t2 + 7 * t + 1 := by
      rw [hp5_alt, hp2]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have c1 : 5 * t4 * t2 = 5 * t6 := by rw [hmul, p42]
      have c2 : 10 * t3 * t2 = 10 * t5 := by rw [hmul, p32]
      have c3 : 10 * t2 * t2 = 10 * t4 := by rw [hmul, p22]
      have c4 : 5 * t * t2 = 5 * t3 := by rw [hmul, Int.mul_comm t t2]
      have c5 : t5 * (2 * t) = 2 * t6 := by rw [hmulr, p51]
      have c6 : 5 * t4 * (2 * t) = 10 * t5 := by
        rw [hmulr, hmul, p41, ← Int.mul_assoc 2 5]; rfl
      have c7 : 10 * t3 * (2 * t) = 20 * t4 := by
        rw [hmulr, hmul, p31, ← Int.mul_assoc 2 10]; rfl
      have c8 : 10 * t2 * (2 * t) = 20 * t3 := by
        rw [hmulr, hmul]; dsimp only [t3]; rw [← Int.mul_assoc 2 10]; rfl
      have c9 : 5 * t * (2 * t) = 10 * t2 := by
        rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 5]; rfl
      rw [p52, c1, c2, c3, c4, c5, c6, c7, c8, c9]; omega
    have hp9 : (t + 1) * (t + 1) * (t + 1) * ((t + 1) * (t + 1)) * ((t + 1) * (t + 1)) * ((t + 1) * (t + 1)) =
        t9 + 9 * t8 + 36 * t7 + 84 * t6 + 126 * t5 + 126 * t4 + 84 * t3 + 36 * t2 + 9 * t + 1 := by
      rw [hp7, hp2]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have c1 : 7 * t6 * t2 = 7 * t8 := by rw [hmul, p62]
      have c2 : 21 * t5 * t2 = 21 * t7 := by rw [hmul, p52]
      have c3 : 35 * t4 * t2 = 35 * t6 := by rw [hmul, p42]
      have c4 : 35 * t3 * t2 = 35 * t5 := by rw [hmul, p32]
      have c5 : 21 * t2 * t2 = 21 * t4 := by rw [hmul, p22]
      have c6 : 7 * t * t2 = 7 * t3 := by rw [hmul, Int.mul_comm t t2]
      have d0 : t7 * (2 * t) = 2 * t8 := by rw [hmulr]
      have d1 : 7 * t6 * (2 * t) = 14 * t7 := by rw [hmulr, hmul, ← Int.mul_assoc 2 7]; rfl
      have d2 : 21 * t5 * (2 * t) = 42 * t6 := by rw [hmulr, hmul, ← Int.mul_assoc 2 21]; rfl
      have d3 : 35 * t4 * (2 * t) = 70 * t5 := by rw [hmulr, hmul, ← Int.mul_assoc 2 35]; rfl
      have d4 : 35 * t3 * (2 * t) = 70 * t4 := by rw [hmulr, hmul, ← Int.mul_assoc 2 35]; rfl
      have d5 : 21 * t2 * (2 * t) = 42 * t3 := by rw [hmulr, hmul, ← Int.mul_assoc 2 21]; rfl
      have d6 : 7 * t * (2 * t) = 14 * t2 := by rw [hmulr, hmul, ← Int.mul_assoc 2 7]; rfl
      rw [p72, c1, c2, c3, c4, c5, c6, d0, d1, d2, d3, d4, d5, d6]; omega
    have hp10 : (t + 1) * (t + 1) * (t + 1) * ((t + 1) * (t + 1)) * ((t + 1) * (t + 1)) * ((t + 1) * (t + 1)) * (t + 1) =
        t10 + 10 * t9 + 45 * t8 + 120 * t7 + 210 * t6 + 252 * t5 + 210 * t4 + 120 * t3 + 45 * t2 + 10 * t + 1 := by
      rw [hp9]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have c1 : 9 * t8 * t = 9 * t9 := by rw [hmul]
      have c2 : 36 * t7 * t = 36 * t8 := by rw [hmul]
      have c3 : 84 * t6 * t = 84 * t7 := by rw [hmul]
      have c4 : 126 * t5 * t = 126 * t6 := by rw [hmul]
      have c5 : 126 * t4 * t = 126 * t5 := by rw [hmul]
      have c6 : 84 * t3 * t = 84 * t4 := by rw [hmul]
      have c7 : 36 * t2 * t = 36 * t3 := by rw [hmul]
      have c8 : 9 * t * t = 9 * t2 := by rw [hmul]
      dsimp only [t10]
      rw [c1, c2, c3, c4, c5, c6, c7, c8]; omega
    have hp10_sq : ((t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1)) *
                   ((t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1)) =
        t10 + 10 * t9 + 45 * t8 + 120 * t7 + 210 * t6 + 252 * t5 + 210 * t4 + 120 * t3 + 45 * t2 + 10 * t + 1 := by
      have heq : ((t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1)) *
                 ((t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1)) =
          (t + 1) * (t + 1) * (t + 1) * ((t + 1) * (t + 1)) * ((t + 1) * (t + 1)) * ((t + 1) * (t + 1)) * (t + 1) := by
        let u := t + 1
        simp only [Int.mul_assoc]
      rw [heq, hp10]
    have hp11 : (t + 1) * (t + 1) * (t + 1) * ((t + 1) * (t + 1)) * ((t + 1) * (t + 1)) * ((t + 1) * (t + 1)) * (t + 1) * (t + 1) =
        t11 + 11 * t10 + 55 * t9 + 165 * t8 + 330 * t7 + 462 * t6 + 462 * t5 + 330 * t4 + 165 * t3 + 55 * t2 + 11 * t + 1 := by
      rw [hp10]
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have c1 : 10 * t9 * t = 10 * t10 := by rw [hmul]
      have c2 : 45 * t8 * t = 45 * t9 := by rw [hmul]
      have c3 : 120 * t7 * t = 120 * t8 := by rw [hmul]
      have c4 : 210 * t6 * t = 210 * t7 := by rw [hmul]
      have c5 : 252 * t5 * t = 252 * t6 := by rw [hmul]
      have c6 : 210 * t4 * t = 210 * t5 := by rw [hmul]
      have c7 : 120 * t3 * t = 120 * t4 := by rw [hmul]
      have c8 : 45 * t2 * t = 45 * t3 := by rw [hmul]
      have c9 : 10 * t * t = 10 * t2 := by rw [hmul]
      dsimp only [t11]
      rw [c1, c2, c3, c4, c5, c6, c7, c8, c9]; omega
    rw [hp10_sq, hp11, hp10, hp9, hp7, hp5_alt, hp3]
    have ht3 : ((k : Int) * (k : Int) * (k : Int)) = t3 := rfl
    rw [ht3]
    dsimp only [t] at *
    omega

-- 157. Nīlakaṇṭha Somayājī (Tantrasaṅgraha) — Nonuple-Angle Norm c₉² + s₉² = (c² + s²)⁹ (Complete 1θ–9θ Tower!)
theorem nilakantha_nonuple_angle_norm (c s : Int) :
    let c2 := c * c; let s2 := s * s
    let c3 := c2 * c; let s3 := s2 * s
    let c4 := c3 * c; let s4 := s3 * s
    let c5 := c4 * c; let s5 := s4 * s
    let c6 := c5 * c; let s6 := s5 * s
    let c7 := c6 * c; let s7 := s6 * s
    let c8 := c7 * c; let s8 := s7 * s
    let c9 := c8 * c; let s9 := s8 * s
    let cos9 := c9 - 36 * (c7 * s2) + 126 * (c5 * s4) - 84 * (c3 * s6) + 9 * (c * s8)
    let sin9 := 9 * (c8 * s) - 84 * (c6 * s3) + 126 * (c4 * s5) - 36 * (c2 * s7) + s9
    let r2 := c2 + s2
    let r3 := r2 * r2 * r2
    cos9 * cos9 + sin9 * sin9 = r3 * r3 * r3 := by
  intro c2 s2 c3 s3 c4 s4 c5 s5 c6 s6 c7 s7 c8 s8 c9 s9 cos9 sin9 r2 r3
  -- Triple-angle composition lemma: (x³ - 3xy²)² + (3x²y - y³)² = (x² + y²)³
  have htriple : ∀ x y : Int,
      let tx := x * (x * x - 3 * (y * y))
      let ty := y * (3 * (x * x) - y * y)
      tx * tx + ty * ty = (x * x + y * y) * (x * x + y * y) * (x * x + y * y) := by
    intro x y tx ty
    let u := x * x
    let v := y * y
    have htx : tx * tx = u * ((u - 3 * v) * (u - 3 * v)) := by
      dsimp only [tx, u, v]
      rw [Int.mul_assoc x, ← Int.mul_assoc (x * x - 3 * (y * y)) x,
          Int.mul_comm (x * x - 3 * (y * y)) x, Int.mul_assoc x,
          ← Int.mul_assoc x x]
    have hty : ty * ty = v * ((3 * u - v) * (3 * u - v)) := by
      dsimp only [ty, u, v]
      rw [Int.mul_assoc y, ← Int.mul_assoc (3 * (x * x) - y * y) y,
          Int.mul_comm (3 * (x * x) - y * y) y, Int.mul_assoc y,
          ← Int.mul_assoc y y]
    rw [htx, hty]
    have h1 : (u - 3 * v) * (u - 3 * v) = u * u - 6 * (u * v) + 9 * (v * v) := by
      simp only [Int.sub_mul, Int.mul_sub]
      have ha : u * (3 * v) = 3 * (u * v) := by
        rw [← Int.mul_assoc, Int.mul_comm u 3, Int.mul_assoc]
      have hb : 3 * v * u = 3 * (u * v) := by rw [Int.mul_assoc, Int.mul_comm v u]
      have hc : 3 * v * (3 * v) = 9 * (v * v) := by
        rw [Int.mul_assoc, ← Int.mul_assoc v 3, Int.mul_comm v 3,
            Int.mul_assoc 3 v, ← Int.mul_assoc 3 3]; rfl
      rw [ha, hb, hc]; omega
    have h2 : (3 * u - v) * (3 * u - v) = 9 * (u * u) - 6 * (u * v) + v * v := by
      simp only [Int.sub_mul, Int.mul_sub]
      have ha : 3 * u * v = 3 * (u * v) := Int.mul_assoc 3 u v
      have hb : v * (3 * u) = 3 * (u * v) := by
        rw [← Int.mul_assoc, Int.mul_comm v 3, Int.mul_assoc, Int.mul_comm v u]
      have hc : 3 * u * (3 * u) = 9 * (u * u) := by
        rw [Int.mul_assoc, ← Int.mul_assoc u 3, Int.mul_comm u 3,
            Int.mul_assoc 3 u, ← Int.mul_assoc 3 3]; rfl
      rw [ha, hb, hc]; omega
    have h3 : (u + v) * (u + v) * (u + v) =
        u * (u * u) + 3 * (u * u * v) + 3 * (u * (v * v)) + v * (v * v) := by
      have hsq : (u + v) * (u + v) = u * u + 2 * (u * v) + v * v := by
        simp only [Int.add_mul, Int.mul_add]; rw [Int.mul_comm v u]; omega
      rw [hsq]
      simp only [Int.add_mul, Int.mul_add]
      have ha : u * u * u = u * (u * u) := Int.mul_assoc u u u
      have hb : 2 * (u * v) * u = 2 * (u * u * v) := by
        rw [Int.mul_assoc, Int.mul_comm (u * v) u, ← Int.mul_assoc u u v]
      have hc : v * v * u = u * (v * v) := Int.mul_comm (v * v) u
      have hd : 2 * (u * v) * v = 2 * (u * (v * v)) := by
        rw [Int.mul_assoc, Int.mul_assoc u v v]
      have he : v * v * v = v * (v * v) := Int.mul_assoc v v v
      rw [ha, hb, hc, hd, he]; omega
    rw [h1, h2, h3]
    simp only [Int.mul_add, Int.mul_sub]
    have ha : u * (6 * (u * v)) = 6 * (u * u * v) := by
      rw [← Int.mul_assoc, Int.mul_comm u 6, Int.mul_assoc, ← Int.mul_assoc u u v]
    have hb : u * (9 * (v * v)) = 9 * (u * (v * v)) := by
      rw [← Int.mul_assoc, Int.mul_comm u 9, Int.mul_assoc]
    have hc : v * (9 * (u * u)) = 9 * (u * u * v) := by
      rw [← Int.mul_assoc, Int.mul_comm v 9, Int.mul_assoc, Int.mul_comm v (u * u)]
    have hd : v * (6 * (u * v)) = 6 * (u * (v * v)) := by
      rw [← Int.mul_assoc, Int.mul_comm v 6, Int.mul_assoc, Int.mul_comm v (u * v),
          Int.mul_assoc u v v]
    rw [ha, hb, hc, hd]; omega
  let a := c * (c2 - 3 * s2)
  let b := s * (3 * c2 - s2)
  have hab : a * a + b * b = r3 := htriple c s
  have hcomp : (a * (a * a - 3 * (b * b))) * (a * (a * a - 3 * (b * b))) +
      (b * (3 * (a * a) - b * b)) * (b * (3 * (a * a) - b * b)) = r3 * r3 * r3 := by
    have := htriple a b
    rw [hab] at this
    exact this
  -- Show cos9 = a * (a² - 3b²) and sin9 = b * (3a² - b²) by polynomial expansion in c^i s^j
  have ha2 : a * a = c6 - 6 * (c4 * s2) + 9 * (c2 * s4) := by
    dsimp only [a]
    have h1 : c * (c2 - 3 * s2) * (c * (c2 - 3 * s2)) = c2 * ((c2 - 3 * s2) * (c2 - 3 * s2)) := by
      rw [Int.mul_assoc c, ← Int.mul_assoc (c2 - 3 * s2) c, Int.mul_comm (c2 - 3 * s2) c,
          Int.mul_assoc c, ← Int.mul_assoc c c]
    rw [h1]
    have h2 : (c2 - 3 * s2) * (c2 - 3 * s2) = c4 - 6 * (c2 * s2) + 9 * s4 := by
      simp only [Int.sub_mul, Int.mul_sub]
      have p1 : c2 * c2 = c4 := by dsimp only [c4, c3, c2]; rw [← Int.mul_assoc]
      have p2 : c2 * (3 * s2) = 3 * (c2 * s2) := by
        rw [← Int.mul_assoc, Int.mul_comm c2 3, Int.mul_assoc]
      have p3 : 3 * s2 * c2 = 3 * (c2 * s2) := by rw [Int.mul_assoc, Int.mul_comm s2 c2]
      have p4 : 3 * s2 * (3 * s2) = 9 * s4 := by
        have ps : s2 * s2 = s4 := by dsimp only [s4, s3, s2]; rw [← Int.mul_assoc]
        rw [Int.mul_assoc, ← Int.mul_assoc s2 3, Int.mul_comm s2 3,
            Int.mul_assoc 3 s2, ps, ← Int.mul_assoc 3 3]; rfl
      rw [p1, p2, p3, p4]; omega
    rw [h2]; simp only [Int.mul_add, Int.mul_sub]
    have q1 : c2 * c4 = c6 := by
      dsimp only [c6, c5, c4, c3, c2]; simp only [Int.mul_assoc]
    have q2 : c2 * (6 * (c2 * s2)) = 6 * (c4 * s2) := by
      have p1 : c2 * c2 = c4 := by dsimp only [c4, c3, c2]; rw [← Int.mul_assoc]
      rw [← Int.mul_assoc, Int.mul_comm c2 6, Int.mul_assoc, ← Int.mul_assoc c2 c2 s2, p1]
    have q3 : c2 * (9 * s4) = 9 * (c2 * s4) := by
      rw [← Int.mul_assoc, Int.mul_comm c2 9, Int.mul_assoc]
    rw [q1, q2, q3]
  have hb2 : b * b = 9 * (c4 * s2) - 6 * (c2 * s4) + s6 := by
    dsimp only [b]
    have h1 : s * (3 * c2 - s2) * (s * (3 * c2 - s2)) = s2 * ((3 * c2 - s2) * (3 * c2 - s2)) := by
      rw [Int.mul_assoc s, ← Int.mul_assoc (3 * c2 - s2) s, Int.mul_comm (3 * c2 - s2) s,
          Int.mul_assoc s, ← Int.mul_assoc s s]
    rw [h1]
    have h2 : (3 * c2 - s2) * (3 * c2 - s2) = 9 * c4 - 6 * (c2 * s2) + s4 := by
      simp only [Int.sub_mul, Int.mul_sub]
      have p1 : 3 * c2 * (3 * c2) = 9 * c4 := by
        have pc : c2 * c2 = c4 := by dsimp only [c4, c3, c2]; rw [← Int.mul_assoc]
        rw [Int.mul_assoc, ← Int.mul_assoc c2 3, Int.mul_comm c2 3,
            Int.mul_assoc 3 c2, pc, ← Int.mul_assoc 3 3]; rfl
      have p2 : 3 * c2 * s2 = 3 * (c2 * s2) := Int.mul_assoc 3 c2 s2
      have p3 : s2 * (3 * c2) = 3 * (c2 * s2) := by
        rw [← Int.mul_assoc, Int.mul_comm s2 3, Int.mul_assoc, Int.mul_comm s2 c2]
      have p4 : s2 * s2 = s4 := by dsimp only [s4, s3, s2]; rw [← Int.mul_assoc]
      rw [p1, p2, p3, p4]; omega
    rw [h2]; simp only [Int.mul_add, Int.mul_sub]
    have q1 : s2 * (9 * c4) = 9 * (c4 * s2) := by
      rw [← Int.mul_assoc, Int.mul_comm s2 9, Int.mul_assoc, Int.mul_comm s2 c4]
    have q2 : s2 * (6 * (c2 * s2)) = 6 * (c2 * s4) := by
      have ps : s2 * s2 = s4 := by dsimp only [s4, s3, s2]; rw [← Int.mul_assoc]
      rw [← Int.mul_assoc, Int.mul_comm s2 6, Int.mul_assoc, Int.mul_comm s2 (c2 * s2),
          Int.mul_assoc c2 s2 s2, ps]
    have q3 : s2 * s4 = s6 := by
      dsimp only [s6, s5, s4, s3, s2]; simp only [Int.mul_assoc]
    rw [q1, q2, q3]
  have hcos9 : a * (a * a - 3 * (b * b)) = cos9 := by
    have hd : a * a - 3 * (b * b) = c6 - 33 * (c4 * s2) + 27 * (c2 * s4) - 3 * s6 := by
      rw [ha2, hb2]; omega
    rw [hd]; dsimp only [a, cos9]
    have hdist : c * (c2 - 3 * s2) * (c6 - 33 * (c4 * s2) + 27 * (c2 * s4) - 3 * s6) =
        c * ((c2 - 3 * s2) * (c6 - 33 * (c4 * s2) + 27 * (c2 * s4) - 3 * s6)) := Int.mul_assoc _ _ _
    rw [hdist]
    have hinner : (c2 - 3 * s2) * (c6 - 33 * (c4 * s2) + 27 * (c2 * s4) - 3 * s6) =
        c8 - 36 * (c6 * s2) + 126 * (c4 * s4) - 84 * (c2 * s6) + 9 * s8 := by
      simp only [Int.sub_mul, Int.add_mul, Int.mul_sub, Int.mul_add]
      have p26 : c2 * c6 = c8 := by dsimp only [c8, c7, c6, c5, c4, c3, c2]; simp only [Int.mul_assoc]
      have p24 : c2 * c4 = c6 := by dsimp only [c6, c5, c4, c3, c2]; simp only [Int.mul_assoc]
      have p22 : c2 * c2 = c4 := by dsimp only [c4, c3, c2]; simp only [Int.mul_assoc]
      have q22 : s2 * s2 = s4 := by dsimp only [s4, s3, s2]; simp only [Int.mul_assoc]
      have q24 : s2 * s4 = s6 := by dsimp only [s6, s5, s4, s3, s2]; simp only [Int.mul_assoc]
      have q26 : s2 * s6 = s8 := by dsimp only [s8, s7, s6, s5, s4, s3, s2]; simp only [Int.mul_assoc]
      have e1 : c2 * (33 * (c4 * s2)) = 33 * (c6 * s2) := by
        rw [← Int.mul_assoc, Int.mul_comm c2 33, Int.mul_assoc, ← Int.mul_assoc c2 c4 s2, p24]
      have e2 : c2 * (27 * (c2 * s4)) = 27 * (c4 * s4) := by
        rw [← Int.mul_assoc, Int.mul_comm c2 27, Int.mul_assoc, ← Int.mul_assoc c2 c2 s4, p22]
      have e3 : c2 * (3 * s6) = 3 * (c2 * s6) := by
        rw [← Int.mul_assoc, Int.mul_comm c2 3, Int.mul_assoc]
      have e4 : 3 * s2 * c6 = 3 * (c6 * s2) := by rw [Int.mul_assoc, Int.mul_comm s2 c6]
      have e5 : 3 * s2 * (33 * (c4 * s2)) = 99 * (c4 * s4) := by
        rw [Int.mul_assoc 3, ← Int.mul_assoc s2 33, Int.mul_comm s2 33, Int.mul_assoc 33 s2,
            ← Int.mul_assoc 3 33, Int.mul_comm s2 (c4 * s2), Int.mul_assoc c4 s2 s2, q22]; rfl
      have e6 : 3 * s2 * (27 * (c2 * s4)) = 81 * (c2 * s6) := by
        rw [Int.mul_assoc 3, ← Int.mul_assoc s2 27, Int.mul_comm s2 27, Int.mul_assoc 27 s2,
            ← Int.mul_assoc 3 27, Int.mul_comm s2 (c2 * s4), Int.mul_assoc c2 s4 s2,
            Int.mul_comm s4 s2, q24]; rfl
      have e7 : 3 * s2 * (3 * s6) = 9 * s8 := by
        rw [Int.mul_assoc 3, ← Int.mul_assoc s2 3, Int.mul_comm s2 3, Int.mul_assoc 3 s2,
            ← Int.mul_assoc 3 3, q26]; rfl
      rw [p26, e1, e2, e3, e4, e5, e6, e7]; omega
    rw [hinner]
    simp only [Int.mul_add, Int.mul_sub]
    have r1 : c * c8 = c9 := by dsimp only [c9]; rw [Int.mul_comm]
    have r2 : c * (36 * (c6 * s2)) = 36 * (c7 * s2) := by
      rw [← Int.mul_assoc, Int.mul_comm c 36, Int.mul_assoc, ← Int.mul_assoc c c6 s2,
          Int.mul_comm c c6]
    have r3 : c * (126 * (c4 * s4)) = 126 * (c5 * s4) := by
      rw [← Int.mul_assoc, Int.mul_comm c 126, Int.mul_assoc, ← Int.mul_assoc c c4 s4,
          Int.mul_comm c c4]
    have r4 : c * (84 * (c2 * s6)) = 84 * (c3 * s6) := by
      rw [← Int.mul_assoc, Int.mul_comm c 84, Int.mul_assoc, ← Int.mul_assoc c c2 s6,
          Int.mul_comm c c2]
    have r5 : c * (9 * s8) = 9 * (c * s8) := by
      rw [← Int.mul_assoc, Int.mul_comm c 9, Int.mul_assoc]
    rw [r1, r2, r3, r4, r5]
  have hsin9 : b * (3 * (a * a) - b * b) = sin9 := by
    have hd : 3 * (a * a) - b * b = 3 * c6 - 27 * (c4 * s2) + 33 * (c2 * s4) - s6 := by
      rw [ha2, hb2]; omega
    rw [hd]; dsimp only [b, sin9]
    have hdist : s * (3 * c2 - s2) * (3 * c6 - 27 * (c4 * s2) + 33 * (c2 * s4) - s6) =
        s * ((3 * c2 - s2) * (3 * c6 - 27 * (c4 * s2) + 33 * (c2 * s4) - s6)) := Int.mul_assoc _ _ _
    rw [hdist]
    have hinner : (3 * c2 - s2) * (3 * c6 - 27 * (c4 * s2) + 33 * (c2 * s4) - s6) =
        9 * c8 - 84 * (c6 * s2) + 126 * (c4 * s4) - 36 * (c2 * s6) + s8 := by
      simp only [Int.sub_mul, Int.add_mul, Int.mul_sub, Int.mul_add]
      have p26 : c2 * c6 = c8 := by dsimp only [c8, c7, c6, c5, c4, c3, c2]; simp only [Int.mul_assoc]
      have p24 : c2 * c4 = c6 := by dsimp only [c6, c5, c4, c3, c2]; simp only [Int.mul_assoc]
      have p22 : c2 * c2 = c4 := by dsimp only [c4, c3, c2]; simp only [Int.mul_assoc]
      have q22 : s2 * s2 = s4 := by dsimp only [s4, s3, s2]; simp only [Int.mul_assoc]
      have q24 : s2 * s4 = s6 := by dsimp only [s6, s5, s4, s3, s2]; simp only [Int.mul_assoc]
      have q26 : s2 * s6 = s8 := by dsimp only [s8, s7, s6, s5, s4, s3, s2]; simp only [Int.mul_assoc]
      have e0 : 3 * c2 * (3 * c6) = 9 * c8 := by
        rw [Int.mul_assoc 3, ← Int.mul_assoc c2 3, Int.mul_comm c2 3, Int.mul_assoc 3 c2,
            ← Int.mul_assoc 3 3, p26]; rfl
      have e1 : 3 * c2 * (27 * (c4 * s2)) = 81 * (c6 * s2) := by
        rw [Int.mul_assoc 3, ← Int.mul_assoc c2 27, Int.mul_comm c2 27, Int.mul_assoc 27 c2,
            ← Int.mul_assoc 3 27, ← Int.mul_assoc c2 c4 s2, p24]; rfl
      have e2 : 3 * c2 * (33 * (c2 * s4)) = 99 * (c4 * s4) := by
        rw [Int.mul_assoc 3, ← Int.mul_assoc c2 33, Int.mul_comm c2 33, Int.mul_assoc 33 c2,
            ← Int.mul_assoc 3 33, ← Int.mul_assoc c2 c2 s4, p22]; rfl
      have e3 : 3 * c2 * s6 = 3 * (c2 * s6) := Int.mul_assoc 3 c2 s6
      have e4 : s2 * (3 * c6) = 3 * (c6 * s2) := by
        rw [← Int.mul_assoc, Int.mul_comm s2 3, Int.mul_assoc, Int.mul_comm s2 c6]
      have e5 : s2 * (27 * (c4 * s2)) = 27 * (c4 * s4) := by
        rw [← Int.mul_assoc, Int.mul_comm s2 27, Int.mul_assoc, Int.mul_comm s2 (c4 * s2),
            Int.mul_assoc c4 s2 s2, q22]
      have e6 : s2 * (33 * (c2 * s4)) = 33 * (c2 * s6) := by
        rw [← Int.mul_assoc, Int.mul_comm s2 33, Int.mul_assoc, Int.mul_comm s2 (c2 * s4),
            Int.mul_assoc c2 s4 s2, Int.mul_comm s4 s2, q24]
      rw [e0, e1, e2, e3, e4, e5, e6, q26]; omega
    rw [hinner]
    simp only [Int.mul_add, Int.mul_sub]
    have r1 : s * (9 * c8) = 9 * (c8 * s) := by
      rw [← Int.mul_assoc, Int.mul_comm s 9, Int.mul_assoc, Int.mul_comm s c8]
    have r2 : s * (84 * (c6 * s2)) = 84 * (c6 * s3) := by
      rw [← Int.mul_assoc, Int.mul_comm s 84, Int.mul_assoc, Int.mul_comm s (c6 * s2),
          Int.mul_assoc c6 s2 s]
    have r3 : s * (126 * (c4 * s4)) = 126 * (c4 * s5) := by
      rw [← Int.mul_assoc, Int.mul_comm s 126, Int.mul_assoc, Int.mul_comm s (c4 * s4),
          Int.mul_assoc c4 s4 s]
    have r4 : s * (36 * (c2 * s6)) = 36 * (c2 * s7) := by
      rw [← Int.mul_assoc, Int.mul_comm s 36, Int.mul_assoc, Int.mul_comm s (c2 * s6),
          Int.mul_assoc c2 s6 s]
    have r5 : s * s8 = s9 := by dsimp only [s9]; rw [Int.mul_comm]
    rw [r1, r2, r3, r4, r5]
  rw [← hcos9, ← hsin9]
  exact hcomp

-- 158. Virahāṅka–Hemacandra — Lucas–Fibonacci Quadratic Form L(n)² - 5·F(n)² = 4·(-1)^n (12th Virahāṅka Theorem!)
def vFib13 : Nat → Int
  | 0 => 0
  | 1 => 1
  | n + 2 => vFib13 n + vFib13 (n + 1)

def vLuc13 : Nat → Int
  | 0 => 2
  | 1 => 1
  | n + 2 => vLuc13 n + vLuc13 (n + 1)

def altSign13 : Nat → Int
  | 0 => 1
  | n + 1 => -(altSign13 n)

theorem virahanka_lucas_fib_pell_norm (n : Nat) :
    vLuc13 n * vLuc13 n - 5 * (vFib13 n * vFib13 n) = 4 * altSign13 n := by
  have hpair : ∀ m : Nat,
      (vLuc13 m * vLuc13 m - 5 * (vFib13 m * vFib13 m) = 4 * altSign13 m) ∧
      (vLuc13 (m + 1) = 2 * vFib13 m + vFib13 (m + 1)) ∧
      (vLuc13 m = 2 * vFib13 (m + 1) - vFib13 m) ∧
      (vFib13 (m + 1) * vFib13 (m + 1) - vFib13 m * vFib13 (m + 2) = altSign13 m) := by
    intro m
    induction m with
    | zero => decide
    | succ k ih =>
      obtain ⟨_, hl1, hl0, hcas⟩ := ih
      have hF2 : vFib13 (k + 2) = vFib13 k + vFib13 (k + 1) := rfl
      have hF3 : vFib13 (k + 3) = vFib13 (k + 1) + vFib13 (k + 2) := rfl
      have hL2 : vLuc13 (k + 2) = vLuc13 k + vLuc13 (k + 1) := rfl
      have hs : altSign13 (k + 1) = -altSign13 k := rfl
      have hnewL0 : vLuc13 (k + 1) = 2 * vFib13 (k + 2) - vFib13 (k + 1) := by omega
      have hnewL1 : vLuc13 (k + 2) = 2 * vFib13 (k + 1) + vFib13 (k + 2) := by omega
      have hnewCas : vFib13 (k + 2) * vFib13 (k + 2) - vFib13 (k + 1) * vFib13 (k + 3) =
          altSign13 (k + 1) := by
        rw [hF3]; rw [hF2] at hcas ⊢
        let a := vFib13 k
        let b := vFib13 (k + 1)
        have hl : (a + b) * (a + b) = a * a + 2 * (a * b) + b * b := by
          simp only [Int.add_mul, Int.mul_add]; rw [Int.mul_comm b a]; omega
        have hr : b * (b + (a + b)) = 2 * (b * b) + a * b := by
          simp only [Int.mul_add]; rw [Int.mul_comm b a]; omega
        have hc : a * (a + b) = a * a + a * b := Int.mul_add a a b
        dsimp only [a, b] at hl hr hc
        rw [hl, hr]; rw [hc] at hcas; omega
      have hnorm : vLuc13 (k + 1) * vLuc13 (k + 1) - 5 * (vFib13 (k + 1) * vFib13 (k + 1)) =
          4 * altSign13 (k + 1) := by
        rw [hl1, hs]
        let a := vFib13 k
        let b := vFib13 (k + 1)
        have hsq : (2 * a + b) * (2 * a + b) = 4 * (a * a) + 4 * (a * b) + b * b := by
          simp only [Int.add_mul, Int.mul_add]
          have h4 : 2 * a * (2 * a) = 4 * (a * a) := by
            rw [Int.mul_assoc, ← Int.mul_assoc a 2, Int.mul_comm a 2,
                Int.mul_assoc 2 a, ← Int.mul_assoc 2 2]; rfl
          have ha1 : 2 * a * b = 2 * (a * b) := Int.mul_assoc 2 a b
          have ha2 : b * (2 * a) = 2 * (a * b) := by
            rw [← Int.mul_assoc, Int.mul_comm b 2, Int.mul_assoc, Int.mul_comm b a]
          rw [h4, ha1, ha2]; omega
        have hcas2 : b * b - (a * a + a * b) = altSign13 k := by
          dsimp only [a, b]; rw [hF2, Int.mul_add] at hcas; exact hcas
        dsimp only [a, b] at hsq hcas2 ⊢
        rw [hsq]; omega
      exact ⟨hnorm, hnewL1, hnewL0, hnewCas⟩
  exact (hpair n).1

-- 159. Virahāṅka–Hemacandra — Weighted Fibonacci Index Sum ∑_{k=0}^n k·F(k) + F(n+3) = n·F(n+2) + 2
def vFib13W : Nat → Nat
  | 0 => 0
  | 1 => 1
  | n + 2 => vFib13W n + vFib13W (n + 1)

def weightedFibSum13 : Nat → Nat
  | 0 => 0
  | n + 1 => weightedFibSum13 n + (n + 1) * vFib13W (n + 1)

theorem virahanka_weighted_index_sum (n : Nat) :
    weightedFibSum13 n + vFib13W (n + 3) = n * vFib13W (n + 2) + 2 := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have hstep : weightedFibSum13 (k + 1) = weightedFibSum13 k + (k + 1) * vFib13W (k + 1) := rfl
    have hf3 : vFib13W (k + 3) = vFib13W (k + 1) + vFib13W (k + 2) := rfl
    have hf4 : vFib13W (k + 4) = vFib13W (k + 2) + vFib13W (k + 3) := rfl
    have hmul : (k + 1) * vFib13W (k + 3) =
        k * vFib13W (k + 1) + k * vFib13W (k + 2) + vFib13W (k + 1) + vFib13W (k + 2) := by
      rw [hf3, Nat.add_mul, Nat.mul_add, Nat.one_mul]; omega
    have hmul2 : (k + 1) * vFib13W (k + 1) = k * vFib13W (k + 1) + vFib13W (k + 1) := by
      rw [Nat.add_mul, Nat.one_mul]
    rw [hstep, hf4, hmul, hmul2]; omega

-- 160. Nārāyaṇa Paṇḍita (Gaṇitakaumudī) — Order-9 Falling-Nonic Sum (Continuous Orders 1–9!)
def narFall9 (k : Nat) : Nat :=
  k * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8)

def narFall9Sum : Nat → Nat
  | 0 => 0
  | n + 1 => narFall9Sum n + narFall9 (n + 1)

theorem narayana_vara_sankalita_order9 (n : Nat) :
    10 * narFall9Sum n =
      n * (n + 1) * (n + 2) * (n + 3) * (n + 4) * (n + 5) * (n + 6) * (n + 7) * (n + 8) * (n + 9) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    have hstep : narFall9Sum (k + 1) = narFall9Sum k + narFall9 (k + 1) := rfl
    rw [hstep, Nat.mul_add, ih]
    let P := (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9)
    have hL : k * (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9) = k * P := by
      dsimp only [P]; simp only [Nat.mul_assoc]
    have hR : narFall9 (k + 1) = P := rfl
    have hT : (k + 1) * (k + 2) * (k + 3) * (k + 4) * (k + 5) * (k + 6) * (k + 7) * (k + 8) * (k + 9) * (k + 10) =
        (k + 10) * P := by
      dsimp only [P]; rw [Nat.mul_comm]
    rw [hL, hR, hT, ← Nat.add_mul]

-- 161. Piṅgala (Chandaḥśāstra) — Alternating Second-Moment Vanishing ∑ (-1)^k k² C(n+3, k) = 0
def bin13 : Nat → Nat → Int
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => bin13 n k + bin13 n (k + 1)

def sign13 : Nat → Int
  | 0 => 1
  | k + 1 => -(sign13 k)

def altM0 (n : Nat) : Nat → Int
  | 0 => 1
  | k + 1 => altM0 n k + sign13 (k + 1) * bin13 n (k + 1)

def altM1 (n : Nat) : Nat → Int
  | 0 => 0
  | k + 1 => altM1 n k + sign13 (k + 1) * ((k + 1 : Nat) : Int) * bin13 n (k + 1)

def altM2 (n : Nat) : Nat → Int
  | 0 => 0
  | k + 1 =>
    let j : Int := (k + 1 : Nat)
    altM2 n k + sign13 (k + 1) * (j * j) * bin13 n (k + 1)

theorem pingala_meru_alternating_second_moment (n : Nat) :
    altM2 (n + 3) (n + 3) = 0 := by
  have hzero : ∀ m k : Nat, m < k → bin13 m k = 0 := by
    intro m
    induction m with
    | zero =>
      intro k hk; cases k with
      | zero => omega
      | succ j => rfl
    | succ m ih =>
      intro k hk; cases k with
      | zero => omega
      | succ j =>
        show bin13 m j + bin13 m (j + 1) = 0
        rw [ih j (by omega), ih (j + 1) (by omega)]; rfl
  have hm0 : ∀ m k : Nat, altM0 (m + 1) (k + 1) = sign13 (k + 1) * bin13 m (k + 1) := by
    intro m k
    induction k with
    | zero =>
      dsimp only [altM0, sign13, bin13]
      have hb0 : bin13 m 0 = 1 := by cases m <;> rfl
      rw [hb0]; omega
    | succ j ih =>
      show altM0 (m + 1) (j + 1) + sign13 (j + 2) * (bin13 m (j + 1) + bin13 m (j + 2)) =
        sign13 (j + 2) * bin13 m (j + 2)
      rw [ih]
      have hs : sign13 (j + 2) = -sign13 (j + 1) := rfl
      rw [hs, Int.mul_add, Int.neg_mul, Int.neg_mul]; omega
  have hM0_vanish : ∀ m : Nat, altM0 (m + 1) (m + 1) = 0 := by
    intro m; rw [hm0 m m, hzero m (m + 1) (by omega), Int.mul_zero]
  have hm1_split : ∀ m k : Nat,
      altM1 (m + 1) (k + 1) = altM1 m (k + 1) - altM1 m k - altM0 m k := by
    intro m k
    induction k with
    | zero =>
      dsimp only [altM1, altM0, sign13, bin13]
      have hb0 : bin13 m 0 = 1 := by cases m <;> rfl
      rw [hb0]; omega
    | succ j ih =>
      have hL : altM1 (m + 1) (j + 2) =
          altM1 (m + 1) (j + 1) + sign13 (j + 2) * ((j + 2 : Nat) : Int) * (bin13 m (j + 1) + bin13 m (j + 2)) := rfl
      have hR1 : altM1 m (j + 2) =
          altM1 m (j + 1) + sign13 (j + 2) * ((j + 2 : Nat) : Int) * bin13 m (j + 2) := rfl
      have hR2 : altM1 m (j + 1) =
          altM1 m j + sign13 (j + 1) * ((j + 1 : Nat) : Int) * bin13 m (j + 1) := rfl
      have hR3 : altM0 m (j + 1) = altM0 m j + sign13 (j + 1) * bin13 m (j + 1) := rfl
      have hs : sign13 (j + 2) = -sign13 (j + 1) := rfl
      have hj : ((j + 2 : Nat) : Int) = ((j + 1 : Nat) : Int) + 1 := by omega
      rw [hL, ih, hR1, hR2, hR3, hs, hj]
      simp only [Int.mul_add, Int.add_mul, Int.neg_mul, Int.mul_one]
      omega
  have hM1_vanish : ∀ m : Nat, altM1 (m + 2) (m + 2) = 0 := by
    intro m
    rw [hm1_split (m + 1) (m + 1)]
    have htop : altM1 (m + 1) (m + 2) = altM1 (m + 1) (m + 1) := by
      show altM1 (m + 1) (m + 1) +
        sign13 (m + 2) * ((m + 2 : Nat) : Int) * bin13 (m + 1) (m + 2) = altM1 (m + 1) (m + 1)
      rw [hzero (m + 1) (m + 2) (by omega), Int.mul_zero, Int.add_zero]
    rw [htop, hM0_vanish m]; omega
  have hm2_split : ∀ m k : Nat,
      altM2 (m + 1) (k + 1) = altM2 m (k + 1) - altM2 m k - 2 * altM1 m k - altM0 m k := by
    intro m k
    induction k with
    | zero =>
      dsimp only [altM2, altM1, altM0, sign13, bin13]
      have hb0 : bin13 m 0 = 1 := by cases m <;> rfl
      rw [hb0]; omega
    | succ j ih =>
      have hL : altM2 (m + 1) (j + 2) =
          altM2 (m + 1) (j + 1) +
            sign13 (j + 2) * (((j + 2 : Nat) : Int) * ((j + 2 : Nat) : Int)) *
              (bin13 m (j + 1) + bin13 m (j + 2)) := rfl
      have hR1 : altM2 m (j + 2) =
          altM2 m (j + 1) +
            sign13 (j + 2) * (((j + 2 : Nat) : Int) * ((j + 2 : Nat) : Int)) * bin13 m (j + 2) := rfl
      have hR2 : altM2 m (j + 1) =
          altM2 m j +
            sign13 (j + 1) * (((j + 1 : Nat) : Int) * ((j + 1 : Nat) : Int)) * bin13 m (j + 1) := rfl
      have hR3 : altM1 m (j + 1) =
          altM1 m j + sign13 (j + 1) * ((j + 1 : Nat) : Int) * bin13 m (j + 1) := rfl
      have hR4 : altM0 m (j + 1) = altM0 m j + sign13 (j + 1) * bin13 m (j + 1) := rfl
      have hs : sign13 (j + 2) = -sign13 (j + 1) := rfl
      let u : Int := ((j + 1 : Nat) : Int)
      have hj : ((j + 2 : Nat) : Int) = u + 1 := by omega
      have hsq : (u + 1) * (u + 1) = u * u + 2 * u + 1 := by
        simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]; omega
      rw [hL, ih, hR1, hR2, hR3, hR4, hs, hj, hsq]
      simp only [Int.mul_add, Int.add_mul, Int.neg_mul, Int.mul_one]
      have h2t : sign13 (j + 1) * (2 * u) * bin13 m (j + 1) =
          2 * (sign13 (j + 1) * u * bin13 m (j + 1)) := by
        rw [← Int.mul_assoc (sign13 (j + 1)) 2 u, Int.mul_comm (sign13 (j + 1)) 2,
            Int.mul_assoc 2 (sign13 (j + 1)) u, Int.mul_assoc 2]
      dsimp only [u] at h2t ⊢; rw [h2t]; omega
  rw [hm2_split (n + 2) (n + 2)]
  have htop : altM2 (n + 2) (n + 3) = altM2 (n + 2) (n + 2) := by
    show altM2 (n + 2) (n + 2) +
      sign13 (n + 3) * (((n + 3 : Nat) : Int) * ((n + 3 : Nat) : Int)) *
        bin13 (n + 2) (n + 3) = altM2 (n + 2) (n + 2)
    rw [hzero (n + 2) (n + 3) (by omega), Int.mul_zero, Int.add_zero]
  rw [htop, hM1_vanish n, hM0_vanish (n + 1)]; omega

-- 162. Śrīdhara (Pāṭīgaṇita) — Even & Odd 5th-Power Parity Partition
def evenFifthSum13 : Nat → Int
  | 0 => 0
  | n + 1 =>
    let e : Int := 2 * ((n + 1 : Nat) : Int)
    evenFifthSum13 n + e * e * e * e * e

def oddFifthSum13 : Nat → Int
  | 0 => 0
  | n + 1 =>
    let o : Int := 2 * (n : Int) + 1
    oddFifthSum13 n + o * o * o * o * o

theorem sridhara_sum_fifth_powers_even_odd (n : Nat) :
    let m : Int := (n : Int)
    let m2 := m * m; let m4 := m2 * m2; let m5 := m4 * m; let m6 := m5 * m
    3 * evenFifthSum13 n = 16 * m6 + 48 * m5 + 40 * m4 - 8 * m2 ∧
    3 * oddFifthSum13 n = 16 * m6 - 20 * m4 + 7 * m2 := by
  induction n with
  | zero => decide
  | succ k ih =>
    dsimp only at ih ⊢
    obtain ⟨ihE, ihO⟩ := ih
    let t : Int := (k : Int)
    have hs : ((k + 1 : Nat) : Int) = t + 1 := by omega
    let t2 := t * t; let t3 := t2 * t; let t4 := t2 * t2
    let t5 := t4 * t; let t6 := t5 * t
    have hmul : ∀ a b c : Int, (c * a) * b = c * (a * b) := fun a b c => Int.mul_assoc c a b
    have hmulr : ∀ a b c : Int, a * (c * b) = c * (a * b) := by
      intro a b c; rw [← Int.mul_assoc, Int.mul_comm a c, Int.mul_assoc]
    have p31 : t3 * t = t4 := by dsimp only [t4, t3, t2]; rw [Int.mul_assoc]
    have p32 : t3 * t2 = t5 := by dsimp only [t5, t4, t3, t2]; simp only [Int.mul_assoc]
    have p42 : t4 * t2 = t6 := by dsimp only [t6, t5, t2]; rw [← Int.mul_assoc]
    have hp2 : (t + 1) * (t + 1) = t2 + 2 * t + 1 := by
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]; dsimp only [t2]; omega
    have hp4 : (t + 1) * (t + 1) * ((t + 1) * (t + 1)) = t4 + 4 * t3 + 6 * t2 + 4 * t + 1 := by
      rw [hp2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have ha : t2 * (2 * t) = 2 * t3 := by rw [hmulr]
      have hb : 2 * t * t2 = 2 * t3 := by rw [hmul, Int.mul_comm t t2]
      have hc : 2 * t * (2 * t) = 4 * t2 := by
        rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 2]; rfl
      rw [ha, hb, hc]; dsimp only [t4]; omega
    have hp5 : (t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1) =
        t5 + 5 * t4 + 10 * t3 + 10 * t2 + 5 * t + 1 := by
      rw [hp4]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have ha : 4 * t3 * t = 4 * t4 := by rw [hmul, p31]
      have hb : 6 * t2 * t = 6 * t3 := by rw [hmul]
      have hc : 4 * t * t = 4 * t2 := by rw [hmul]
      rw [ha, hb, hc]; dsimp only [t5]; omega
    have hp6 : (t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1) * (t + 1) =
        t6 + 6 * t5 + 15 * t4 + 20 * t3 + 15 * t2 + 6 * t + 1 := by
      rw [hp5]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have ha : 5 * t4 * t = 5 * t5 := by rw [hmul]
      have hb : 10 * t3 * t = 10 * t4 := by rw [hmul, p31]
      have hc : 10 * t2 * t = 10 * t3 := by rw [hmul]
      have hd : 5 * t * t = 5 * t2 := by rw [hmul]
      rw [ha, hb, hc, hd]; dsimp only [t6]; omega
    constructor
    · have hstepE : evenFifthSum13 (k + 1) =
          evenFifthSum13 k + (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) := by
        simp only [evenFifthSum13, hs]
      rw [hstepE, Int.mul_add, ihE, hs]
      have he5 : (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) =
          32 * ((t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1)) := by
        let u := t + 1
        have h22 : 2 * u * (2 * u) = 4 * (u * u) := by
          rw [hmulr, hmul, ← Int.mul_assoc 2 2]; rfl
        have h42 : 4 * (u * u) * (2 * u) = 8 * (u * u * u) := by
          rw [hmulr, hmul, ← Int.mul_assoc 2 4]; rfl
        have h82 : 8 * (u * u * u) * (2 * u) = 16 * (u * u * (u * u)) := by
          rw [hmulr, hmul, ← Int.mul_assoc 2 8, Int.mul_assoc (u * u) u u]; rfl
        have h162 : 16 * (u * u * (u * u)) * (2 * u) = 32 * (u * u * (u * u) * u) := by
          rw [hmulr, hmul, ← Int.mul_assoc 2 16]; rfl
        rw [h22, h42, h82, h162]
      rw [he5, hp6, hp5, hp4, hp2]
      dsimp only [t6, t5, t4, t3, t2, t] at ihE ⊢
      have ht34 : (k : Int) * (k : Int) * (k : Int) * (k : Int) = (k : Int) * (k : Int) * ((k : Int) * (k : Int)) := by rw [Int.mul_assoc]
      omega
    · have hstepO : oddFifthSum13 (k + 1) =
          oddFifthSum13 k + (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) := rfl
      rw [hstepO, Int.mul_add, ihO, hs]
      have ho2 : (2 * t + 1) * (2 * t + 1) = 4 * t2 + 4 * t + 1 := by
        simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        have hc : 2 * t * (2 * t) = 4 * t2 := by
          rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 2]; rfl
        rw [hc]; omega
      have ho3 : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) = 8 * t3 + 12 * t2 + 6 * t + 1 := by
        rw [ho2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        have ha : 4 * t2 * (2 * t) = 8 * t3 := by
          rw [hmulr, hmul, ← Int.mul_assoc 2 4]; rfl
        have hb : 4 * t * (2 * t) = 8 * t2 := by
          rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 4]; rfl
        rw [ha, hb]; omega
      have ho4 : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) =
          16 * t4 + 32 * t3 + 24 * t2 + 8 * t + 1 := by
        rw [ho3]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        have ha : 8 * t3 * (2 * t) = 16 * t4 := by
          rw [hmulr, hmul, p31, ← Int.mul_assoc 2 8]; rfl
        have hb : 12 * t2 * (2 * t) = 24 * t3 := by
          rw [hmulr, hmul, ← Int.mul_assoc 2 12]; rfl
        have hc : 6 * t * (2 * t) = 12 * t2 := by
          rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 6]; rfl
        rw [ha, hb, hc]; omega
      have ho5 : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) =
          32 * t5 + 80 * t4 + 80 * t3 + 40 * t2 + 10 * t + 1 := by
        rw [ho4]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
        have ha : 16 * t4 * (2 * t) = 32 * t5 := by
          rw [hmulr, hmul, ← Int.mul_assoc 2 16]; rfl
        have hb : 32 * t3 * (2 * t) = 64 * t4 := by
          rw [hmulr, hmul, p31, ← Int.mul_assoc 2 32]; rfl
        have hc : 24 * t2 * (2 * t) = 48 * t3 := by
          rw [hmulr, hmul, ← Int.mul_assoc 2 24]; rfl
        have hd : 8 * t * (2 * t) = 16 * t2 := by
          rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 8]; rfl
        rw [ha, hb, hc, hd]; omega
      rw [ho5, hp6, hp4, hp2]
      dsimp only [t6, t5, t4, t3, t2, t] at ihO ⊢
      omega

-- 163. Mahāvīra (Gaṇitasārasaṅgraha) — Alternating 5th-Power Sum ∑_{k=1}^{2n} (-1)^k k⁵ = 16n⁵ + 20n⁴ - 5n²
def altFifthSum13 : Nat → Int
  | 0 => 0
  | n + 1 =>
    let e : Int := 2 * ((n + 1 : Nat) : Int)
    let o : Int := 2 * (n : Int) + 1
    altFifthSum13 n + (e * e * e * e * e - o * o * o * o * o)

theorem mahavira_alternating_fifth_powers_sum (n : Nat) :
    let m : Int := (n : Int)
    let m2 := m * m; let m4 := m2 * m2; let m5 := m4 * m
    altFifthSum13 n = 16 * m5 + 20 * m4 - 5 * m2 := by
  induction n with
  | zero => decide
  | succ k ih =>
    dsimp only at ih ⊢
    let t : Int := (k : Int)
    have hs : ((k + 1 : Nat) : Int) = t + 1 := by omega
    have hstep : altFifthSum13 (k + 1) =
        altFifthSum13 k +
          ((2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) -
           (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1)) := by
      simp only [altFifthSum13, hs]
    rw [hstep, ih, hs]
    let t2 := t * t; let t3 := t2 * t; let t4 := t2 * t2; let t5 := t4 * t
    have hmul : ∀ a b c : Int, (c * a) * b = c * (a * b) := fun a b c => Int.mul_assoc c a b
    have hmulr : ∀ a b c : Int, a * (c * b) = c * (a * b) := by
      intro a b c; rw [← Int.mul_assoc, Int.mul_comm a c, Int.mul_assoc]
    have p31 : t3 * t = t4 := by dsimp only [t4, t3, t2]; rw [Int.mul_assoc]
    have hp2 : (t + 1) * (t + 1) = t2 + 2 * t + 1 := by
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]; dsimp only [t2]; omega
    have hp4 : (t + 1) * (t + 1) * ((t + 1) * (t + 1)) = t4 + 4 * t3 + 6 * t2 + 4 * t + 1 := by
      rw [hp2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have ha : t2 * (2 * t) = 2 * t3 := by rw [hmulr]
      have hb : 2 * t * t2 = 2 * t3 := by rw [hmul, Int.mul_comm t t2]
      have hc : 2 * t * (2 * t) = 4 * t2 := by
        rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 2]; rfl
      rw [ha, hb, hc]; dsimp only [t4]; omega
    have hp5 : (t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1) =
        t5 + 5 * t4 + 10 * t3 + 10 * t2 + 5 * t + 1 := by
      rw [hp4]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have ha : 4 * t3 * t = 4 * t4 := by rw [hmul, p31]
      have hb : 6 * t2 * t = 6 * t3 := by rw [hmul]
      have hc : 4 * t * t = 4 * t2 := by rw [hmul]
      rw [ha, hb, hc]; dsimp only [t5]; omega
    have he5 : (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) * (2 * (t + 1)) =
        32 * ((t + 1) * (t + 1) * ((t + 1) * (t + 1)) * (t + 1)) := by
      let u := t + 1
      have h22 : 2 * u * (2 * u) = 4 * (u * u) := by
        rw [hmulr, hmul, ← Int.mul_assoc 2 2]; rfl
      have h42 : 4 * (u * u) * (2 * u) = 8 * (u * u * u) := by
        rw [hmulr, hmul, ← Int.mul_assoc 2 4]; rfl
      have h82 : 8 * (u * u * u) * (2 * u) = 16 * (u * u * (u * u)) := by
        rw [hmulr, hmul, ← Int.mul_assoc 2 8, Int.mul_assoc (u * u) u u]; rfl
      have h162 : 16 * (u * u * (u * u)) * (2 * u) = 32 * (u * u * (u * u) * u) := by
        rw [hmulr, hmul, ← Int.mul_assoc 2 16]; rfl
      rw [h22, h42, h82, h162]
    have ho2 : (2 * t + 1) * (2 * t + 1) = 4 * t2 + 4 * t + 1 := by
      simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have hc : 2 * t * (2 * t) = 4 * t2 := by
        rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 2]; rfl
      rw [hc]; omega
    have ho3 : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) = 8 * t3 + 12 * t2 + 6 * t + 1 := by
      rw [ho2]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have ha : 4 * t2 * (2 * t) = 8 * t3 := by rw [hmulr, hmul, ← Int.mul_assoc 2 4]; rfl
      have hb : 4 * t * (2 * t) = 8 * t2 := by
        rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 4]; rfl
      rw [ha, hb]; omega
    have ho4 : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) =
        16 * t4 + 32 * t3 + 24 * t2 + 8 * t + 1 := by
      rw [ho3]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have ha : 8 * t3 * (2 * t) = 16 * t4 := by
        rw [hmulr, hmul, p31, ← Int.mul_assoc 2 8]; rfl
      have hb : 12 * t2 * (2 * t) = 24 * t3 := by rw [hmulr, hmul, ← Int.mul_assoc 2 12]; rfl
      have hc : 6 * t * (2 * t) = 12 * t2 := by
        rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 6]; rfl
      rw [ha, hb, hc]; omega
    have ho5 : (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) * (2 * t + 1) =
        32 * t5 + 80 * t4 + 80 * t3 + 40 * t2 + 10 * t + 1 := by
      rw [ho4]; simp only [Int.add_mul, Int.mul_add, Int.one_mul, Int.mul_one]
      have ha : 16 * t4 * (2 * t) = 32 * t5 := by rw [hmulr, hmul, ← Int.mul_assoc 2 16]; rfl
      have hb : 32 * t3 * (2 * t) = 64 * t4 := by
        rw [hmulr, hmul, p31, ← Int.mul_assoc 2 32]; rfl
      have hc : 24 * t2 * (2 * t) = 48 * t3 := by rw [hmulr, hmul, ← Int.mul_assoc 2 24]; rfl
      have hd : 8 * t * (2 * t) = 16 * t2 := by
        rw [hmulr, hmul]; dsimp only [t2]; rw [← Int.mul_assoc 2 8]; rfl
      rw [ha, hb, hc, hd]; omega
    rw [he5, ho5, hp5, hp4, hp2]
    dsimp only [t5, t4, t3, t2, t] at ih ⊢
    omega

-- 164. Mādhava–Nīlakaṇṭha — Quartic-Denominator Rational Acceleration Telescope ∑ 18/(k(k+1)(k+2)(k+3)) = 1 - 6/((n+1)(n+2)(n+3))
def qTel13 : Nat → Int × Int
  | 0 => (0, 6)
  | n + 1 =>
    let r := qTel13 n
    let k : Int := (n : Int)
    let d : Int := (k + 1) * (k + 2) * (k + 3) * (k + 4)
    (r.1 * d + 18 * r.2, r.2 * d)

theorem kerala_madhava_quartic_reciprocal_telescope (n : Nat) :
    let m : Int := (n : Int)
    let r := qTel13 n
    (m + 1) * (m + 2) * (m + 3) * r.1 + 6 * r.2 =
      (m + 1) * (m + 2) * (m + 3) * r.2 := by
  induction n with
  | zero => decide
  | succ k ih =>
    dsimp only at ih ⊢
    let t : Int := (k : Int)
    have hs : ((k + 1 : Nat) : Int) = t + 1 := by omega
    let a := (qTel13 k).1
    let b := (qTel13 k).2
    let p := (t + 1) * (t + 2) * (t + 3)
    let q := (t + 2) * (t + 3) * (t + 4)
    let d := p * (t + 4)
    have hstep1 : (qTel13 (k + 1)).1 = a * d + 18 * b := rfl
    have hstep2 : (qTel13 (k + 1)).2 = b * d := rfl
    have hqeq : (((k + 1 : Nat) : Int) + 1) * (((k + 1 : Nat) : Int) + 2) * (((k + 1 : Nat) : Int) + 3) = q := by
      rw [hs]; dsimp only [q]
      have h1 : t + 1 + 1 = t + 2 := by omega
      have h2 : t + 1 + 2 = t + 3 := by omega
      have h3 : t + 1 + 3 = t + 4 := by omega
      rw [h1, h2, h3]
    have hd_q : d = (t + 1) * q := by
      dsimp only [d, p, q]; simp only [Int.mul_assoc]
    rw [hqeq, hstep1, hstep2]
    have hpa : p * a = p * b - 6 * b := by dsimp only [p, a, b, t]; omega
    have hqad : q * (a * d) = q * (t + 4) * (p * a) := by
      dsimp only [d]
      rw [Int.mul_comm a (p * (t + 4)), Int.mul_assoc p (t + 4) a,
          Int.mul_comm (t + 4) a, ← Int.mul_assoc p a (t + 4),
          Int.mul_comm (p * a) (t + 4), ← Int.mul_assoc q (t + 4) (p * a)]
    have hqbd : q * (b * d) = q * (t + 4) * (p * b) := by
      dsimp only [d]
      rw [Int.mul_comm b (p * (t + 4)), Int.mul_assoc p (t + 4) b,
          Int.mul_comm (t + 4) b, ← Int.mul_assoc p b (t + 4),
          Int.mul_comm (p * b) (t + 4), ← Int.mul_assoc q (t + 4) (p * b)]
    have h6bd : 6 * (b * d) = 6 * (t + 1) * (q * b) := by
      rw [hd_q, Int.mul_comm b ((t + 1) * q), Int.mul_assoc (t + 1) q b, ← Int.mul_assoc 6 (t + 1) (q * b)]
    have hq18 : q * (18 * b) = 18 * (q * b) := by
      rw [← Int.mul_assoc, Int.mul_comm q 18, Int.mul_assoc]
    have hq46 : q * (t + 4) * (6 * b) = 6 * (t + 4) * (q * b) := by
      rw [Int.mul_comm q (t + 4), Int.mul_assoc (t + 4) q (6 * b),
          ← Int.mul_assoc q 6 b, Int.mul_comm q 6, Int.mul_assoc 6 q b,
          ← Int.mul_assoc (t + 4) 6 (q * b), Int.mul_comm (t + 4) 6]
    rw [Int.mul_add, hqad, hpa, Int.mul_sub, hqbd, hq18, h6bd, hq46]
    have hcancel : 6 * (t + 1) * (q * b) + 18 * (q * b) = 6 * (t + 4) * (q * b) := by
      rw [← Int.add_mul]
      have : 6 * (t + 1) + 18 = 6 * (t + 4) := by omega
      rw [this]
    omega

-- 165. Parameśvara (c. 1430 CE) & Bhāskara II (Līlāvatī) — Cyclic-Quadrilateral Tri-Cosine Area & Circumradius Master Law
theorem bhaskara2_paramesvara_cyclic_circumradius_identity
    (a b c d e f R K : Int)
    (hptol : e * f = a * c + b * d)
    (hratio : e * (a * b + c * d) = f * (a * d + b * c))
    (hcirc : 4 * R * K = e * (a * b + c * d)) :
    let K16 := (a + b + c - d) * (a + b - c + d) * (a - b + c + d) * (-a + b + c + d)
    4 * ((a * b + c * d) * (a * b + c * d)) -
      (a * a + b * b - c * c - d * d) * (a * a + b * b - c * c - d * d) = K16 ∧
    4 * ((a * d + b * c) * (a * d + b * c)) -
      (a * a + d * d - b * b - c * c) * (a * a + d * d - b * b - c * c) = K16 ∧
    16 * R * R * K * K = (a * b + c * d) * (a * c + b * d) * (a * d + b * c) := by
  intro K16
  have hdiffsq : ∀ u v : Int, (2 * u) * (2 * u) - v * v = (2 * u + v) * (2 * u - v) := by
    intro u v
    simp only [Int.add_mul, Int.mul_add, Int.mul_sub, Int.sub_mul]
    rw [Int.mul_comm v (2 * u)]; omega
  have h4sq : ∀ u : Int, 4 * (u * u) = (2 * u) * (2 * u) := by
    intro u
    rw [Int.mul_assoc 2 u, ← Int.mul_assoc u 2 u, Int.mul_comm u 2,
        Int.mul_assoc 2 u u, ← Int.mul_assoc 2 2]; rfl
  have hcos : ∀ p q r s : Int,
      4 * ((p * q + r * s) * (p * q + r * s)) -
        (p * p + q * q - r * r - s * s) * (p * p + q * q - r * r - s * s) =
      (p + q + r - s) * (p + q - r + s) * (p - q + r + s) * (-p + q + r + s) := by
    intro p q r s
    rw [h4sq, hdiffsq]
    have hf1 : 2 * (p * q + r * s) + (p * p + q * q - r * r - s * s) =
        (p + q) * (p + q) - (r - s) * (r - s) := by
      simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
      rw [Int.mul_comm q p, Int.mul_comm s r]; omega
    have hf2 : 2 * (p * q + r * s) - (p * p + q * q - r * r - s * s) =
        (r + s) * (r + s) - (p - q) * (p - q) := by
      simp only [Int.add_mul, Int.mul_add, Int.sub_mul, Int.mul_sub]
      rw [Int.mul_comm q p, Int.mul_comm s r]; omega
    have hd : ∀ x y : Int, x * x - y * y = (x + y) * (x - y) := by
      intro x y; simp only [Int.add_mul, Int.mul_add, Int.mul_sub, Int.sub_mul]
      rw [Int.mul_comm y x]; omega
    rw [hf1, hf2, hd (p + q) (r - s), hd (r + s) (p - q)]
    have t1 : (p + q) + (r - s) = p + q + r - s := by omega
    have t2 : (p + q) - (r - s) = p + q - r + s := by omega
    have t3 : (r + s) + (p - q) = p - q + r + s := by omega
    have t4 : (r + s) - (p - q) = -p + q + r + s := by omega
    rw [t1, t2, t3, t4, ← Int.mul_assoc]
  refine ⟨hcos a b c d, ?_, ?_⟩
  · have h2 := hcos a d b c
    have ha : (a + d + b - c) = (a + b - c + d) := by omega
    have hb : (a + d - b + c) = (a - b + c + d) := by omega
    have hc : (a - d + b + c) = (a + b + c - d) := by omega
    have hd : (-a + d + b + c) = (-a + b + c + d) := by omega
    rw [ha, hb, hc, hd] at h2
    rw [h2]; dsimp only [K16]
    rw [Int.mul_comm ((a + b - c + d) * (a - b + c + d)) (a + b + c - d),
        ← Int.mul_assoc (a + b + c - d) (a + b - c + d) (a - b + c + d)]
  · have h16 : 16 * R * R * K * K = (4 * R * K) * (4 * R * K) := by
      have hRK : (4 * R * K) * (4 * R * K) = 4 * 4 * (R * R) * (K * K) := by
        have h1 : 4 * R * K * (4 * R * K) = (4 * R) * (4 * R) * (K * K) := by
          rw [Int.mul_assoc (4 * R) K, ← Int.mul_assoc K (4 * R) K,
              Int.mul_comm K (4 * R), Int.mul_assoc (4 * R) K K,
              ← Int.mul_assoc (4 * R) (4 * R) (K * K)]
        have h2 : (4 * R) * (4 * R) = 4 * 4 * (R * R) := by
          rw [Int.mul_assoc 4 R, ← Int.mul_assoc R 4 R, Int.mul_comm R 4,
              Int.mul_assoc 4 R R, ← Int.mul_assoc 4 4 (R * R)]
        rw [h1, h2]
      rw [hRK]
      have h44 : (4 : Int) * 4 = 16 := rfl
      rw [h44]
      simp only [Int.mul_assoc]
    rw [h16, hcirc]
    calc
      e * (a * b + c * d) * (e * (a * b + c * d))
          = (e * (a * b + c * d)) * e * (a * b + c * d) := by rw [← Int.mul_assoc]
      _   = (f * (a * d + b * c)) * e * (a * b + c * d) := by rw [hratio]
      _   = (e * f) * (a * d + b * c) * (a * b + c * d) := by
            rw [Int.mul_comm (f * (a * d + b * c)) e, ← Int.mul_assoc e f (a * d + b * c)]
      _   = (a * c + b * d) * (a * d + b * c) * (a * b + c * d) := by rw [hptol]
      _   = (a * b + c * d) * (a * c + b * d) * (a * d + b * c) := by
            rw [Int.mul_comm ((a * c + b * d) * (a * d + b * c)) (a * b + c * d),
                ← Int.mul_assoc (a * b + c * d)]

end BhashyaSci.Wave13
