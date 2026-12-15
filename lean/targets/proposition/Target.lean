import Mathlib

def wishpool_target_prop : Prop := (
∀ k : ℕ, 2 ≤ k →
  let g : ℕ → ℝ := fun n =>
    ((sSup {v : ℕ | ∃ a : Fin k → ℕ,
      (Finset.prod Finset.univ (fun i => Nat.factorial (a i))) ∣ Nat.factorial n ∧
        v = Finset.sum Finset.univ a - n} : ℕ) : ℝ)
  ∃ c : ℝ,
    IsGLB {C : ℝ | Filter.Eventually (fun n : ℕ =>
      g n < C * Real.log (n : ℝ)) Filter.atTop} c ∧
    ∀ ε : ℝ, 0 < ε →
      Filter.Tendsto (fun x : ℕ =>
        let good := (Finset.Ico 1 x).filter (fun n =>
          |g n - c * Real.log (x : ℝ)| ≤ ε * Real.log (x : ℝ))
        (good.card : ℝ) / (x : ℝ))
        Filter.atTop (nhds (1 : ℝ))
)
