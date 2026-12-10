import Mathlib

open Filter Matrix
open scoped Matrix Topology ENNReal

/-- The generator during the first third of the period in system (39). -/
noncomputable def BlssConjectureTwo.seasonOne (a b m : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![a - m, 0, 0; m, b, 0; 0, 0, b]

/-- The generator during the middle third of the period in system (39). -/
noncomputable def BlssConjectureTwo.seasonTwo (a b m : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![b, 0, m; 0, b, 0; 0, 0, a - m]

/-- The generator during the last third of the period in system (39). -/
noncomputable def BlssConjectureTwo.seasonThree (a b m : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![b, 0, 0; 0, a - m, 0; 0, m, b]

/-- The matrix advancing a column state by one period. -/
noncomputable def BlssConjectureTwo.monodromy (a b m T : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  NormedSpace.exp ((T / 3) • BlssConjectureTwo.seasonThree a b m) *
    NormedSpace.exp ((T / 3) • BlssConjectureTwo.seasonTwo a b m) *
    NormedSpace.exp ((T / 3) • BlssConjectureTwo.seasonOne a b m)

/-- The logarithm of the spectral radius over the complexes, divided by the period. -/
noncomputable def BlssConjectureTwo.growth (a b m T : ℝ) : ℝ :=
  Real.log (spectralRadius ℂ ((BlssConjectureTwo.monodromy a b m T).map (algebraMap ℝ ℂ))).toReal / T

/-- Conjecture 2 of arXiv:2407.07553v2. The real tails are eventually positive. -/
def wishpool_target_prop : Prop :=
  ∀ a b : ℝ, b ≤ a →
    (∀ T : ℝ, 0 < T → Tendsto (fun m => BlssConjectureTwo.growth a b m T) atTop (𝓝 b)) ∧
    (∀ m : ℝ, 0 < m → Tendsto (BlssConjectureTwo.growth a b m) atTop (𝓝 ((a + b - m) / 2)))
