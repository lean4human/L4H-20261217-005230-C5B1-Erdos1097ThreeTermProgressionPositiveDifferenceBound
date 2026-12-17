import Mathlib

def wishpool_target_prop : Prop :=
  let positiveDifferences : Finset ℤ → Set ℤ := fun A =>
    {d : ℤ | 0 < d ∧ ∃ a ∈ A, ∃ b ∈ A, ∃ c ∈ A, b - a = d ∧ c - b = d}
  ∃ C > (0 : ℝ), ∀ A : Finset ℤ,
    ((positiveDifferences A).ncard : ℝ) ≤ C * (A.card : ℝ) ^ (3 / 2 : ℝ)
