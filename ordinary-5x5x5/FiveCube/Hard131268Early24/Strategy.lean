import FiveCube.Hard131268Early24.Leaves20

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem all_responses1 : MoveProofs BitboardDefense.targets base_x1 base_o1 moves1 :=
  ⟨response112, response113, response114, response115, response116, response117, response118, response119, response120, response121, response122, response123, response124, response125, response126, response127, response128, response129, response130, response131, response132, response133, response134, response135, response136, response137, response138, response139, response140, response141, response142, response143, response144, response145, response146, response147, response148, response149, response150, response151, response152, response153, response154, response155, response156, response157, response158, response159, response160, response161, response162, response163, response164, response165, response166, response167, response168, response169, response170, response171, response172, response173, response174, response175, response176, response177, response178, response179, response180, response181, response182, response183, response184, response185, response186, response187, response188, response189, response190, response191, response192, response193, response194, response195, response196, response197, response198, response199, response200, response201, response202, response203, response204, response205, response206, response207, response208, response209, response210, response211, response212, response213, response214, response215, response216, response217, response218, response219, response220, True.intro⟩

theorem numeric_book1 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked base_x1) (marked base_o1) :=
  with_moves BitboardDefense.targets base_x1 base_o1 moves1 moves_checked1 all_responses1

theorem complete_book1 : SixCube.LocalBook HasLine
    (BitboardDefense.marks base_x1) (BitboardDefense.marks base_o1) :=
  BitboardDefense.book base_x1 base_o1 numeric_book1

theorem all_responses2 : MoveProofs BitboardDefense.targets base_x2 base_o2 moves2 :=
  ⟨response221, response222, response223, response224, response225, response226, response227, response228, response229, response230, response231, response232, response233, response234, response235, response236, response237, response238, response239, response240, response241, response242, response243, response244, response245, response246, response247, response248, response249, response250, response251, response252, response253, response254, response255, response256, response257, response258, response259, response260, response261, response262, response263, response264, response265, response266, response267, response268, response269, response270, response271, response272, response273, response274, response275, response276, response277, response278, response279, response280, response281, response282, response283, response284, response285, response286, response287, response288, response289, response290, response291, response292, response293, response294, response295, response296, response297, response298, response299, response300, response301, response302, response303, response304, response305, response306, response307, response308, response309, response310, response311, response312, response313, response314, response315, response316, response317, response318, response319, response320, response321, response322, response323, response324, response325, response326, response327, response328, response329, True.intro⟩

theorem numeric_book2 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked base_x2) (marked base_o2) :=
  with_moves BitboardDefense.targets base_x2 base_o2 moves2 moves_checked2 all_responses2

theorem complete_book2 : SixCube.LocalBook HasLine
    (BitboardDefense.marks base_x2) (BitboardDefense.marks base_o2) :=
  BitboardDefense.book base_x2 base_o2 numeric_book2

theorem counter_nonloss (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks counter_x) (BitboardDefense.marks counter_o) := by
  apply CounterDefense.two_endpoint_nonloss_of_books fuel _ _ (cellOf 32) (cellOf 34)
  · decide +kernel
  · exact (CounterDefense.vacant_cell counter_x counter_o (cellOf 32)).mp (by decide +kernel)
  · exact (CounterDefense.vacant_cell counter_x counter_o (cellOf 34)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [base_x1, base_o1, BitboardDefense.marks_put] using complete_book1
  · simpa only [base_x2, base_o2, BitboardDefense.marks_put] using complete_book2

theorem special_reply_nonloss (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks counter_x) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 30)
  · exact counter_nonloss 0
  · exact (CounterDefense.vacant_cell counter_x o6 (cellOf 30)).mp (by decide +kernel)
  · intro n
    simpa only [counter_o, BitboardDefense.marks_put] using counter_nonloss n

theorem direct_reply_2 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (2 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (2 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (2 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response0)

theorem direct_reply_3 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (3 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (3 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (3 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response1)

theorem direct_reply_5 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (5 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (5 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (5 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response2)

theorem direct_reply_6 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (6 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (6 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (6 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response3)

theorem direct_reply_7 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (7 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (7 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (7 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response4)

theorem direct_reply_8 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (8 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (8 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (8 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response5)

theorem direct_reply_9 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (9 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (9 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (9 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response6)

theorem direct_reply_10 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (10 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (10 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (10 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response7)

theorem direct_reply_11 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (11 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (11 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (11 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response8)

theorem direct_reply_12 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (12 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (12 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (12 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response9)

theorem direct_reply_13 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (13 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (13 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (13 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response10)

theorem direct_reply_14 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (14 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (14 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (14 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response11)

theorem direct_reply_15 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (15 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (15 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (15 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response12)

theorem direct_reply_16 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (16 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (16 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (16 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response13)

theorem direct_reply_17 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (17 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (17 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (17 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response14)

theorem direct_reply_18 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (18 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (18 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (18 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response15)

theorem direct_reply_19 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (19 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (19 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (19 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response16)

theorem direct_reply_21 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (21 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (21 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (21 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response17)

theorem direct_reply_22 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (22 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (22 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (22 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response18)

theorem direct_reply_23 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (23 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (23 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (23 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response19)

theorem direct_reply_25 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (25 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (25 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (25 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response20)

theorem direct_reply_26 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (26 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (26 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (26 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response21)

theorem direct_reply_27 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (27 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (27 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (27 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response22)

theorem direct_reply_28 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (28 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (28 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (28 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response23)

theorem direct_reply_29 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (29 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (29 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (29 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response24)

theorem direct_reply_30 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (30 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 90)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (30 : Fin 125)) o6 (cellOf 90)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (30 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (90 : Fin 125)) response25)

theorem direct_reply_32 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (32 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (32 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (32 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response26)

theorem direct_reply_34 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (34 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (34 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (34 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response27)

theorem direct_reply_35 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (35 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (35 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (35 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response28)

theorem direct_reply_36 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (36 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (36 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (36 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response29)

theorem direct_reply_37 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (37 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (37 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (37 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response30)

theorem direct_reply_38 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (38 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (38 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (38 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response31)

theorem direct_reply_39 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (39 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (39 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (39 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response32)

theorem direct_reply_40 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (40 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 80)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (40 : Fin 125)) o6 (cellOf 80)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (40 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (80 : Fin 125)) response33)

theorem direct_reply_41 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (41 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (41 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (41 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response34)

theorem direct_reply_42 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (42 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (42 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (42 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response35)

theorem direct_reply_43 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (43 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (43 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (43 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response36)

theorem direct_reply_44 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (44 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (44 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (44 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response37)

theorem direct_reply_45 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (45 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (45 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (45 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response38)

theorem direct_reply_46 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (46 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (46 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (46 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response39)

theorem direct_reply_47 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (47 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 80)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (47 : Fin 125)) o6 (cellOf 80)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (47 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (80 : Fin 125)) response40)

theorem direct_reply_48 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (48 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (48 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (48 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response41)

theorem direct_reply_49 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (49 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (49 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (49 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response42)

theorem direct_reply_50 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (50 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (50 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (50 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response43)

theorem direct_reply_51 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (51 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (51 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (51 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response44)

theorem direct_reply_52 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (52 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (52 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (52 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response45)

theorem direct_reply_53 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (53 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (53 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (53 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response46)

theorem direct_reply_54 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (54 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (54 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (54 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response47)

theorem direct_reply_55 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (55 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (55 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (55 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response48)

theorem direct_reply_56 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (56 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (56 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (56 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response49)

theorem direct_reply_57 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (57 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (57 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (57 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response50)

theorem direct_reply_58 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (58 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 80)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (58 : Fin 125)) o6 (cellOf 80)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (58 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (80 : Fin 125)) response51)

theorem direct_reply_59 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (59 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 30)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (59 : Fin 125)) o6 (cellOf 30)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (59 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (30 : Fin 125)) response52)

theorem direct_reply_61 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (61 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (61 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (61 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response53)

theorem direct_reply_63 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (63 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (63 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (63 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response54)

theorem direct_reply_64 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (64 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (64 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (64 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response55)

theorem direct_reply_65 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (65 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 80)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (65 : Fin 125)) o6 (cellOf 80)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (65 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (80 : Fin 125)) response56)

theorem direct_reply_66 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (66 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (66 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (66 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response57)

theorem direct_reply_67 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (67 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (67 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (67 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response58)

theorem direct_reply_68 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (68 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (68 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (68 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response59)

theorem direct_reply_69 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (69 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (69 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (69 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response60)

theorem direct_reply_70 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (70 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (70 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (70 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response61)

theorem direct_reply_71 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (71 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (71 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (71 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response62)

theorem direct_reply_72 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (72 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (72 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (72 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response63)

theorem direct_reply_73 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (73 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (73 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (73 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response64)

theorem direct_reply_74 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (74 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (74 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (74 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response65)

theorem direct_reply_75 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (75 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (75 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (75 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response66)

theorem direct_reply_76 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (76 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (76 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (76 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response67)

theorem direct_reply_77 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (77 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (77 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (77 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response68)

theorem direct_reply_78 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (78 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (78 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (78 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response69)

theorem direct_reply_79 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (79 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (79 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (79 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response70)

theorem direct_reply_80 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (80 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (80 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (80 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response71)

theorem direct_reply_81 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (81 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (81 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (81 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response72)

theorem direct_reply_82 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (82 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (82 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (82 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response73)

theorem direct_reply_83 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (83 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (83 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (83 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response74)

theorem direct_reply_84 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (84 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (84 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (84 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response75)

theorem direct_reply_85 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (85 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (85 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (85 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response76)

theorem direct_reply_86 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (86 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (86 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (86 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response77)

theorem direct_reply_87 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (87 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (87 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (87 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response78)

theorem direct_reply_88 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (88 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (88 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (88 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response79)

theorem direct_reply_89 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (89 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (89 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (89 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response80)

theorem direct_reply_92 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (92 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (92 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (92 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response81)

theorem direct_reply_93 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (93 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 90)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (93 : Fin 125)) o6 (cellOf 90)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (93 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (90 : Fin 125)) response82)

theorem direct_reply_94 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (94 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (94 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (94 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response83)

theorem direct_reply_95 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (95 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (95 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (95 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response84)

theorem direct_reply_96 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (96 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (96 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (96 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response85)

theorem direct_reply_97 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (97 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (97 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (97 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response86)

theorem direct_reply_98 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (98 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (98 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (98 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response87)

theorem direct_reply_99 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (99 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 124)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (99 : Fin 125)) o6 (cellOf 124)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (99 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) response88)

theorem direct_reply_101 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (101 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (101 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (101 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response89)

theorem direct_reply_102 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (102 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (102 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (102 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response90)

theorem direct_reply_103 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (103 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (103 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (103 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response91)

theorem direct_reply_104 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (104 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (104 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (104 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response92)

theorem direct_reply_105 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (105 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 90)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (105 : Fin 125)) o6 (cellOf 90)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (105 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (90 : Fin 125)) response93)

theorem direct_reply_106 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (106 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (106 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (106 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response94)

theorem direct_reply_107 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (107 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (107 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (107 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response95)

theorem direct_reply_108 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (108 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (108 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (108 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response96)

theorem direct_reply_109 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (109 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (109 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (109 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response97)

theorem direct_reply_110 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (110 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (110 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (110 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response98)

theorem direct_reply_111 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (111 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (111 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (111 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response99)

theorem direct_reply_112 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (112 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (112 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (112 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response100)

theorem direct_reply_113 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (113 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 90)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (113 : Fin 125)) o6 (cellOf 90)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (113 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (90 : Fin 125)) response101)

theorem direct_reply_114 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (114 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (114 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (114 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response102)

theorem direct_reply_115 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (115 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 80)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (115 : Fin 125)) o6 (cellOf 80)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (115 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (80 : Fin 125)) response103)

theorem direct_reply_116 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (116 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (116 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (116 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response104)

theorem direct_reply_117 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (117 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (117 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (117 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response105)

theorem direct_reply_118 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (118 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 104)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (118 : Fin 125)) o6 (cellOf 104)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (118 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) response106)

theorem direct_reply_119 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (119 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (119 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (119 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response107)

theorem direct_reply_121 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (121 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (121 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (121 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response108)

theorem direct_reply_122 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (122 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (122 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (122 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response109)

theorem direct_reply_123 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (123 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (123 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (123 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response110)

theorem direct_reply_124 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 (124 : Fin 125)))
      (BitboardDefense.marks o6) := by
  apply LocalDefense.reply_nonloss fuel _ _ (cellOf 40)
  · exact (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x6 (124 : Fin 125)) o6 (cellOf 40)).mp (by decide +kernel)
  · simpa only [base_x0, base_o0, BitboardDefense.marks_put] using
      (BitboardDefense.book (TicTacToe.Bitboard.put base_x0 (124 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) response111)

theorem all_initial_replies (p : Fin 125)
    (legal : TicTacToe.Bitboard.vacant x6 o6 p = true) (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks (TicTacToe.Bitboard.put x6 p))
      (BitboardDefense.marks o6) := by
  rcases initial_free_cases p legal with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact direct_reply_2 fuel
  · exact direct_reply_3 fuel
  · exact direct_reply_5 fuel
  · exact direct_reply_6 fuel
  · exact direct_reply_7 fuel
  · exact direct_reply_8 fuel
  · exact direct_reply_9 fuel
  · exact direct_reply_10 fuel
  · exact direct_reply_11 fuel
  · exact direct_reply_12 fuel
  · exact direct_reply_13 fuel
  · exact direct_reply_14 fuel
  · exact direct_reply_15 fuel
  · exact direct_reply_16 fuel
  · exact direct_reply_17 fuel
  · exact direct_reply_18 fuel
  · exact direct_reply_19 fuel
  · exact direct_reply_21 fuel
  · exact direct_reply_22 fuel
  · exact direct_reply_23 fuel
  · exact direct_reply_25 fuel
  · exact direct_reply_26 fuel
  · exact direct_reply_27 fuel
  · exact direct_reply_28 fuel
  · exact direct_reply_29 fuel
  · exact direct_reply_30 fuel
  · exact direct_reply_32 fuel
  · exact direct_reply_34 fuel
  · exact direct_reply_35 fuel
  · exact direct_reply_36 fuel
  · exact direct_reply_37 fuel
  · exact direct_reply_38 fuel
  · exact direct_reply_39 fuel
  · exact direct_reply_40 fuel
  · exact direct_reply_41 fuel
  · exact direct_reply_42 fuel
  · exact direct_reply_43 fuel
  · exact direct_reply_44 fuel
  · exact direct_reply_45 fuel
  · exact direct_reply_46 fuel
  · exact direct_reply_47 fuel
  · exact direct_reply_48 fuel
  · exact direct_reply_49 fuel
  · exact direct_reply_50 fuel
  · exact direct_reply_51 fuel
  · exact direct_reply_52 fuel
  · exact direct_reply_53 fuel
  · exact direct_reply_54 fuel
  · exact direct_reply_55 fuel
  · exact direct_reply_56 fuel
  · exact direct_reply_57 fuel
  · exact direct_reply_58 fuel
  · exact direct_reply_59 fuel
  · exact direct_reply_61 fuel
  · exact direct_reply_63 fuel
  · exact direct_reply_64 fuel
  · exact direct_reply_65 fuel
  · exact direct_reply_66 fuel
  · exact direct_reply_67 fuel
  · exact direct_reply_68 fuel
  · exact direct_reply_69 fuel
  · exact direct_reply_70 fuel
  · exact direct_reply_71 fuel
  · exact direct_reply_72 fuel
  · exact direct_reply_73 fuel
  · exact direct_reply_74 fuel
  · exact direct_reply_75 fuel
  · exact direct_reply_76 fuel
  · exact direct_reply_77 fuel
  · exact direct_reply_78 fuel
  · exact direct_reply_79 fuel
  · exact direct_reply_80 fuel
  · exact direct_reply_81 fuel
  · exact direct_reply_82 fuel
  · exact direct_reply_83 fuel
  · exact direct_reply_84 fuel
  · exact direct_reply_85 fuel
  · exact direct_reply_86 fuel
  · exact direct_reply_87 fuel
  · exact direct_reply_88 fuel
  · exact direct_reply_89 fuel
  · exact special_reply_nonloss fuel
  · exact direct_reply_92 fuel
  · exact direct_reply_93 fuel
  · exact direct_reply_94 fuel
  · exact direct_reply_95 fuel
  · exact direct_reply_96 fuel
  · exact direct_reply_97 fuel
  · exact direct_reply_98 fuel
  · exact direct_reply_99 fuel
  · exact direct_reply_101 fuel
  · exact direct_reply_102 fuel
  · exact direct_reply_103 fuel
  · exact direct_reply_104 fuel
  · exact direct_reply_105 fuel
  · exact direct_reply_106 fuel
  · exact direct_reply_107 fuel
  · exact direct_reply_108 fuel
  · exact direct_reply_109 fuel
  · exact direct_reply_110 fuel
  · exact direct_reply_111 fuel
  · exact direct_reply_112 fuel
  · exact direct_reply_113 fuel
  · exact direct_reply_114 fuel
  · exact direct_reply_115 fuel
  · exact direct_reply_116 fuel
  · exact direct_reply_117 fuel
  · exact direct_reply_118 fuel
  · exact direct_reply_119 fuel
  · exact direct_reply_121 fuel
  · exact direct_reply_122 fuel
  · exact direct_reply_123 fuel
  · exact direct_reply_124 fuel

theorem initial_safe : ¬HasLine (BitboardDefense.marks x6) := by
  intro win
  have later : HasLine (put (BitboardDefense.marks x6) (cellOf 2)) :=
    CounterDefense.line_mono (fun _ marked => Or.inr marked) win
  exact direct_reply_2 0 (by simpa only [XWins, BitboardDefense.marks_put] using later)

theorem nonloss_after_O6 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x6) (BitboardDefense.marks o6) := by
  apply CounterDefense.replies_nonloss fuel _ _ initial_safe
  intro p hp n
  have legal := (CounterDefense.vacant_cell x6 o6 p).mpr hp
  simpa only [BitboardDefense.marks_put, cell_id] using all_initial_replies (idOf p) legal n

theorem nonloss_before_O6 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x6) (BitboardDefense.marks o5) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf reply6)
  · exact nonloss_after_O6 0
  · exact (CounterDefense.vacant_cell x6 o5 (cellOf reply6)).mp (by decide +kernel)
  · intro n
    simpa only [o6, BitboardDefense.marks_put] using nonloss_after_O6 n

end FiveCube.Hard131268Early24
