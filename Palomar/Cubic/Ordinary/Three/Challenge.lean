module

public import Std

/-! The center wins on the ordinary three-cube, and every other opening loses. -/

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

theorem ordinary_three_cube_win : Ordinary.Wins (@HasLine 3 3) 4 empty empty := by
  sorry

namespace Ordinary

/-- An opening completes a line or allows a forced win against every legal reply. -/
def OpeningWins {α : Type u} (line : SixCube.Marks α → Prop) (p : α) : Prop :=
  line (add empty p) ∨ ∃ k, (∃ q, free (add empty p) empty q) ∧
    ∀ q, free (add empty p) empty q → ¬ line (add empty q) ∧
      Wins line k (add empty p) (add empty q)

end Ordinary

theorem ordinary_three_cube_second_win (p : Cell 3 3) (noncentral : p ≠ fun _ => 1) :
    Ordinary.Wins (@HasLine 3 3) 5 empty (add empty p) := by
  sorry

theorem ordinary_three_cube_opening (p : Cell 3 3) :
    Ordinary.OpeningWins (@HasLine 3 3) p ↔ p = fun _ => 1 := by
  sorry

end TicTacToe
