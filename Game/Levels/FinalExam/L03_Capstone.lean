import Game.Metadata
import Game.Levels.UOV
import Mathlib.Tactic.Common

World "FinalExam"
Level 3

Title "Final Capstone: Singular Means Not Invertible"

Introduction
"
## Where MinRank Starts

MinRank World started from matrices with `det = 0` — the singular case,
the first step towards the low-rank combinations attackers look for. UOV
World's Level 10 proved invertibility is *equivalent* to nonzero
determinant. Put the two together.

### Your Task

Prove that a matrix with determinant `0` is never invertible.

### Strategy

The rewrite is the contrapositive of a fact you've already proved. Closing
the goal afterwards needs one genuinely new move, not used anywhere earlier
in this course: `¬ P` unfolds to `P → False`, so you prove a negation by
*assuming* the thing you're negating and deriving a contradiction —
`fun (assumption : P) => (derive False here)`, or with the tactic `intro`,
newly unlocked. Here, `P` is `A.det ≠ 0`, which directly contradicts
`h : A.det = 0`.
"

Statement {F : Type} [Field F] {n : ℕ} (A : Matrix (Fin n) (Fin n) F)
    (h : A.det = 0) : ¬ IsUnit A := by
  Hint (hidden := true) "Rewrite twice, as in UOV World, Level 10: first with `Matrix.isUnit_iff_isUnit_det`, then with `isUnit_iff_ne_zero`."
  rw [Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero]
  Hint (hidden := true) "Either `intro hne` and then `exact hne h`, or in one step: the goal `¬ A.det ≠ 0` unfolds to `(A.det ≠ 0) → False`. Assume `hne : A.det ≠ 0` and derive `False` by applying it to `h`. Type: `exact fun hne => hne h`"
  exact fun hne => hne h

Conclusion
"
Congratulations — you've completed Mathematical Cryptography in Lean 4!

Trace the thread all the way back: Tutorial World's `rw` and `ring`
survived, unchanged, into a quotient ring introduced in UOV World. Classical Ciphers World's 'invertible cipher' became Perfect
Secrecy World's 'unique key,' Secret Sharing World's 'unique interpolating
polynomial,' and UOV World's 'invertible signing map.' Modular Arithmetic
World's Euler's Theorem, unchanged, is the heart of the correctness argument
for RSA. And this very last fact — det = 0 means not invertible — is the
first step towards MinRank, which asks for combinations whose rank is not
just below full but far below it.

None of it was ever separate courses in disguise. It was one course, about
one idea — invertibility, and what its absence means — examined from
enough angles that a single Lean fact could travel through all of them.

**APOS stage:** Schema — the entire course's central thread, made explicit
in its final line.
"

NewTactic intro
