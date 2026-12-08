import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.Data.Nat.Prime.Defs

open scoped BigOperators

/-- OEIS A391810 COMMENT (C.10), with the formal Laurent expansion at zero. -/
def wishpool_target_prop : Prop :=
  let monomial (j : ℤ) : LaurentSeries ℚ := HahnSeries.single j 1
  let T (n k : ℕ) : ℚ :=
    ∑ᶠ j : ℤ, (monomial j * (1 - monomial j) ^ ((n : ℤ) + j)).coeff (-(k : ℤ))
  ∀ p : ℕ, Nat.Prime p → Odd p → T p p = 2
