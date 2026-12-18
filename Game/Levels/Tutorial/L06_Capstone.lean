import Game.Metadata
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Common

World "Tutorial"
Level 6

Title "Capstone: Choosing the Right Tactic"

Introduction
"
## Capstone Level

This capstone puts your Tutorial toolkit — `rw`, `exact`, `apply`, `simp`,
and `ring` — in front of a cryptographically-motivated identity. Part of the
skill is choosing: this particular proof needs only one of them.

### Cryptographic Motivation

In the **Diffie-Hellman key exchange**, two parties agree on a shared secret:

    g^(ab) = g^(ba)

This equality holds because the two exponents are the same number: `a * b = b * a`
for natural numbers. So proving it needs only one step: rewrite the exponent.

### Your Task

Given a commutative monoid `M` (a set with an associative, commutative multiplication and a `1`,
written `[CommMonoid M]`), an element `g`, natural numbers `a b`, and a
hypothesis `h : a * b = b * a`, prove that `g^(a*b) = g^(b*a)`.

### Strategy

1. Rewrite `a * b` to `b * a` using `h`.
2. The goal becomes trivially true after the rewrite.
"

Statement {M : Type} [CommMonoid M] (g : M) (a b : ℕ) (h : a * b = b * a) :
    g^(a*b) = g^(b*a) := by
  Hint "Rewrite `a * b` to `b * a` using hypothesis `h`. Type: `rw [h]`"
  rw [h]

Conclusion
"
Congratulations! You have completed the Tutorial World.

You now know the five core tactics (`rw`, `exact`, `apply`, `simp`, `ring`) that
form the backbone of every Lean proof. You also saw the identity that makes the
Diffie-Hellman key exchange work; Modular Arithmetic World proves it in full.

Next up: **Classical Ciphers World**, where these same tactics start proving facts
about real (if historical) cryptography, before we build up to matrices, UOV, and
MinRank.

**APOS stage:** Schema (mini) — choosing the right tool from your toolkit is a
first taste of synthesis, though the real Schema-level capstones start once each
world has its own object of study.
"
