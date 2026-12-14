-- trureturing-ref: 4180091953eec0634b66744bd54bc841433bfea5
import Target
import D5.S1.Depth.ContinuedFractions.GravgaardLeeZeroResidue

open Filter Set
open scoped Topology
open D5.S1.Depth.ContinuedFractions

private def boundedDigitCoverage (truncation : (ℕ → ℕ) → ℕ → ℝ) : Prop :=
  let digitUnion : Set ℝ :=
    ⋃ k : ℕ, {x : ℝ | ∃ a : ℕ → ℕ, (∀ n, 1 ≤ a n ∧ a n ≤ k) ∧
      Tendsto (truncation a) atTop (𝓝 x)}
  ∀ r : ℝ, ∃ x ∈ digitUnion, ∃ y ∈ Icc 0 1 \ digitUnion,
    ∃ m : ℤ, x + y = r + (m : ℝ)

private theorem coverage_of_truncation_equations {f g : (ℕ → ℕ) → ℕ → ℝ}
    (h : boundedDigitCoverage f)
    (f_zero : ∀ a, f a 0 = 0)
    (f_succ : ∀ a n, f a (n + 1) = ((a 0 : ℝ) + f (fun j => a (j + 1)) n)⁻¹)
    (g_zero : ∀ a, g a 0 = 0)
    (g_succ : ∀ a n, g a (n + 1) = ((a 0 : ℝ) + g (fun j => a (j + 1)) n)⁻¹) :
    boundedDigitCoverage g := by
  have hfg : f = g := by
    funext a n
    induction n generalizing a with
    | zero => exact (f_zero a).trans (g_zero a).symm
    | succ n ih => rw [f_succ, g_succ, ih (fun j => a (j + 1))]
  simpa only [hfg] using h

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply GravgaardLeeZeroResidue.result
  unfold wishpool_target_prop at h
  unfold GravgaardLeeZeroResidue.claim
  -- Infer both truncation functions from the two coverage propositions.
  change boundedDigitCoverage _ at h ⊢
  refine coverage_of_truncation_equations h ?_ ?_ ?_ ?_
  all_goals
    intros
    with_unfolding_all rfl
