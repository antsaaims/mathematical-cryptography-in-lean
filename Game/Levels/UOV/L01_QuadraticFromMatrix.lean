import Game.Metadata
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.Tactic.Common

World "UOV"
Level 1

Title "A Quadratic Map Is a Bilinear Map, Applied to Itself"

Introduction
"
## What 'Quadratic' Actually Means

UOV's central map `F` is described as 'quadratic' — but so far in this
course, the maps on vectors and matrices you've met (such as Matrix
Algebra's transposes) have been *linear*. Quadratic is different, and
Mathlib makes the difference precise: a quadratic map `Q` comes from a
**bilinear** map `B : M →ₗ[R] M →ₗ[R] N` (a matrix, in coordinates) by
plugging the *same* input into both of its slots: `Q x = B x x`.

This is also why a quadratic map is usually not a `LinearMap`: scaling `x`
by `a` scales `B x x` by `a²`, not by `a` (`B (a • x) (a • x) = a² • B x x`).
Over a field with more than two elements, that is not linear in general.

Reading the goal: a **module** over `R` (`[Module R M]`) is what a vector
space is called when the scalars `R` need not form a field; read it as
\"vector space over `R`\". `M →ₗ[R] N` is the type of `R`-linear maps from
`M` to `N`, met properly in the next level.

### Your Task

Prove that `B.toQuadraticMap`, evaluated at `x`, really does equal
`B x x`.

### Strategy

Mathlib already has this exact fact — it's essentially the definition.
"

Statement {R M N : Type} [CommSemiring R] [AddCommMonoid M] [Module R M]
    [AddCommMonoid N] [Module R N] (B : LinearMap.BilinMap R M N) (x : M) :
    B.toQuadraticMap x = B x x := by
  Hint "This is Mathlib's own defining fact about `toQuadraticMap`. Type: `exact LinearMap.BilinMap.toQuadraticMap_apply B x`"
  exact LinearMap.BilinMap.toQuadraticMap_apply B x

Conclusion
"
UOV's central map `F` is, underneath the oil-and-vinegar description, a
collection of these `B x x` expressions — one bilinear (matrix-representable)
form per output coordinate. MinRank attacks on related multivariate schemes,
such as Rainbow, search for a low-rank linear combination of the *symmetric*
matrices attached to such quadratic forms.

**APOS stage:** Action — a single defining fact, establishing the vocabulary
the rest of this world (and MinRank World) builds on.
"

NewDefinition LinearMap.BilinMap QuadraticMap
NewTheorem LinearMap.BilinMap.toQuadraticMap_apply
