import SixCube.Defense

namespace SixCube.Board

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
  | .falling, t => ⟨5 - t.val, by omega⟩

def point (l : Line) (t : Coord) : Cell :=
  (axisValue l.1 t, axisValue l.2.1 t, axisValue l.2.2 t)

/-- Orient a full line so that its first varying coordinate increases. -/
def oriented (l : Line) : Bool :=
  match l.1, l.2.1, l.2.2 with
  | .rising, _, _ => true
  | .fixed _, .rising, _ => true
  | .fixed _, .fixed _, .rising => true
  | _, _, _ => false

/-- Each accepted line contains six distinct cells. -/
theorem point_injective {l : Line} (hl : oriented l = true) {s t : Coord}
    (h : point l s = point l t) : s = t := by
  rcases l with ⟨x, y, z⟩
  cases x <;> cases y <;> cases z <;>
    simp_all [oriented, point, axisValue]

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
def number (p : Cell) : Nat := 36*p.1.val + 6*p.2.1.val + p.2.2.val

theorem number_lt (p : Cell) : number p < 216 := by
  rcases p with ⟨⟨x,hx⟩,⟨y,hy⟩,⟨z,hz⟩⟩
  simp [number]
  omega

/-- The full six points of at least one enumerated line belong to Maker. -/
def win (m : Marks Cell) : Prop := ∃ l ∈ lines, ∀ t, m (point l t)

/-- Lines hit by an earlier Breaker mark can never witness a Maker win.
    On every other line, completion entails owning its assigned local target. -/
theorem local_target_of_win (assigned : Line → Marks Cell) {m b : Marks Cell}
    (disjoint : ∀ q, m q → ¬b q)
    (onLine : ∀ l ∈ lines, ∀ q, assigned l q → ∃ t, q = point l t)
    (hm : win m) :
    ∃ l ∈ lines, (∀ t, ¬b (point l t)) ∧ ∀ q, assigned l q → m q := by
  obtain ⟨l, hl, complete⟩ := hm
  refine ⟨l, hl, fun t => disjoint _ (complete t), ?_⟩
  intro q hq
  obtain ⟨t, rfl⟩ := onLine l hl q hq
  exact complete t

set_option maxRecDepth 32768 in
theorem line_count : lines.length = 148 := by decide

set_option maxRecDepth 32768 in
theorem cell_count : cells.length = 216 := by decide

set_option maxRecDepth 32768 in
set_option maxHeartbeats 4000000 in
/-- Endpoint pairs in the canonical orientation are all different. -/
theorem endpoints_nodup :
    (lines.map (fun l => (number (point l 0), number (point l 5)))).Nodup := by decide

/-- The actual root book is supplied by the machine certificate outside Lean.
    This theorem gives the two defensive guarantees from that precise input. -/
theorem draw_of_book (book : Book win empty empty) :
    (∀ n, survives win n empty empty) ∧
    (∀ (p : Cell) n, survives win n empty (add empty p)) :=
  book_either_order book

end SixCube.Board
