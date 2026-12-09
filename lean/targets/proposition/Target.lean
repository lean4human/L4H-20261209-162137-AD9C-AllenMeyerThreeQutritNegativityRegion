import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder

open Classical in
/-- Trace norm, computed from the positive square root of the Gram matrix. -/
noncomputable def AllenMeyerQutrit.traceNorm {m n R : Type*}
    [Fintype m] [Fintype n] [RCLike R] (M : Matrix m n R) : ℝ :=
  RCLike.re (CFC.sqrt (Mᴴ * M)).trace

/-- Transpose the second tensor factor in the product basis. -/
def AllenMeyerQutrit.partialTranspose {A B : Type*}
    (ρ : Matrix (A × B) (A × B) ℂ) : Matrix (A × B) (A × B) ℂ :=
  fun p q => ρ (p.1, q.2) (q.1, p.2)

/-- Half of the Allen–Meyer negativity on a density matrix. -/
noncomputable def AllenMeyerQutrit.negativity {A B : Type}
    [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (ρ : Matrix (A × B) (A × B) ℂ) : ℝ :=
  (AllenMeyerQutrit.traceNorm (AllenMeyerQutrit.partialTranspose ρ) - 1) / 2

noncomputable def AllenMeyerQutrit.density {n : Type*}
    (ψ : n → ℂ) : Matrix n n ℂ :=
  vecMulVec ψ (star ψ)

noncomputable def AllenMeyerQutrit.partialTraceRight {A B : Type*} [Fintype B]
    (ρ : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun p q => ∑ b, ρ (p, b) (q, b)

noncomputable def AllenMeyerQutrit.pairAB (ψ : Fin 3 × Fin 3 × Fin 3 → ℂ) :
    Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  AllenMeyerQutrit.partialTraceRight
    (AllenMeyerQutrit.density (fun p : (Fin 3 × Fin 3) × Fin 3 =>
      ψ (p.1.1, p.1.2, p.2)))

noncomputable def AllenMeyerQutrit.pairAC (ψ : Fin 3 × Fin 3 × Fin 3 → ℂ) :
    Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  AllenMeyerQutrit.partialTraceRight
    (AllenMeyerQutrit.density (fun p : (Fin 3 × Fin 3) × Fin 3 =>
      ψ (p.1.1, p.2, p.1.2)))

/-- Coordinates are ordered AB, AC, A|BC. -/
noncomputable def AllenMeyerQutrit.negativityTriple
    (ψ : Fin 3 × Fin 3 × Fin 3 → ℂ) : ℝ × ℝ × ℝ :=
  (AllenMeyerQutrit.negativity (AllenMeyerQutrit.pairAB ψ),
    AllenMeyerQutrit.negativity (AllenMeyerQutrit.pairAC ψ),
    AllenMeyerQutrit.negativity (AllenMeyerQutrit.density ψ))

/-- Allen–Meyer Eq. (13) at local dimension three. -/
noncomputable def AllenMeyerQutrit.familyState (a b c d : ℝ) :
    Fin 3 × Fin 3 × Fin 3 → ℂ := fun p =>
  if p = (0, 0, 0) then (d : ℂ)
  else if p.1 ≠ 0 ∧ p.2.1 = 0 ∧ p.2.2 = p.1 then (a : ℂ)
  else if p.1 ≠ 0 ∧ p.2.1 = p.1 ∧ p.2.2 = 0 then (b : ℂ)
  else if p.1 ≠ 0 ∧ p.2.1 = p.1 ∧ p.2.2 = p.1 then (c : ℂ)
  else 0

/-- Every pure three-qutrit state's negativity triple is attained by Eq. (13). -/
def wishpool_target_prop : Prop :=
  ∀ ψ : Fin 3 × Fin 3 × Fin 3 → ℂ, ∑ i, Complex.normSq (ψ i) = 1 →
    ∃ a b c d : ℝ, 0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ 0 ≤ d ∧
      d ^ 2 + 2 * (a ^ 2 + b ^ 2 + c ^ 2) = 1 ∧
      AllenMeyerQutrit.negativityTriple (AllenMeyerQutrit.familyState a b c d) =
        AllenMeyerQutrit.negativityTriple ψ
