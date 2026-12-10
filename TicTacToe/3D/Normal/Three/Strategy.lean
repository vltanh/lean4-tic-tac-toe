module

public import TicTacToe.Common.OrdinaryNode

/-! Opening strategies on the ordinary three-cube. -/

namespace TicTacToe

open Bitboard (bit hasLine index lineMasks marks put)
open Ordinary (Wins winSearch)
open SixCube (add empty free)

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

private abbrev centerCell : Cell 3 3 := Bitboard.cell (by decide : 0 < 3) center

private theorem centerCell_eq : centerCell = fun _ => 1 := by
  apply funext
  exact (by decide +kernel : ∀ i : Fin 3, centerCell i = 1)

private theorem marks_single (p : Fin 27) :
    marks (n := 3) (d := 3) (bit p) = add empty (Bitboard.cell (by decide : 0 < 3) p) := by
  simpa [put] using (Bitboard.marks_put (d := 3) (by decide : 0 < 3) 0 p)

private theorem center_continuations :
    (∃ q, free (add empty centerCell) empty q) ∧
      ∀ q, free (add empty centerCell) empty q →
        ¬ HasLine (add empty q) ∧ Wins HasLine 3 (add empty centerCell) (add empty q) := by
  have hn : 0 < 3 := by decide
  let c := centerCell
  refine ⟨?_, ?_⟩
  · let alternative := Bitboard.cell hn (d := 3) (0 : Fin 27)
    have notCenter : alternative ≠ c := by
      intro h
      have e : (0 : Fin 27) = center := by
        simpa [alternative, c, centerCell] using congrArg (index (n := 3) (d := 3)) h
      have : ¬ ((0 : Fin 27) = center) := by decide
      exact this e
    exact ⟨alternative, fun h => h.elim notCenter id, id⟩
  · intro reply hfree
    let q := index reply
    have ne : q ≠ center := by
      intro e
      have same : reply = c := by simpa [q, c, centerCell] using congrArg (Bitboard.cell hn (d := 3)) e
      exact hfree.1 (.inl same)
    have checked := all_checked q
    simp only [check, beq_eq_false_iff_ne.mpr ne, Bool.false_or, Bool.and_eq_true_iff,
      Bool.not_eq_true'] at checked
    have noLine : ¬ @HasLine 3 3 (marks (bit q)) := by
      intro line
      exact Bool.noConfusion (checked.1.symm.trans ((Bitboard.hasLine_iff ..).mpr line))
    have continuation :=
      Ordinary.winSearch_sound (d := 3) hn 3 (bit center) (bit q) (candidates q) checked.2
    change ¬ HasLine (SixCube.add empty reply) ∧
      Wins HasLine 3 (SixCube.add empty c) (SixCube.add empty reply)
    simpa only [marks_single, Bitboard.cell_index, q, c, centerCell] using And.intro noLine continuation

/-- The first player can win on the ordinary three-cube in at most four turns. -/
public theorem ordinary_three_cube_win : Wins (@HasLine 3 3) 4 empty empty :=
  ⟨centerCell, ⟨id, id⟩, .inr center_continuations⟩

private def replyTactics : Array (List (Nat × Ordinary.Tactic 27)) := #[
  [(2, .force 2 24 (.force 12 14 (.fork 3 21 23))), (10668068, .force 1 25 (.fork 4 7 22)),
   (8, .force 6 20 (.force 10 16 (.fork 1 19 25))), (16, .force 8 18 (.force 9 17 (.fork 2 5 24))),
   (34078912, .force 3 23 (.fork 4 5 22)), (256, .force 4 22 (.fork 1 7 25)),
   (512, .force 18 8 (.force 4 22 (.fork 1 7 25))), (1024, .force 20 6 (.force 3 23 (.fork 2 11 24))),
   (4096, .force 24 2 (.force 1 25 (.fork 4 7 22))), (65536, .force 1 25 (.fork 7 4 19)),
   (262144, .force 9 17 (.fork 10 11 16)), (1048576, .force 10 16 (.fork 1 19 25)),
   (4194304, .force 1 25 (.fork 19 7 10)), (16777216, .force 12 14 (.fork 3 21 23)),
   (67108864, .force 5 21 (.fork 2 8 24))],
  [(1, .force 2 24 (.force 12 14 (.fork 3 21 23))), (4, .force 0 26 (.force 14 12 (.fork 3 6 23))),
   (8, .force 0 26 (.fork 4 8 22)), (16, .force 7 19 (.force 10 16 (.fork 0 20 26))),
   (2136608, .force 0 26 (.fork 3 6 23)), (64, .force 3 23 (.fork 4 5 22)),
   (128, .force 4 22 (.fork 0 8 26)), (17039616, .force 3 23 (.fork 0 6 26)),
   (1024, .force 19 7 (.force 4 22 (.fork 0 8 26))), (16384, .force 2 24 (.fork 4 6 22)),
   (65536, .force 0 26 (.fork 6 3 20)), (131072, .force 0 26 (.fork 8 4 18)),
   (524288, .force 10 16 (.fork 0 20 26)), (68157440, .force 5 21 (.fork 2 8 24)),
   (4194304, .force 0 26 (.fork 18 8 9)), (8388608, .force 0 26 (.fork 20 6 10)),
   (33554432, .force 0 26 (.fork 24 2 12))],
  [(10654217, .force 1 25 (.fork 4 7 22)), (2, .force 0 26 (.force 14 12 (.fork 3 6 23))),
   (16, .force 6 20 (.force 11 15 (.fork 0 3 26))), (32, .force 8 18 (.force 10 16 (.fork 0 4 20))),
   (64, .force 4 22 (.fork 0 8 26)), (50856064, .force 3 23 (.fork 0 6 26)),
   (256, .force 5 21 (.fork 3 4 23)), (1024, .force 18 8 (.force 5 21 (.fork 0 9 26))),
   (2048, .force 20 6 (.force 4 22 (.fork 0 8 10))), (16384, .force 26 0 (.force 1 25 (.fork 4 7 22))),
   (65536, .force 1 25 (.fork 7 4 19)), (262144, .force 10 16 (.fork 0 20 26)),
   (1048576, .force 11 15 (.fork 9 10 17)), (4194304, .force 1 25 (.fork 19 7 10)),
   (67108864, .force 14 12 (.fork 5 21 23))],
  [(1, .force 6 20 (.force 10 16 (.fork 1 19 25))), (2, .force 0 26 (.fork 4 8 22)),
   (4, .force 1 25 (.fork 4 7 22)), (16, .force 5 21 (.force 12 14 (.fork 0 24 26))),
   (32, .force 4 22 (.fork 0 8 26)), (64, .force 0 26 (.force 16 10 (.fork 1 2 25))),
   (560768, .force 0 26 (.fork 1 2 25)), (1310976, .force 1 25 (.fork 0 2 26)),
   (4096, .force 21 5 (.force 4 22 (.fork 0 8 26))), (16384, .force 0 26 (.fork 2 1 24)),
   (65536, .force 1 25 (.fork 7 4 19)), (131072, .force 0 26 (.fork 8 4 18)),
   (2097152, .force 12 14 (.fork 0 24 26)), (4194304, .force 0 26 (.fork 18 8 9)),
   (8388608, .force 0 26 (.fork 20 6 10)), (83886080, .force 7 19 (.fork 1 4 25)),
   (33554432, .force 0 26 (.fork 24 2 12))],
  [(1, .force 8 18 (.force 9 17 (.fork 2 5 24))), (2, .force 7 19 (.force 10 16 (.fork 0 20 26))),
   (4, .force 6 20 (.force 11 15 (.fork 0 3 26))), (8, .force 5 21 (.force 12 14 (.fork 0 24 26))),
   (32, .force 3 23 (.force 14 12 (.fork 0 6 26))), (64, .force 2 24 (.force 15 11 (.fork 0 1 26))),
   (128, .force 1 25 (.force 16 10 (.fork 0 2 26))), (256, .force 0 26 (.force 17 9 (.fork 1 2 25))),
   (2661888, .force 0 26 (.fork 1 2 25)), (16384, .force 0 26 (.fork 2 1 24)),
   (65536, .force 0 26 (.fork 6 3 20)), (1441792, .force 1 25 (.fork 0 2 26)),
   (4194304, .force 0 26 (.fork 18 8 9)), (8388608, .force 0 26 (.fork 20 6 10)),
   (16777216, .force 3 23 (.fork 0 6 26)), (33554432, .force 0 26 (.fork 24 2 12)),
   (67108864, .force 5 21 (.fork 2 8 24))],
  [(1, .force 1 25 (.fork 4 7 22)), (2, .force 0 26 (.fork 3 6 23)),
   (4, .force 8 18 (.force 10 16 (.fork 0 4 20))), (8, .force 4 22 (.fork 0 8 26)),
   (16, .force 3 23 (.force 14 12 (.fork 0 6 26))), (1310784, .force 1 25 (.fork 0 2 26)),
   (2662016, .force 0 26 (.fork 1 2 25)), (256, .force 2 24 (.force 16 10 (.fork 0 1 26))),
   (16384, .force 23 3 (.force 4 22 (.fork 0 8 26))), (65536, .force 0 26 (.fork 6 3 20)),
   (131072, .force 0 26 (.fork 8 4 18)), (4194304, .force 0 26 (.fork 18 8 9)),
   (8388608, .force 14 12 (.fork 2 24 26)), (83886080, .force 7 19 (.fork 1 4 25)),
   (33554432, .force 0 26 (.fork 24 2 12))],
  [(34078723, .force 3 23 (.fork 4 5 22)), (4, .force 4 22 (.fork 0 8 26)),
   (8, .force 0 26 (.force 16 10 (.fork 1 2 25))), (16, .force 2 24 (.force 15 11 (.fork 0 1 26))),
   (11685408, .force 1 25 (.fork 0 2 26)), (128, .force 8 18 (.force 12 14 (.fork 0 4 24))),
   (256, .force 7 19 (.fork 1 4 25)), (4096, .force 18 8 (.force 7 19 (.fork 0 9 26))),
   (32768, .force 24 2 (.force 4 22 (.fork 0 8 12))), (65536, .force 26 0 (.force 3 23 (.fork 2 14 24))),
   (262144, .force 12 14 (.fork 0 24 26)), (4194304, .force 1 25 (.fork 19 7 10)),
   (16777216, .force 15 11 (.fork 9 12 17)), (67108864, .force 16 10 (.fork 7 19 25))],
  [(1, .force 3 23 (.fork 4 5 22)), (2, .force 4 22 (.fork 0 8 26)),
   (17039364, .force 3 23 (.fork 0 6 26)), (2661928, .force 0 26 (.fork 1 2 25)),
   (16, .force 1 25 (.force 16 10 (.fork 0 2 26))), (64, .force 8 18 (.force 12 14 (.fork 0 4 24))),
   (256, .force 6 20 (.force 14 12 (.fork 0 3 26))), (16384, .force 0 26 (.fork 2 1 24)),
   (65536, .force 25 1 (.force 4 22 (.fork 0 8 26))), (131072, .force 0 26 (.fork 8 4 18)),
   (68157440, .force 5 21 (.fork 2 8 24)), (4194304, .force 0 26 (.fork 18 8 9)),
   (8388608, .force 0 26 (.fork 20 6 10)), (33554432, .force 16 10 (.fork 6 20 26))],
  [(1, .force 4 22 (.fork 1 7 25)), (34078722, .force 3 23 (.fork 0 6 26)),
   (4, .force 5 21 (.fork 3 4 23)), (10788360, .force 1 25 (.fork 0 2 26)),
   (16, .force 0 26 (.force 17 9 (.fork 1 2 25))), (32, .force 2 24 (.force 16 10 (.fork 0 1 26))),
   (64, .force 7 19 (.fork 1 4 25)), (128, .force 6 20 (.force 14 12 (.fork 0 3 26))),
   (16384, .force 20 6 (.force 7 19 (.fork 0 10 26))), (65536, .force 24 2 (.force 5 21 (.fork 0 12 26))),
   (131072, .force 26 0 (.force 4 22 (.fork 1 7 25))), (1048576, .force 14 12 (.fork 2 24 26)),
   (4194304, .force 1 25 (.fork 19 7 10)), (16777216, .force 16 10 (.fork 6 20 26)),
   (67108864, .force 17 9 (.fork 11 14 15))],
  [(1, .force 18 8 (.force 4 22 (.fork 1 7 25))), (2, .force 0 26 (.fork 3 6 23)),
   (4, .force 1 25 (.fork 4 7 22)), (2621624, .force 0 26 (.fork 1 2 25)),
   (1048896, .force 1 25 (.fork 0 2 26)), (1024, .force 11 15 (.force 12 14 (.fork 0 24 26))),
   (2048, .force 10 16 (.fork 0 20 26)), (4096, .force 15 11 (.force 10 16 (.fork 0 20 26))),
   (16384, .force 0 26 (.fork 2 1 24)), (32768, .force 12 14 (.fork 0 24 26)),
   (65536, .force 0 26 (.fork 6 3 20)), (131072, .force 0 26 (.fork 8 4 18)),
   (262144, .force 0 26 (.force 22 4 (.fork 1 2 25))), (4194304, .force 1 25 (.fork 19 7 10)),
   (8388608, .force 0 26 (.fork 20 6 10)), (16777216, .force 3 23 (.fork 0 6 26)),
   (33554432, .force 0 26 (.fork 24 2 12)), (67108864, .force 5 21 (.fork 2 8 24))],
  [(1, .force 20 6 (.force 3 23 (.fork 2 11 24))), (2, .force 19 7 (.force 4 22 (.fork 0 8 26))),
   (4, .force 18 8 (.force 5 21 (.fork 0 9 26))), (2134200, .force 0 26 (.fork 1 2 25)),
   (8388928, .force 1 25 (.fork 0 2 26)), (512, .force 11 15 (.force 12 14 (.fork 0 24 26))),
   (2048, .force 9 17 (.force 14 12 (.fork 0 18 26))), (16384, .force 0 26 (.fork 2 1 24)),
   (65536, .force 0 26 (.fork 6 3 20)), (131072, .force 0 26 (.fork 8 4 18)),
   (262144, .force 2 24 (.force 21 5 (.fork 0 1 26))), (524288, .force 1 25 (.force 22 4 (.fork 0 2 26))),
   (1048576, .force 0 26 (.force 23 3 (.fork 1 2 25))), (4194304, .force 0 26 (.fork 18 8 9)),
   (16777216, .force 3 23 (.fork 0 6 26)), (33554432, .force 0 26 (.fork 24 2 12)),
   (67108864, .force 5 21 (.fork 2 8 24))],
  [(1, .force 1 25 (.fork 4 7 22)), (2, .force 0 26 (.fork 3 6 23)),
   (4, .force 20 6 (.force 4 22 (.fork 0 8 10))), (2658488, .force 0 26 (.fork 1 2 25)),
   (262464, .force 1 25 (.fork 0 2 26)), (512, .force 10 16 (.fork 0 20 26)),
   (1024, .force 9 17 (.force 14 12 (.fork 0 18 26))), (16384, .force 17 9 (.force 10 16 (.fork 0 20 26))),
   (65536, .force 0 26 (.fork 6 3 20)), (131072, .force 14 12 (.fork 2 24 26)),
   (1048576, .force 2 24 (.force 22 4 (.fork 0 1 26))), (4194304, .force 0 26 (.fork 18 8 9)),
   (8388608, .force 0 26 (.fork 20 6 10)), (16777216, .force 3 23 (.fork 0 6 26)),
   (33554432, .force 0 26 (.fork 24 2 12)), (67108864, .force 5 21 (.fork 2 8 24))],
  [(1, .force 24 2 (.force 1 25 (.fork 4 7 22))), (2, .force 0 26 (.fork 3 6 23)),
   (4, .force 1 25 (.fork 4 7 22)), (8, .force 21 5 (.force 4 22 (.fork 0 8 26))),
   (527536, .force 0 26 (.fork 1 2 25)), (64, .force 18 8 (.force 7 19 (.fork 0 9 26))),
   (1048832, .force 1 25 (.fork 0 2 26)), (512, .force 15 11 (.force 10 16 (.fork 0 20 26))),
   (16384, .force 0 26 (.fork 2 1 24)), (32768, .force 9 17 (.force 16 10 (.fork 0 18 26))),
   (65536, .force 0 26 (.fork 6 3 20)), (131072, .force 0 26 (.fork 8 4 18)),
   (262144, .force 6 20 (.force 19 7 (.fork 0 3 26))), (2097152, .force 3 23 (.force 22 4 (.fork 0 6 26))),
   (4194304, .force 0 26 (.fork 18 8 9)), (8388608, .force 0 26 (.fork 20 6 10)),
   (16777216, .force 0 26 (.force 25 1 (.fork 3 6 23))), (33554432, .force 3 23 (.fork 0 6 26)),
   (67108864, .force 5 21 (.fork 3 4 23))],
  [],
  [(1, .force 1 25 (.fork 4 7 22)), (2, .force 2 24 (.fork 4 6 22)),
   (4, .force 26 0 (.force 1 25 (.fork 4 7 22))), (2659992, .force 0 26 (.fork 2 1 24)),
   (32, .force 23 3 (.force 4 22 (.fork 0 8 26))), (262208, .force 1 25 (.fork 0 2 26)),
   (256, .force 20 6 (.force 7 19 (.fork 0 10 26))), (2048, .force 17 9 (.force 10 16 (.fork 0 20 26))),
   (65536, .force 1 25 (.fork 7 4 19)), (131072, .force 11 15 (.force 16 10 (.fork 2 20 24))),
   (1048576, .force 8 18 (.force 19 7 (.fork 0 4 26))), (4194304, .force 1 25 (.fork 19 7 10)),
   (8388608, .force 5 21 (.force 22 4 (.fork 2 8 24))), (50331648, .force 3 23 (.fork 5 4 21)),
   (67108864, .force 2 24 (.force 25 1 (.fork 4 6 22)))],
  [(5, .force 1 25 (.fork 4 7 22)), (2, .force 0 26 (.fork 3 6 23)),
   (2624696, .force 0 26 (.fork 1 2 25)), (64, .force 24 2 (.force 4 22 (.fork 0 8 12))),
   (1310976, .force 1 25 (.fork 0 2 26)), (512, .force 12 14 (.fork 0 24 26)),
   (4096, .force 9 17 (.force 16 10 (.fork 0 18 26))), (16384, .force 0 26 (.fork 2 1 24)),
   (65536, .force 17 9 (.force 12 14 (.fork 0 24 26))), (131072, .force 16 10 (.fork 6 20 26)),
   (4194304, .force 0 26 (.fork 18 8 9)), (8388608, .force 0 26 (.fork 20 6 10)),
   (16777216, .force 6 20 (.force 22 4 (.fork 0 3 26))), (33554432, .force 0 26 (.fork 24 2 12)),
   (67108864, .force 5 21 (.fork 2 8 24))],
  [(9715725, .force 1 25 (.fork 7 4 19)), (2629170, .force 0 26 (.fork 6 3 20)),
   (64, .force 26 0 (.force 3 23 (.fork 2 14 24))), (128, .force 25 1 (.force 4 22 (.fork 0 8 26))),
   (256, .force 24 2 (.force 5 21 (.fork 0 12 26))), (32768, .force 17 9 (.force 12 14 (.fork 0 24 26))),
   (131072, .force 15 11 (.force 14 12 (.fork 2 24 26))), (4194304, .force 3 23 (.fork 21 5 12)),
   (16777216, .force 8 18 (.force 21 5 (.fork 0 4 26))), (33554432, .force 7 19 (.force 22 4 (.fork 6 8 20))),
   (67108864, .force 6 20 (.force 23 3 (.fork 2 4 24)))],
  [(5, .force 1 25 (.fork 4 7 22)), (2627242, .force 0 26 (.fork 8 4 18)),
   (9699408, .force 1 25 (.fork 0 2 26)), (256, .force 26 0 (.force 4 22 (.fork 1 7 25))),
   (2048, .force 14 12 (.fork 2 24 26)), (16384, .force 11 15 (.force 16 10 (.fork 2 20 24))),
   (32768, .force 16 10 (.fork 6 20 26)), (65536, .force 15 11 (.force 14 12 (.fork 2 24 26))),
   (4194304, .force 1 25 (.fork 19 7 10)), (16777216, .force 3 23 (.fork 0 6 26)),
   (33554432, .force 2 24 (.fork 26 0 14)), (67108864, .force 8 18 (.force 22 4 (.fork 2 5 24)))],
  [(1, .force 9 17 (.fork 10 11 16)), (33554562, .force 3 23 (.fork 0 6 26)),
   (4, .force 10 16 (.fork 0 20 26)), (8571192, .force 1 25 (.fork 0 2 26)),
   (64, .force 12 14 (.fork 0 24 26)), (512, .force 0 26 (.force 22 4 (.fork 1 2 25))),
   (1024, .force 2 24 (.force 21 5 (.fork 0 1 26))), (4096, .force 6 20 (.force 19 7 (.fork 0 3 26))),
   (65536, .force 1 25 (.fork 7 4 19)), (524288, .force 20 6 (.force 12 14 (.fork 0 10 24))),
   (1048576, .force 19 7 (.fork 1 10 25)), (2097152, .force 24 2 (.force 10 16 (.fork 0 12 20))),
   (4194304, .force 26 0 (.force 9 17 (.fork 2 14 24))), (16777216, .force 21 5 (.fork 3 12 23)),
   (67108864, .force 22 4 (.fork 19 7 25))],
  [(65, .force 3 23 (.fork 4 5 22)), (2, .force 10 16 (.fork 0 20 26)),
   (16777476, .force 3 23 (.fork 0 6 26)), (2136760, .force 0 26 (.fork 1 2 25)),
   (1024, .force 1 25 (.force 22 4 (.fork 0 2 26))), (16384, .force 0 26 (.fork 2 1 24)),
   (65536, .force 0 26 (.fork 6 3 20)), (131072, .force 0 26 (.fork 8 4 18)),
   (262144, .force 20 6 (.force 12 14 (.fork 0 10 24))), (1048576, .force 18 8 (.force 14 12 (.fork 0 9 26))),
   (4194304, .force 25 1 (.force 10 16 (.fork 0 20 26))), (8388608, .force 0 26 (.fork 20 6 10)),
   (33554432, .force 22 4 (.fork 18 8 26)), (67108864, .force 5 21 (.fork 2 8 24))],
  [(1, .force 10 16 (.fork 1 19 25)), (33554562, .force 5 21 (.fork 2 8 24)),
   (4, .force 11 15 (.fork 9 10 17)), (2265720, .force 1 25 (.fork 0 2 26)),
   (256, .force 14 12 (.fork 2 24 26)), (1024, .force 0 26 (.force 23 3 (.fork 1 2 25))),
   (2048, .force 2 24 (.force 22 4 (.fork 0 1 26))), (16384, .force 8 18 (.force 19 7 (.fork 0 4 26))),
   (65536, .force 1 25 (.fork 7 4 19)), (262144, .force 19 7 (.fork 1 10 25)),
   (524288, .force 18 8 (.force 14 12 (.fork 0 9 26))), (4194304, .force 24 2 (.force 11 15 (.fork 0 12 26))),
   (8388608, .force 26 0 (.force 10 16 (.fork 1 19 25))), (16777216, .force 22 4 (.fork 18 8 26)),
   (67108864, .force 23 3 (.fork 5 14 21))],
  [(5, .force 1 25 (.fork 4 7 22)), (2, .force 0 26 (.fork 3 6 23)),
   (8, .force 12 14 (.fork 0 24 26)), (560816, .force 0 26 (.fork 1 2 25)),
   (1048896, .force 1 25 (.fork 0 2 26)), (4096, .force 3 23 (.force 22 4 (.fork 0 6 26))),
   (16384, .force 0 26 (.fork 2 1 24)), (65536, .force 0 26 (.fork 6 3 20)),
   (131072, .force 0 26 (.fork 8 4 18)), (262144, .force 24 2 (.force 10 16 (.fork 0 12 20))),
   (4194304, .force 23 3 (.force 12 14 (.fork 0 24 26))), (8388608, .force 22 4 (.fork 18 8 26)),
   (16777216, .force 18 8 (.force 16 10 (.fork 0 9 26))), (33554432, .force 0 26 (.fork 24 2 12)),
   (67108864, .force 7 19 (.fork 1 4 25))],
  [(148293, .force 1 25 (.fork 19 7 10)), (40122, .force 0 26 (.fork 18 8 9)),
   (65536, .force 3 23 (.fork 21 5 12)), (262144, .force 26 0 (.force 9 17 (.fork 2 14 24))),
   (524288, .force 25 1 (.force 10 16 (.fork 0 20 26))), (1048576, .force 24 2 (.force 11 15 (.fork 0 12 26))),
   (2097152, .force 23 3 (.force 12 14 (.fork 0 24 26))), (8388608, .force 21 5 (.force 14 12 (.fork 2 24 26))),
   (16777216, .force 20 6 (.force 15 11 (.fork 0 10 26))), (33554432, .force 19 7 (.force 16 10 (.fork 6 20 26))),
   (67108864, .force 18 8 (.force 17 9 (.fork 2 10 24)))],
  [(5, .force 1 25 (.fork 4 7 22)), (563866, .force 0 26 (.fork 20 6 10)),
   (32, .force 14 12 (.fork 2 24 26)), (394560, .force 1 25 (.fork 0 2 26)),
   (16384, .force 5 21 (.force 22 4 (.fork 2 8 24))), (65536, .force 1 25 (.fork 7 4 19)),
   (1048576, .force 26 0 (.force 10 16 (.fork 1 19 25))), (2097152, .force 22 4 (.fork 18 8 26)),
   (4194304, .force 21 5 (.force 14 12 (.fork 2 24 26))), (16777216, .force 7 19 (.fork 1 4 25)),
   (33554432, .force 2 24 (.fork 26 0 14)), (67108864, .force 20 6 (.force 16 10 (.fork 2 11 24)))],
  [(1, .force 12 14 (.fork 3 21 23)), (659094, .force 3 23 (.fork 0 6 26)),
   (8388648, .force 7 19 (.fork 1 4 25)), (64, .force 15 11 (.fork 9 12 17)),
   (256, .force 16 10 (.fork 6 20 26)), (4096, .force 0 26 (.force 25 1 (.fork 3 6 23))),
   (16384, .force 3 23 (.fork 5 4 21)), (32768, .force 6 20 (.force 22 4 (.fork 0 3 26))),
   (65536, .force 8 18 (.force 21 5 (.fork 0 4 26))), (262144, .force 21 5 (.fork 3 12 23)),
   (1048576, .force 22 4 (.fork 18 8 26)), (2097152, .force 18 8 (.force 16 10 (.fork 0 9 26))),
   (4194304, .force 20 6 (.force 15 11 (.fork 0 10 26))), (33554432, .force 26 0 (.force 12 14 (.fork 3 21 23))),
   (67108864, .force 25 1 (.fork 7 16 19))],
  [(65, .force 3 23 (.fork 4 5 22)), (2133562, .force 0 26 (.fork 24 2 12)),
   (266500, .force 3 23 (.fork 0 6 26)), (128, .force 16 10 (.fork 6 20 26)),
   (16384, .force 3 23 (.fork 5 4 21)), (65536, .force 7 19 (.force 22 4 (.fork 6 8 20))),
   (8519680, .force 2 24 (.fork 26 0 14)), (524288, .force 22 4 (.fork 18 8 26)),
   (1048576, .force 5 21 (.fork 2 8 24)), (4194304, .force 19 7 (.force 16 10 (.fork 6 20 26))),
   (16777216, .force 26 0 (.force 12 14 (.fork 3 21 23))), (67108864, .force 24 2 (.force 14 12 (.fork 5 21 23)))],
  [(560787, .force 5 21 (.fork 2 8 24)), (4, .force 14 12 (.fork 5 21 23)),
   (2097192, .force 7 19 (.fork 1 4 25)), (64, .force 16 10 (.fork 7 19 25)),
   (256, .force 17 9 (.fork 11 14 15)), (4096, .force 5 21 (.fork 3 4 23)),
   (16384, .force 2 24 (.force 25 1 (.fork 4 6 22))), (65536, .force 6 20 (.force 23 3 (.fork 2 4 24))),
   (131072, .force 8 18 (.force 22 4 (.fork 2 5 24))), (262144, .force 22 4 (.fork 19 7 25)),
   (1048576, .force 23 3 (.fork 5 14 21)), (4194304, .force 18 8 (.force 17 9 (.fork 2 10 24))),
   (8388608, .force 20 6 (.force 16 10 (.fork 2 11 24))), (16777216, .force 25 1 (.fork 7 16 19)),
   (33554432, .force 24 2 (.force 14 12 (.fork 5 21 23)))]
]

private def otherSquare (p : Fin 27) : Fin 27 := if p = 0 then 1 else 0

private def checkReply (targets : List Nat) (q : Fin 27) : Bool :=
  q == center || Ordinary.coversOrdinary targets 4 0 (bit q) center (otherSquare q)
    false replyTactics[q.val]! []

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem replies_checked (p : Fin 27) : checkReply (lineMasks 3 3) p = true := by
  rw [targets_eq]
  apply List.all_eq_true.mp _ p (List.mem_finRange p)
  change ([0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26] : List (Fin 27)).all (checkReply targets) = true
  simp only [List.all_cons, List.all_nil, Bool.and_eq_true_iff, and_true]
  exact ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel,
    by decide +kernel, by decide +kernel⟩

/-- The second player can win by taking the center after a noncentral opening. -/
public theorem ordinary_three_cube_second_win (p : Cell 3 3) (noncentral : p ≠ fun _ => 1) :
    Wins (@HasLine 3 3) 5 empty (add empty p) := by
  let q := index p
  have different : q ≠ center := by
    intro equal
    apply noncentral
    simpa [q, centerCell, centerCell_eq] using congrArg (Bitboard.cell (by decide : 0 < 3) (d := 3)) equal
  have valid := replies_checked q
  simp only [checkReply, beq_eq_false_iff_ne.mpr different, Bool.false_or] at valid
  have win := Ordinary.play_node (n := 3) (d := 3) (by decide) center (otherSquare q)
    false replyTactics[q.val]! [] valid trivial
  change Wins HasLine 5 (marks 0) (marks (bit q)) at win
  simpa only [Bitboard.marks_zero, marks_single, q, Bitboard.cell_index] using win

namespace Ordinary

/-- An opening completes a line or allows a forced win against every legal reply. -/
@[expose] public def OpeningWins {α : Type u} (line : SixCube.Marks α → Prop) (p : α) : Prop :=
  line (add empty p) ∨ ∃ k, (∃ q, free (add empty p) empty q) ∧
    ∀ q, free (add empty p) empty q → ¬ line (add empty q) ∧
      Wins line k (add empty p) (add empty q)

private theorem no_opposing_wins {line : SixCube.Marks α → Prop} {a b : SixCube.Marks α} {k l : Nat}
    (first : Wins line k a b)
    (second : ∀ p, free a b p → ¬ line (add a p) ∧ Wins line l b (add a p)) : False := by
  induction k generalizing a b l with
  | zero => exact first
  | succ k ih =>
    obtain ⟨p, vacant, outcome⟩ := first
    obtain ⟨noLine, next⟩ := second p vacant
    obtain ⟨_, replies⟩ := outcome.resolve_left noLine
    cases l with
    | zero => exact next
    | succ l =>
      obtain ⟨q, available, outcome⟩ := next
      obtain ⟨safe, follows⟩ := replies q ⟨available.2, available.1⟩
      have continuation := (outcome.resolve_left safe).2
      exact ih follows (fun r allowed => continuation r ⟨allowed.2, allowed.1⟩)

end Ordinary

/-- On the ordinary three-cube the center is the only winning opening. -/
public theorem ordinary_three_cube_opening (p : Cell 3 3) :
    Ordinary.OpeningWins (@HasLine 3 3) p ↔ p = fun _ => 1 := by
  constructor
  · intro outcome
    classical
    by_cases central : p = fun _ => 1
    · exact central
    · exfalso
      have win := ordinary_three_cube_second_win p central
      rcases outcome with line | ⟨k, _, continuations⟩
      · obtain ⟨l, ⟨i, direction⟩, covered⟩ := line
        have first : point l 0 = p := (covered 0).resolve_right id
        have last : point l 2 = p := (covered 2).resolve_right id
        have impossible := congrFun (first.trans last.symm) i
        cases h : l i <;> simp [point, Axis.varies, Axis.eval, h] at direction impossible
      · exact Ordinary.no_opposing_wins win (fun q vacant => continuations q ⟨vacant.2, vacant.1⟩)
  · rintro rfl
    rw [← centerCell_eq]
    exact .inr ⟨3, center_continuations⟩

end TicTacToe
