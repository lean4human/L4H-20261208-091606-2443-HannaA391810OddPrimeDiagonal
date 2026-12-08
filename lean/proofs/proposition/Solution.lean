-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.ArithSums.HannaLaurentDivisorFormula

open scoped BigOperators
open D5.S3.ArithSums.HannaLaurentRowSums
open D5.S3.ArithSums.HannaLaurentDivisorFormula

theorem wishpool_solution : wishpool_target_prop := by
  intro p hp ho
  have coefficient := (divisor_formula p hp.pos).2.1 p hp.pos
  have sign : (-1 : ℚ) ^ (p - 1) = 1 := by
    rw [neg_one_pow_eq_pow_mod_two, show (p - 1) % 2 = 0 by
      have := Nat.odd_iff.mp ho
      omega, pow_zero]
  rw [hp.divisors, Finset.filter_true_of_mem (fun h hh => by
    simp only [Finset.mem_insert, Finset.mem_singleton] at hh
    rcases hh with rfl | rfl
    · exact hp.one_lt.le
    · exact le_rfl),
    Finset.sum_insert (by simpa [eq_comm] using hp.ne_one), Finset.sum_singleton] at coefficient
  simpa [series, HahnSeries.SummableFamily.coeff_hsum, family,
    HahnSeries.SummableFamily.coe_mk, summand, z, Nat.div_self hp.pos, sign, one_add_one_eq_two] using coefficient
