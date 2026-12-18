import Game.Metadata
import Game.Levels.ModularArithmetic
import Mathlib.Data.Nat.Totient
import Mathlib.Tactic.Common

World "NumberTheoryExam"
Level 1

Title "Exam: Fermat as a Special Case of Euler"

Introduction
"
## Checkpoint: Modular Arithmetic World

Modular Arithmetic World proved Fermat's Little Theorem and Euler's Theorem
as two separate facts. They aren't separate — Fermat's theorem is *exactly*
what Euler's theorem says when the modulus happens to be prime. You're asked
to see the connection yourself.

### Your Task

Given a prime `p` and `a` coprime to `p`, prove `a ^ (p - 1) ≡ 1 [MOD p]` —
starting from Euler's Theorem, not by citing Fermat's theorem directly.

### Strategy

The one new name you need is `Nat.totient_prime`: the fact `φ(p) = p - 1` for
a prime `p`, from Euler's level, now unlocked in your inventory. Its
inventory entry, and Euler's Theorem's, say which hypothesis each one takes.
"

Statement (p a : ℕ) (hp : p.Prime) (h : Nat.Coprime a p) :
    a ^ (p - 1) ≡ 1 [MOD p] := by
  Hint (strict := true) (hidden := true) "Start from Euler's Theorem for this modulus, as a named intermediate fact. `have he := …` works without writing the statement out; Euler's Theorem needs the coprimality hypothesis `h`."
  have he : a ^ p.totient ≡ 1 [MOD p] := Nat.ModEq.pow_totient h
  Hint (hidden := true) "Euler's theorem currently mentions `p.totient`, not `p - 1` — bridge the two by rewriting inside `he` (`rw [...] at he`) with `Nat.totient_prime`, which needs the primality hypothesis `hp`."
  rw [Nat.totient_prime hp] at he
  Hint (hidden := true) "Your named fact is now exactly the goal."
  exact he

Conclusion
"
Fermat's Little Theorem was never really a second theorem — it's Euler's
Theorem, specialized to a prime modulus via `φ(p) = p - 1`. Seeing a
'special case' relationship like this is exactly the kind of connection a
research paper will assume you can spot without it being spelled out.

**Checkpoint cleared.**

**APOS stage:** N/A — a retrieval checkpoint synthesizing two prior
levels' facts, not new teaching content.
"

NewTheorem Nat.totient_prime
