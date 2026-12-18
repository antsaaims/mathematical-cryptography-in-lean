import Game.Metadata
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Common

World "MinRank"
Level 2

Title "Zero Scalar Gives Zero Determinant"

Introduction
"
## Singular Combinations

In MinRank, we seek $\\lambda_i$ such that $\\sum_i \\lambda_i M_i$ has low rank.
The extreme case is rank 0, meaning the combination is the zero matrix.

If `c = 0`, then `c • A = 0` (the zero matrix), and
`(c • A).det = (0 : Matrix _ _ F).det = 0`.

### Your Task

Prove that if `c = 0`, then `(c • A).det = 0`.

### Strategy

1. Rewrite the hypothesis `h : c = 0` into the goal.
2. Simplify `0 • A` to `0`.
3. Use `Matrix.det_zero` to show the determinant of `0` is `0` — this needs the matrix to be
   nonempty (a 0x0 matrix has determinant 1, not 0, by convention), which
   is exactly what the `[NeZero n]` requirement below supplies.
"

Statement {F : Type} [Field F] {n : ℕ} [NeZero n]
    (c : F) (A : Matrix (Fin n) (Fin n) F)
    (h : c = 0) :
    (c • A).det = 0 := by
  Hint "Substitute c with 0 using `h`. Type: `rw [h]`"
  rw [h]
  Hint "Simplify 0 • A to 0. Type: `rw [zero_smul]`"
  rw [zero_smul]
  Hint "Use `simp` to show det(0) = 0. Type: `simp [Matrix.det_zero]`"
  simp [Matrix.det_zero]

Conclusion
"
When all coefficients are zero, the linear combination is the zero matrix — which
has determinant zero and rank zero. This is the trivial combination, which MinRank
excludes (\"not all zero\"). The interesting challenge is finding non-trivial
$\\lambda_i$ that produce low rank.

**APOS stage:** Action — a short, explicit chain of mechanical steps.
"

NewTheorem Matrix.det_zero
