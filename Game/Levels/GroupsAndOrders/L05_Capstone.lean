import Game.Metadata
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Common

World "GroupsAndOrders"
Level 5

Title "Capstone: Generators and Group Size"

Introduction
"
## Setting Up Diffie–Hellman's Public Group

A **generator** of a finite group `G` is an element `g` whose order equals
the size of the whole group — repeating `g` visits every single element of
`G` before returning to `1`. Diffie–Hellman and ElGamal both start by
publishing such a `g`, together with the group's order, as shared public
parameters.

### Your Task

Given a generator `g` (i.e. `orderOf g = Fintype.card G`), prove that
raising `g` to the power of the *group's size* returns `1`.

### Strategy

Substitute the generator hypothesis into Level 2's defining property of
order.
"

Statement {G : Type} [Group G] [Fintype G] (g : G) (h : orderOf g = Fintype.card G) :
    g ^ Fintype.card G = 1 := by
  Hint "Rewrite the goal using the generator hypothesis, backwards, to reach `orderOf g`. Type: `rw [← h]`"
  rw [← h]
  Hint "This is exactly Level 2's defining property. Type: `exact pow_orderOf_eq_one g`"
  exact pow_orderOf_eq_one g

Conclusion
"
Congratulations — you've completed the Groups and Orders World!

You now have the exact three facts public-key cryptography's group-based
schemes are built from: every element's order divides the group's size
(Level 3, which is *why* prime-order groups block certain attacks), the
Chinese Remainder Theorem (Level 4 — real RSA implementations use it to do
their exponentiation modulo the much-smaller `p` and `q` separately, a
major speedup this course doesn't formalize, which rests on the existence
you extracted together with uniqueness modulo `p * q`), and — just now —
that raising a generator to the group's size gives `1`, starting from the
assumption Diffie–Hellman and ElGamal both build on: a generator whose order
equals the group's size.

Next: a short **Number Theory Exam** checkpoint spanning this world and
Modular Arithmetic World, after which the course splits into three
tracks you can take in any order: **Public-Key Cryptography
World** (which reuses Modular Arithmetic World's Euler's Theorem and this
world's group vocabulary to prove RSA decryption correct, and the identity
behind ElGamal), **Secret
Sharing World**, and **Matrix Algebra World** (leading to UOV and MinRank;
UOV World also needs the Secret Sharing Exam).

**APOS stage:** Schema — combining the generator hypothesis with order's
defining property (Level 2) in the setup Diffie–Hellman publishes.
"
