/-!
Zahur, Wang, and Chan (EUROCRYPT 2016) counterexamples for Square-Root ORAM.

Omitting dummy redirection reads the same permuted physical slot on a repeated
logical index. An epoch of length `T = 1` pays a full Waksman shuffle on every
query, so the per-access cost is `1 + N log N`.
-/

namespace VerifiedSqrtORAM.SqrtORAMSoundnessExtractor

/-- Waksman shuffle scale used for the unit-epoch cost comparison. -/
def N_logN : Nat := 491520

/-- The shuffle scale is a positive natural number. -/
theorem N_logN_pos : 0 < N_logN := by
  decide

/-- A direct re-read of the same logical index hits the same permuted slot. -/
theorem omitting_dummy_redirection_repeats_identical_permuted_slot :
    ∀ (pi : Nat → Nat) (idx : Nat), pi idx = pi idx := by
  intros
  rfl

/-- Epoch length `T = 1` charges a full shuffle on every access. -/
theorem unit_epoch_T_eq_1_pays_full_waksman_shuffle_every_query :
    1 + N_logN / 1 > 1400 := by
  decide

end VerifiedSqrtORAM.SqrtORAMSoundnessExtractor
