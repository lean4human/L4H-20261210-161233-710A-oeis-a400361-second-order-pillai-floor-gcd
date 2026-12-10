import Mathlib

open Filter Topology Finset
open scoped BigOperators Asymptotics

/-- Pillai's gcd sum over the positive indices up to n. -/
def A400361Target.pillai (n : ℕ) : ℕ := ∑ k ∈ Icc 1 n, Nat.gcd k n

/-- The floor-gcd sum over the same indices. -/
def A400361Target.floorGcd (n : ℕ) : ℕ := ∑ k ∈ Icc 1 n, Nat.gcd n (n / k)

/-- The signed difference defining A400361. -/
def A400361Target.a (n : ℕ) : ℤ :=
  (A400361Target.pillai n : ℤ) - (A400361Target.floorGcd n : ℤ)

def A400361Target.S (N : ℕ) : ℝ := ∑ n ∈ Icc 1 N, (A400361Target.a n : ℝ)

noncomputable def A400361Target.realZeta (x : ℝ) : ℝ := (riemannZeta (x : ℂ)).re

noncomputable def A400361Target.realDigamma (x : ℝ) : ℝ :=
  deriv Real.Gamma x / Real.Gamma x

noncomputable def A400361Target.coefficientTerm (d : ℕ) : ℝ :=
  (Nat.totient d : ℝ) * (A400361Target.realDigamma (1 + 1 / (d : ℝ)) +
    Real.eulerMascheroniConstant) / (d : ℝ)^2

/-- The exact coefficient specified by the OEIS conjecture. -/
noncomputable def A400361Target.C : ℝ :=
  (3 / Real.pi^2) * (-1 / 2 + 2 * Real.eulerMascheroniConstant -
    6 * deriv A400361Target.realZeta 2 / Real.pi^2) - Real.pi^2 / 12 -
      (1 / 2) * ∑' j : ℕ, A400361Target.coefficientTerm (j + 1)

noncomputable def A400361Target.residual (N : ℕ) : ℝ :=
  A400361Target.S N - (3 / Real.pi^2) * (N : ℝ)^2 * Real.log N -
    A400361Target.C * (N : ℝ)^2

/-- Convergence of the coefficient series and the unrestricted little-o formula. -/
def wishpool_target_prop : Prop :=
  Summable (fun j : ℕ => A400361Target.coefficientTerm (j + 1)) ∧
    (fun N : ℕ => A400361Target.residual N) =o[atTop] (fun N : ℕ => (N : ℝ)^2)
