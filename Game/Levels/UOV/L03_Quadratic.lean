import Game.Metadata
import Mathlib.Tactic.Common
import Mathlib.Tactic.Ring

World "UOV"
Level 3

Title "Quadratic Form Identity"

Introduction
"
## Quadratic Forms

A **quadratic form** is a homogeneous polynomial of degree 2. In UOV, the central map
F consists of quadratic polynomials in the oil and vinegar variables.

A basic identity: for any $a, b$ in a commutative ring,

$$
(a + b)^2 = a^2 + 2ab + b^2
$$

### Your Task

Prove this identity using `ring`.

### Why This Matters

The UOV central map has the form:

$$
F_k(o, v) = \\sum_{i,j} \\alpha^{(k)}_{ij}\\, o_i v_j + \\sum_{i,j} \\beta^{(k)}_{ij}\\, v_i v_j
$$

Each component is a quadratic form. Notice there are no $o_i o_j$ terms: once the
vinegar values $v$ are fixed, each $F_k$ is linear in the oil values $o$, which is
why the signer can solve for them. Identities like the one above are how such
polynomials are expanded; the correctness proof itself (Level 8) uses only that
the public key is a composition.
"

Statement {R : Type} [CommRing R] (a b : R) :
    (a + b)^2 = a^2 + 2*a*b + b^2 := by
  Hint "The `ring` tactic proves this automatically. Type: `ring`"
  ring

Conclusion
"
The expansion of $(a+b)^2$ is the simplest non-trivial quadratic identity.
In UOV, the central map and public key are systems of such quadratic forms,
and `ring` can expand them.

**APOS stage:** Action — a single, direct computation.
"
