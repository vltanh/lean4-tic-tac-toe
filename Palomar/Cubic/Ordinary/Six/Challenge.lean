module

public import Std

/-!
In ordinary six-cube tic-tac-toe, a line is the full run of six cells
in any axis, plane diagonal or space diagonal direction. In the safety
game, the attacker moves first and wins immediately upon completing a
line. The defender must take a free cell whenever one remains.

Disjoint local guards compose, and a valid opening book for the empty
board supplies a nonlosing strategy in either move order. The hypothesis
of `draw_of_book` is a valid book for this board. The archived strategy
and local replies supply the book in the separate certificate replay.
-/

@[expose] public section

namespace SixCube

universe u v

abbrev Marks (α : Type u) := α → Prop

def empty {α : Type u} : Marks α := fun _ => False

def add {α : Type u} (m : Marks α) (p : α) : Marks α := fun q => q = p ∨ m q

def record {α : Type u} (b : Marks α) (r : Option α) : Marks α :=
  match r with
  | none => b
  | some q => add b q

def free {α : Type u} (m b : Marks α) (q : α) : Prop := ¬m q ∧ ¬b q

/-- The defender must mark a free point whenever any remain. -/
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

/-- An invariant describing positions from which a defense can be maintained.
    A local policy may pass. Extra defender marks preserve its invariant. -/
structure Guard (α : Type u) (win : Marks α → Prop) where
  holds : Marks α → Marks α → Prop
  safe : ∀ {m b}, holds m b → ¬win m
  extra : ∀ {m b b'}, holds m b → (∀ q, b q → b' q) → holds m b'
  step : ∀ {m b}, holds m b → ∀ p, free m b p →
    ∃ r : Option α, (∀ q, r = some q → free (add m p) b q) ∧
      holds (add m p) (record b r)

/-- An opening book branches on every free attacker move. Each branch takes a
    legal defender reply and ends in a further book or an invariant leaf. -/
inductive Book {α : Type u} (win : Marks α → Prop) : Marks α → Marks α → Prop where
  | leaf {m b} (G : Guard α win) (h : G.holds m b) : Book win m b
  | fork {m b} (safe : ¬win m)
      (reply : (p : α) → free m b p → Option α)
      (after : ∀ p, free m b p → ¬win (add m p))
      (allowed : ∀ p hp, legal (add m p) b (reply p hp))
      (child : ∀ p hp, Book win (add m p) (record b (reply p hp))) :
      Book win m b

/-- The sigma type is the disjoint union of component boards. Unassigned
    points can form one further component whose win predicate is False. -/
def localMarks {ι : Type u} {C : ι → Type v}
    (marks : Marks (Sigma C)) (i : ι) : Marks (C i) := fun q => marks ⟨i, q⟩

theorem disjoint_defenses {ι : Type u} {C : ι → Type v}
    {target : ∀ i, Marks (C i) → Prop} (G : ∀ i, Guard (C i) (target i))
    {m b : Marks (Sigma C)}
    (ready : ∀ i, (G i).holds (localMarks m i) (localMarks b i)) (n : Nat) :
    survives (fun marks => ∃ i, target i (localMarks marks i)) n m b := by
  sorry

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

theorem cell_count : cells.length = 216 := by
  sorry

theorem line_count : lines.length = 148 := by
  sorry

theorem endpoints_nodup :
    (lines.map (fun l => (number (point l 0), number (point l 5)))).Nodup := by
  sorry

theorem draw_of_book (book : Book win empty empty) :
    (∀ n, survives win n empty empty) ∧
    (∀ (p : Cell) n, survives win n empty (add empty p)) := by
  sorry

theorem six_cube_draw :
    (∀ n, survives win n empty empty) ∧
      (∀ (p : Cell) n, survives win n empty (add empty p)) := by
  sorry

end Board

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

theorem ordinary_six_cube_draw : OrdinaryDraw 6 3 := by
  sorry

end TicTacToe
