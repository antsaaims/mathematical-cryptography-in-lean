import Game.Levels.MinRank.L01_LinearCombination
import Game.Levels.MinRank.L02_DetZero
import Game.Levels.MinRank.L03_RankBound
import Game.Levels.MinRank.L04_Minor
import Game.Levels.MinRank.L05_SupportMinors
import Game.Levels.MinRank.L06_LinearDependence
import Game.Levels.MinRank.L07_Capstone

World "MinRank"
Title "MinRank World"

Introduction "
Welcome to the **MinRank World**!

## The MinRank Problem

The **MinRank problem** is a fundamental computational problem in algebraic
cryptography:

Given matrices $M_1, \\dots, M_k \\in \\mathbb{F}^{m \\times n}$ and a target rank $r$,
find scalars $\\lambda_1, \\dots, \\lambda_k \\in \\mathbb{F}$ (not all zero) such that:

$$
\\operatorname{rank}\\Big(\\sum_i \\lambda_i M_i\\Big) \\le r
$$

### Cryptographic Significance

MinRank is the basis of attacks on:
- **HFE** (Hidden Field Equations) — Kipnis–Shamir (CRYPTO 1999)
- **Rainbow** — a layered variant of UOV (Beullens, EUROCRYPT 2021)
- **Post-quantum NIST candidates** — e.g., GeMSS, an HFE-based scheme

### This World

You will formalize:
1. Linear combinations of matrices, and the trivial combination.
2. How the determinant scales with a matrix.
3. Minors: a concrete minor, and the minors of the zero matrix.
4. Transposes of sums.
5. A capstone: scaling keeps a singular matrix singular.

The theorem linking rank and minors (rank at most $r$ exactly when all
$(r+1) \\times (r+1)$ minors vanish) is background here, not formalized.

### Prerequisites

Complete Matrix Algebra World first (which itself needs the Number Theory
Exam, and transitively everything before it).
"
