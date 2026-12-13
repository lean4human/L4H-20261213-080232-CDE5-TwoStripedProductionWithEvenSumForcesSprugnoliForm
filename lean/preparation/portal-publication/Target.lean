import Mathlib

open scoped BigOperators

universe u

def wishpool_target_prop : Prop :=
  ∀ (K : Type u) [Field K] (M : ℕ → ℕ → K) (A B Z : PowerSeries K),
    (∀ n j, n < j → M n j = 0) →
    (∃ N : ℕ → ℕ → K, ∀ n j,
      (∑ i ∈ Finset.range (n + 1), M n i * N i j) = (if n = j then 1 else 0)) →
    (∀ n j, M (n + 1) j =
      ∑ i ∈ Finset.range (n + 1), M n i *
        (if j = 0 then PowerSeries.coeff i Z
         else if i + 1 < j then 0
         else PowerSeries.coeff (i + 1 - j) (if j % 2 = 1 then A else B))) →
    (∀ r : ℕ, PowerSeries.coeff (2 * r + 1) (A + B) = 0) →
    ∃ g f₁ f₂ : PowerSeries K,
      g.constantCoeff ≠ 0 ∧
      f₁.constantCoeff = 0 ∧ PowerSeries.coeff 1 f₁ ≠ 0 ∧
      f₂.constantCoeff = 0 ∧ PowerSeries.coeff 1 f₂ ≠ 0 ∧
      (∀ r : ℕ, PowerSeries.coeff (2 * r) f₂ = 0) ∧
      (∀ n m, M n (2 * m) =
        PowerSeries.coeff n (g * ((PowerSeries.X : PowerSeries K) * f₂) ^ m)) ∧
      (∀ n m, M n (2 * m + 1) =
        PowerSeries.coeff n (g * f₁ * ((PowerSeries.X : PowerSeries K) * f₂) ^ m))
