import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.PowerSeries.WellKnown

open PowerSeries
open scoped BigOperators

/-- View an integral power series as a rational Laurent series. -/
noncomputable def hannaA380066Embed : PowerSeries ℤ →+* LaurentSeries ℚ :=
  (HahnSeries.ofPowerSeries ℤ ℚ).comp (PowerSeries.map (Int.castRingHom ℚ))

/-- The bilateral summand for exponent parameter c, specialized to 1 below. -/
noncomputable def hannaA380066LaurentTerm (c : ℕ) (A : PowerSeries ℤ) (j : ℤ) :
    LaurentSeries ℚ :=
  let x := hannaA380066Embed X
  let B := hannaA380066Embed A
  x ^ j * B ^ j * (B ^ j + x) ^ ((c : ℤ) * j - 1) *
    (x ^ j + B) ^ ((c : ℤ) * j - 1)

/-- A normalized solution satisfies the equation in every coefficient window. -/
def hannaA380066IsGF (A : PowerSeries ℤ) : Prop :=
  constantCoeff A = 1 ∧
    ∀ N K : ℕ, N ≤ K →
      (∑ j ∈ Finset.Icc (-(K : ℤ)) K, (hannaA380066LaurentTerm 1 A j).coeff (N : ℤ)) =
        if N = 0 then (1 / 2 : ℚ) else 0

/-- Hanna's OEIS A380066 congruence with existence of a normalized solution. -/
def wishpool_target_prop : Prop :=
  (∃ A, hannaA380066IsGF A) ∧
    ∀ A, hannaA380066IsGF A → ∀ n : ℕ, 0 < n → coeff n A % 4 = 2
