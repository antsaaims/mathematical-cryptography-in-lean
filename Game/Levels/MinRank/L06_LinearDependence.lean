import Game.Metadata
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Defs
import Mathlib.Tactic.Common

World "MinRank"
Level 6

Title "Transpose of a Sum"

Introduction
"
## Manipulating Linear Combinations

In MinRank attacks, we frequently manipulate expressions like
$M = \\sum_i \\lambda_i M_i$ and need to relate properties of $M$ to properties of
$M^\\top$ (its transpose).

Key facts: $\\operatorname{rank}(M) = \\operatorname{rank}(M^\\top)$, and
$\\big(\\sum_i \\lambda_i M_i\\big)^\\top = \\sum_i \\lambda_i M_i^\\top$. This level proves the
first step of the second: the transpose of a sum.

### Your Task

Prove that the transpose of `A + B` equals `Aᵀ + Bᵀ`.

### Strategy

Use `Matrix.transpose_add`.
"

Statement {F : Type} [Field F] {m n : ℕ}
    (A B : Matrix (Fin m) (Fin n) F) :
    Matrix.transpose (A + B) = Matrix.transpose A + Matrix.transpose B := by
  Hint "The transpose of a sum is the sum of transposes."
  Hint "Type: `exact Matrix.transpose_add A B`"
  exact Matrix.transpose_add A B

Conclusion
"
The transpose distributes over addition — together with the same fact for scalar
multiples, this is why linear combinations of transposes equal transposes of
linear combinations, a tool used when manipulating matrix expressions in MinRank
attacks.

Combined with `Matrix.transpose_mul` (from the Matrix Algebra world), you can now
handle transposes of sums and of products.

**APOS stage:** Object — transpose is treated as a structural operation that
distributes over linear combinations, not a one-off computation.
"

NewTheorem Matrix.transpose_add
