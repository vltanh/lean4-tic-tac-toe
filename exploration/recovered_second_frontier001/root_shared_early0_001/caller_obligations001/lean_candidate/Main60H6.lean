import FiveCube.CounterDefense

namespace FiveCube.Main60H6

/-!
A conditional ordinary-game adapter for the restricted main60 H6 domain.
The supplied H7 books are genuine Lean LocalBooks. No Python receipt, compiled
census, external archive or concrete main60 book is assumed by this module.
-/

/-- Cell 60 in the numerical convention 25*x + 5*y + z. -/
def reply60 : Cell := (2, 2, 0)

/-- The five existing O marks: numerical cells 4, 31, 33, 62, 91. -/
def beforeO5 : Marks := fun u =>
  u = (0, 0, 4) ∨ u = (1, 1, 1) ∨ u = (1, 1, 3) ∨
  u = (2, 2, 2) ∨ u = (3, 3, 1)

def afterO6 : Marks := put beforeO5 reply60

/-- Exactly the H6 admission guard used by the restricted wrapper.
The final field says that every currently legal winning X move is cell 60.
An empty set of such moves is allowed. No domain cardinality theorem is stated. -/
structure Start (x : Marks) : Prop where
  six : ∃ occupied : List Cell,
    occupied.Nodup ∧ occupied.length = 6 ∧ ∀ u, x u ↔ u ∈ occupied
  base : x (0, 0, 0) ∧ x (0, 0, 1) ∧ x (4, 4, 0)
  disjoint : ∀ u, x u → ¬beforeO5 u
  safe : ¬HasLine x
  legal : Free x beforeO5 reply60
  winning_holes : ∀ p, Free x beforeO5 p → HasLine (put x p) → p = reply60

/-- Blocking every current X winning hole makes each legal next X move safe. -/
theorem next_safe (x : Marks) (start : Start x) (p : Cell)
    (available : Free x afterO6 p) : ¬HasLine (put x p) := by
  intro win
  have before : Free x beforeO5 p :=
    ⟨available.1, fun old => available.2 (Or.inr old)⟩
  have blocked : p = reply60 := start.winning_holes p before win
  exact available.2 (Or.inl blocked)

/-- The unproved concrete premise: after every admitted, nonwinning X7,
supply an actual legal O7 and a Lean LocalBook at the resulting equal board.
The books may use any valid finite or local defense internally. -/
def ChildBooks (x : Marks) : Prop :=
  ∀ p, Free x afterO6 p → ¬HasLine (put x p) →
    ∃ q, Free (put x p) afterO6 q ∧
      SixCube.LocalBook HasLine (put x p) (put afterO6 q)

/-- Playing O6=60 and then the supplied H7 books prevents an ordinary X win
at every horizon. Fuel counts individual moves, and the starting turn is O.
This theorem does not construct the required ChildBooks. -/
theorem nonloss (fuel : Nat) (x : Marks) (start : Start x)
    (children : ChildBooks x) : ¬XWins fuel false x beforeO5 := by
  apply CounterDefense.reply_nonloss fuel x beforeO5 reply60 start.safe start.legal
  intro afterO
  apply CounterDefense.replies_nonloss afterO x afterO6 start.safe
  intro p available rest
  obtain ⟨q, legal, book⟩ := children p available (next_safe x start p available)
  exact LocalDefense.reply_nonloss rest (put x p) afterO6 q legal book

end FiveCube.Main60H6
