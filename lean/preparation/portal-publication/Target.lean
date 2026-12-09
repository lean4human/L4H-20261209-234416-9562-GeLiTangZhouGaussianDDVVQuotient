import Mathlib

open Matrix MeasureTheory ProbabilityTheory WithLp
open scoped Matrix.Norms.Frobenius Quaternion

private abbrev DDVVUpperPair (α : Type*) [LinearOrder α] := {p : α × α // p.1 < p.2}

private abbrev DDVVCoordinate (α κ : Type*) [LinearOrder α] := α ⊕ (DDVVUpperPair α × κ)

private noncomputable def ddvvOffDiagonalUnit {α A : Type*} [DecidableEq α]
    [NormedDivisionRing A] [NormedAlgebra ℝ A] [StarRing A]
    (i j : α) (q : A) : Matrix α α A :=
  (Real.sqrt 2)⁻¹ • (Matrix.single i j q + Matrix.single j i (star q))

private noncomputable def ddvvCoordinateUnit {α κ A : Type*} [LinearOrder α]
    [NormedDivisionRing A] [NormedAlgebra ℝ A] [StarRing A]
    (q : κ → A) : DDVVCoordinate α κ → Matrix α α A
  | .inl i => Matrix.single i i 1
  | .inr (e, k) => ddvvOffDiagonalUnit e.val.1 e.val.2 (q k)

/-- One self-adjoint matrix from the joint orthonormal coordinates of the sample. -/
private noncomputable def ddvvGaussianSample {α ρ κ A : Type*}
    [Fintype α] [LinearOrder α] [Fintype κ]
    [NormedDivisionRing A] [NormedAlgebra ℝ A] [StarRing A]
    (q : κ → A) (z : EuclideanSpace ℝ (ρ × DDVVCoordinate α κ)) (r : ρ) :
    Matrix α α A :=
  ∑ a, z (r, a) • ddvvCoordinateUnit q a

/-- The sum is over ordered pairs. Lean's division convention gives zero at the zero family. -/
private noncomputable def ddvvGaussianQuotient {α ρ A : Type*}
    [Fintype α] [Fintype ρ] [NormedDivisionRing A] (B : ρ → Matrix α α A) : ℝ :=
  (∑ r, ∑ s, ‖B r * B s - B s * B r‖^2) / (∑ r, ‖B r‖^2)^2

private noncomputable def ddvvRealBasis : OrthonormalBasis (Fin 1) ℝ ℝ :=
  OrthonormalBasis.ofRepr ((OrthonormalBasis.singleton (Fin 1) ℝ).repr)

private noncomputable def ddvvComplexBasis : OrthonormalBasis (Fin 2) ℝ ℂ :=
  OrthonormalBasis.ofRepr Complex.orthonormalBasisOneI.repr

private noncomputable def ddvvQuaternionBasis : OrthonormalBasis (Fin 4) ℝ ℍ[ℝ] :=
  OrthonormalBasis.ofRepr Quaternion.linearIsometryEquivTuple

private def ddvvScalarBlock (q : ℍ[ℝ]) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![⟨q.re, q.imI⟩, ⟨q.imJ, q.imK⟩;
     ⟨-q.imJ, q.imK⟩, ⟨q.re, -q.imI⟩]

private def ddvvComplexRepresentation {α : Type*} (M : Matrix α α ℍ[ℝ]) :
    Matrix (Fin 2 × α) (Fin 2 × α) ℂ :=
  Matrix.of (fun i j => ddvvScalarBlock (M i.2 j.2) i.1 j.1)

/-- The DDVV quotient expectation for GOE, GUE and both Frobenius conventions for GSE. -/
def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ) [NeZero n] [NeZero m] (σ : ℝ), 0 < σ →
    ((∫ z : EuclideanSpace ℝ (Fin m × DDVVCoordinate (Fin n) (Fin 1)),
        ddvvGaussianQuotient (ddvvGaussianSample ddvvRealBasis (σ • z)) ∂(stdGaussian _)) =
      (let d : ℝ := n + n.choose 2
       (n : ℝ) * (m - 1) * (d - 1) / (d * (m * d + 2)))) ∧
    ((∫ z : EuclideanSpace ℝ (Fin m × DDVVCoordinate (Fin n) (Fin 2)),
        ddvvGaussianQuotient (ddvvGaussianSample ddvvComplexBasis (σ • z)) ∂(stdGaussian _)) =
      (let d : ℝ := n + 2 * n.choose 2
       2 * (n : ℝ) * (m - 1) * (d - 1) / (d * (m * d + 2)))) ∧
    ((∫ z : EuclideanSpace ℝ (Fin m × DDVVCoordinate (Fin n) (Fin 4)),
        ddvvGaussianQuotient (ddvvGaussianSample ddvvQuaternionBasis (σ • z)) ∂(stdGaussian _)) =
      (let d : ℝ := n + 4 * n.choose 2
       4 * (n : ℝ) * (m - 1) * (d - 1) / (d * (m * d + 2)))) ∧
    ((∫ z : EuclideanSpace ℝ (Fin m × DDVVCoordinate (Fin n) (Fin 4)),
        ddvvGaussianQuotient (fun r =>
          ddvvComplexRepresentation (ddvvGaussianSample ddvvQuaternionBasis (σ • z) r))
          ∂(stdGaussian _)) =
      (let d : ℝ := n + 4 * n.choose 2
       2 * (n : ℝ) * (m - 1) * (d - 1) / (d * (m * d + 2))))
