module

public import Std
/-!
The players mark empty cells alternately with distinct symbols. A player
who fills a straight line with their own marks loses. Cell `13` is the center
of the cube in the numbering `x + 3*y + 9*z`.

`Outcome false a b` means the player to move with marks `a` against marks `b`
loses. The uniqueness theorem takes the minimax values after a particular
second move for each noncentral opening orbit as hypotheses.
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

def flip (p : Cell) : Cell := ⟨26 - p.val, by omega⟩

/-- After this center opening and sequence of antipodal replies, cell 2 is a winning reply to 21. -/
theorem nonAntipodalReply :
    ∃ a b : Marks,
      SafeHistory empty empty [13, 0, 26, 1, 25, 3, 23, 4, 22, 10, 16, 11, 15, 14, 12, 18, 8, 21] a b ∧
      (2 : Cell) ≠ flip 21 ∧ free a b 2 ∧ ¬ hasLine (insert a 2) ∧ Outcome false b (insert a 2) := by
  sorry

end CubicMisere
