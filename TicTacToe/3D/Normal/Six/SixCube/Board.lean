module

public import TicTacToe.«3D».Normal.Six.SixCube.Defense

@[expose] public section

namespace SixCube.Board

/-- Each accepted line contains six distinct cells. -/
theorem point_injective {l : Line} (hl : oriented l = true) {s t : Coord}
    (h : point l s = point l t) : s = t := by
  rcases l with ⟨x, y, z⟩
  cases x <;> cases y <;> cases z <;>
    simp_all [oriented, point, axisValue]

theorem number_lt (p : Cell) : number p < 216 := by
  rcases p with ⟨⟨x,hx⟩,⟨y,hy⟩,⟨z,hz⟩⟩
  simp [number]
  omega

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

/-- A valid root book yields a nonlosing strategy in either move order. -/
theorem draw_of_book (book : Book win empty empty) :
    (∀ n, survives win n empty empty) ∧
    (∀ (p : Cell) n, survives win n empty (add empty p)) :=
  book_either_order book

end SixCube.Board
