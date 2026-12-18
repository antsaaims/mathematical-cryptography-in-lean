import Game.Metadata
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Common

World "PublicKeyCrypto"
Level 1

Title "A Real (Tiny) RSA Key Pair"

Introduction
"
## Public and Private Exponents

RSA picks two distinct primes `p`, `q`, sets `n = p * q`, and chooses a
public encryption exponent `e` and private decryption exponent `d`
satisfying `e * d ≡ 1 (mod φ(n))`. Take `p = 3`, `q = 11`, so `n = 33` and
`φ(n) = φ(3) * φ(11) = 2 * 10 = 20`.

### Your Task

Check that `e = 3`, `d = 7` really is a valid key pair for this `n`:
`e * d ≡ 1 (mod φ(n))`, i.e. `3 * 7 ≡ 1 (mod 20)`.

### Strategy

Everything here is a small, fixed number — Lean can just check it.
"

Statement : (3 : ZMod 20) * 7 = 1 := by
  Hint "Small, fixed numbers — Lean can compute this directly. Type: `decide`"
  decide

Conclusion
"
`3 * 7 = 21 = 20 + 1`, so `e = 3`, `d = 7` is a genuine (if tiny and
insecure) RSA key pair for `n = 33`. Real RSA uses `n` hundreds of digits long — but the
algebraic relationship your key pair must satisfy is exactly this one,
just at a scale no one can search by hand.

**APOS stage:** Action — a single concrete verification.
"
