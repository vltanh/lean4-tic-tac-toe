import FiveCube.H24Guard.Leaves13

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem all_responses43 : MoveProofs BitboardDefense.targets x7_43 o7_43 moves43 :=
  ⟨response0, response1, response2, response3, response4, response5, response6, response7, response8, response9, response10, response11, response12, response13, response14, response15, response16, response17, response18, response19, response20, response21, response22, response23, response24, response25, response26, response27, response28, response29, response30, response31, response32, response33, response34, response35, response36, response37, response38, response39, response40, response41, response42, response43, response44, response45, response46, response47, response48, response49, response50, response51, response52, response53, response54, response55, response56, response57, response58, response59, response60, response61, response62, response63, response64, response65, response66, response67, response68, response69, response70, response71, response72, response73, response74, response75, response76, response77, response78, response79, response80, response81, response82, response83, response84, response85, response86, response87, response88, response89, response90, response91, response92, response93, response94, response95, response96, response97, response98, response99, response100, response101, response102, response103, response104, response105, response106, response107, response108, response109, response110, True.intro⟩

theorem numeric_book43 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked x7_43) (marked o7_43) :=
  with_moves BitboardDefense.targets x7_43 o7_43 moves43 moves_checked43 all_responses43

theorem complete_book43 : SixCube.LocalBook HasLine
    (BitboardDefense.marks x7_43) (BitboardDefense.marks o7_43) :=
  BitboardDefense.book x7_43 o7_43 numeric_book43

theorem all_responses81 : MoveProofs BitboardDefense.targets x7_81 o7_81 moves81 :=
  ⟨response111, response112, response113, response114, response115, response116, response117, response118, response119, response120, response121, response122, response123, response124, response125, response126, response127, response128, response129, response130, response131, response132, response133, response134, response135, response136, response137, response138, response139, response140, response141, response142, response143, response144, response145, response146, response147, response148, response149, response150, response151, response152, response153, response154, response155, response156, response157, response158, response159, response160, response161, response162, response163, response164, response165, response166, response167, response168, response169, response170, response171, response172, response173, response174, response175, response176, response177, response178, response179, response180, response181, response182, response183, response184, response185, response186, response187, response188, response189, response190, response191, response192, response193, response194, response195, response196, response197, response198, response199, response200, response201, response202, response203, response204, response205, response206, response207, response208, response209, response210, response211, response212, response213, response214, response215, response216, response217, response218, response219, response220, response221, True.intro⟩

theorem numeric_book81 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked x7_81) (marked o7_81) :=
  with_moves BitboardDefense.targets x7_81 o7_81 moves81 moves_checked81 all_responses81

theorem complete_book81 : SixCube.LocalBook HasLine
    (BitboardDefense.marks x7_81) (BitboardDefense.marks o7_81) :=
  BitboardDefense.book x7_81 o7_81 numeric_book81

theorem nonloss_after_O6 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x6) (BitboardDefense.marks o6) := by
  apply CounterDefense.two_endpoint_nonloss fuel _ _ (cellOf 43) (cellOf 81)
  · decide +kernel
  · exact (CounterDefense.vacant_cell x6 o6 (cellOf 43)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell x6 o6 (cellOf 81)).mp (by decide +kernel)
  · exact CounterDefense.across_safe x6 o6 variants counter_safe variants_cover
  · simpa only [counter_o, BitboardDefense.marks_put] using counter_wins
  · simpa only [x7_43, o7_43, BitboardDefense.marks_put] using complete_book43
  · simpa only [x7_81, o7_81, BitboardDefense.marks_put] using complete_book81

theorem nonloss_before_O6 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x6) (BitboardDefense.marks o5) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf reply6)
  · exact nonloss_after_O6 0
  · exact (CounterDefense.vacant_cell x6 o5 (cellOf reply6)).mp (by decide +kernel)
  · intro n
    simpa only [o6, BitboardDefense.marks_put] using nonloss_after_O6 n

def xy_x6 : Nat := 0x11111000000000000000000000000002
def xy_o5 : Nat := 0x100080000004000000200000001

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

end FiveCube.H24Guard
