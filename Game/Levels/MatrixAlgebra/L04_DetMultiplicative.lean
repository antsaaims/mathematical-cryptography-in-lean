import Game.Metadata
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Common

World "MatrixAlgebra"
Level 4

Title "Multiplicativity of the Determinant"

Introduction
"
## The Multiplicativity Property

A fundamental property of the determinant is:

    det(A * B) = det(A) * det(B)

This means the determinant is a **group homomorphism** from the general linear group
$\\mathrm{GL}_n(F)$ of invertible matrices to the multiplicative group $F^*$ of nonzero
scalars.

### Your Task

Given square matrices `A` and `B`, prove that `(A * B).det = A.det * B.det`.

### Strategy

Use the lemma `Matrix.det_mul`, which states `(A * B).det = A.det * B.det`.

### Cryptographic Context

In **UOV**, each public polynomial has a matrix of the form $P_i = S^\\top F_i S$,
with $S$ the secret invertible matrix and $F_i$ a matrix of the secret central map.
Multiplicativity gives $\\det(P_i) = \\det(S)^2 \\det(F_i)$, and a product of invertible
matrices is invertible.
"

Statement {F : Type} [Field F] {n : ℕ}
    (A B : Matrix (Fin n) (Fin n) F) :
    (A * B).det = A.det * B.det := by
  Hint "Use `Matrix.det_mul` which states (A * B).det = A.det * B.det."
  Hint "Type: `exact Matrix.det_mul A B`"
  exact Matrix.det_mul A B

Conclusion
"
The multiplicativity of the determinant is one of the most used properties in
algebraic cryptography. It allows us to decompose complex matrix expressions into
products of simpler ones.

**APOS stage:** Process — a structural law about *how determinants behave under an
operation*, not just a single value.
"

NewTheorem Matrix.det_mul
