import GameApi

/-! Central documentation for every tactic unlocked in this game.
Kept in one place (rather than scattered across level files) so the
inventory panel's popup text stays easy to find and maintain. -/

/-- `rw [h]` rewrites the goal using an equation `h : a = b`, replacing every
occurrence of `a` with `b`.

* `rw [← h]` rewrites right-to-left, replacing `b` with `a`. Type `\l` and a
  space to get `←`, or write `<-` instead.
* `rw [h1, h2, h3]` rewrites with several equations, one after the other.
* `rw [h] at h2` rewrites inside the hypothesis `h2` instead of the goal.
* When both sides of the goal become the same, `rw` closes the goal by itself. -/
TacticDoc rw insert "rw [$,]"

/-- `exact e` closes the goal by supplying a term `e` whose type matches the
goal exactly. Use it when you already have (or can write down) a complete
proof term. -/
TacticDoc exact insert "exact $+"

/-- `apply f` works backwards: given `f : A → B` and a goal `B`, it reduces
the goal to `A`. Useful when you know the last step of a proof but not yet
the steps before it. -/
TacticDoc apply insert "apply $+"

/-- `simp` automatically simplifies the goal using a large library of proven
identities (marked `@[simp]`), and closes the goal outright when the result
is `True` or a syntactic reflexivity. `simp [h]` also uses `h` as a
rewrite rule. -/
TacticDoc simp insert "simp [$,]"

/-- `ring` proves equalities that hold in any commutative (semi)ring purely
by algebraic rearrangement — no need to name every intermediate step.

It knows only the rules of every commutative ring, not facts special to one
ring: it cannot use, say, `1 + 1 = 0` in `ZMod 2`. -/
TacticDoc ring insert "ring"

/-- `decide` closes a goal by direct computation, when the statement is
decidable and every value involved is concrete and finite (e.g. arithmetic
in `ZMod n` or `Fin n`). -/
TacticDoc decide insert "decide"

/-- `unfold f` replaces `f` with its definition wherever it appears in the
goal, turning a named abbreviation back into the underlying expression. -/
TacticDoc unfold insert "unfold $+"

/-- `funext i` turns a goal `f = g` between two functions into a goal
`f i = g i` about an arbitrary input `i` — two functions are equal exactly
when they agree everywhere. -/
TacticDoc funext insert "funext $_"

/-- `have h : P := proof` introduces a new fact `h : P` into the context,
proved separately, that later tactics can then use — a named intermediate
step inside a larger proof.

* `have h : P := by ring` proves the new fact with a tactic instead.
* `have h := proof` works too, without writing out `P`: Lean works it out
  from the proof. -/
TacticDoc «have» insert "have $_ : $+ := $+"

/-- `rfl` closes a goal `a = b` when both sides are the same by definition,
even if they are written differently. -/
TacticDoc rfl insert "rfl"

/-- `show P` restates the goal as `P`, when `P` means the same thing by
definition. Use it to put the goal in a form that other tactics recognize. -/
TacticDoc «show» insert "show $+"

/-- `intro h` works on a goal of the form `P → Q`, or `¬ P`, which means
`P → False`: it assumes `P` under the name `h`, and leaves the goal `Q` (or
`False`). -/
TacticDoc intro insert "intro $_"
