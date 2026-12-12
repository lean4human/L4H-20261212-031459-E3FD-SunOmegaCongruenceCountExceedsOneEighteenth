import Mathlib

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, (73 : ℝ) ≤ x →
    let qualifying :=
      (Finset.Icc (1 : ℕ) ⌊x⌋₊).filter (fun (k : ℕ) =>
        (18 : ℤ) ∣ (k : ℤ) - (ArithmeticFunction.cardFactors k : ℤ))
    x / 18 < (qualifying.card : ℝ)
