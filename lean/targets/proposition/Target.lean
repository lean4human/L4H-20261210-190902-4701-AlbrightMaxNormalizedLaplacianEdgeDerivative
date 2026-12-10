import Mathlib.Analysis.InnerProductSpace.Trace
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.LinearAlgebra.Eigenspace.Basic

open scoped BigOperators

/-- Add the same weight to both adjacency entries for the chosen vertex pair. -/
noncomputable def albrightParamAdj {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (x y : Fin n) (t : ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  G.adjMatrix ℝ + t • (Matrix.single x y 1 + Matrix.single y x 1)

/-- Normalize using the row sums of the weighted adjacency matrix as degrees. -/
noncomputable def albrightNormLap {n : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) :
    Matrix (Fin n) (Fin n) ℝ :=
  1 - Matrix.of fun i j => A i j / (Real.sqrt (∑ k, A i k) * Real.sqrt (∑ k, A j k))

/-- The full eigenspace at the unperturbed matrix. -/
noncomputable abbrev albrightEigenspace {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (x y : Fin n) (lam : ℝ) :=
  Module.End.eigenspace (albrightNormLap (albrightParamAdj G x y 0)).toEuclideanLin lam

/-- Equation (2.3) of arXiv:2211.01495v2 for a single pair. -/
noncomputable def albrightEdgeDerivative {n k : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (x y : Fin n) (lam : ℝ)
    (b : OrthonormalBasis (Fin k) ℝ (albrightEigenspace G x y lam)) : ℝ :=
  (∑ i,
    let u := WithLp.ofLp ((b i : albrightEigenspace G x y lam) : EuclideanSpace ℝ (Fin n))
    let uₓ := u x / Real.sqrt (G.degree x)
    let uᵧ := u y / Real.sqrt (G.degree y)
    (1 - lam) * (uₓ ^ 2 + uᵧ ^ 2) - 2 * uₓ * uᵧ) / k

/-- The possible derivative values for connected graphs and distinct vertex pairs. -/
def albrightDerivativeValues : Set ℝ :=
  {d | ∃ (n : ℕ) (G : SimpleGraph (Fin n)) (adj : DecidableRel G.Adj)
      (x y : Fin n) (lam : ℝ) (k : ℕ),
    2 ≤ n ∧ G.Connected ∧ x ≠ y ∧ 0 < k ∧
    ∃ b : OrthonormalBasis (Fin k) ℝ (@albrightEigenspace n G adj x y lam),
      @albrightEdgeDerivative n k G adj x y lam b = d}

/-- Conjecture 2.20. The value 1 belongs to the set and bounds it above. -/
def wishpool_target_prop : Prop :=
  IsGreatest albrightDerivativeValues 1
