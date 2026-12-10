import FiveCube.Positions
import FiveCube.LocalDefense
import TicTacToe.Common.LocalMoves

namespace FiveCube.BitboardDefense

/-- A geometric line in the cell numbering used by the external books. -/
def lineMask (l : FiveCube.Line) : Nat :=
  TicTacToe.Bitboard.mask ((List.finRange 5).map fun t => idOf (point l t))

/-- Both parametrizations have the same mask; duplicate masks are removed. -/
def targets : List Nat :=
  ((patterns.filter proper).map lineMask).eraseDups

theorem target_count : targets.length = 109 := by
  set_option maxHeartbeats 0 in decide +kernel

theorem lineMask_mem (l : FiveCube.Line) (valid : proper l = true) :
    lineMask l ∈ targets := by
  apply List.mem_eraseDups.mpr
  exact List.mem_map.mpr ⟨l, List.mem_filter.mpr ⟨mem_patterns l, valid⟩, rfl⟩

def marks (a : Nat) : FiveCube.Marks :=
  liftMarks (TicTacToe.LocalFamilies.marked (size := 125) a)

theorem cellOf_injective : Function.Injective cellOf := by
  intro p q same
  simpa using congrArg idOf same

@[simp] theorem restrict_marks (a : Nat) :
    SixCube.restrictMarks cellOf (marks a) =
      TicTacToe.LocalFamilies.marked (size := 125) a := by
  funext p
  simp [SixCube.restrictMarks, marks, liftMarks]

theorem winning_target (m : FiveCube.Marks) (win : HasLine m) :
    TicTacToe.LocalFamilies.Win targets (SixCube.restrictMarks cellOf m) := by
  obtain ⟨l, valid, owned⟩ := win
  refine ⟨lineMask l, lineMask_mem l valid, ?_⟩
  intro p on
  obtain ⟨q, listed, same⟩ := (TicTacToe.Bitboard.mask_bit _ p.val).mp on
  obtain ⟨t, _, rfl⟩ := List.mem_map.mp listed
  have eq : idOf (point l t) = p := Fin.ext same
  change m (cellOf p)
  rw [← eq, cell_id]
  exact owned t

theorem geometric_line (m : FiveCube.Marks)
    (win : TicTacToe.LocalFamilies.Win targets (SixCube.restrictMarks cellOf m)) :
    HasLine m := by
  obtain ⟨target, listed, owned⟩ := win
  obtain ⟨l, filtered, rfl⟩ := List.mem_map.mp (List.mem_eraseDups.mp listed)
  refine ⟨l, (List.mem_filter.mp filtered).2, ?_⟩
  intro t
  have bit : (lineMask l).testBit (idOf (point l t)).val = true :=
    (TicTacToe.Bitboard.mask_bit ..).mpr
      ⟨idOf (point l t), List.mem_map.mpr ⟨t, List.mem_finRange t, rfl⟩, rfl⟩
  simpa [SixCube.restrictMarks] using owned (idOf (point l t)) bit

theorem hasLine_iff (m : FiveCube.Marks) :
    HasLine m ↔ TicTacToe.LocalFamilies.Win targets (SixCube.restrictMarks cellOf m) :=
  ⟨winning_target m, geometric_line m⟩

@[simp] theorem marks_put (a : Nat) (p : Fin 125) :
    marks (TicTacToe.Bitboard.put a p) = FiveCube.put (marks a) (cellOf p) := by
  unfold marks
  rw [TicTacToe.LocalFamilies.marked_put]
  funext u
  have same : idOf u = p ↔ u = cellOf p :=
    ⟨fun h => by simpa using congrArg cellOf h, fun h => by rw [h, id_cell]⟩
  change (idOf u = p ∨ TicTacToe.LocalFamilies.marked a (idOf u)) =
    (u = cellOf p ∨ TicTacToe.LocalFamilies.marked a (idOf u))
  rw [propext same]

/-- Numeric local books retain their ordinary guarantee on the tuple board. -/
theorem book (a b : Nat)
    (certified : SixCube.LocalBook (TicTacToe.LocalFamilies.Win targets)
      (TicTacToe.LocalFamilies.marked (size := 125) a)
      (TicTacToe.LocalFamilies.marked (size := 125) b)) :
    SixCube.LocalBook HasLine (marks a) (marks b) := by
  let guard := ((SixCube.LocalBook.guard (TicTacToe.LocalFamilies.Win targets)).embed
    cellOf cellOf_injective).cover winning_target
  apply SixCube.LocalBook.leaf guard
  change (SixCube.LocalBook.guard (TicTacToe.LocalFamilies.Win targets)).holds
    (SixCube.restrictMarks cellOf (marks a)) (SixCube.restrictMarks cellOf (marks b))
  rw [restrict_marks, restrict_marks]
  exact ⟨_, fun _ => id, certified⟩

/-- Exact disjointness and line coverage checks compose Lean-proved components. -/
theorem parts_book (a b : Nat) (parts : List (TicTacToe.LocalFamilies.Part 125))
    (proofs : TicTacToe.LocalFamilies.PartsProofs parts)
    (checked : TicTacToe.LocalFamilies.checkParts targets a b parts = true) :
    SixCube.LocalBook HasLine (marks a) (marks b) :=
  book a b (TicTacToe.LocalFamilies.compose targets a b parts proofs checked)

theorem parts_nonloss (fuel a b : Nat) (parts : List (TicTacToe.LocalFamilies.Part 125))
    (proofs : TicTacToe.LocalFamilies.PartsProofs parts)
    (checked : TicTacToe.LocalFamilies.checkParts targets a b parts = true) :
    ¬XWins fuel true (marks a) (marks b) :=
  LocalDefense.book_nonloss fuel _ _ (parts_book a b parts proofs checked)

/-- A checked numeric O reply reaches the same proved book on the cube. -/
theorem parts_reply_nonloss (fuel a b : Nat) (q : Fin 125)
    (legal : TicTacToe.Bitboard.vacant a b q = true)
    (parts : List (TicTacToe.LocalFamilies.Part 125))
    (proofs : TicTacToe.LocalFamilies.PartsProofs parts)
    (checked : TicTacToe.LocalFamilies.checkParts targets a
      (TicTacToe.Bitboard.put b q) parts = true) :
    ¬XWins fuel false (marks a) (marks b) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf q)
  · simpa [SixCube.free, Free, marks, liftMarks] using
      (TicTacToe.LocalFamilies.available a b q).mp legal
  · simpa only [marks_put] using
      parts_book a (TicTacToe.Bitboard.put b q) parts proofs checked

/-- A complete numeric response table can be composed before its next X move. -/
theorem moves_book (a b : Nat) (moves : List (Fin 125 × Fin 125))
    (checked : TicTacToe.LocalFamilies.checksMoves targets a b moves = true)
    (proofs : TicTacToe.LocalFamilies.MoveProofs targets a b moves) :
    SixCube.LocalBook HasLine (marks a) (marks b) :=
  book a b (TicTacToe.LocalFamilies.with_moves targets a b moves checked proofs)

end FiveCube.BitboardDefense
