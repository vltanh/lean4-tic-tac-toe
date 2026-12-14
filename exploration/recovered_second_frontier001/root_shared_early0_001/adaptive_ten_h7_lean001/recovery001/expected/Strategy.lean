import FiveCube.AdaptiveTenH7.Books

namespace FiveCube.AdaptiveTenH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem after_O7_121692 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_121692) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_121692 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_121692 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_121692 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_121692

theorem before_O7_121692 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_121692) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_121692 0
  · exact (CounterDefense.vacant_cell x7_121692 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_121692 n

theorem after_O7_121998 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_121998) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_121998 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_121998 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_121998 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_121998

theorem before_O7_121998 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_121998) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_121998 0
  · exact (CounterDefense.vacant_cell x7_121998 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_121998 n

theorem after_O7_122168 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_122168) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_122168 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_122168 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_122168

theorem before_O7_122168 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_122168) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_122168 0
  · exact (CounterDefense.vacant_cell x7_122168 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_122168 n

theorem after_O7_122828 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_122828) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 104)
  · exact (CounterDefense.vacant_cell x7_122828 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) o7 (cellOf 104)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_122828 (104 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_122828

theorem before_O7_122828 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_122828) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_122828 0
  · exact (CounterDefense.vacant_cell x7_122828 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_122828 n

theorem after_O7_122987 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_122987) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_122987 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_122987 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_122987 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_122987

theorem before_O7_122987 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_122987) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_122987 0
  · exact (CounterDefense.vacant_cell x7_122987 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_122987 n

theorem after_O7_123272 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123272) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 104)
  · exact (CounterDefense.vacant_cell x7_123272 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123272 (34 : Fin 125)) o7 (cellOf 104)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123272 (104 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123272

theorem before_O7_123272 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123272) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123272 0
  · exact (CounterDefense.vacant_cell x7_123272 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123272 n

theorem after_O7_124277 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124277) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 104)
  · exact (CounterDefense.vacant_cell x7_124277 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124277 (34 : Fin 125)) o7 (cellOf 104)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124277 (104 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124277

theorem before_O7_124277 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124277) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124277 0
  · exact (CounterDefense.vacant_cell x7_124277 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124277 n

theorem after_O7_124662 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124662) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_124662 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124662 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124662 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124662

theorem before_O7_124662 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124662) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124662 0
  · exact (CounterDefense.vacant_cell x7_124662 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124662 n

theorem after_O7_124988 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124988) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 24)
  · exact (CounterDefense.vacant_cell x7_124988 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) o7 (cellOf 24)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124988 (24 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124988

theorem before_O7_124988 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124988) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124988 0
  · exact (CounterDefense.vacant_cell x7_124988 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124988 n

theorem after_O7_138156 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_138156) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 104)
  · exact (CounterDefense.vacant_cell x7_138156 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) o7 (cellOf 104)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_138156 (104 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_138156

theorem before_O7_138156 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_138156) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_138156 0
  · exact (CounterDefense.vacant_cell x7_138156 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_138156 n

theorem family_before_O7 (fuel : Nat) (entry : Nat × Nat)
    (selected : entry ∈ admitted) :
    ¬XWins fuel false (BitboardDefense.marks entry.2) (BitboardDefense.marks o6) := by
  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact before_O7_121692 fuel
  · exact before_O7_121998 fuel
  · exact before_O7_122168 fuel
  · exact before_O7_122828 fuel
  · exact before_O7_122987 fuel
  · exact before_O7_123272 fuel
  · exact before_O7_124277 fuel
  · exact before_O7_124662 fuel
  · exact before_O7_124988 fuel
  · exact before_O7_138156 fuel

theorem family_after_O7 (fuel : Nat) (entry : Nat × Nat)
    (selected : entry ∈ admitted) :
    ¬XWins fuel true (BitboardDefense.marks entry.2) (BitboardDefense.marks o7) := by
  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact after_O7_121692 fuel
  · exact after_O7_121998 fuel
  · exact after_O7_122168 fuel
  · exact after_O7_122828 fuel
  · exact after_O7_122987 fuel
  · exact after_O7_123272 fuel
  · exact after_O7_124277 fuel
  · exact after_O7_124662 fuel
  · exact after_O7_124988 fuel
  · exact after_O7_138156 fuel


end FiveCube.AdaptiveTenH7
