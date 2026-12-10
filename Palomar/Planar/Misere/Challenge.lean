module

public import Std

/-! Misère draws on square boards of side at least three. -/

@[expose] public section

namespace Plane

def line (m : Nat) : Bool :=
  ((m &&& 7) == 7) || ((m &&& 56) == 56) || ((m &&& 448) == 448) ||
  ((m &&& 73) == 73) || ((m &&& 146) == 146) || ((m &&& 292) == 292) ||
  ((m &&& 273) == 273) || ((m &&& 84) == 84)

def moves : List Nat := [16, 1, 256, 4, 64, 2, 128, 8, 32]

/-- Form a line mask from the indices of its three distinct cells. -/
def tripleMask (a b c : Nat) : Nat := 2 ^ a + 2 ^ b + 2 ^ c

/-- The rows, columns, and diagonals of the board with cell number `x + 3*y`. -/
def geometricMasks : List Nat :=
  (List.range 3).map (fun y => tripleMask (3 * y) (3 * y + 1) (3 * y + 2)) ++
  (List.range 3).map (fun x => tripleMask x (x + 3) (x + 6)) ++
  [tripleMask 0 4 8, tripleMask 2 4 6]

theorem line_geometry (m : Nat) :
    line m = geometricMasks.any (fun mask => (m &&& mask) == mask) := by
  sorry

theorem move_geometry :
    moves.Perm ((List.range 9).map (fun i => 2 ^ i)) := by
  sorry

def immediate (misere : Bool) (m t p : Nat) : Option Bool :=
  if (m ||| t) &&& p != 0 then some false
  else if line (m ||| p) then some (!misere)
  else none

def next (a : Option Bool) (child : Unit → Bool) : Bool :=
  match a with
  | some v => v
  | none => !child ()

/-- With strict=true, the mover must win. Otherwise a draw suffices.
    A safe nonterminal move switches these complementary objectives. -/
def canForce (misere : Bool) : Nat → Bool → Nat → Nat → Bool
  | 0, strict, _, _ => !strict
  | k + 1, strict, m, t => moves.any fun p =>
      next (immediate misere m t p) (fun _ => canForce misere k (!strict) t (m ||| p))

def opening (misere strict : Bool) (i : Fin 9) : Bool :=
  !canForce misere 8 (!strict) 0 (2 ^ i.val)

theorem misere_can_draw (i : Fin 9) : opening true false i = (i.val == 4) := by sorry
theorem misere_cannot_win (i : Fin 9) : opening true true i = false := by sorry

/-- The marked cells represented by a bit mask. -/
def marks (board : Nat) (i : Fin 9) : Prop := board.testBit i.val = true

def mark (board : Fin 9 → Prop) (i : Fin 9) : Fin 9 → Prop :=
  fun j => j = i ∨ board j

def geometricLine (board : Fin 9 → Prop) : Prop :=
  ∃ target ∈ geometricMasks, ∀ j : Fin 9, target.testBit j.val = true → board j

/-- A player can force the stated threshold with the given number of empty cells.
    `strict = true` requires a win. A safe move exchanges the players and the
    complementary thresholds. -/
def Forces (misere : Bool) : Nat → Bool → (Fin 9 → Prop) → (Fin 9 → Prop) → Prop
  | 0, strict, _, _ => strict = false
  | k + 1, strict, a, b =>
    ∃ i, ¬ a i ∧ ¬ b i ∧
      ((geometricLine (mark a i) ∧ misere = false) ∨
        (¬ geometricLine (mark a i) ∧ ¬ Forces misere k (!strict) b (mark a i)))

/-- The first player can force the threshold after placing the opening mark. -/
def OpeningForces (misere strict : Bool) (i : Fin 9) : Prop :=
  ¬ Forces misere 8 (!strict) (fun _ => False) (fun j => j = i)

/-- The Boolean minimax recurrence agrees with the geometric forcing predicate. -/
theorem canForce_correct (misere : Bool) (k : Nat) (strict : Bool) (a b : Nat) :
    canForce misere k strict a b = true ↔ Forces misere k strict (marks a) (marks b) := by
  sorry

theorem opening_correct (misere strict : Bool) (i : Fin 9) :
    opening misere strict i = true ↔ OpeningForces misere strict i := by
  sorry

theorem misere_opening_draw (i : Fin 9) :
    (OpeningForces true false i ↔ i = 4) ∧ ¬ OpeningForces true true i := by
  sorry

end Plane

namespace SixCube

universe u

abbrev Marks (α : Type u) := α → Prop

def empty {α : Type u} : Marks α := fun _ => False

def add {α : Type u} (m : Marks α) (p : α) : Marks α := fun q => q = p ∨ m q

def record {α : Type u} (b : Marks α) (r : Option α) : Marks α :=
  match r with
  | none => b
  | some q => add b q

def free {α : Type u} (m b : Marks α) (q : α) : Prop := ¬m q ∧ ¬b q

def legal {α : Type u} (m b : Marks α) (r : Option α) : Prop :=
  match r with
  | none => ∀ q, ¬free m b q
  | some q => free m b q

end SixCube

namespace TicTacToe

open SixCube (Marks empty add record free legal)

abbrev Cell (n d : Nat) := Fin d → Fin n

inductive Axis (n : Nat) where
  | fixed (x : Fin n)
  | rising
  | falling
  deriving DecidableEq

namespace Axis

def varies : Axis n → Bool
  | .fixed _ => false
  | _ => true

def eval : Axis n → Fin n → Fin n
  | .fixed x, _ => x
  | .rising, t => t
  | .falling, t => t.rev

end Axis

abbrev Line (n d : Nat) := Fin d → Axis n

def point (l : Line n d) (t : Fin n) : Cell n d := fun i => (l i).eval t

def HasLine (marks : SixCube.Marks (Cell n d)) : Prop :=
  ∃ l : Line n d, (∃ i, (l i).varies = true) ∧ ∀ t, marks (point l t)

namespace Misere

def survives {α : Type u} (line : Marks α → Prop) (k : Nat) : Marks α → Marks α → Prop :=
  Nat.rec (fun a _ => ¬ line a)
    (fun _ next a b =>
      ¬ line a ∧ ∀ p, free a b p →
        line (add b p) ∨ ∃ r, legal (add b p) a r ∧ next (record a r) (add b p)) k

def Draw {α : Type u} (line : Marks α → Prop) : Prop :=
  (∃ p, ∀ n, survives line n (add empty p) empty) ∧
  (∀ n, survives line n empty empty)

def DrawAfter {α : Type u} (line : Marks α → Prop) (p : α) : Prop :=
  (∀ k, survives line k (add empty p) empty) ∧
  (∀ k, ∃ r, legal (add empty p) empty r ∧
    survives line k (record empty r) (add empty p))

end Misere

theorem misere_square_draw (hn : 4 ≤ n) : Misere.Draw (@HasLine n 2) := by
  sorry

theorem misere_square_opening_draw (hn : 4 ≤ n) (p : Cell n 2) :
    Misere.DrawAfter (@HasLine n 2) p := by
  sorry

end TicTacToe
