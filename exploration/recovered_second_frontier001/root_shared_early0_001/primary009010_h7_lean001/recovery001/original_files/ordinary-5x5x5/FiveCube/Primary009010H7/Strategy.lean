import FiveCube.Primary009010H7.Leaves0

namespace FiveCube.Primary009010H7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem complete_book_121632 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_121632 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (24 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_121632 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (24 : Fin 125)) response0

theorem after_O7_121632 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_121632) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_121632 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_121632 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_121632 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_121632

theorem before_O7_121632 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_121632) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_121632 0
  · exact (CounterDefense.vacant_cell x7_121632 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_121632 n

theorem complete_book_121637 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_121637 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (24 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_121637 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (24 : Fin 125)) response1

theorem after_O7_121637 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_121637) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_121637 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_121637 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_121637 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_121637

theorem before_O7_121637 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_121637) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_121637 0
  · exact (CounterDefense.vacant_cell x7_121637 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_121637 n

theorem complete_book_122630 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_122630 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (104 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_122630 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (104 : Fin 125)) response2

theorem after_O7_122630 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_122630) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 104)
  · exact (CounterDefense.vacant_cell x7_122630 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_122630 (34 : Fin 125)) o7 (cellOf 104)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_122630 (104 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_122630

theorem before_O7_122630 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_122630) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_122630 0
  · exact (CounterDefense.vacant_cell x7_122630 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_122630 n

theorem complete_book_123042 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_123042 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (24 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_123042 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (24 : Fin 125)) response3

theorem after_O7_123042 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123042) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_123042 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123042 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123042 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123042

theorem before_O7_123042 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123042) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123042 0
  · exact (CounterDefense.vacant_cell x7_123042 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123042 n

theorem complete_book_123332 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_123332 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (24 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_123332 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (24 : Fin 125)) response4

theorem after_O7_123332 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123332) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_123332 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123332 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123332 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123332

theorem before_O7_123332 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123332) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123332 0
  · exact (CounterDefense.vacant_cell x7_123332 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123332 n

theorem complete_book_123647 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_123647 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (104 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_123647 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (104 : Fin 125)) response5

theorem after_O7_123647 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123647) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 104)
  · exact (CounterDefense.vacant_cell x7_123647 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123647 (34 : Fin 125)) o7 (cellOf 104)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123647 (104 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123647

theorem before_O7_123647 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123647) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123647 0
  · exact (CounterDefense.vacant_cell x7_123647 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123647 n

theorem complete_book_123987 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_123987 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (104 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_123987 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (104 : Fin 125)) response6

theorem after_O7_123987 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123987) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 104)
  · exact (CounterDefense.vacant_cell x7_123987 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123987 (34 : Fin 125)) o7 (cellOf 104)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123987 (104 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123987

theorem before_O7_123987 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123987) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123987 0
  · exact (CounterDefense.vacant_cell x7_123987 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123987 n

theorem complete_book_124742 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_124742 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (104 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_124742 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (104 : Fin 125)) response7

theorem after_O7_124742 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124742) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 104)
  · exact (CounterDefense.vacant_cell x7_124742 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124742 (34 : Fin 125)) o7 (cellOf 104)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124742 (104 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124742

theorem before_O7_124742 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124742) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124742 0
  · exact (CounterDefense.vacant_cell x7_124742 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124742 n

theorem complete_book_125072 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_125072 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (24 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_125072 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (24 : Fin 125)) response8

theorem after_O7_125072 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_125072) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_125072 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_125072 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_125072 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_125072

theorem before_O7_125072 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_125072) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_125072 0
  · exact (CounterDefense.vacant_cell x7_125072 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_125072 n

theorem complete_book_191572 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_191572 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (24 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_191572 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (24 : Fin 125)) response9

theorem after_O7_191572 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_191572) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_191572 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_191572 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_191572 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_191572

theorem before_O7_191572 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_191572) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_191572 0
  · exact (CounterDefense.vacant_cell x7_191572 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_191572 n

theorem family_before_O7 (fuel : Nat) (entry : Nat × Nat)
    (selected : entry ∈ admitted) :
    ¬XWins fuel false (BitboardDefense.marks entry.2) (BitboardDefense.marks o6) := by
  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact before_O7_121632 fuel
  · exact before_O7_121637 fuel
  · exact before_O7_122630 fuel
  · exact before_O7_123042 fuel
  · exact before_O7_123332 fuel
  · exact before_O7_123647 fuel
  · exact before_O7_123987 fuel
  · exact before_O7_124742 fuel
  · exact before_O7_125072 fuel
  · exact before_O7_191572 fuel

theorem family_after_O7 (fuel : Nat) (entry : Nat × Nat)
    (selected : entry ∈ admitted) :
    ¬XWins fuel true (BitboardDefense.marks entry.2) (BitboardDefense.marks o7) := by
  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact after_O7_121632 fuel
  · exact after_O7_121637 fuel
  · exact after_O7_122630 fuel
  · exact after_O7_123042 fuel
  · exact after_O7_123332 fuel
  · exact after_O7_123647 fuel
  · exact after_O7_123987 fuel
  · exact after_O7_124742 fuel
  · exact after_O7_125072 fuel
  · exact after_O7_191572 fuel


end FiveCube.Primary009010H7
