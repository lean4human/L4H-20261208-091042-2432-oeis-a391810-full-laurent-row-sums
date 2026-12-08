import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.HahnSeries.Summable

open scoped BigOperators

/-- The summand at integer index j, as a formal Laurent series at zero. -/
noncomputable def A391810.summand (n : ℕ) (j : ℤ) : LaurentSeries ℚ :=
  let monomial : LaurentSeries ℚ := HahnSeries.single j 1
  monomial * (1 - monomial) ^ ((n : ℤ) + j)

/-- The coefficient of x^(-k) in the bilateral sum, taken coefficientwise. -/
noncomputable def A391810.entry (n k : ℕ) : ℚ :=
  ∑ᶠ j : ℤ, (A391810.summand n j).coeff (-(k : ℤ))

/-- Formula (2) of OEIS A391810, with both endpoints included. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    ∑ k ∈ Finset.range (((n + 1) / 2) ^ 2 + 1), A391810.entry n k = 0
