module

public import TicTacToe.Common.Positional

/-! The geometric board for the six-cube. -/

@[expose] public section

namespace SixCube

namespace Board

abbrev Coord := Fin 6
abbrev Cell := Coord × Coord × Coord

/-- The first and last coordinates have absolute difference zero or five. -/
inductive Axis where
  | fixed (v : Coord)
  | rising
  | falling
deriving DecidableEq, Repr

abbrev Line := Axis × Axis × Axis

def axisValue : Axis → Coord → Coord
  | .fixed v, _ => v
  | .rising, t => t
  | .falling, t => Fin.rev t

def point (l : Line) (t : Coord) : Cell :=
  (axisValue l.1 t, axisValue l.2.1 t, axisValue l.2.2 t)

/-- Orient a full line so that its first varying coordinate increases. -/
def oriented (l : Line) : Bool :=
  match l.1, l.2.1, l.2.2 with
  | .rising, _, _ => true
  | .fixed _, .rising, _ => true
  | .fixed _, .fixed _, .rising => true
  | _, _, _ => false

def axes : List Axis := (List.finRange 6).map Axis.fixed ++ [.rising, .falling]

def lines : List Line :=
  axes.flatMap fun x => axes.flatMap fun y =>
    axes.filterMap fun z =>
      let l := (x, y, z)
      if oriented l then some l else none

def cells : List Cell :=
  (List.finRange 6).flatMap fun x => (List.finRange 6).flatMap fun y =>
    (List.finRange 6).map fun z => (x, y, z)

/-- Zero-based numbering used in the computer certificate. -/
def number (p : Cell) : Nat := 36 * p.1.val + 6 * p.2.1.val + p.2.2.val

/-- The full six points of at least one enumerated line belong to Maker. -/
def win (m : Marks Cell) : Prop := ∃ l ∈ lines, ∀ t, m (point l t)

end Board

end SixCube
