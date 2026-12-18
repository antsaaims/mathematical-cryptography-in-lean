import Game.Metadata
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.Common

World "MinRank"
Level 7

Title "Capstone: Scaling Keeps a Singular Matrix Singular"

Introduction
"
## Capstone: Solutions Only Matter Up to Scaling

For two square matrices and target rank $n - 1$, the MinRank problem seeks
$\\lambda_1, \\lambda_2$, not both zero, such that $\\det(\\lambda_1 A + \\lambda_2 B) = 0$.

This capstone uses how the determinant **scales** (Level 3):

$$
\\det(cA) = c^n \\det(A)
$$

When $\\det(A) = 0$ (i.e., $A$ is already singular), then $\\det(cA) = 0$ for any
scalar $c$: being singular does not depend on scaling.

### Your Task

Prove: if `A.det = 0`, then `(c • A).det = 0`.

### Strategy

1. Use `Matrix.det_smul` to rewrite `(c • A).det` as `c ^ n * A.det`.
2. Rewrite `A.det` to `0` using the hypothesis `h`.
3. Simplify `c ^ n * 0` to `0` using `mul_zero`.
"

Statement {F : Type} [Field F] {n : ℕ}
    (c : F) (A : Matrix (Fin n) (Fin n) F)
    (h : A.det = 0) :
    (c • A).det = 0 := by
  Hint "Step 1: Rewrite det(c • A) = c^Fintype.card (Fin n) * det(A). Type: `rw [Matrix.det_smul]`"
  rw [Matrix.det_smul]
  Hint "Step 2: Substitute det(A) = 0 using hypothesis h. Type: `rw [h]`"
  rw [h]
  Hint "Step 3: Simplify c^n * 0 to 0. Type: `rw [mul_zero]`"
  rw [mul_zero]

Conclusion
"
**Congratulations!** You have completed the MinRank World!

You just proved that if a matrix $A$ is singular ($\\det(A) = 0$), then any
scalar multiple $cA$ is also singular. This is why MinRank solutions only
matter up to scaling: an attacker can fix one $\\lambda_i = 1$ and lose nothing
essential.

Here is how MinRank becomes an attack. As UOV World shows in detail (no need to
have played it), a multivariate scheme's central map is, per output
coordinate, a quadratic map built from a bilinear map — in coordinates, a
matrix (`B.toQuadraticMap x = B x x`). A public key made of `m` such
quadratic forms therefore comes with `m` matrices, `M_1, ..., M_m`, one per
output coordinate. For schemes built like **HFE** (Hidden Field Equations),
the *secret* structure forces some linear combination
$\\lambda_1 M_1 + \\dots + \\lambda_m M_m$ of those matrices (with coefficients in a
larger field) to have unusually low rank — an accident that would essentially
never happen for $m$ genuinely random matrices.

**MinRank attacks** search for exactly that combination:
- The attacker searches for $\\lambda_i$ making $\\sum_i \\lambda_i M_i$ have rank at most
  $r$, far below full rank.
- Finding it recovers information about the secret structure the scheme
  was trying to hide.
- The vanishing of minors becomes a polynomial condition in the $\\lambda_i$,
  turning key recovery into solving a system of polynomial equations.

Both sources behind this world agree on this precise mechanism
independently: Ding and Petzoldt's survey describes MinRank as searching
for 'a linear combination of the quadratic forms... of low rank,' and
Varjabedian's 2026 thesis (Ch. 3.2.1, 'Key recovery attacks with MinRank')
gives the same account for HFE specifically — and adds a striking
historical note: one particular MinRank variant ('MinRank S') wasn't found
until years after the schemes it attacks were already designed, a result
the thesis itself highlights as surprising. In 2021, a MinRank attack by
Tao, Petzoldt and Ding showed that GeMSS, an HFE-based alternate candidate in
NIST's third round, fell short of its claimed security levels; GeMSS was not
selected.

## What This World Covered

You have formalized the algebra MinRank attacks start from — how
determinants scale, so that scaling a singular matrix keeps it singular —
and, in Levels 4 and 5, the concrete determinant-of-a-submatrix mechanics the
Minors model builds on. MinRank World stands on Matrix Algebra World alone; if
you reached this Conclusion without playing UOV World, that's by design —
they're independent tracks, not a sequence.

**MinRank World is complete.** If UOV World and the Public-Key Exam are
also done, the **Final Exam** is unlocked, and revisits tools from across
the course. If not, those are worth
finishing before this course is genuinely done.

**APOS stage:** Schema — the scaling law from Level 3, combined with
singularity, into the fact that MinRank solutions only matter up to scaling.
"

NewTheorem MulZeroClass.mul_zero
