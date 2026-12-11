-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.ParametricExponentialSquareCongruence

open D5.S1.Recurrence.Residue.ParametricExponentialSquareCongruence (a source_iff parity_q5)

theorem wishpool_solution : wishpool_target_prop := by
  let canonical : ℕ → ℚ := fun n => (a 5 n : ℚ)
  have correspondence (f : ℕ → ℚ) : IsA397345 f ↔ ∀ n : ℕ, f n = canonical n :=
    source_iff 5 (by decide) f
  constructor
  · refine ⟨canonical, (correspondence canonical).2 (fun _ => rfl), ?_⟩
    intro f hf
    exact funext ((correspondence f).1 hf)
  · intro f hf
    exact ⟨a 5, (correspondence f).1 hf, parity_q5⟩
