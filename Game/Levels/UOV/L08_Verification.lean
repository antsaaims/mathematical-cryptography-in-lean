import Game.Metadata
import Mathlib.LinearAlgebra.QuadraticForm.Basic
import Mathlib.Algebra.Module.Equiv.Defs
import Mathlib.Tactic.Common

World "UOV"
Level 8

Title "UOV Verification Correctness"

Introduction
"
## Full UOV Correctness

We now combine every piece to prove the **UOV correctness theorem**:

**If** $\\sigma = S^{-1}(w)$ and $F(w) = y$,
**then** $P(\\sigma) = y$.

Proof:
1. $P(\\sigma) = (F \\circ S)(\\sigma) = F(S(\\sigma))$ (definition of composition).
2. $S(\\sigma) = S(S^{-1}(w)) = w$ (inverse property).
3. $F(w) = y$ (given).
4. Therefore $P(\\sigma) = y$.

### Your Task

Given:
- `e : M ≃ₗ[R] M` (the secret linear map S, as a linear equivalence)
- `F : QuadraticMap R M N` (the central quadratic map)
- `w : M` (the intermediate value (o, v))
- `hF : F w = y` (the central map gives the target)
- `y : N` (the target hash value)

Prove: `(F.comp e.toLinearMap) (e.symm w) = y`

This is: $P(\\sigma) = y$ where $\\sigma = S^{-1}(w)$ and $P = F \\circ S$.

### Strategy

1. Restate the goal with `show F (e (e.symm w)) = y`: by definition, applying
   `F.comp e.toLinearMap` means applying `e` and then `F`. (Rewriting with
   `QuadraticMap.comp_apply` instead leaves `e.toLinearMap` written around
   `e.symm w`, and the next step would not find its pattern.)
2. Rewrite `e (e.symm w)` to `w` using `e.apply_symm_apply`.
3. The goal becomes `F w = y`, which is exactly `hF`. Use `exact hF`.
"

Statement {R M N : Type} [CommRing R]
    [AddCommGroup M] [Module R M]
    [AddCommGroup N] [Module R N]
    (e : M ≃ₗ[R] M) (F : QuadraticMap R M N)
    (w : M) (y : N) (hF : F w = y) :
    (F.comp e.toLinearMap) (e.symm w) = y := by
  Hint "Step 1: Unfold composition, now for a quadratic map. Type: `show F (e (e.symm w)) = y`"
  show F (e (e.symm w)) = y
  Hint "Step 2: Simplify e (e.symm w) to w. Type: `rw [e.apply_symm_apply]`"
  rw [e.apply_symm_apply]
  Hint "Step 3: The goal is now F w = y, which is hF. Type: `exact hF`"
  exact hF

Conclusion
"
You have proved the UOV correctness theorem: if the signer produces
$\\sigma = S^{-1}(w)$ where $F(w) = y$, then the verifier always accepts because
$P(\\sigma) = y$.

This works for any quadratic $F$ once the signer has $w$. Finding $w$ — fixing
the vinegar values and solving the linear system for the oil values, which the
missing oil × oil terms make possible — is the step this course describes but
does not formalize. The full scheme also hashes the message to get $y$.

Three levels remain: QR-UOV's quotient ring, an invertibility fact
Threshold UOV depends on, and a capstone connecting this whole world back
to Secret Sharing World.

**APOS stage:** Object — synthesizing linear maps, quadratic maps,
invertibility, and composition into a coherent cryptographic system, three
levels before this world's true Schema-stage capstone.
"

