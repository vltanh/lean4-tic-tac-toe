module

public import Std

/-! Winning and drawing strategies on tic-tac-toe squares and cubes. -/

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

def OrdinaryDraw (n d : Nat) : Prop :=
  (∀ k, SixCube.survives (@HasLine n d) k empty empty) ∧
    (∀ p : Cell n d, ∀ k, SixCube.survives HasLine k empty (add empty p))

namespace Ordinary

def Wins {α : Type u} (line : Marks α → Prop) (k : Nat) : Marks α → Marks α → Prop :=
  Nat.rec (fun _ _ => False)
    (fun _ next a b =>
      ∃ p, free a b p ∧
        (line (add a p) ∨
          ((∃ q, free (add a p) b q) ∧ ∀ q, free (add a p) b q →
            ¬ line (add b q) ∧ next (add a p) (add b q)))) k

end Ordinary

namespace Misere

def survives {α : Type u} (line : Marks α → Prop) (k : Nat) : Marks α → Marks α → Prop :=
  Nat.rec (fun a _ => ¬ line a)
    (fun _ next a b =>
      ¬ line a ∧ ∀ p, free a b p →
        line (add b p) ∨ ∃ r, legal (add b p) a r ∧ next (record a r) (add b p)) k

def Draw {α : Type u} (line : Marks α → Prop) : Prop :=
  (∃ p, ∀ n, survives line n (add empty p) empty) ∧
  (∀ n, survives line n empty empty)

theorem odd_first_nonloss {n d : Nat} (hn : 2 ≤ n) (odd : n % 2 = 1) :
    ∃ (p : Cell n d), ∀ k, survives HasLine k (add empty p) empty := by
  sorry

theorem even_second_nonloss {n d : Nat} (hn : 2 ≤ n) (even : n % 2 = 0) (hd : 0 < d) :
    ∀ k, survives (@HasLine n d) k empty empty := by
  sorry

end Misere

theorem ordinary_square_draw (hn : 4 ≤ n) : OrdinaryDraw n 2 := by
  sorry

theorem misere_square_draw (hn : 4 ≤ n) : Misere.Draw (@HasLine n 2) := by
  sorry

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

theorem ordinary_four_cube_win : Ordinary.Wins (@HasLine 4 3) 33 empty empty := by
  sorry

theorem ordinary_cube_draw (hn : 7 ≤ n) : OrdinaryDraw n 3 := by
  sorry

theorem large_cube_misere_draw (hn : 8 ≤ n) : Misere.Draw (@HasLine n 3) := by
  sorry

def antipode (p : Cell n d) : Cell n d := fun i => (p i).rev

/-- A full coloring in which both colors are line-free, the center has the first
color when it exists, and all antipodal pairs are split. -/
def AntipodalDrawColoring (n d : Nat) : Prop :=
  ∃ s : SixCube.Marks (Cell n d),
    (∀ p, antipode p = p → s p) ∧
    (∀ p, antipode p ≠ p → (s (antipode p) ↔ ¬ s p)) ∧
    ¬ HasLine s ∧ ¬ HasLine (fun p => ¬ s p)

/-- On a cube of side at least four, central reflection can lead to a full line-free board. -/
theorem cube_antipodal_draw_coloring (hn : 4 ≤ n) : AntipodalDrawColoring n 3 := by
  sorry

end TicTacToe
