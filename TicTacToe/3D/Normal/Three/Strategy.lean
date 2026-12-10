module

public import TicTacToe.Common.Ordinary

/-! The center opening in ordinary three-by-three-by-three tic-tac-toe. -/

namespace TicTacToe

open Bitboard (bit hasLine index lineMasks marks put)
open Ordinary (Wins winSearch)
open SixCube (empty)

private def targets : List Nat := [7, 56, 448, 73, 146, 292, 273, 84, 3584, 28672, 229376, 37376, 74752, 149504, 139776, 43008, 1835008, 14680064, 117440512, 19136512, 38273024, 76546048, 71565312, 22020096, 262657, 525314, 1050628, 1049601, 263172, 2101256, 4202512, 8405024, 8396808, 2105376, 16810048, 33620096, 67240192, 67174464, 16843008, 16781313, 33562626, 67125252, 67117057, 16785412, 266304, 532608, 1065216, 1056832, 270592]

private theorem targets_eq : lineMasks 3 3 = targets := by
  decide +kernel

private def plans : Array (Fin 27 × Fin 27 × Fin 27 × Fin 27 × Fin 27) :=
  #[
    (1, 25, 4, 7, 22), (0, 26, 3, 6, 23), (1, 25, 4, 7, 22), (0, 26, 1, 2, 25),
    (0, 26, 1, 2, 25), (0, 26, 1, 2, 25), (1, 25, 0, 2, 26), (0, 26, 1, 2, 25),
    (1, 25, 0, 2, 26), (0, 26, 1, 2, 25), (0, 26, 1, 2, 25), (0, 26, 1, 2, 25),
    (0, 26, 1, 2, 25), (0, 0, 0, 0, 0), (0, 26, 2, 1, 24), (0, 26, 1, 2, 25),
    (0, 26, 6, 3, 20), (0, 26, 8, 4, 18), (1, 25, 0, 2, 26), (0, 26, 1, 2, 25),
    (1, 25, 0, 2, 26), (0, 26, 1, 2, 25), (0, 26, 18, 8, 9), (0, 26, 20, 6, 10),
    (3, 23, 0, 6, 26), (0, 26, 24, 2, 12), (5, 21, 2, 8, 24)
  ]

private def center : Fin 27 := 13

private def candidates (q : Fin 27) (a b : Nat) : List (Fin 27) :=
  let (first, forced, fork, win₁, win₂) := plans[q.val]!
  if a == bit center then [first]
  else if a == put (bit center) first then
    if b.testBit forced.val then [fork] else [forced]
  else [win₁, win₂]

private def check (targets : List Nat) (q : Fin 27) : Bool :=
  q == center || (!hasLine targets (bit q) &&
    winSearch targets (List.finRange 27) (candidates q) 3 (bit center) (bit q))

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem all_checked (q : Fin 27) : check (lineMasks 3 3) q = true := by
  rw [targets_eq]
  apply List.all_eq_true.mp _ q (List.mem_finRange q)
  change ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List (Fin 27)).all (check targets) = true
  simp only [List.all_cons, List.all_nil, Bool.and_eq_true_iff, and_true]
  exact ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel⟩

/-- The first player can win on the ordinary three-cube in at most four turns. -/
public theorem ordinary_three_cube_win : Wins (@HasLine 3 3) 4 empty empty := by
  have hn : 0 < 3 := by decide
  let c := Bitboard.cell hn (d := 3) center
  refine ⟨c, ⟨id, id⟩, .inr ⟨?_, ?_⟩⟩
  · let alternative := Bitboard.cell hn (d := 3) (0 : Fin 27)
    have notCenter : alternative ≠ c := by
      intro h
      have e : (0 : Fin 27) = center := by
        simpa [alternative, c] using congrArg (index (n := 3) (d := 3)) h
      have : ¬ ((0 : Fin 27) = center) := by decide
      exact this e
    exact ⟨alternative, fun h => h.elim notCenter id, id⟩
  · intro reply hfree
    let q := index reply
    have ne : q ≠ center := by
      intro e
      have same : reply = c := by simpa [q, c] using congrArg (Bitboard.cell hn (d := 3)) e
      exact hfree.1 (.inl same)
    have checked := all_checked q
    simp only [check, beq_eq_false_iff_ne.mpr ne, Bool.false_or, Bool.and_eq_true_iff,
      Bool.not_eq_true'] at checked
    have noLine : ¬ @HasLine 3 3 (marks (bit q)) := by
      intro line
      exact Bool.noConfusion (checked.1.symm.trans ((Bitboard.hasLine_iff ..).mpr line))
    have continuation :=
      Ordinary.winSearch_sound (d := 3) hn 3 (bit center) (bit q) (candidates q) checked.2
    have single (p : Fin 27) :
        marks (n := 3) (d := 3) (bit p) = SixCube.add empty (Bitboard.cell hn (d := 3) p) := by
      simpa [put] using (Bitboard.marks_put (d := 3) hn 0 p)
    change ¬ HasLine (SixCube.add empty reply) ∧
      Wins HasLine 3 (SixCube.add empty c) (SixCube.add empty reply)
    simpa only [single, Bitboard.cell_index, q, c] using And.intro noLine continuation

end TicTacToe
