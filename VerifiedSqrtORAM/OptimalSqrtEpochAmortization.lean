import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Zahur, Wang, and Chan (EUROCRYPT 2016): an epoch of length `T` that pays a
shuffle of scale `s²` has amortized cost `T + s² / T`. That quantity is at
least `2 s`, and the bound is attained when the epoch length equals `s`.
-/

namespace VerifiedSqrtORAM.OptimalSqrtEpochAmortization

/-- The squared gap `(T - s)²` divided by a positive period stays nonnegative. -/
lemma sq_div_period_nonneg (T s : ℝ) (hT : 0 < T) :
    0 ≤ (T - s) ^ 2 / T :=
  div_nonneg (sq_nonneg (T - s)) (le_of_lt hT)

/-- Algebraic form of the AM-GM gap: `(T - s)² / T = T + s² / T - 2 s`. -/
lemma epoch_cost_gap_identity (T s : ℝ) (hT : 0 < T) :
    (T - s) ^ 2 / T = T + s ^ 2 / T - 2 * s := by
  field_simp [ne_of_gt hT]
  ring

/-- Amortized epoch cost is minimized at the shuffle scale: `T + s² / T ≥ 2 s`
for every positive period `T`, with equality when `T = s`. -/
theorem epoch_amortized_cost_minimized_at_sqrt_shuffle_cost
    (T s : ℝ) (hT : 0 < T) :
    2 * s ≤ T + s ^ 2 / T ∧ (T = s → T + s ^ 2 / T = 2 * s) := by
  constructor
  · have hgap : 0 ≤ (T - s) ^ 2 / T := sq_div_period_nonneg T s hT
    have hid : (T - s) ^ 2 / T = T + s ^ 2 / T - 2 * s :=
      epoch_cost_gap_identity T s hT
    nlinarith
  · intro hEq
    subst hEq
    field_simp [ne_of_gt hT]
    ring

end VerifiedSqrtORAM.OptimalSqrtEpochAmortization
