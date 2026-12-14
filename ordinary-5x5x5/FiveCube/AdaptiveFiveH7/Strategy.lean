import FiveCube.AdaptiveFiveH7.Books

namespace FiveCube.AdaptiveFiveH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem after_O7_123213 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123213) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_123213 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123213 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123213

theorem before_O7_123213 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123213) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123213 0
  · exact (CounterDefense.vacant_cell x7_123213 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123213 n

theorem after_O7_124583 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124583) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 104)
  · exact (CounterDefense.vacant_cell x7_124583 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124583 (34 : Fin 125)) o7 (cellOf 104)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124583 (104 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124583

theorem before_O7_124583 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124583) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124583 0
  · exact (CounterDefense.vacant_cell x7_124583 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124583 n

theorem after_O7_124905 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124905) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_124905 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124905 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124905 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124905

theorem before_O7_124905 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124905) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124905 0
  · exact (CounterDefense.vacant_cell x7_124905 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124905 n

theorem after_O7_125507 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_125507) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 104)
  · exact (CounterDefense.vacant_cell x7_125507 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_125507 (34 : Fin 125)) o7 (cellOf 104)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_125507 (104 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_125507

theorem before_O7_125507 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_125507) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_125507 0
  · exact (CounterDefense.vacant_cell x7_125507 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_125507 n

theorem after_O7_219932 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_219932) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_219932 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_219932 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_219932 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_219932

theorem before_O7_219932 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_219932) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_219932 0
  · exact (CounterDefense.vacant_cell x7_219932 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_219932 n

theorem family_before_O7 (fuel : Nat) (entry : Nat × Nat)
    (selected : entry ∈ admitted) :
    ¬XWins fuel false (BitboardDefense.marks entry.2) (BitboardDefense.marks o6) := by
  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl | rfl | rfl | rfl
  · exact before_O7_123213 fuel
  · exact before_O7_124583 fuel
  · exact before_O7_124905 fuel
  · exact before_O7_125507 fuel
  · exact before_O7_219932 fuel

theorem family_after_O7 (fuel : Nat) (entry : Nat × Nat)
    (selected : entry ∈ admitted) :
    ¬XWins fuel true (BitboardDefense.marks entry.2) (BitboardDefense.marks o7) := by
  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl | rfl | rfl | rfl
  · exact after_O7_123213 fuel
  · exact after_O7_124583 fuel
  · exact after_O7_124905 fuel
  · exact after_O7_125507 fuel
  · exact after_O7_219932 fuel


end FiveCube.AdaptiveFiveH7
