import Mathlib.Data.Nat.Find
import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
Analytic radius loss in a bilinear Duhamel series.

Here d is the remaining radius margin, and F n d bounds the norm
of degree n divided by t^n. The input inequality allows any smaller
margin for each factor in the integrand. No bound on F at d = 0 is needed.
-/
namespace KineticSeries

noncomputable def ratio (n : ℕ) : ℝ := 1 - 1 / (2 * (n + 1 : ℝ))

theorem ratio_bounds (n : ℕ) :
    0 < ratio n ∧ ratio n < 1 ∧ 1 / 2 ≤ (ratio n) ^ n := by
  have hp : 0 < 2 * (n + 1 : ℝ) := by positivity
  have ha : 1 / (2 * (n + 1 : ℝ)) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ hp (by norm_num : (0:ℝ) < 2)]
    linarith [Nat.cast_nonneg (α := ℝ) n]
  have hb : (n : ℝ) * (1 / (2 * (n + 1 : ℝ))) ≤ 1 / 2 := by
    rw [← mul_div_assoc, div_le_div_iff₀ hp (by norm_num : (0:ℝ) < 2)]
    linarith
  unfold ratio
  refine ⟨by linarith, sub_lt_self _ (by positivity), ?_⟩
  rw [sub_eq_add_neg]
  apply le_trans _ (one_add_mul_le_pow (by linarith) n)
  linarith

/-- Compensation between the time integral and the radius loss. -/
theorem radius_cost (n : ℕ) (d : ℝ) (hd : 0 < d) :
    d ^ (n + 1) ≤ 4 * (((n : ℝ) + 1) * (d - ratio n * d)) * (ratio n * d) ^ n := by
  have h : ((n : ℝ) + 1) * (d - ratio n * d) = d / 2 := by
    unfold ratio
    field_simp
    ring
  rw [h, mul_pow, pow_succ]
  nlinarith only [mul_le_mul_of_nonneg_right (ratio_bounds n).2.2
    (show 0 ≤ d ^ n * d by positivity)]

/-- A convolution bound with an independently chosen radius at each vertex. -/
theorem analytic_bound (F : ℕ → ℝ → ℝ) (M C D : ℝ) (hM : 0 ≤ M) (hC : 0 ≤ C)
    (pos : ∀ n d, 0 < d → d ≤ D → 0 ≤ F n d)
    (init : ∀ d, 0 < d → d ≤ D → F 0 d ≤ M)
    (step : ∀ (n : ℕ) (d h : ℝ), 0 < h → h < d → d ≤ D →
      ((n : ℝ) + 1) * (d - h) * F (n + 1) d ≤
        C * ∑ i : Fin (n + 1), F i.val h * F (n - i.val) h)
    (n : ℕ) (d : ℝ) (hd : 0 < d) (hD : d ≤ D) :
    d ^ n * F n d ≤ M * (4 * C * M) ^ n * (catalan n : ℝ) := by
  induction n using Nat.caseStrongRecOn generalizing d with
  | zero => simpa using init d hd hD
  | ind n ih =>
    let h := ratio n * d
    have hp : 0 < h := mul_pos (ratio_bounds n).1 hd
    have hl : h < d := mul_lt_of_lt_one_left hd (ratio_bounds n).2.1
    have hu := hl.le.trans hD
    have piece (i : Fin (n + 1)) :
        h ^ n * (F i.val h * F (n - i.val) h) ≤
          M ^ 2 * (4 * C * M) ^ n * ((catalan i.val : ℝ) * catalan (n - i.val)) := by
      have hi := ih i.val i.is_le h hp hu
      have hj := ih (n - i.val) (Nat.sub_le _ _) h hp hu
      have eqpow (a : ℝ) : a ^ n = a ^ i.val * a ^ (n - i.val) := by
        rw [← pow_add, Nat.add_sub_of_le i.is_le]
      rw [eqpow h, eqpow (4 * C * M)]
      convert mul_le_mul hi hj (mul_nonneg (pow_nonneg hp.le _) (pos _ h hp hu))
        (by positivity) using 1 <;> ring
    calc
      _ ≤ 4 * (((n : ℝ) + 1) * (d - h)) * h ^ n * F (n + 1) d :=
        mul_le_mul_of_nonneg_right (radius_cost n d hd) (pos _ d hd hD)
      _ = 4 * h ^ n * (((n : ℝ) + 1) * (d - h) * F (n + 1) d) := by ring
      _ ≤ 4 * h ^ n * (C * ∑ i : Fin (n + 1), F i.val h * F (n - i.val) h) :=
        mul_le_mul_of_nonneg_left (step n d h hp hl hD) (by positivity)
      _ = 4 * C * ∑ i : Fin (n + 1), h ^ n * (F i.val h * F (n - i.val) h) := by
        rw [← Finset.mul_sum]
        ring
      _ ≤ 4 * C * ∑ i : Fin (n + 1), M ^ 2 * (4 * C * M) ^ n *
          ((catalan i.val : ℝ) * catalan (n - i.val)) :=
        mul_le_mul_of_nonneg_left (Finset.sum_le_sum (fun i _ => piece i)) (by positivity)
      _ = _ := by
        rw [← Finset.mul_sum, catalan_succ, Nat.cast_sum, pow_succ (4 * C * M) n]
        simp only [Nat.cast_mul]
        ring

theorem geometric_bound (M C x : ℝ) (hM : 0 ≤ M) (hC : 0 ≤ C) (n : ℕ)
    (h : x ≤ M * (4 * C * M) ^ n * (catalan n : ℝ)) :
    x ≤ M * (16 * C * M) ^ n := by
  have hc : catalan n ≤ 4 ^ n := by
    rw [catalan_eq_centralBinom_div]
    exact (Nat.div_le_self _ _).trans (Nat.centralBinom_le_four_pow n)
  have hr : (catalan n : ℝ) ≤ 4 ^ n := by exact_mod_cast hc
  refine h.trans ((mul_le_mul_of_nonneg_left hr (show 0 ≤ M * (4 * C * M) ^ n by positivity)).trans ?_)
  rw [mul_assoc, ← mul_pow, show 4 * C * M * 4 = 16 * C * M by ring]

#print axioms ratio_bounds
#print axioms radius_cost
#print axioms analytic_bound
#print axioms geometric_bound
end KineticSeries

namespace KineticSeries

/-- Choose a single nondecreasing cutoff schedule.
    The auxiliary predicate can encode arbitrary dilution and preparation
    conditions. Index j denotes the (j+1)-st cutoff and k the (k+1)-st marginal.
    The error is the variation norm, already maximized over the time interval. -/
theorem simultaneous_cutoff (ok : ℕ → ℕ → Prop) (err : ℕ → ℕ → ℕ → ℝ)
    (fixedRange : ∀ j, ∃ N, ∀ n ≥ N, ok n j ∧
      ∀ k ≤ j, err n j k ≤ 1 / ((j : ℝ) + 1)) :
    ∃ b : ℕ → ℕ, Monotone b ∧ ∀ j, ∃ N, ∀ n ≥ N,
      j ≤ b n ∧ ok n (b n) ∧ ∀ k ≤ j, err n (b n) k ≤ 1 / ((j : ℝ) + 1) := by
  classical
  let good (n j : ℕ) := ∀ m ≥ n, ok m j ∧ ∀ k ≤ j, err m j k ≤ 1 / ((j : ℝ) + 1)
  let b (n : ℕ) := Nat.findGreatest (good n) n
  refine ⟨b, ?_, ?_⟩
  · intro n m hnm
    exact Nat.findGreatest_mono (P := good n) (Q := good m)
      (fun _ hg i hi => hg i (hnm.trans hi)) hnm
  · intro j
    obtain ⟨N, hN⟩ := fixedRange j
    refine ⟨max j N, ?_⟩
    intro n hn
    have hj : j ≤ n := (le_max_left _ _).trans hn
    have hgood : good n j := fun m hm => hN m (((le_max_right _ _).trans hn).trans hm)
    have hjb : j ≤ b n := Nat.le_findGreatest hj hgood
    have last : good n (b n) := Nat.findGreatest_spec hj hgood
    obtain ⟨hok, hbound⟩ := last n (le_refl _)
    refine ⟨hjb, hok, ?_⟩
    intro k hk
    refine (hbound k (hk.trans hjb)).trans ?_
    exact one_div_le_one_div_of_le (by positivity)
      (add_le_add_left (Nat.cast_le.mpr hjb) _)

#print axioms simultaneous_cutoff
end KineticSeries
