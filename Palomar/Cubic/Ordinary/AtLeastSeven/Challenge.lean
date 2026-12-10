module

public import Std

/-! Every opening draws on ordinary cubes of side at least seven. -/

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

/-- The attacker moves next. A completed target wins immediately, before the reply. -/
def survives {α : Type u} (win : Marks α → Prop) : Nat → Marks α → Marks α → Prop
  | 0, m, _ => ¬win m
  | n + 1, m, b => ¬win m ∧ ∀ p, free m b p →
      ¬win (add m p) ∧ ∃ r, legal (add m p) b r ∧
        survives win n (add m p) (record b r)

end SixCube

namespace TicTacToe

open SixCube (empty add)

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

def OrdinaryDraw (n d : Nat) : Prop :=
  (∀ k, SixCube.survives (@HasLine n d) k empty empty) ∧
    (∀ p : Cell n d, ∀ k, SixCube.survives HasLine k empty (add empty p))

theorem ordinary_cube_draw (hn : 7 ≤ n) : OrdinaryDraw n 3 := by
  sorry

end TicTacToe
