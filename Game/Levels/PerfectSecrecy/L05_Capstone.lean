import Game.Metadata
import Game.Levels.PerfectSecrecy.L01_XorSelfInverse
import Game.Levels.PerfectSecrecy.L02_OneTimePad
import Mathlib.Tactic.Common

World "PerfectSecrecy"
Level 5

Title "Capstone: Why You Never Reuse a One-Time Pad"

Introduction
"
## The Same Fact, Cutting Both Ways

Level 1's fact — a key cancels with itself — is exactly what makes the
one-time pad work (Levels 2–3), and, with a uniformly random key, perfectly
secret. It is *also* exactly what destroys that security the moment a key
is reused.

Suppose the same key `k` encrypts two different messages, `m1` and `m2`.
An eavesdropper who intercepts both ciphertexts can add them together:

    otpEncrypt k m1 + otpEncrypt k m2 = (m1 + k) + (m2 + k)

### Your Task

Prove that this sum eliminates the key entirely, leaking `m1 + m2` — the
bitwise XOR of the two plaintexts — directly to anyone who was merely
listening, with no key at all.

### Strategy

Reduce to one position with `funext`, unfold, then reuse the `have` +
rewrite pattern from Level 2 — this time regrouping so *both* copies of the
key sit next to each other.
"

Statement {n : ℕ} (k m1 m2 : Fin n → ZMod 2) :
    (fun i => otpEncrypt k m1 i + otpEncrypt k m2 i) = (fun i => m1 i + m2 i) := by
  Hint "As in Level 2, compare the two functions one position at a time. Type: `funext i`"
  funext i
  Hint "Unfold both encryptions to expose the underlying bit arithmetic. Type: `unfold otpEncrypt`"
  unfold otpEncrypt
  Hint (strict := true) "Regroup the sum so both copies of the key are adjacent. Type: `have step : m1 i + k i + (m2 i + k i) = m1 i + m2 i + (k i + k i) := by ring`"
  have step : m1 i + k i + (m2 i + k i) = m1 i + m2 i + (k i + k i) := by ring
  Hint "Rewrite using `step`, then cancel the two key copies exactly as in Level 1. Type: `rw [step, xor_self_zero, add_zero]`"
  rw [step, xor_self_zero, add_zero]

Conclusion
"
Congratulations — you've completed the Perfect Secrecy World!

You proved the algebra behind the one-time pad's security: at most one key
links a message to a ciphertext (Level 3). With the key `m + c`, which always
works, and a key chosen uniformly at random and used *once*, this gives
Shannon's theorem; the probability step is not formalized here. And you just
proved exactly why the name has
'one-time' in it: reuse the key for a second message, and the key cancels
out of the sum of the two ciphertexts, leaking the XOR of the two
plaintexts to anyone listening — no computational assumption, no
brute-force search, just algebra. Real-world key-reuse breaks (from the
Venona intercepts to reused WEP keystreams) all follow the same
cancellation.

That is the double edge of such simple algebra: the same cancellation that
makes decryption work makes key reuse fatal.

Next: a short **Foundations Exam** checkpoint reusing Classical Ciphers
World and this world together, then **Modular Arithmetic World**, where
the ring gets bigger than 2 elements, and 'reasoning about every case by
hand' stops being an option — which is precisely why cryptography needs
the algebra, not just the count.

**APOS stage:** Schema — the same Level 1 fact, synthesized into both the
algebra behind security (Levels 2–3) and its exact failure mode (this level).
"
