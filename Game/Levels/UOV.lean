import Game.Levels.UOV.L01_QuadraticFromMatrix
import Game.Levels.UOV.L02_LinearMap
import Game.Levels.UOV.L03_Quadratic
import Game.Levels.UOV.L04_Composition
import Game.Levels.UOV.L05_Invertible
import Game.Levels.UOV.L06_PublicKey
import Game.Levels.UOV.L07_Verification2
import Game.Levels.UOV.L08_Verification
import Game.Levels.UOV.L09_QRUOV
import Game.Levels.UOV.L10_InvertibleProportion
import Game.Levels.UOV.L11_Capstone

World "UOV"
Title "UOV World"

Introduction "
Welcome to the **UOV World**!

## The UOV Signature Scheme

**UOV** (Unbalanced Oil and Vinegar) is a multivariate quadratic signature scheme
proposed by Kipnis, Patarin and Goubin (1999), after Patarin's original, balanced
Oil and Vinegar scheme (1997) was broken by Kipnis and Shamir (1998). UOV and its
variants MAYO, QR-UOV and SNOVA are among the nine third-round candidates in NIST's
process for additional post-quantum signatures (May 2026).

### How UOV Works

Work over a finite field $\\mathbb{F}_q$, with $n = o + v$ variables: $o$ **oil**
variables and $v$ **vinegar** variables.

1. **Secret key**: an invertible linear map $S$ on $\\mathbb{F}_q^n$, and a central map
   $F : \\mathbb{F}_q^n \\to \\mathbb{F}_q^o$ made of $o$ quadratic polynomials with
   **no oil × oil terms**. Fix the vinegar values, and $F$ becomes *linear* in the
   oil values, so it is easy to invert. This is the trapdoor.

2. **Public key**: $P = F \\circ S$, a system of $o$ quadratic equations in $n$
   variables, in which $S$ hides the oil/vinegar structure.

3. **Signing**: to sign $m$, hash it to $y = H(m) \\in \\mathbb{F}_q^o$. Choose random
   vinegar values $v$ and solve the linear system $F(o, v) = y$ for $o$ (if it has no
   solution, pick new vinegar values), then output $\\sigma = S^{-1}(o, v)$.

4. **Verification**: check $P(\\sigma) = y$.

The key property is that $P = F \\circ S$ implies $P(\\sigma) = F(S(\\sigma))$.

### This World

You will prove the correctness of UOV step by step, starting from what
'quadratic' actually means (as opposed to linear), through linear maps,
composition, and invertibility, to the full verification identity — then
go further than a first course usually does: a variant in NIST's current
third round (QR-UOV), an invertibility fact real threshold protocols depend on,
and a capstone connecting this world back to Secret Sharing World's
mathematics.

### Prerequisites

Complete both Matrix Algebra World and the Secret Sharing Exam first — the
engine that runs this game unlocks a whole world at a time, and this
world's final capstone (Level 11) needs Secret Sharing World's Lagrange
interpolation, so the whole world waits on it, not just that one level.
Secret Sharing itself is an independent track: play it before Matrix
Algebra, after, or interleaved — it doesn't matter, as long as both are
done before you start here.
"
