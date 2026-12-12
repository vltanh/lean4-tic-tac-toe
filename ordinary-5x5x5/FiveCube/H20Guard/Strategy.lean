import FiveCube.H20Guard.Leaves7

namespace FiveCube.H20Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem all_responses : MoveProofs BitboardDefense.targets x6 o6 moves :=
  ⟨response0, response1, response2, response3, response4, response5, response6, response7, response8, response9, response10, response11, response12, response13, response14, response15, response16, response17, response18, response19, response20, response21, response22, response23, response24, response25, response26, response27, response28, response29, response30, response31, response32, response33, response34, response35, response36, response37, response38, response39, response40, response41, response42, response43, response44, response45, response46, response47, response48, response49, response50, response51, response52, response53, response54, response55, response56, response57, response58, response59, response60, response61, response62, response63, response64, response65, response66, response67, response68, response69, response70, response71, response72, response73, response74, response75, response76, response77, response78, response79, response80, response81, response82, response83, response84, response85, response86, response87, response88, response89, response90, response91, response92, response93, response94, response95, response96, response97, response98, response99, response100, response101, response102, response103, response104, response105, response106, response107, response108, response109, response110, response111, response112, True.intro⟩

theorem numeric_book : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked x6) (marked o6) :=
  with_moves BitboardDefense.targets x6 o6 moves moves_checked all_responses

theorem complete_book : SixCube.LocalBook HasLine
    (BitboardDefense.marks x6) (BitboardDefense.marks o6) :=
  BitboardDefense.book x6 o6 numeric_book

theorem nonloss_after_O6 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x6) (BitboardDefense.marks o6) :=
  LocalDefense.book_nonloss fuel _ _ complete_book

theorem nonloss_before_O6 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x6) (BitboardDefense.marks o5) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf reply6)
  · simpa [SixCube.free, Free, BitboardDefense.marks, liftMarks] using
      (TicTacToe.LocalFamilies.available x6 o5 reply6).mp (by decide +kernel)
  · simpa only [o6, BitboardDefense.marks_put] using complete_book

def xy_x6 : Nat := 0x11084200000000000000000000000002
def xy_o5 : Nat := 0x10080000004000000200000001

theorem xy_x6_eq : Gen.swapXY.pull (BitboardDefense.marks x6) = BitboardDefense.marks xy_x6 := by
  have h : ∀ p : Fin 125, x6.testBit (idOf (Gen.swapXY.act (cellOf p))).val = xy_x6.testBit p.val := by
    decide +kernel
  funext u
  simpa [Gen.pull, BitboardDefense.marks, liftMarks, TicTacToe.LocalFamilies.marked] using
    congrArg (fun b : Bool => b = true) (h (idOf u))

theorem xy_o5_eq : Gen.swapXY.pull (BitboardDefense.marks o5) = BitboardDefense.marks xy_o5 := by
  have h : ∀ p : Fin 125, o5.testBit (idOf (Gen.swapXY.act (cellOf p))).val = xy_o5.testBit p.val := by
    decide +kernel
  funext u
  simpa [Gen.pull, BitboardDefense.marks, liftMarks, TicTacToe.LocalFamilies.marked] using
    congrArg (fun b : Bool => b = true) (h (idOf u))

theorem xy_nonloss_before_O6 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks xy_x6) (BitboardDefense.marks xy_o5) := by
  intro win
  apply nonloss_before_O6 fuel
  apply (Gen.game_iff .swapXY fuel false (BitboardDefense.marks x6) (BitboardDefense.marks o5)).mp
  simpa only [xy_x6_eq, xy_o5_eq] using win

end FiveCube.H20Guard
