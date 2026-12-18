import Game.Metadata
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Tactic.Common

World "UOV"
Level 4

Title "Composition Is Associative"

Introduction
"
## Composition in UOV

The UOV public key is $P = F \\circ S$, where:
- $S : \\mathbb{F}_q^n \\to \\mathbb{F}_q^n$ is a secret linear map.
- $F : \\mathbb{F}_q^n \\to \\mathbb{F}_q^o$ is the (quadratic) central map.

The correctness of signing requires that if $\\sigma = S^{-1}(o, v)$ and
$F(o, v) = y$, then $P(\\sigma) = y$.

This follows from: $P(\\sigma) = F(S(\\sigma)) = F(o, v) = y$.

### Your Task

Before the quadratic case, prove a warm-up fact about composition: if `f`, `g` and
`h` are linear maps, then `(h.comp g).comp f = h.comp (g.comp f)` — composition is
associative.

### Strategy

Use `LinearMap.comp_assoc`.
"

Statement {R : Type} [CommRing R] {M N P Q : Type}
    [AddCommGroup M] [Module R M]
    [AddCommGroup N] [Module R N]
    [AddCommGroup P] [Module R P]
    [AddCommGroup Q] [Module R Q]
    (f : M →ₗ[R] N) (g : N →ₗ[R] P) (h : P →ₗ[R] Q) :
    (h.comp g).comp f = h.comp (g.comp f) := by
  Hint "Composition of linear maps is associative: rewrite with `LinearMap.comp_assoc`. Type: `rw [LinearMap.comp_assoc]`"
  rw [LinearMap.comp_assoc]

Conclusion
"
Associativity of composition means the order of grouping doesn't matter.
In UOV, the public key $P = F \\circ S$ involves composing
maps, and associativity guarantees we can regroup compositions as needed.

**APOS stage:** Process — a structural law about *how composition behaves*, not
just one computation.
"

NewTheorem LinearMap.comp_assoc
