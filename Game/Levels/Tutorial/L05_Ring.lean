import Game.Metadata
import Mathlib.Tactic.Common
import Mathlib.Tactic.Ring

World "Tutorial"
Level 5

Title "Polynomial Identities with ring"

Introduction
"
## The `ring` Tactic

The **`ring`** tactic proves **polynomial identities in commutative (semi)rings**
automatically. If your goal is a polynomial equation that is true purely by the
axioms of commutative rings (associativity, commutativity, distributivity), `ring`
can close it.

### Example

The identity `(a + b)^2 = a^2 + 2*a*b + b^2` holds in any commutative ring.
So does `(a - b) * (a + b) = a^2 - b^2`.

### Your Task

Prove that for any elements `a b` of a commutative ring, `(a + b)^2 = a^2 + 2*a*b + b^2`.
The goal says `[CommSemiring R]`: `R` is any number system with a commutative
addition and multiplication, such as `ℕ` or the integers mod `n`.

### Why This Matters for Cryptography

Multivariate cryptographic schemes such as **UOV** and **HFE**, which you will meet
in UOV and MinRank World, are built on systems of quadratic equations over finite
fields. Identities like this one are how their polynomials are expanded, and `ring`
verifies them automatically.
"

Statement {R : Type} [CommSemiring R] (a b : R) :
    (a + b)^2 = a^2 + 2*a*b + b^2 := by
  Hint "The `ring` tactic proves this polynomial identity automatically. Type: `ring`"
  ring

Conclusion
"
The `ring` tactic is one of the most useful tools in cryptographic proofs. It handles
the polynomial algebra of commutative rings for you.

In the next worlds, `ring` does the algebra in the proofs about the Caesar cipher,
the one-time pad and RSA.

**APOS stage:** Process — `ring` interiorizes the entire family of polynomial
manipulations into one automated routine, rather than a sequence of individual
rewrites.
"

NewTactic ring
