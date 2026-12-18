import Game.Levels.MatrixAlgebra.L01_MatrixMul
import Game.Levels.MatrixAlgebra.L02_OldToolsNewDomain
import Game.Levels.MatrixAlgebra.L03_Det
import Game.Levels.MatrixAlgebra.L04_DetMultiplicative
import Game.Levels.MatrixAlgebra.L05_Transpose
import Game.Levels.MatrixAlgebra.L06_Submatrix
import Game.Levels.MatrixAlgebra.L07_Rank
import Game.Levels.MatrixAlgebra.L08_Capstone

World "MatrixAlgebra"
Title "Matrix Algebra World"

Introduction "
Welcome to **Matrix Algebra World**!

In multivariate and algebraic cryptography, matrices over finite fields are everywhere:

- **UOV**: The public key is derived from a structured system of quadratic polynomials,
  which can be represented using matrices.
- **MinRank**: The problem of finding a low-rank linear combination of given matrices.
- **Minors**: rank conditions written with minors (determinants of square submatrices),
  the basis of algebraic attacks on MinRank.

This world teaches you how to work with matrices in Mathlib: multiplication, determinants,
transpose, rank, and submatrices. We follow the APOS pedagogical framework.

Matrices over a field are a genuinely richer algebraic object than the commutative
ring `ZMod n` you worked with in Modular Arithmetic World: matrix multiplication is
*not* commutative in general, so the order of factors will matter.

### Prerequisites

Complete the Number Theory Exam first (which itself needs everything from
Tutorial World through Groups and Orders World).
"
