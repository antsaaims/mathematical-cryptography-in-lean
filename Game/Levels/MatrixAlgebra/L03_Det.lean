import Game.Metadata
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Common

World "MatrixAlgebra"
Level 3

Title "Determinant of the Identity"

Introduction
"
## Determinants

The **determinant** of a square matrix `A`, written `A.det` (or `Matrix.det A`),
is a scalar that encodes key geometric properties:

- `det(A) = 0` if and only if `A` is singular (non-invertible).
- `det(A * B) = det(A) * det(B)`.
- `det(I) = 1`.

In Mathlib, `Matrix.det` is defined for `Matrix (Fin n) (Fin n) F`.

### Your Task

Prove that the determinant of the identity matrix is `1`.

### Strategy

The lemma `Matrix.det_one` states `det(1) = 1`. Use `exact`.

### Cryptographic Context

In **MinRank**, we seek a linear combination of matrices of low rank. In the special
case of square matrices and target rank `n - 1`, that means a combination whose
determinant is zero (i.e., the combination is singular). Understanding that `det(I) = 1` establishes the
baseline: the identity is the farthest thing from singular.
"

Statement {F : Type} [Field F] {n : ℕ} :
    (1 : Matrix (Fin n) (Fin n) F).det = 1 := by
  Hint "The lemma `Matrix.det_one` gives det(1) = 1. Type: `exact Matrix.det_one`"
  exact Matrix.det_one

Conclusion
"
The determinant of the identity is 1 — the simplest non-trivial determinant fact.
In the MinRank problem, we search for combinations whose rank drops — for square
matrices, a determinant of 0 is the first sign of that.

**APOS stage:** Action — a single, direct application of a known fact.
"
NewDefinition Matrix.det
NewTheorem Matrix.det_one
