import Mathlib.RingTheory.PowerSeries.Derivative

open scoped BigOperators

/-- Signed Stirling numbers of the first kind from the falling factorial. -/
noncomputable def matharA001724Stirling (N K : ℕ) : ℤ :=
  (∏ i ∈ Finset.range N, (Polynomial.X - Polynomial.C (i : ℤ)) : Polynomial ℤ).coeff K

/-- Crstici's formula for all terms of A001724. -/
noncomputable def matharA001724Sequence (n : ℕ) : ℤ :=
  ∑ k ∈ Finset.range (n + 1),
    (-1 : ℤ) ^ (n + k) * ((k + 4).choose 4 : ℤ) * (5 : ℤ) ^ k *
      matharA001724Stirling (n + 4) (k + 4)

/-- Ordinary formal power series for A001724 over the rationals. -/
noncomputable def matharA001724Ordinary : PowerSeries ℚ :=
  PowerSeries.mk (fun n => (matharA001724Sequence n : ℚ))

/-- Mathar's five-lag recurrence and the ordinary-series reading of D-finiteness. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, 5 ≤ n →
    matharA001724Sequence n + 5 * (-(n : ℤ) - 6) * matharA001724Sequence (n - 1) +
      5 * (2 * (n : ℤ)^2 + 22 * (n : ℤ) + 61) * matharA001724Sequence (n - 2) -
      5 * ((n : ℤ) + 5) * (2 * (n : ℤ)^2 + 20 * (n : ℤ) + 51) *
        matharA001724Sequence (n - 3) +
      (5 * (n : ℤ)^4 + 90 * (n : ℤ)^3 + 610 * (n : ℤ)^2 +
        1845 * (n : ℤ) + 2101) * matharA001724Sequence (n - 4) -
      ((n : ℤ) + 4)^5 * matharA001724Sequence (n - 5) = 0) ∧
  (∃ (r : ℕ) (p : ℕ → Polynomial ℚ),
    (∃ j : ℕ, j ≤ r ∧ p j ≠ 0) ∧
    (∑ j ∈ Finset.range (r + 1),
      (p j : PowerSeries ℚ) * (PowerSeries.derivative^[j]) matharA001724Ordinary) = 0)
