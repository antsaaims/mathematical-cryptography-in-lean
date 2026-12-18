import GameApi
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Nat.Totient
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Nat.ModEq
import Mathlib.LinearAlgebra.QuadraticForm.Basic

/-! Central documentation for every named theorem unlocked in this game.
New entries get added here as later worlds unlock them — this file grows
with the course rather than each theorem's doc living next to its level. -/

/-- A square matrix is invertible exactly when its determinant is invertible:
`IsUnit A ↔ IsUnit A.det`. Over a field, combine it with `isUnit_iff_ne_zero`
to get "invertible exactly when the determinant is nonzero". -/
TheoremDoc Matrix.isUnit_iff_isUnit_det as "Matrix.isUnit_iff_isUnit_det" in "Linear Algebra"

/-- If `a + b = a + c`, then `b = c` — cancelling a shared left summand. -/
TheoremDoc add_left_cancel as "add_left_cancel" in "Algebra"

/-- If `f : α → β` and `α` has strictly more elements than `β`, then two
distinct inputs must map to the same output — the pigeonhole principle.

Usage: `Fintype.exists_ne_map_eq_of_card_lt f h`, where
`h : Fintype.card β < Fintype.card α`. -/
TheoremDoc Fintype.exists_ne_map_eq_of_card_lt as "Fintype.exists_ne_map_eq_of_card_lt" in "Combinatorics"

/-- Fermat's Little Theorem: for a prime `p` and nonzero `a : ZMod p`,
`a ^ (p - 1) = 1`.

Usage: `ZMod.pow_card_sub_one_eq_one ha`, where `ha : a ≠ 0`. -/
TheoremDoc ZMod.pow_card_sub_one_eq_one as "ZMod.pow_card_sub_one_eq_one" in "Number Theory"

/-- Euler's Theorem (the Fermat–Euler totient theorem): if `x` and `n` are
coprime, then `x ^ n.totient ≡ 1 [MOD n]`. Fermat's Little Theorem is the
special case where `n` is prime.

Usage: `Nat.ModEq.pow_totient h`, where `h : Nat.Coprime x n`. -/
TheoremDoc Nat.ModEq.pow_totient as "Nat.ModEq.pow_totient" in "Number Theory"

/-- For a prime `p`, `p.totient = p - 1` — every one of `1, …, p-1` shares no
factor with `p`.

Usage: `Nat.totient_prime hp`, where `hp : p.Prime`. -/
TheoremDoc Nat.totient_prime as "Nat.totient_prime" in "Number Theory"

/-- In a finite group `G`, `x ^ Fintype.card G = 1` for *every* element `x`,
without needing `x` to be a generator — a consequence of Lagrange's Theorem.

Usage: just `pow_card_eq_one`, with no argument: Lean works out `x` from
the goal. -/
TheoremDoc pow_card_eq_one as "pow_card_eq_one" in "Groups"

/-- The identity element of any group has order `1`. -/
TheoremDoc orderOf_one as "orderOf_one" in "Groups"

/-- The defining property of order: `x ^ orderOf x = 1`.

Usage: `pow_orderOf_eq_one x`. -/
TheoremDoc pow_orderOf_eq_one as "pow_orderOf_eq_one" in "Groups"

/-- In a finite group, the order of any element divides the group's size —
a consequence of Lagrange's Theorem.

Usage: just `orderOf_dvd_card`, with no argument: Lean works out the element
from the goal. -/
TheoremDoc orderOf_dvd_card as "orderOf_dvd_card" in "Groups"

/-- If `a ≡ b [MOD n]`, then `a ^ m ≡ b ^ m [MOD n]` for any exponent `m`.

Usage: `Nat.ModEq.pow m h`, where `h : a ≡ b [MOD n]`. -/
TheoremDoc Nat.ModEq.pow as "Nat.ModEq.pow" in "Number Theory"

/-- If `a ≡ b [MOD n]`, then `c * a ≡ c * b [MOD n]` for any `c`.

Usage: `Nat.ModEq.mul_left c h`, where `h : a ≡ b [MOD n]`. -/
TheoremDoc Nat.ModEq.mul_left as "Nat.ModEq.mul_left" in "Number Theory"

/-- If `a ≡ b [MOD n]` and `c ≡ d [MOD n]`, then `a * c ≡ b * d [MOD n]`.

Usage: `Nat.ModEq.mul h1 h2`, where `h1 : a ≡ b [MOD n]` and
`h2 : c ≡ d [MOD n]`. -/
TheoremDoc Nat.ModEq.mul as "Nat.ModEq.mul" in "Number Theory"

/-- A quadratic map built from a bilinear map, evaluated at `x`, equals the
bilinear map applied to `x` twice: `B.toQuadraticMap x = B x x`. -/
TheoremDoc LinearMap.BilinMap.toQuadraticMap_apply as "LinearMap.BilinMap.toQuadraticMap_apply" in "Linear Algebra"

/-- Composing a quadratic map `Q` with a linear map `f` on the input side:
`(Q.comp f) x = Q (f x)` — the quadratic analogue of `LinearMap.comp_apply`. -/
TheoremDoc QuadraticMap.comp_apply as "QuadraticMap.comp_apply" in "Linear Algebra"

/-- `f`, viewed inside its own quotient ring `AdjoinRoot f`, becomes exactly
`0` — the defining sense in which `AdjoinRoot f` has a root of `f`. -/
TheoremDoc AdjoinRoot.mk_self as "AdjoinRoot.mk_self" in "Linear Algebra"

/-- Undoing a bijection: `e.symm (e x) = x`. Applying `e` and then its inverse
brings you back to where you started.

Usage: `Equiv.symm_apply_apply e x`. -/
TheoremDoc Equiv.symm_apply_apply as "Equiv.symm_apply_apply" in "Algebra"

/-- Regrouping a sum: `a + b + c = a + (b + c)`. -/
TheoremDoc add_assoc as "add_assoc" in "Algebra"

/-- Adding zero changes nothing: `a + 0 = a`. -/
TheoremDoc add_zero as "add_zero" in "Algebra"

/-- The exponent law `a ^ (m * n) = (a ^ m) ^ n`. Use `rw [← pow_mul]` to combine
two stacked powers into one. -/
TheoremDoc pow_mul as "pow_mul" in "Algebra"

/-- A power of a product is the product of the powers:
`(a * b) ^ n = a ^ n * b ^ n`, when multiplication is commutative (numbers,
`ZMod n`; not matrices). -/
TheoremDoc mul_pow as "mul_pow" in "Algebra"

/-- The order of a product does not matter: `a * b = b * a`, when
multiplication is commutative, as for numbers and `ZMod n`. It fails for
matrices. -/
TheoremDoc mul_comm as "mul_comm" in "Algebra"

/-- Every power of one is one: `1 ^ n = 1`. -/
TheoremDoc one_pow as "one_pow" in "Algebra"

/-- Multiplying by one changes nothing: `a * 1 = a`. -/
TheoremDoc mul_one as "mul_one" in "Algebra"

/-- Multiplying by zero gives zero: `a * 0 = 0`. -/
TheoremDoc MulZeroClass.mul_zero as "mul_zero" in "Algebra" insert "mul_zero"

/-- The interpolating polynomial passes through its points: evaluating
`Lagrange.interpolate s v r` at `v i` gives `r i`, for `i ∈ s` and distinct
nodes `v`. -/
TheoremDoc Lagrange.eval_interpolate_at_node as "Lagrange.eval_interpolate_at_node" in "Polynomials"

/-- Two interpolations over the same distinct nodes are equal exactly when their
values agree at every `i ∈ s`.

Usage: `Lagrange.interpolate_eq_iff_values_eq_on r r' hvs`, where `hvs` says
the nodes are distinct. Add `.mp` to use the left-to-right direction. -/
TheoremDoc Lagrange.interpolate_eq_iff_values_eq_on as "Lagrange.interpolate_eq_iff_values_eq_on" in "Polynomials"

/-- If the values `r` and `r'` agree at every `i ∈ s`, they interpolate to the
same polynomial.

Usage: `Lagrange.interpolate_eq_of_values_eq_on r r' h`, where
`h : ∀ i ∈ s, r i = r' i`. -/
TheoremDoc Lagrange.interpolate_eq_of_values_eq_on as "Lagrange.interpolate_eq_of_values_eq_on" in "Polynomials"

/-- A polynomial whose degree is less than the number of nodes, which must be
distinct, equals the interpolation of its own values at those nodes.

Usage: `Lagrange.eq_interpolate_of_eval_eq r hvs hdeg heval`, where `hvs` says
the nodes are distinct, `hdeg` bounds the degree and
`heval : ∀ i ∈ s, f.eval (v i) = r i`. -/
TheoremDoc Lagrange.eq_interpolate_of_eval_eq as "Lagrange.eq_interpolate_of_eval_eq" in "Polynomials"

/-- A constant polynomial has the same value everywhere: evaluating `C a` at any
`x` gives `a`. -/
TheoremDoc Polynomial.eval_C as "Polynomial.eval_C" in "Polynomials"

/-- Multiplying a matrix by the identity matrix changes nothing: `A * 1 = A`. -/
TheoremDoc Matrix.mul_one as "Matrix.mul_one" in "Linear Algebra"

/-- The identity matrix has determinant `1`. -/
TheoremDoc Matrix.det_one as "Matrix.det_one" in "Linear Algebra"

/-- The determinant of a product is the product of the determinants:
`(A * B).det = A.det * B.det`. -/
TheoremDoc Matrix.det_mul as "Matrix.det_mul" in "Linear Algebra"

/-- The zero matrix has determinant `0`, as long as it has at least one row. -/
TheoremDoc Matrix.det_zero as "Matrix.det_zero" in "Linear Algebra"

/-- Scaling an `n × n` matrix by `c` scales its determinant by `c ^ n`. Lean writes
the size `n` as `Fintype.card (Fin n)`. -/
TheoremDoc Matrix.det_smul as "Matrix.det_smul" in "Linear Algebra"

/-- Transposing a product reverses the order: `(A * B)ᵀ = Bᵀ * Aᵀ`. -/
TheoremDoc Matrix.transpose_mul as "Matrix.transpose_mul" in "Linear Algebra"

/-- The transpose of a sum is the sum of the transposes: `(A + B)ᵀ = Aᵀ + Bᵀ`. -/
TheoremDoc Matrix.transpose_add as "Matrix.transpose_add" in "Linear Algebra"

/-- Transposing a submatrix swaps the row and column selections:
`(A.submatrix r c)ᵀ = Aᵀ.submatrix c r`. -/
TheoremDoc Matrix.transpose_submatrix as "Matrix.transpose_submatrix" in "Linear Algebra"

/-- Every submatrix of the zero matrix is a zero matrix. -/
TheoremDoc Matrix.submatrix_zero as "Matrix.submatrix_zero" in "Linear Algebra"

/-- The identity matrix has full rank: its rank is the number of its rows. -/
TheoremDoc Matrix.rank_one as "Matrix.rank_one" in "Linear Algebra"

/-- The type `Fin n` has exactly `n` elements: `Fintype.card (Fin n) = n`. -/
TheoremDoc Fintype.card_fin as "Fintype.card_fin" in "Combinatorics"

/-- `1` is a unit, that is, it has a multiplicative inverse. For matrices this says
that the identity matrix is invertible. -/
TheoremDoc isUnit_one as "isUnit_one" in "Algebra"

/-- In a field, the elements with a multiplicative inverse are exactly the nonzero
ones: `IsUnit a ↔ a ≠ 0`. -/
TheoremDoc isUnit_iff_ne_zero as "isUnit_iff_ne_zero" in "Algebra"

/-- Composing linear maps means applying one after the other:
`(g.comp f) x = g (f x)`. -/
TheoremDoc LinearMap.comp_apply as "LinearMap.comp_apply" in "Linear Algebra"

/-- Composition of linear maps can be regrouped:
`(h.comp g).comp f = h.comp (g.comp f)`. -/
TheoremDoc LinearMap.comp_assoc as "LinearMap.comp_assoc" in "Linear Algebra"

/-- A map that respects addition, such as a linear map, satisfies
`f (x + y) = f x + f y`. -/
TheoremDoc map_add as "map_add" in "Algebra"

/-- Scaling anything by zero gives zero: `0 • A = 0`. -/
TheoremDoc zero_smul as "zero_smul" in "Linear Algebra"

/-- Applying an invertible linear map after its inverse gives the input back:
`e (e.symm w) = w`.

Usage: `e.apply_symm_apply w`, which is short for
`LinearEquiv.apply_symm_apply e w`. -/
TheoremDoc LinearEquiv.apply_symm_apply as "LinearEquiv.apply_symm_apply" in "Linear Algebra"

/-- An invertible linear map followed by its inverse is the identity:
`e.symm.comp e = LinearMap.id`.

Usage: `e.symm_comp`, which is short for `LinearEquiv.symm_comp e`. -/
TheoremDoc LinearEquiv.symm_comp as "LinearEquiv.symm_comp" in "Linear Algebra"
