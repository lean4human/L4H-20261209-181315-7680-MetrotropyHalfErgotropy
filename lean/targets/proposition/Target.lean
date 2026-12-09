import Mathlib

open scoped BigOperators ComplexOrder Matrix

/-- Energy expectation of a state `ρ` with Hamiltonian `H`. -/
noncomputable def HalfErgotropyProblem.energy {d : ℕ}
    (H ρ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (H * ρ).trace.re

/-- The rank-one projector onto column `k` of a unitary. -/
noncomputable def HalfErgotropyProblem.projector {d : ℕ}
    (U : Matrix.unitaryGroup (Fin d) ℂ) (k : Fin d) : Matrix (Fin d) (Fin d) ℂ :=
  let column : Fin d → ℂ := fun i => U.val i k
  Matrix.vecMulVec column (star column)

/-- The state after the projective measurement, with its outcome discarded. -/
noncomputable def HalfErgotropyProblem.measured {d : ℕ}
    (U : Matrix.unitaryGroup (Fin d) ℂ) (ρ : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d) (Fin d) ℂ :=
  ∑ k : Fin d, HalfErgotropyProblem.projector U k * ρ * HalfErgotropyProblem.projector U k

/-- Maximum energy extractable by a complete rank-one projective measurement. -/
noncomputable def HalfErgotropyProblem.metrotropy {d : ℕ}
    (H ρ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  HalfErgotropyProblem.energy H ρ - sInf {e : ℝ | ∃ U : Matrix.unitaryGroup (Fin d) ℂ,
    e = HalfErgotropyProblem.energy H (HalfErgotropyProblem.measured U ρ)}

/-- Maximum energy extractable by a unitary operation. -/
noncomputable def HalfErgotropyProblem.ergotropy {d : ℕ}
    (H ρ : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  HalfErgotropyProblem.energy H ρ - sInf {e : ℝ | ∃ V : Matrix.unitaryGroup (Fin d) ℂ,
    e = HalfErgotropyProblem.energy H (V.val * ρ * V.val.conjTranspose)}

/-- The proposed half-ergotropy bound from arXiv:1905.10262v2, §3.1. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (H ρ : Matrix (Fin d) (Fin d) ℂ),
    H.IsHermitian → (ρ.PosSemidef ∧ ρ.trace = 1) → H * ρ ≠ ρ * H →
      HalfErgotropyProblem.metrotropy H ρ ≤ HalfErgotropyProblem.ergotropy H ρ / 2
