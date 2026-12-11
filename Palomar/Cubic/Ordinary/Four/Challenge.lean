module

public import Std

/-! The first player wins from the empty board on the ordinary four-cube. -/

@[expose] public section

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

open SixCube (Marks empty add free)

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

namespace Ordinary

def Wins {α : Type u} (line : Marks α → Prop) (k : Nat) : Marks α → Marks α → Prop :=
  Nat.rec (fun _ _ => False)
    (fun _ next a b =>
      ∃ p, free a b p ∧
        (line (add a p) ∨
          ((∃ q, free (add a p) b q) ∧ ∀ q, free (add a p) b q →
            ¬ line (add b q) ∧ next (add a p) (add b q)))) k

end Ordinary

theorem ordinary_four_cube_win : Ordinary.Wins (@HasLine 4 3) 33 empty empty := by
  sorry

theorem ordinary_four_cube_opening_win (p q : Cell 4 3) (different : q ≠ p) :
    ¬ HasLine (add empty q) ∧ Ordinary.Wins (@HasLine 4 3) 32 (add empty p) (add empty q) := by
  sorry

end TicTacToe
