import Game.Levels.Tutorial.L01_Rewrite
import Game.Levels.Tutorial.L02_Exact
import Game.Levels.Tutorial.L03_Apply
import Game.Levels.Tutorial.L04_Simp
import Game.Levels.Tutorial.L05_Ring
import Game.Levels.Tutorial.L06_Capstone

World "Tutorial"
Title "Tutorial World"

Introduction "
Welcome to the **Tutorial World**! This world assumes you have never used Lean 4 before.

We will cover the most fundamental tactics you need for every proof:
- `rw` (rewrite): substitute a hypothesis or known identity into your goal.
- `exact`: provide a term that precisely matches the goal.
- `apply`: reduce a goal to a simpler sub-goal.
- `simp`: automatic simplification.
- `ring`: automatic polynomial identity proving.

These five tactics form the backbone of every Lean proof you will write in the
cryptography worlds ahead.

### How to Read a Level

The middle of the screen shows what you have and what you must prove:
- **Objects** such as `x y : ℕ` say that `x` and `y` are natural numbers.
- **Assumptions** such as `h : x = 2` are facts you may use, each with a name
  (here `h`) that you type to use it.
- The **goal** is the statement to prove. A tactic changes the goal, and the
  level is done when no goal is left.

Most hints end with the exact command to type after \"Type:\"; in the exam
worlds, you work the command out yourself. Each level's
closing text also names an **APOS stage** (Action, Process, Object, Schema):
the stage of learning, from single steps to whole structures, that the level
practises. Classical Ciphers World explains this framework.
"
