module
public import Std
@[expose] public section
namespace CubicMisere

abbrev Cell := Fin 27
abbrev Line := Cell × Cell × Cell
abbrev Marks := Cell → Prop

def lines : List Line :=
  [(0,1,2),
   (0,3,6),
   (0,4,8),
   (0,9,18),
   (0,10,20),
   (0,12,24),
   (0,13,26),
   (1,4,7),
   (1,10,19),
   (1,13,25),
   (2,4,6),
   (2,5,8),
   (2,10,18),
   (2,11,20),
   (2,13,24),
   (2,14,26),
   (3,4,5),
   (3,12,21),
   (3,13,23),
   (4,13,22),
   (5,13,21),
   (5,14,23),
   (6,7,8),
   (6,12,18),
   (6,13,20),
   (6,15,24),
   (6,16,26),
   (7,13,19),
   (7,16,25),
   (8,13,18),
   (8,14,20),
   (8,16,24),
   (8,17,26),
   (9,10,11),
   (9,12,15),
   (9,13,17),
   (10,13,16),
   (11,13,15),
   (11,14,17),
   (12,13,14),
   (15,16,17),
   (18,19,20),
   (18,21,24),
   (18,22,26),
   (19,22,25),
   (20,22,24),
   (20,23,26),
   (21,22,23),
   (24,25,26)]

/-- A player loses immediately upon owning one of these triples. -/
def hasLine (marks : Marks) : Prop :=
  ∃ l ∈ lines, marks l.1 ∧ marks l.2.1 ∧ marks l.2.2

/-- Build the lines from all endpoint pairs with integral midpoint in each axis. -/
def geometricLines : List (Nat × Nat × Nat) :=
  (List.range 27).flatMap fun a =>
    (List.range 27).filterMap fun c =>
      if a < c ∧ (a%3+c%3)%2 = 0 ∧ (a/3%3+c/3%3)%2 = 0 ∧ (a/9+c/9)%2 = 0 then
        some (a,(a+c)/2,c)
      else none

def insert (m : Marks) (p : Cell) : Marks := fun q => q = p ∨ m q
def free (a b : Marks) (p : Cell) : Prop := ¬ a p ∧ ¬ b p
def empty : Marks := fun _ => False

/-- Finite game-tree semantics for positions reached before any loss.
A winning mover claims an empty cell safely and leaves a losing opponent.
A losing mover has a legal move, and every safe move leaves a winning opponent.
A full board is never classified as a forced loss by the second rule. -/
inductive Outcome : Bool → Marks → Marks → Prop where
  | win {a b : Marks} (p : Cell) : free a b p → ¬hasLine (insert a p) →
      Outcome false b (insert a p) → Outcome true a b
  | lose {a b : Marks} : (∃ p, free a b p) →
      (∀ p, free a b p → ¬hasLine (insert a p) → Outcome true b (insert a p)) →
      Outcome false a b

/-- Every full coloring has a monochromatic straight line. -/
theorem noDraw (s : Marks) : hasLine s ∨ hasLine (fun p => ¬s p) := by sorry
/-- The listed triples are precisely the geometric lines. -/
theorem geometry :
    lines.map (fun (a,b,c) => (a.val,b.val,c.val)) = geometricLines := by sorry
/-- With the first stone at the center, the player to move loses. -/
theorem centerWins : Outcome false empty (insert empty 13) := by sorry
end CubicMisere

/-! Perfect play on the nine-square board. A mark at cell i has mask 2^i.
    The eight masks are the rows, columns and diagonals in row-major order. -/
namespace Plane
def line (m : Nat) : Bool :=
 ((m &&& 7) == 7) || ((m &&& 56) == 56) || ((m &&& 448) == 448) ||
 ((m &&& 73) == 73) || ((m &&& 146) == 146) || ((m &&& 292) == 292) ||
 ((m &&& 273) == 273) || ((m &&& 84) == 84)
def moves : List Nat := [16,1,256,4,64,2,128,8,32]
def immediate (misere : Bool) (m t p : Nat) : Option Bool :=
  if (m ||| t) &&& p != 0 then some false
  else if line (m ||| p) then some (!misere) else none
def next (a : Option Bool) (child : Unit → Bool) : Bool :=
  match a with
  | some v => v
  | none => !child ()
/-- With strict=true, the mover must win. Otherwise a draw suffices.
    A safe nonterminal move switches these complementary objectives. -/
def canForce (misere : Bool) : Nat → Bool → Nat → Nat → Bool
  | 0, strict, _, _ => !strict
  | k+1, strict, m, t => moves.any fun p =>
      next (immediate misere m t p) (fun _ => canForce misere k (!strict) t (m ||| p))
def opening (misere strict : Bool) (i : Fin 9) : Bool :=
  !canForce misere 8 (!strict) 0 (2^i.val)
theorem ordinary_can_draw (i : Fin 9) : opening false false i = true := by sorry
theorem ordinary_cannot_win (i : Fin 9) : opening false true i = false := by sorry
theorem misere_can_draw (i : Fin 9) : opening true false i = (i.val == 4) := by sorry
theorem misere_cannot_win (i : Fin 9) : opening true true i = false := by sorry
end Plane
