import Mathlib

open scoped BigOperators ComplexOrder

abbrev WignerMaximum.BasisIndex (n : ℕ) := Fin n → Fin 2
abbrev WignerMaximum.QubitMatrix := Matrix (Fin 2) (Fin 2) ℂ
abbrev WignerMaximum.StateMatrix (n : ℕ) :=
  Matrix (WignerMaximum.BasisIndex n) (WignerMaximum.BasisIndex n) ℂ
abbrev WignerMaximum.PhasePoint := Fin 2 × Fin 2

open WignerMaximum (BasisIndex QubitMatrix StateMatrix PhasePoint)

def WignerMaximum.IsDensity {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ρ : Matrix ι ι ℂ) : Prop :=
  ρ.PosSemidef ∧ ρ.trace = 1

/-- Entries of an ordered tensor product in the computational basis. -/
noncomputable def WignerMaximum.tensor {n : ℕ} (factors : Fin n → QubitMatrix) : StateMatrix n :=
  fun x y => ∏ k : Fin n, factors k (x k) (y k)

def WignerMaximum.FullySeparable (n : ℕ) : Set (StateMatrix n) :=
  convexHull ℝ {ρ | ∃ factors : Fin n → QubitMatrix,
    (∀ k, WignerMaximum.IsDensity (factors k)) ∧ ρ = WignerMaximum.tensor factors}

inductive WignerMaximum.Pauli
  | I | X | Y | Z

def WignerMaximum.pauliX : QubitMatrix := !![0, 1; 1, 0]
def WignerMaximum.pauliZ : QubitMatrix := !![1, 0; 0, -1]

noncomputable def WignerMaximum.pauliMatrix : WignerMaximum.Pauli → QubitMatrix
  | .I => 1
  | .X => WignerMaximum.pauliX
  | .Y => Complex.I • (WignerMaximum.pauliX * WignerMaximum.pauliZ)
  | .Z => WignerMaximum.pauliZ

def WignerMaximum.pauliGroup (n : ℕ) : Set (StateMatrix n) :=
  {P | ∃ c ∈ ({1, -1, Complex.I, -Complex.I} : Set ℂ),
    ∃ word : Fin n → WignerMaximum.Pauli,
      P = c • WignerMaximum.tensor (fun k => WignerMaximum.pauliMatrix (word k))}

/-- Normalized projectors onto the common positive-one eigenlines. -/
def WignerMaximum.Stab (n : ℕ) : Set (StateMatrix n) :=
  {ρ | ∃ (S : Subgroup (Matrix.unitaryGroup (BasisIndex n) ℂ)) (ψ : BasisIndex n → ℂ),
    (∀ g : S, (g.val.val : StateMatrix n) ∈ WignerMaximum.pauliGroup n) ∧
    Nat.card S = 2 ^ n ∧
    (∀ g h : S, g * h = h * g) ∧
    (∑ i, ‖ψ i‖ ^ 2) = 1 ∧
    (∀ v : BasisIndex n → ℂ,
      (∀ g : S, Matrix.mulVec (g.val.val : StateMatrix n) v = v) ↔
        ∃ c : ℂ, v = c • ψ) ∧
    ρ = Matrix.vecMulVec ψ (star ψ)}

noncomputable def WignerMaximum.phasePoint (a : PhasePoint) : QubitMatrix :=
  (1 / 2 : ℂ) • (1 + ((-1 : ℂ) ^ (a.2 : ℕ)) • WignerMaximum.pauliMatrix .X +
    ((-1 : ℂ) ^ ((a.1 : ℕ) + (a.2 : ℕ))) • WignerMaximum.pauliMatrix .Y +
    ((-1 : ℂ) ^ (a.1 : ℕ)) • WignerMaximum.pauliMatrix .Z)

noncomputable def WignerMaximum.Wigner {n : ℕ} (ρ : StateMatrix n)
    (α : Fin n → PhasePoint) : ℝ :=
  (ρ * WignerMaximum.tensor (fun k => WignerMaximum.phasePoint (α k))).trace.re /
    (2 : ℝ) ^ n

def WignerMaximum.Wfree (n : ℕ) : Set ((Fin n → PhasePoint) → ℝ) :=
  convexHull ℝ (WignerMaximum.Wigner '' WignerMaximum.Stab n)

noncomputable def WignerMaximum.distance {n : ℕ} (ρ : StateMatrix n) : ℝ :=
  Metric.infDist (WithLp.toLp 1 (WignerMaximum.Wigner ρ))
    (WithLp.toLp 1 '' WignerMaximum.Wfree n)

noncomputable def WignerMaximum.separableBound (n : ℕ) : ℝ :=
  ((1 + Real.sqrt 3) / 2) ^ n - 1

/-- The existence question at a fixed qubit count. The two-qubit case is `ExceedsAt 2`. -/
def WignerMaximum.ExceedsAt (n : ℕ) : Prop :=
  ∃ ρ : StateMatrix n, WignerMaximum.IsDensity ρ ∧
    ρ ∉ WignerMaximum.FullySeparable n ∧
    WignerMaximum.separableBound n < WignerMaximum.distance ρ

/-- Dutta and Tushar, arXiv:2603.20792v4, §8.4(v), printed page 15. -/
def wishpool_target_prop : Prop :=
  ∃ n : ℕ, 2 ≤ n ∧ WignerMaximum.ExceedsAt n
