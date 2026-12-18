import Game.Levels.GroupsAndOrders.L01_OrderOfIdentity
import Game.Levels.GroupsAndOrders.L02_OrderDefiningProperty
import Game.Levels.GroupsAndOrders.L03_OrderDividesCard
import Game.Levels.GroupsAndOrders.L04_ChineseRemainder
import Game.Levels.GroupsAndOrders.L05_Capstone

World "GroupsAndOrders"
Title "Groups and Orders World"

Introduction "
Welcome to **Groups and Orders World**!

## The Vocabulary Research Papers Assume

Modular Arithmetic World treated `ZMod n` as a ring you compute in. This
world treats it (and groups in general) as an object of study in its own
right — the vocabulary of orders, generators, and the Chinese Remainder
Theorem that Bellare–Rogaway Chapter 9 and Smart Chapter 1 build on, and
that every research paper in this area assumes you already have.

### What Is a Group?

A **group** is a set with a multiplication that is associative, has an
**identity** element `1` (with `1 * g = g * 1 = g`), and gives every element
`g` an inverse `g⁻¹` (with `g * g⁻¹ = 1`). Example: the nonzero numbers
modulo 7, `{1, 2, …, 6}`, under multiplication mod 7, where `3` and `5` are
inverses (`3 * 5 = 15 ≡ 1`). The **order of a group** means its number of
elements, which Lean writes `Fintype.card G`; the **order of an element**
is defined in Level 1. In Lean, `[Group G]` says that `G` is a group, and
`[Fintype G]` that it is finite.

### This World

You will:
1. Prove the simplest possible fact about element order (Action).
2. Prove order's defining property holds for every element (Process).
3. Reach for a genuinely deep structural theorem — order divides group
   size — and the Chinese Remainder Theorem, both as black-box tools
   (Object).
4. Prove what a published generator satisfies, in the setup Diffie–Hellman
   and ElGamal publish as their shared public parameters (Schema).

### Prerequisites

Complete Modular Arithmetic World first.
"
