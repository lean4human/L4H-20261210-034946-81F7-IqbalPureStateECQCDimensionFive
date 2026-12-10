import Mathlib

open Matrix
open scoped BigOperators CStarAlgebra ComplexOrder Matrix MatrixOrder

/-- Columns of the six bases in Iqbal, arXiv:2509.08286v2, pp. 22–23. -/
noncomputable def IqbalECQC.bases (i : Fin 6) (a x : ZMod 5) : ℂ :=
  if i = 1 then (Pi.single a (1 : ℂ) : ZMod 5 → ℂ) x else
    ZMod.stdAddChar (((if i = 0 then 0 else (i.val - 1 : ℕ)) : ZMod 5) * x^2 + a*x) /
      (Real.sqrt 5 : ℂ)

/-- Both parties measure in the indicated column basis. -/
noncomputable def IqbalECQC.jointLaw (i : Fin 6) (ψ : ZMod 5 × ZMod 5 → ℂ)
    (ab : ZMod 5 × ZMod 5) : ℝ :=
  Complex.normSq
    (∑ xy, star (IqbalECQC.bases i ab.1 xy.1) * star (IqbalECQC.bases i ab.2 xy.2) * ψ xy)

/-- Classical mutual information in nats. -/
noncomputable def IqbalECQC.classicalMI (p : ZMod 5 × ZMod 5 → ℝ) : ℝ :=
  ∑ ab : ZMod 5 × ZMod 5,
    p ab * Real.log (p ab / ((∑ b : ZMod 5, p (ab.1, b)) * (∑ a : ZMod 5, p (a, ab.2))))

/-- Von Neumann entropy in nats via the positive matrix functional calculus. -/
noncomputable def IqbalECQC.entropy {n : Type*} [Fintype n] [DecidableEq n]
    (ρ : CStarMatrix n n ℂ) : ℝ :=
  -(Matrix.trace (ρ * CFC.log ρ)).re

/-- Quantum mutual information of the pure density matrix and its partial traces, in nats. -/
noncomputable def IqbalECQC.quantumMI (ψ : ZMod 5 × ZMod 5 → ℂ) : ℝ :=
  let ρ := vecMulVec ψ (star ψ)
  let ρA : Matrix (ZMod 5) (ZMod 5) ℂ := fun a c => ∑ b, ρ (a, b) (c, b)
  let ρB : Matrix (ZMod 5) (ZMod 5) ℂ := fun b d => ∑ a, ρ (a, b) (a, d)
  IqbalECQC.entropy (CStarMatrix.ofMatrix ρA) +
    IqbalECQC.entropy (CStarMatrix.ofMatrix ρB) -
    IqbalECQC.entropy (CStarMatrix.ofMatrix ρ)

/-- Equation (6) for all normalized pure states with the six fixed bases in dimension five. -/
def wishpool_target_prop : Prop :=
  ∀ (ψ : ZMod 5 × ZMod 5 → ℂ) (_hψ : star ψ ⬝ᵥ ψ = 1),
    sInf {r : ℝ | ∃ S : Finset (Fin 6), S.card = 5 ∧
      r = ∑ i ∈ S, IqbalECQC.classicalMI (IqbalECQC.jointLaw i ψ) / Real.log 2} ≤
    IqbalECQC.quantumMI ψ / Real.log 2
