import Mathlib.Algebra.Ring.Parity
import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.Substitution

/-- The exponent in the defining ordinary generating series of OEIS A397345. -/
noncomputable def a397345Exponent (f : ℕ → ℚ) : PowerSeries ℚ :=
  PowerSeries.mk fun n =>
    if n = 0 then 0 else if n = 1 then 1 else
      (((5 : ℤ) : ℚ) * (n : ℚ) ^ 2 - 1) * f n / (((5 : ℤ) : ℚ) * (n : ℚ) ^ 2)

/-- A rational coefficient sequence satisfying the OEIS equation. -/
def IsA397345 (f : ℕ → ℚ) : Prop :=
  PowerSeries.mk f = (PowerSeries.exp ℚ).subst (a397345Exponent f)

/-- The first conjecture under COMMENTS in OEIS A397345. -/
def wishpool_target_prop : Prop :=
  (∃! f : ℕ → ℚ, IsA397345 f) ∧
    ∀ f : ℕ → ℚ, IsA397345 f →
      ∃ a : ℕ → ℤ, (∀ n : ℕ, f n = (a n : ℚ)) ∧
        ∀ n : ℕ, Odd (a n) ↔ ∃ k : ℕ, n + 1 = 2 ^ k
