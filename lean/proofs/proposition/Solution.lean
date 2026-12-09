-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Thermal.MetrotropyHalfErgotropyRefutation

open scoped BigOperators ComplexOrder Matrix
open D5.S3.Quantum.Thermal.MetrotropyHalfErgotropyRefutation
  (measured metrotropy ergotropy)
open D5.S3.Quantum.Entanglement.GHZMeasureBiseparableBound (expect)
open D5.S3.Quantum.Decoherence.DephasingTwoClassicalityBlockRefutation (measurementProjector)
open D5.S3.Quantum.PureState.PureStateHandshake (rankOneDensity)
open D5.S3.Quantum.QuantumChannels.OutputMaximalCoherenceTensorizationRefutation (krausApply)

private theorem halfErgotropyMeasuredEq {d : ℕ} (U : Matrix.unitaryGroup (Fin d) ℂ)
    (ρ : Matrix (Fin d) (Fin d) ℂ) :
    measured U ρ = HalfErgotropyProblem.measured U ρ := by
  change krausApply (measurementProjector U) ρ = ∑ k : Fin d,
    HalfErgotropyProblem.projector U k * ρ * HalfErgotropyProblem.projector U k
  simp only [krausApply,
    D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf.MatrixMap.of_kraus,
    LinearMap.sum_apply, LinearMap.coe_mk, AddHom.coe_mk]
  apply Finset.sum_congr rfl
  intro k _
  simp only [measurementProjector, rankOneDensity, Matrix.conjTranspose_vecMulVec,
    star_star, HalfErgotropyProblem.projector]

private theorem halfErgotropyMetrotropyEq {d : ℕ} (H ρ : Matrix (Fin d) (Fin d) ℂ) :
    metrotropy H ρ = HalfErgotropyProblem.metrotropy H ρ := by
  simp only [metrotropy, HalfErgotropyProblem.metrotropy, halfErgotropyMeasuredEq,
    expect, HalfErgotropyProblem.energy]

private theorem halfErgotropyErgotropyEq {d : ℕ} (H ρ : Matrix (Fin d) (Fin d) ℂ) :
    ergotropy H ρ = HalfErgotropyProblem.ergotropy H ρ := by
  rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Thermal.MetrotropyHalfErgotropyRefutation.result
  change ∀ (d : ℕ) (H ρ : Matrix (Fin d) (Fin d) ℂ),
    H.IsHermitian → (ρ.PosSemidef ∧ ρ.trace = 1) → H * ρ ≠ ρ * H →
      metrotropy H ρ ≤ ergotropy H ρ / 2
  intro d H ρ hH hρ hcomm
  rw [halfErgotropyMetrotropyEq, halfErgotropyErgotropyEq]
  exact h d H ρ hH hρ hcomm
