module

public import Std
/-!
The players mark empty cells alternately with distinct symbols. A player
who fills a straight line with their own marks loses. Cell `13` is the center
of the cube in the numbering `x + 3*y + 9*z`.

`Outcome false a b` means the player to move with marks `a` against marks `b`
loses. The center wins, and after a particular history of reflection the
first player has a winning reply away from the antipode. The uniqueness
theorem assumes the minimax values after a particular second move for each
noncentral opening orbit.

On odd side lengths the first player can avoid losing. On even side lengths
the second player can avoid losing. Full line-free colorings splitting all
antipodal pairs exist on cubes of side at least four. Each player can force
nonloss from the empty board on cubes of side at least eight.
-/

@[expose] public section

namespace CubicMisere

abbrev Cell := Fin 27
abbrev Line := Cell × Cell × Cell
abbrev Marks := Cell → Prop

def lines : List Line :=
  [(0, 1, 2),
   (0, 3, 6),
   (0, 4, 8),
   (0, 9, 18),
   (0, 10, 20),
   (0, 12, 24),
   (0, 13, 26),
   (1, 4, 7),
   (1, 10, 19),
   (1, 13, 25),
   (2, 4, 6),
   (2, 5, 8),
   (2, 10, 18),
   (2, 11, 20),
   (2, 13, 24),
   (2, 14, 26),
   (3, 4, 5),
   (3, 12, 21),
   (3, 13, 23),
   (4, 13, 22),
   (5, 13, 21),
   (5, 14, 23),
   (6, 7, 8),
   (6, 12, 18),
   (6, 13, 20),
   (6, 15, 24),
   (6, 16, 26),
   (7, 13, 19),
   (7, 16, 25),
   (8, 13, 18),
   (8, 14, 20),
   (8, 16, 24),
   (8, 17, 26),
   (9, 10, 11),
   (9, 12, 15),
   (9, 13, 17),
   (10, 13, 16),
   (11, 13, 15),
   (11, 14, 17),
   (12, 13, 14),
   (15, 16, 17),
   (18, 19, 20),
   (18, 21, 24),
   (18, 22, 26),
   (19, 22, 25),
   (20, 22, 24),
   (20, 23, 26),
   (21, 22, 23),
   (24, 25, 26)]

/-- A player loses immediately upon owning one of these triples. -/
def hasLine (marks : Marks) : Prop :=
  ∃ l ∈ lines, marks l.1 ∧ marks l.2.1 ∧ marks l.2.2

/-- Build the lines from all endpoint pairs with integral midpoint in each axis. -/
def geometricLines : List (Nat × Nat × Nat) :=
  (List.range 27).flatMap fun a =>
    (List.range 27).filterMap fun c =>
      if a < c ∧ (a % 3 + c % 3) % 2 = 0 ∧ (a / 3 % 3 + c / 3 % 3) % 2 = 0 ∧ (a / 9 + c / 9) % 2 = 0 then
        some (a,(a + c) / 2, c)
      else none

def insert (m : Marks) (p : Cell) : Marks := fun q => q = p ∨ m q
def free (a b : Marks) (p : Cell) : Prop := ¬ a p ∧ ¬ b p
def empty : Marks := fun _ => False

/-- Finite game-tree semantics for positions reached before any loss.
A winning mover claims an empty cell safely and leaves a losing opponent.
A losing mover has a legal move, and every safe move leaves a winning opponent.
A full board is never classified as a forced loss by the second rule. -/
inductive Outcome : Bool → Marks → Marks → Prop where
  | win {a b : Marks} (p : Cell) : free a b p → ¬ hasLine (insert a p) →
      Outcome false b (insert a p) → Outcome true a b
  | lose {a b : Marks} : (∃ p, free a b p) →
      (∀ p, free a b p → ¬ hasLine (insert a p) → Outcome true b (insert a p)) →
      Outcome false a b

/-- Every full coloring has a monochromatic straight line. -/
theorem noDraw (s : Marks) : hasLine s ∨ hasLine (fun p => ¬s p) := by sorry
/-- The listed triples are precisely the geometric lines. -/
theorem geometry :
    lines.map (fun (a, b, c) => (a.val, b.val, c.val)) = geometricLines := by sorry
/-- With the first stone at the center, the player to move loses. -/
theorem centerWins : Outcome false empty (insert empty 13) := by sorry
theorem lineCount : lines.length = 49 := by
  sorry

def singleton (p : Cell) : Marks := insert empty p

def winsOpening (p : Cell) : Prop := Outcome false empty (singleton p)

def addBit (a : Nat) (p : Cell) := a ||| 2 ^ p.val

def bad (a : Nat) : Bool :=
  lines.any fun l => a.testBit l.1.val && a.testBit l.2.1.val && a.testBit l.2.2.val

def available (a b : Nat) (p : Cell) : Bool := !(a.testBit p.val || b.testBit p.val)

def safePlay (a b : Nat) (p : Cell) : Bool := available a b p && !(bad (addBit a p))

/-- Exact finite search. One can discard moves completing the mover's line;
where both players remain line-free a full board is impossible by noDraw. -/
def search : Nat → Nat → Nat → Bool
  | 0, _, _ => false
  | n + 1, a, b => (List.finRange 27).any fun p =>
      safePlay a b p && !(search n b (addBit a p))

theorem uniqueness_of_evaluations
    (corner : search 27 1 16384 = false)
    (edge : search 27 2 8 = false)
    (face : search 27 16 16384 = false) :
    ∀ p : Cell, winsOpening p ↔ p = 13 := by
  sorry

/-- A sequence of legal, line-free moves from one position to another, with the mover listed first. -/
def SafeHistory : Marks → Marks → List Cell → Marks → Marks → Prop
  | a, b, [], u, v => a = u ∧ b = v
  | a, b, p :: moves, u, v =>
      free a b p ∧ ¬ hasLine (insert a p) ∧ SafeHistory b (insert a p) moves u v

/-- After this center opening and sequence of antipodal replies, cell 2 is a winning reply to 21. -/
theorem nonAntipodalReply :
    ∃ a b : Marks,
      SafeHistory empty empty [13, 0, 26, 1, 25, 3, 23, 4, 22, 10, 16, 11, 15, 14, 12, 18, 8, 21] a b ∧
      (2 : Cell).val ≠ 26 - (21 : Cell).val ∧
      free a b 2 ∧ ¬ hasLine (insert a 2) ∧ Outcome false b (insert a 2) := by
  sorry

end CubicMisere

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

theorem odd_first_nonloss {n d : Nat} (hn : 2 ≤ n) (odd : n % 2 = 1) :
    ∃ (p : Cell n d), ∀ k, survives HasLine k (add empty p) empty := by
  sorry

theorem even_second_nonloss {n d : Nat} (hn : 2 ≤ n) (even : n % 2 = 0) (hd : 0 < d) :
    ∀ k, survives (@HasLine n d) k empty empty := by
  sorry

end Misere

theorem large_cube_misere_draw (hn : 8 ≤ n) : Misere.Draw (@HasLine n 3) := by
  sorry

theorem large_cube_misere_opening_draw (hn : 8 ≤ n) (p : Cell n 3) :
    Misere.DrawAfter (@HasLine n 3) p := by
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
