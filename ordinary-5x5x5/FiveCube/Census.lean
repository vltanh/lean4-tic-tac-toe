import FiveCube.Openings

namespace FiveCube

def cells : List Cell :=
  (List.finRange 5).flatMap fun x => (List.finRange 5).flatMap fun y =>
    (List.finRange 5).map fun z => (x,y,z)

@[simp] theorem mem_cells (u : Cell) : u ∈ cells := by
  obtain ⟨x,y,z⟩ := u
  simp [cells]

def firstMoves : List Cell := cells.filter fun a => decide (Minimal frames a)
def replies (a : Cell) : List Cell :=
  let ws := fixing a
  cells.filter fun b => decide (b ≠ a ∧ Minimal ws b)

/-- The ordinary game has a forced first-player win exactly if a row of the
    table consists entirely of first-player wins in the 123-move continuations. -/
theorem case_table_iff : XWins 125 true empty empty ↔
    ∃ a ∈ firstMoves, ∀ b ∈ replies a, AfterReply a b := by
  rw [root_iff]
  simp only [firstMoves, replies, List.mem_filter, mem_cells, true_and, decide_eq_true_eq,
    ReducedOpening]
  constructor
  · rintro ⟨a,hm,h⟩
    exact ⟨a,hm,fun b ⟨hb,hn⟩ => h b hn hb⟩
  · rintro ⟨a,hm,h⟩
    exact ⟨a,hm,fun b hn hb => h b ⟨hb,hn⟩⟩

def representatives : List Cell :=
  [(0,0,0),(0,0,1),(0,0,2),(0,1,2),(0,2,2),(2,2,2)]

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem six_openings : firstMoves = representatives := by decide

theorem opening_orbit_sizes : representatives.map
    (fun a => ((frames.map fun w => applyWord w a).eraseDups).length) =
    [16,48,24,24,12,1] := by decide

theorem reply_counts : representatives.map (fun a => (replies a).length) =
    [23,47,32,27,23,5] := by decide

/-- With a center opening it is enough to evaluate these five ordinary positions. -/
theorem center_replies : replies (2,2,2) =
    [(0,0,0),(0,0,1),(0,0,2),(0,1,2),(0,2,2)] := by decide

theorem center_opening_iff : WinningOpening (2,2,2) ↔
    ∀ b ∈ replies (2,2,2), AfterReply (2,2,2) b := by
  rw [reduced_opening_iff]
  simp only [ReducedOpening, replies, List.mem_filter, mem_cells, true_and, decide_eq_true_eq]
  constructor
  · exact fun h b ⟨hb,hn⟩ => h b hn hb
  · exact fun h b hn hb => h b ⟨hb,hn⟩

/-- One second-player non-loss in each of the six rows excludes a first-player
    forced win from the empty board. -/
theorem no_first_win_iff : ¬XWins 125 true empty empty ↔
    ∀ a ∈ representatives, ∃ b ∈ replies a, ¬AfterReply a b := by
  classical
  rw [case_table_iff, six_openings]
  simp

end FiveCube
