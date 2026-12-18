import Game.Metadata
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Module.Equiv.Defs
import Mathlib.Tactic.Common

World "UOV"
Level 5

Title "Invertible Linear Maps"

Introduction
"
## Invertible Maps and UOV Signing

In UOV, the secret map $S$ must be **invertible** — otherwise, we cannot compute
$\\sigma = S^{-1}(o, v)$ during signing.

In Mathlib, a linear equivalence `M ≃ₗ[R] N` is a linear map with a two-sided
inverse. If `e : M ≃ₗ[R] N`, then `e.symm : N ≃ₗ[R] M` is the inverse,
and `e.toLinearMap` is the forward map.

Key property: `e.symm.toLinearMap.comp e.toLinearMap` equals `LinearMap.id`
(applying $S$ and then $S^{-1}$ gives the identity).

### Your Task

Prove that composing a linear equivalence with its inverse (in the correct order)
gives the identity.

### Strategy

Use `e.symm_comp`, newly unlocked in your inventory, which states exactly this.
"

Statement {R : Type} [CommRing R] {M N : Type}
    [AddCommGroup M] [Module R M]
    [AddCommGroup N] [Module R N]
    (e : M ≃ₗ[R] N) :
    e.symm.toLinearMap.comp e.toLinearMap = LinearMap.id := by
  Hint "Use `e.symm_comp`, which states that `e.symm.toLinearMap.comp e.toLinearMap` is `LinearMap.id`. Type: `exact e.symm_comp`"
  exact e.symm_comp

Conclusion
"
Invertibility is the key algebraic property that makes UOV signing possible.
$S^{-1}$ exists precisely because $S$ is a linear equivalence.

In the signing procedure, we compute $\\sigma = S^{-1}(o, v)$. You proved
$S^{-1} \\circ S = \\mathrm{id}$; signing needs the other order,
$S \\circ S^{-1} = \\mathrm{id}$, so that $S(\\sigma) = (o, v)$. That is Level 7.

**APOS stage:** Process — invertibility is a general property of a *class* of maps
(linear equivalences), not a one-off fact about a single map.
"
NewDefinition LinearEquiv
NewTheorem LinearEquiv.symm_comp
