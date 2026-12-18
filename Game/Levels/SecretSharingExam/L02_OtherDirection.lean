import Game.Metadata
import Game.Levels.SecretSharing
import Mathlib.Tactic.Common

World "SecretSharingExam"
Level 2

Title "Exam: The Other Direction"

Introduction
"
## Checkpoint: Values and Polynomials

Secret Sharing World's Level 3 proved: same interpolated polynomial ⟹ same
values at every node. Prove the converse this time: same values at every
node ⟹ same interpolated polynomial.

### Strategy

This direction doesn't even need the injectivity hypothesis `hvs` that
Level 3 needed — look for the specific lemma that says so.
"

Statement {F : Type} [Field F] {ι : Type} [DecidableEq ι]
    (s : Finset ι) (v r r' : ι → F) (hrr' : ∀ i ∈ s, r i = r' i) :
    Lagrange.interpolate s v r = Lagrange.interpolate s v r' := by
  Hint (hidden := true) "The lemma you need is newly unlocked in your inventory: look in the Theorems tab for a `Lagrange` lemma going in exactly this direction, from values to interpolated polynomials."
  Hint (hidden := true) "Like Level 3's lemma, it takes the two value-functions `r` and `r'` first, then the hypothesis."
  exact Lagrange.interpolate_eq_of_values_eq_on r r' hrr'

Conclusion
"
Interpolation is uniquely determined by the values, in both directions —
equal polynomials force equal values (Level 3), and equal values force
equal polynomials (this level). Together they say two value-lists give the
same polynomial exactly when they agree on `s`. (With the capstone's lemma,
this becomes a bijection onto polynomials of degree less than `#s`.)

**Secret Sharing checkpoint complete.**

**APOS stage:** N/A — a retrieval checkpoint proving the converse of a
prior level's fact, not new teaching content.
"

NewTheorem Lagrange.interpolate_eq_of_values_eq_on
