import Game.Metadata
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic.Common

World "MatrixAlgebra"
Level 8

Title "Capstone: Invertibility and the Determinant"

Introduction
"
## Capstone: Putting It All Together

You proved two facts about the identity matrix in this world that sound
unrelated: `det(1) = 1` (Level 3) and `rank(1) = n` (Level 7). They are not
a coincidence. This level formalizes one genuine link, over a field: a
square matrix is invertible exactly when its determinant is a unit
(nonzero) — `Matrix.isUnit_iff_isUnit_det`, applied below to the identity.
The second link, that a matrix is invertible exactly when it has full
rank, is equally real and standard, but this course states it as
background rather than proving it — so what you're about to formalize is
the invertible/determinant half of the three-way picture, not all of it.

### Cryptographic Significance

The **MinRank problem** asks: given matrices $M_1, \\dots, M_k$ and a target rank $r$,
find scalars $\\lambda_1, \\dots, \\lambda_k$ (not all zero) such that:

$$
\\operatorname{rank}\\Big(\\sum_i \\lambda_i M_i\\Big) \\le r
$$

Merely singular combinations are common; what is unusual, and what an attacker
looks for, is a combination whose rank is *far* below full. The invertible/singular
boundary you're about to formalize is the first step of that scale.

### Your Task

Prove that the identity matrix's determinant is a unit — i.e. transfer the
(trivial) fact that the identity matrix is itself invertible onto its
determinant.

### Strategy

`Matrix.isUnit_iff_isUnit_det` says a matrix is a unit exactly when its
determinant is. Apply it to the (already-known) fact that `1` is a unit. It is an
iff `h : P ↔ Q`, and `h.mp` is its left-to-right direction, `P → Q`.
"

Statement {F : Type} [Field F] {n : ℕ} :
    IsUnit (1 : Matrix (Fin n) (Fin n) F).det := by
  Hint "Transfer invertibility of the identity matrix onto its determinant. Type: `exact (Matrix.isUnit_iff_isUnit_det 1).mp isUnit_one`"
  exact (Matrix.isUnit_iff_isUnit_det 1).mp isUnit_one

Conclusion
"
Congratulations! You have completed the Matrix Algebra World.

You now understand matrices, determinants, transposes, rank, and submatrices —
the fundamental objects of algebraic cryptography. The invertible/unit-determinant
equivalence you just used (and the full-rank equivalence this course states but
doesn't prove) is where MinRank attacks start: they search for combinations that
are far from invertible, because their rank is very low.

Next: **MinRank World** unlocks now — it needs only this world. **UOV World**
unlocks once you have also finished the Secret Sharing Exam, so start that track
too if you haven't. MinRank World studies the problem behind attacks on related
multivariate schemes such as HFE and Rainbow.

**APOS stage:** Schema — the matrices and determinants of this world, brought
together in the invertible/determinant equivalence (the full-rank equivalence
remains stated, not formalized).
"

NewDefinition IsUnit
NewTheorem Matrix.isUnit_iff_isUnit_det isUnit_one
