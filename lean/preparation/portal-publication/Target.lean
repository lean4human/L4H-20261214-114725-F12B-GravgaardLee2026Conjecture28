import Mathlib

open Filter Set
open scoped Topology

/-- The first `n` digits of a regular continued fraction with integer part zero. -/
private noncomputable def finiteRegularCF : (ℕ → ℕ) → ℕ → ℝ
  | _, 0 => 0
  | a, n + 1 => ((a 0 : ℝ) + finiteRegularCF (fun j => a (j + 1)) n)⁻¹

/-- The union of the limits of regular continued fractions with bounded digits. -/
private def limitDigitUnion : Set ℝ :=
  ⋃ k : ℕ, {x : ℝ | ∃ a : ℕ → ℕ, (∀ n, 1 ≤ a n ∧ a n ≤ k) ∧
    Tendsto (finiteRegularCF a) atTop (𝓝 x)}

/-- Gravgaard and Lee, Conjecture 2.8, arXiv:2506.12513v2. -/
def wishpool_target_prop : Prop :=
  ∀ r : ℝ, ∃ x ∈ limitDigitUnion, ∃ y ∈ Icc 0 1 \ limitDigitUnion,
    ∃ m : ℤ, x + y = r + (m : ℝ)
