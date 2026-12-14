import FiveCube.RegularTwoH7.Books

namespace FiveCube.RegularTwoH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem after_O7_2251 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_2251) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 2)
  · exact (CounterDefense.vacant_cell x7_2251 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) o7 (cellOf 2)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_2251 (2 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_2251

theorem before_O7_2251 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_2251) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_2251 0
  · exact (CounterDefense.vacant_cell x7_2251 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_2251 n

theorem after_O7_142514 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_142514) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 2)
  · exact (CounterDefense.vacant_cell x7_142514 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) o7 (cellOf 2)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_142514 (2 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_142514

theorem before_O7_142514 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_142514) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_142514 0
  · exact (CounterDefense.vacant_cell x7_142514 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_142514 n

theorem family_before_O7 (fuel : Nat) (entry : Nat × Nat)
    (selected : entry ∈ admitted) :
    ¬XWins fuel false (BitboardDefense.marks entry.2) (BitboardDefense.marks o6) := by
  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl
  · exact before_O7_2251 fuel
  · exact before_O7_142514 fuel

theorem family_after_O7 (fuel : Nat) (entry : Nat × Nat)
    (selected : entry ∈ admitted) :
    ¬XWins fuel true (BitboardDefense.marks entry.2) (BitboardDefense.marks o7) := by
  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl
  · exact after_O7_2251 fuel
  · exact after_O7_142514 fuel


end FiveCube.RegularTwoH7
