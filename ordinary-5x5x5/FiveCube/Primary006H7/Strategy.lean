import FiveCube.Primary006H7.Leaves9

namespace FiveCube.Primary006H7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem complete_book_654 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_654 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_654 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response0

theorem after_O7_654 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_654) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_654 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_654 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_654 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_654

theorem before_O7_654 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_654) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_654 0
  · exact (CounterDefense.vacant_cell x7_654 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_654 n

theorem complete_book_660 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_660 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_660 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response1

theorem after_O7_660 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_660) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_660 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_660 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_660 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_660

theorem before_O7_660 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_660) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_660 0
  · exact (CounterDefense.vacant_cell x7_660 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_660 n

theorem complete_book_679 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_679 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_679 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response2

theorem after_O7_679 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_679) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_679 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_679 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_679 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_679

theorem before_O7_679 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_679) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_679 0
  · exact (CounterDefense.vacant_cell x7_679 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_679 n

theorem complete_book_1328 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_1328 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_1328 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response3

theorem after_O7_1328 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_1328) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_1328 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_1328 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_1328 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_1328

theorem before_O7_1328 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_1328) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_1328 0
  · exact (CounterDefense.vacant_cell x7_1328 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_1328 n

theorem complete_book_1518 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_1518 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_1518 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response4

theorem after_O7_1518 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_1518) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_1518 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_1518 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_1518 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_1518

theorem before_O7_1518 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_1518) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_1518 0
  · exact (CounterDefense.vacant_cell x7_1518 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_1518 n

theorem complete_book_2132 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_2132 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_2132 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response5

theorem after_O7_2132 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_2132) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_2132 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_2132 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_2132 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_2132

theorem before_O7_2132 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_2132) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_2132 0
  · exact (CounterDefense.vacant_cell x7_2132 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_2132 n

theorem complete_book_2138 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_2138 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_2138 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response6

theorem after_O7_2138 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_2138) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_2138 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_2138 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_2138 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_2138

theorem before_O7_2138 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_2138) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_2138 0
  · exact (CounterDefense.vacant_cell x7_2138 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_2138 n

theorem complete_book_2272 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_2272 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_2272 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response7

theorem after_O7_2272 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_2272) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_2272 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_2272 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_2272 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_2272

theorem before_O7_2272 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_2272) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_2272 0
  · exact (CounterDefense.vacant_cell x7_2272 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_2272 n

theorem complete_book_2548 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_2548 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_2548 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response8

theorem after_O7_2548 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_2548) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_2548 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_2548 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_2548 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_2548

theorem before_O7_2548 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_2548) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_2548 0
  · exact (CounterDefense.vacant_cell x7_2548 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_2548 n

theorem complete_book_5106 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_5106 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_5106 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response9

theorem after_O7_5106 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_5106) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_5106 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_5106 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_5106 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_5106

theorem before_O7_5106 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_5106) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_5106 0
  · exact (CounterDefense.vacant_cell x7_5106 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_5106 n

theorem complete_book_5908 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_5908 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_5908 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response10

theorem after_O7_5908 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_5908) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_5908 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_5908 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_5908 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_5908

theorem before_O7_5908 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_5908) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_5908 0
  · exact (CounterDefense.vacant_cell x7_5908 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_5908 n

theorem complete_book_7290 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_7290 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_7290 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response11

theorem after_O7_7290 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_7290) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_7290 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_7290 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_7290 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_7290

theorem before_O7_7290 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_7290) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_7290 0
  · exact (CounterDefense.vacant_cell x7_7290 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_7290 n

theorem complete_book_9286 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_9286 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_9286 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response12

theorem after_O7_9286 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_9286) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_9286 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_9286 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_9286 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_9286

theorem before_O7_9286 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_9286) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_9286 0
  · exact (CounterDefense.vacant_cell x7_9286 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_9286 n

theorem complete_book_9988 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_9988 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_9988 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response13

theorem after_O7_9988 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_9988) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_9988 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_9988 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_9988 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_9988

theorem before_O7_9988 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_9988) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_9988 0
  · exact (CounterDefense.vacant_cell x7_9988 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_9988 n

theorem complete_book_9994 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_9994 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_9994 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response14

theorem after_O7_9994 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_9994) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_9994 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_9994 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_9994 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_9994

theorem before_O7_9994 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_9994) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_9994 0
  · exact (CounterDefense.vacant_cell x7_9994 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_9994 n

theorem complete_book_10107 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_10107 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_10107 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response15

theorem after_O7_10107 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_10107) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_10107 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_10107 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_10107 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_10107

theorem before_O7_10107 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_10107) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_10107 0
  · exact (CounterDefense.vacant_cell x7_10107 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_10107 n

theorem complete_book_11457 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_11457 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_11457 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response16

theorem after_O7_11457 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_11457) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_11457 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_11457 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_11457 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_11457

theorem before_O7_11457 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_11457) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_11457 0
  · exact (CounterDefense.vacant_cell x7_11457 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_11457 n

theorem complete_book_11687 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_11687 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_11687 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response17

theorem after_O7_11687 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_11687) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_11687 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_11687 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_11687 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_11687

theorem before_O7_11687 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_11687) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_11687 0
  · exact (CounterDefense.vacant_cell x7_11687 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_11687 n

theorem complete_book_12277 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_12277 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_12277 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response18

theorem after_O7_12277 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_12277) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_12277 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_12277 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_12277 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_12277

theorem before_O7_12277 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_12277) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_12277 0
  · exact (CounterDefense.vacant_cell x7_12277 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_12277 n

theorem complete_book_13099 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_13099 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_13099 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response19

theorem after_O7_13099 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_13099) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_13099 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_13099 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_13099 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_13099

theorem before_O7_13099 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_13099) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_13099 0
  · exact (CounterDefense.vacant_cell x7_13099 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_13099 n

theorem complete_book_13138 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_13138 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_13138 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response20

theorem after_O7_13138 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_13138) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_13138 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_13138 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_13138 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_13138

theorem before_O7_13138 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_13138) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_13138 0
  · exact (CounterDefense.vacant_cell x7_13138 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_13138 n

theorem complete_book_14229 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_14229 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_14229 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response21

theorem after_O7_14229 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_14229) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_14229 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_14229 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_14229 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_14229

theorem before_O7_14229 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_14229) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_14229 0
  · exact (CounterDefense.vacant_cell x7_14229 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_14229 n

theorem complete_book_14298 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_14298 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_14298 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response22

theorem after_O7_14298 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_14298) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_14298 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_14298 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_14298 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_14298

theorem before_O7_14298 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_14298) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_14298 0
  · exact (CounterDefense.vacant_cell x7_14298 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_14298 n

theorem complete_book_14304 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_14304 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_14304 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response23

theorem after_O7_14304 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_14304) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_14304 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_14304 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_14304 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_14304

theorem before_O7_14304 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_14304) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_14304 0
  · exact (CounterDefense.vacant_cell x7_14304 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_14304 n

theorem complete_book_15288 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_15288 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_15288 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response24

theorem after_O7_15288 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_15288) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_15288 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_15288 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_15288 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_15288

theorem before_O7_15288 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_15288) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_15288 0
  · exact (CounterDefense.vacant_cell x7_15288 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_15288 n

theorem complete_book_15294 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_15294 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_15294 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response25

theorem after_O7_15294 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_15294) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_15294 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_15294 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_15294 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_15294

theorem before_O7_15294 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_15294) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_15294 0
  · exact (CounterDefense.vacant_cell x7_15294 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_15294 n

theorem complete_book_15441 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_15441 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_15441 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response26

theorem after_O7_15441 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_15441) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_15441 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_15441 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_15441 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_15441

theorem before_O7_15441 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_15441) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_15441 0
  · exact (CounterDefense.vacant_cell x7_15441 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_15441 n

theorem complete_book_15443 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_15443 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_15443 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response27

theorem after_O7_15443 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_15443) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_15443 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_15443 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_15443 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_15443

theorem before_O7_15443 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_15443) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_15443 0
  · exact (CounterDefense.vacant_cell x7_15443 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_15443 n

theorem complete_book_15447 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_15447 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_15447 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response28

theorem after_O7_15447 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_15447) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_15447 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_15447 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_15447 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_15447

theorem before_O7_15447 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_15447) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_15447 0
  · exact (CounterDefense.vacant_cell x7_15447 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_15447 n

theorem complete_book_16254 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_16254 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_16254 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response29

theorem after_O7_16254 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_16254) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_16254 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_16254 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_16254 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_16254

theorem before_O7_16254 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_16254) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_16254 0
  · exact (CounterDefense.vacant_cell x7_16254 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_16254 n

theorem complete_book_16323 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_16323 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_16323 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response30

theorem after_O7_16323 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_16323) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_16323 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_16323 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_16323 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_16323

theorem before_O7_16323 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_16323) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_16323 0
  · exact (CounterDefense.vacant_cell x7_16323 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_16323 n

theorem complete_book_16329 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_16329 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_16329 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response31

theorem after_O7_16329 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_16329) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_16329 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_16329 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_16329 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_16329

theorem before_O7_16329 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_16329) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_16329 0
  · exact (CounterDefense.vacant_cell x7_16329 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_16329 n

theorem complete_book_29379 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_29379 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_29379 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response32

theorem after_O7_29379 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_29379) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_29379 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_29379 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_29379 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_29379

theorem before_O7_29379 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_29379) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_29379 0
  · exact (CounterDefense.vacant_cell x7_29379 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_29379 n

theorem complete_book_29907 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_29907 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_29907 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response33

theorem after_O7_29907 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_29907) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_29907 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_29907 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_29907 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_29907

theorem before_O7_29907 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_29907) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_29907 0
  · exact (CounterDefense.vacant_cell x7_29907 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_29907 n

theorem complete_book_32647 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_32647 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_32647 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response34

theorem after_O7_32647 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_32647) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_32647 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_32647 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_32647 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_32647

theorem before_O7_32647 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_32647) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_32647 0
  · exact (CounterDefense.vacant_cell x7_32647 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_32647 n

theorem complete_book_32652 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_32652 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_32652 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response35

theorem after_O7_32652 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_32652) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_32652 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_32652 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_32652 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_32652

theorem before_O7_32652 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_32652) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_32652 0
  · exact (CounterDefense.vacant_cell x7_32652 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_32652 n

theorem complete_book_32657 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_32657 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_32657 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response36

theorem after_O7_32657 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_32657) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_32657 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_32657 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_32657 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_32657

theorem before_O7_32657 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_32657) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_32657 0
  · exact (CounterDefense.vacant_cell x7_32657 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_32657 n

theorem complete_book_33087 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_33087 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_33087 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response37

theorem after_O7_33087 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_33087) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_33087 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_33087 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_33087 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_33087

theorem before_O7_33087 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_33087) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_33087 0
  · exact (CounterDefense.vacant_cell x7_33087 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_33087 n

theorem complete_book_33192 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_33192 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_33192 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response38

theorem after_O7_33192 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_33192) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_33192 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_33192 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_33192 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_33192

theorem before_O7_33192 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_33192) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_33192 0
  · exact (CounterDefense.vacant_cell x7_33192 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_33192 n

theorem complete_book_34339 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_34339 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_34339 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response39

theorem after_O7_34339 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_34339) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_34339 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_34339 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_34339 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_34339

theorem before_O7_34339 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_34339) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_34339 0
  · exact (CounterDefense.vacant_cell x7_34339 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_34339 n

theorem complete_book_34798 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_34798 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_34798 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response40

theorem after_O7_34798 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_34798) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_34798 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_34798 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_34798 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_34798

theorem before_O7_34798 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_34798) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_34798 0
  · exact (CounterDefense.vacant_cell x7_34798 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_34798 n

theorem complete_book_38698 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_38698 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_38698 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response41

theorem after_O7_38698 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_38698) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_38698 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_38698 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_38698 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_38698

theorem before_O7_38698 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_38698) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_38698 0
  · exact (CounterDefense.vacant_cell x7_38698 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_38698 n

theorem complete_book_41834 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_41834 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_41834 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response42

theorem after_O7_41834 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_41834) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_41834 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_41834 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_41834 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_41834

theorem before_O7_41834 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_41834) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_41834 0
  · exact (CounterDefense.vacant_cell x7_41834 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_41834 n

theorem complete_book_42461 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_42461 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_42461 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response43

theorem after_O7_42461 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_42461) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_42461 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_42461 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_42461 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_42461

theorem before_O7_42461 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_42461) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_42461 0
  · exact (CounterDefense.vacant_cell x7_42461 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_42461 n

theorem complete_book_42542 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_42542 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_42542 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response44

theorem after_O7_42542 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_42542) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_42542 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_42542 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_42542 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_42542

theorem before_O7_42542 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_42542) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_42542 0
  · exact (CounterDefense.vacant_cell x7_42542 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_42542 n

theorem complete_book_45588 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_45588 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_45588 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response45

theorem after_O7_45588 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_45588) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_45588 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_45588 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_45588 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_45588

theorem before_O7_45588 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_45588) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_45588 0
  · exact (CounterDefense.vacant_cell x7_45588 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_45588 n

theorem complete_book_45987 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_45987 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_45987 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response46

theorem after_O7_45987 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_45987) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_45987 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_45987 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_45987 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_45987

theorem before_O7_45987 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_45987) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_45987 0
  · exact (CounterDefense.vacant_cell x7_45987 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_45987 n

theorem complete_book_50224 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_50224 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_50224 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response47

theorem after_O7_50224 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_50224) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_50224 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_50224 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_50224 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_50224

theorem before_O7_50224 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_50224) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_50224 0
  · exact (CounterDefense.vacant_cell x7_50224 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_50224 n

theorem complete_book_50230 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_50230 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_50230 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response48

theorem after_O7_50230 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_50230) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_50230 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_50230 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_50230 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_50230

theorem before_O7_50230 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_50230) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_50230 0
  · exact (CounterDefense.vacant_cell x7_50230 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_50230 n

theorem complete_book_52433 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_52433 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_52433 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response49

theorem after_O7_52433 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_52433) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_52433 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_52433 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_52433 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_52433

theorem before_O7_52433 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_52433) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_52433 0
  · exact (CounterDefense.vacant_cell x7_52433 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_52433 n

theorem complete_book_52502 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_52502 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_52502 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response50

theorem after_O7_52502 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_52502) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_52502 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_52502 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_52502 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_52502

theorem before_O7_52502 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_52502) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_52502 0
  · exact (CounterDefense.vacant_cell x7_52502 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_52502 n

theorem complete_book_52508 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_52508 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_52508 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response51

theorem after_O7_52508 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_52508) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_52508 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_52508 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_52508 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_52508

theorem before_O7_52508 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_52508) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_52508 0
  · exact (CounterDefense.vacant_cell x7_52508 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_52508 n

theorem complete_book_52711 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_52711 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_52711 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response52

theorem after_O7_52711 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_52711) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_52711 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_52711 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_52711 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_52711

theorem before_O7_52711 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_52711) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_52711 0
  · exact (CounterDefense.vacant_cell x7_52711 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_52711 n

theorem complete_book_54689 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_54689 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_54689 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response53

theorem after_O7_54689 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_54689) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_54689 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_54689 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_54689 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_54689

theorem before_O7_54689 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_54689) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_54689 0
  · exact (CounterDefense.vacant_cell x7_54689 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_54689 n

theorem complete_book_54997 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_54997 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_54997 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response54

theorem after_O7_54997 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_54997) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_54997 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_54997 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_54997 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_54997

theorem before_O7_54997 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_54997) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_54997 0
  · exact (CounterDefense.vacant_cell x7_54997 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_54997 n

theorem complete_book_55001 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55001 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55001 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response55

theorem after_O7_55001 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55001) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55001 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55001 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55001 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55001

theorem before_O7_55001 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55001) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55001 0
  · exact (CounterDefense.vacant_cell x7_55001 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55001 n

theorem complete_book_55002 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55002 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55002 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response56

theorem after_O7_55002 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55002) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55002 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55002 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55002 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55002

theorem before_O7_55002 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55002) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55002 0
  · exact (CounterDefense.vacant_cell x7_55002 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55002 n

theorem complete_book_55003 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55003 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55003 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response57

theorem after_O7_55003 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55003) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55003 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55003 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55003 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55003

theorem before_O7_55003 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55003) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55003 0
  · exact (CounterDefense.vacant_cell x7_55003 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55003 n

theorem complete_book_55006 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55006 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55006 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response58

theorem after_O7_55006 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55006) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55006 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55006 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55006 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55006

theorem before_O7_55006 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55006) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55006 0
  · exact (CounterDefense.vacant_cell x7_55006 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55006 n

theorem complete_book_55007 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55007 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55007 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response59

theorem after_O7_55007 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55007) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55007 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55007 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55007 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55007

theorem before_O7_55007 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55007) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55007 0
  · exact (CounterDefense.vacant_cell x7_55007 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55007 n

theorem complete_book_55779 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55779 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55779 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response60

theorem after_O7_55779 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55779) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55779 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55779 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55779 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55779

theorem before_O7_55779 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55779) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55779 0
  · exact (CounterDefense.vacant_cell x7_55779 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55779 n

theorem complete_book_55783 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55783 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55783 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response61

theorem after_O7_55783 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55783) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55783 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55783 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55783 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55783

theorem before_O7_55783 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55783) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55783 0
  · exact (CounterDefense.vacant_cell x7_55783 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55783 n

theorem complete_book_55784 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55784 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55784 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response62

theorem after_O7_55784 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55784) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55784 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55784 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55784 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55784

theorem before_O7_55784 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55784) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55784 0
  · exact (CounterDefense.vacant_cell x7_55784 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55784 n

theorem complete_book_55785 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55785 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55785 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response63

theorem after_O7_55785 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55785) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55785 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55785 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55785 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55785

theorem before_O7_55785 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55785) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55785 0
  · exact (CounterDefense.vacant_cell x7_55785 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55785 n

theorem complete_book_55788 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55788 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55788 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response64

theorem after_O7_55788 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55788) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55788 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55788 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55788 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55788

theorem before_O7_55788 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55788) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55788 0
  · exact (CounterDefense.vacant_cell x7_55788 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55788 n

theorem complete_book_55789 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_55789 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_55789 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response65

theorem after_O7_55789 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_55789) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_55789 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_55789 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_55789 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_55789

theorem before_O7_55789 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_55789) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_55789 0
  · exact (CounterDefense.vacant_cell x7_55789 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_55789 n

theorem complete_book_59524 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_59524 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_59524 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response66

theorem after_O7_59524 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_59524) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_59524 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_59524 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_59524 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_59524

theorem before_O7_59524 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_59524) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_59524 0
  · exact (CounterDefense.vacant_cell x7_59524 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_59524 n

theorem complete_book_59547 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_59547 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_59547 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response67

theorem after_O7_59547 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_59547) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_59547 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_59547 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_59547 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_59547

theorem before_O7_59547 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_59547) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_59547 0
  · exact (CounterDefense.vacant_cell x7_59547 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_59547 n

theorem complete_book_59639 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_59639 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_59639 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response68

theorem after_O7_59639 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_59639) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_59639 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_59639 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_59639 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_59639

theorem before_O7_59639 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_59639) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_59639 0
  · exact (CounterDefense.vacant_cell x7_59639 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_59639 n

theorem complete_book_75183 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_75183 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_75183 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response69

theorem after_O7_75183 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_75183) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_75183 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_75183 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_75183 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_75183

theorem before_O7_75183 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_75183) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_75183 0
  · exact (CounterDefense.vacant_cell x7_75183 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_75183 n

theorem complete_book_75634 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_75634 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_75634 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response70

theorem after_O7_75634 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_75634) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_75634 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_75634 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_75634 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_75634

theorem before_O7_75634 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_75634) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_75634 0
  · exact (CounterDefense.vacant_cell x7_75634 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_75634 n

theorem complete_book_76528 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_76528 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_76528 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response71

theorem after_O7_76528 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_76528) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_76528 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_76528 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_76528 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_76528

theorem before_O7_76528 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_76528) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_76528 0
  · exact (CounterDefense.vacant_cell x7_76528 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_76528 n

theorem complete_book_84644 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_84644 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_84644 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response72

theorem after_O7_84644 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_84644) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_84644 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_84644 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_84644 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_84644

theorem before_O7_84644 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_84644) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_84644 0
  · exact (CounterDefense.vacant_cell x7_84644 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_84644 n

theorem complete_book_104373 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_104373 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_104373 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response73

theorem after_O7_104373 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_104373) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_104373 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_104373 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_104373 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_104373

theorem before_O7_104373 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_104373) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_104373 0
  · exact (CounterDefense.vacant_cell x7_104373 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_104373 n

theorem complete_book_106165 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_106165 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_106165 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response74

theorem after_O7_106165 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_106165) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_106165 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_106165 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_106165 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_106165

theorem before_O7_106165 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_106165) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_106165 0
  · exact (CounterDefense.vacant_cell x7_106165 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_106165 n

theorem complete_book_106202 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_106202 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_106202 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response75

theorem after_O7_106202 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_106202) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_106202 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_106202 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_106202 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_106202

theorem before_O7_106202 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_106202) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_106202 0
  · exact (CounterDefense.vacant_cell x7_106202 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_106202 n

theorem complete_book_106792 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_106792 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_106792 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response76

theorem after_O7_106792 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_106792) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_106792 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_106792 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_106792 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_106792

theorem before_O7_106792 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_106792) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_106792 0
  · exact (CounterDefense.vacant_cell x7_106792 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_106792 n

theorem complete_book_106832 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_106832 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_106832 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response77

theorem after_O7_106832 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_106832) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_106832 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_106832 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_106832 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_106832

theorem before_O7_106832 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_106832) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_106832 0
  · exact (CounterDefense.vacant_cell x7_106832 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_106832 n

theorem complete_book_106873 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_106873 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_106873 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response78

theorem after_O7_106873 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_106873) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_106873 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_106873 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_106873 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_106873

theorem before_O7_106873 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_106873) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_106873 0
  · exact (CounterDefense.vacant_cell x7_106873 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_106873 n

theorem complete_book_107903 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_107903 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_107903 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response79

theorem after_O7_107903 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_107903) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_107903 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_107903 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_107903 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_107903

theorem before_O7_107903 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_107903) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_107903 0
  · exact (CounterDefense.vacant_cell x7_107903 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_107903 n

theorem complete_book_108028 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_108028 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_108028 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response80

theorem after_O7_108028 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_108028) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_108028 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_108028 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_108028 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_108028

theorem before_O7_108028 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_108028) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_108028 0
  · exact (CounterDefense.vacant_cell x7_108028 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_108028 n

theorem complete_book_110533 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_110533 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_110533 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response81

theorem after_O7_110533 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_110533) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_110533 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_110533 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_110533 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_110533

theorem before_O7_110533 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_110533) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_110533 0
  · exact (CounterDefense.vacant_cell x7_110533 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_110533 n

theorem complete_book_113494 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_113494 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_113494 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response82

theorem after_O7_113494 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_113494) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_113494 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_113494 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_113494 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_113494

theorem before_O7_113494 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_113494) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_113494 0
  · exact (CounterDefense.vacant_cell x7_113494 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_113494 n

theorem complete_book_117707 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_117707 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_117707 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response83

theorem after_O7_117707 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_117707) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_117707 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_117707 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_117707 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_117707

theorem before_O7_117707 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_117707) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_117707 0
  · exact (CounterDefense.vacant_cell x7_117707 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_117707 n

theorem complete_book_119964 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_119964 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_119964 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response84

theorem after_O7_119964 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_119964) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_119964 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_119964 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_119964 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_119964

theorem before_O7_119964 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_119964) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_119964 0
  · exact (CounterDefense.vacant_cell x7_119964 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_119964 n

theorem complete_book_121493 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_121493 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_121493 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response85

theorem after_O7_121493 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_121493) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_121493 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_121493 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_121493 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_121493

theorem before_O7_121493 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_121493) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_121493 0
  · exact (CounterDefense.vacant_cell x7_121493 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_121493 n

theorem complete_book_121497 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_121497 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_121497 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response86

theorem after_O7_121497 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_121497) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_121497 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_121497 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_121497 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_121497

theorem before_O7_121497 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_121497) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_121497 0
  · exact (CounterDefense.vacant_cell x7_121497 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_121497 n

theorem complete_book_121581 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_121581 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_121581 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response87

theorem after_O7_121581 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_121581) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_121581 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_121581 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_121581 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_121581

theorem before_O7_121581 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_121581) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_121581 0
  · exact (CounterDefense.vacant_cell x7_121581 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_121581 n

theorem complete_book_121589 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_121589 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_121589 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response88

theorem after_O7_121589 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_121589) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_121589 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_121589 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_121589 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_121589

theorem before_O7_121589 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_121589) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_121589 0
  · exact (CounterDefense.vacant_cell x7_121589 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_121589 n

theorem complete_book_122858 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_122858 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_122858 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response89

theorem after_O7_122858 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_122858) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_122858 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_122858 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_122858 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_122858

theorem before_O7_122858 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_122858) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_122858 0
  · exact (CounterDefense.vacant_cell x7_122858 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_122858 n

theorem complete_book_122913 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_122913 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_122913 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response90

theorem after_O7_122913 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_122913) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_122913 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_122913 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_122913 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_122913

theorem before_O7_122913 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_122913) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_122913 0
  · exact (CounterDefense.vacant_cell x7_122913 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_122913 n

theorem complete_book_123188 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_123188 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_123188 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response91

theorem after_O7_123188 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123188) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_123188 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123188 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123188 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123188

theorem before_O7_123188 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123188) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123188 0
  · exact (CounterDefense.vacant_cell x7_123188 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123188 n

theorem complete_book_123433 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_123433 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_123433 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response92

theorem after_O7_123433 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123433) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_123433 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123433 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123433 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123433

theorem before_O7_123433 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123433) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123433 0
  · exact (CounterDefense.vacant_cell x7_123433 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123433 n

theorem complete_book_123483 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_123483 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_123483 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response93

theorem after_O7_123483 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123483) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_123483 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123483 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123483 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123483

theorem before_O7_123483 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123483) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123483 0
  · exact (CounterDefense.vacant_cell x7_123483 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123483 n

theorem complete_book_123612 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_123612 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_123612 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response94

theorem after_O7_123612 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123612) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_123612 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123612 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123612 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123612

theorem before_O7_123612 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123612) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123612 0
  · exact (CounterDefense.vacant_cell x7_123612 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123612 n

theorem complete_book_123615 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_123615 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_123615 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response95

theorem after_O7_123615 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_123615) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_123615 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_123615 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_123615 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_123615

theorem before_O7_123615 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_123615) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_123615 0
  · exact (CounterDefense.vacant_cell x7_123615 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_123615 n

theorem complete_book_124255 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_124255 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_124255 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response96

theorem after_O7_124255 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124255) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_124255 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124255 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124255 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124255

theorem before_O7_124255 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124255) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124255 0
  · exact (CounterDefense.vacant_cell x7_124255 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124255 n

theorem complete_book_124485 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_124485 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_124485 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response97

theorem after_O7_124485 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124485) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_124485 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124485 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124485 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124485

theorem before_O7_124485 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124485) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124485 0
  · exact (CounterDefense.vacant_cell x7_124485 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124485 n

theorem complete_book_124588 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_124588 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_124588 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response98

theorem after_O7_124588 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124588) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_124588 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124588 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124588 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124588

theorem before_O7_124588 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124588) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124588 0
  · exact (CounterDefense.vacant_cell x7_124588 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124588 n

theorem complete_book_124610 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_124610 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_124610 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response99

theorem after_O7_124610 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124610) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_124610 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124610 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124610 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124610

theorem before_O7_124610 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124610) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124610 0
  · exact (CounterDefense.vacant_cell x7_124610 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124610 n

theorem complete_book_124633 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_124633 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_124633 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response100

theorem after_O7_124633 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124633) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_124633 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124633 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124633 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124633

theorem before_O7_124633 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124633) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124633 0
  · exact (CounterDefense.vacant_cell x7_124633 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124633 n

theorem complete_book_124638 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_124638 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_124638 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response101

theorem after_O7_124638 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124638) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_124638 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124638 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124638 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124638

theorem before_O7_124638 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124638) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124638 0
  · exact (CounterDefense.vacant_cell x7_124638 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124638 n

theorem complete_book_124641 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_124641 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_124641 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response102

theorem after_O7_124641 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124641) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_124641 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124641 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124641 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124641

theorem before_O7_124641 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124641) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124641 0
  · exact (CounterDefense.vacant_cell x7_124641 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124641 n

theorem complete_book_124717 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_124717 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_124717 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response103

theorem after_O7_124717 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_124717) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_124717 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_124717 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_124717 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_124717

theorem before_O7_124717 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_124717) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_124717 0
  · exact (CounterDefense.vacant_cell x7_124717 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_124717 n

theorem complete_book_125392 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_125392 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_125392 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response104

theorem after_O7_125392 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_125392) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_125392 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_125392 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_125392 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_125392

theorem before_O7_125392 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_125392) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_125392 0
  · exact (CounterDefense.vacant_cell x7_125392 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_125392 n

theorem complete_book_125579 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_125579 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_125579 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response105

theorem after_O7_125579 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_125579) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_125579 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_125579 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_125579 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_125579

theorem before_O7_125579 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_125579) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_125579 0
  · exact (CounterDefense.vacant_cell x7_125579 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_125579 n

theorem complete_book_138413 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_138413 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_138413 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response106

theorem after_O7_138413 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_138413) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_138413 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_138413 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_138413 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_138413

theorem before_O7_138413 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_138413) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_138413 0
  · exact (CounterDefense.vacant_cell x7_138413 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_138413 n

theorem complete_book_142784 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_142784 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_142784 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response107

theorem after_O7_142784 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_142784) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_142784 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_142784 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_142784 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_142784

theorem before_O7_142784 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_142784) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_142784 0
  · exact (CounterDefense.vacant_cell x7_142784 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_142784 n

theorem complete_book_147023 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_147023 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_147023 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response108

theorem after_O7_147023 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_147023) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_147023 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_147023 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_147023 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_147023

theorem before_O7_147023 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_147023) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_147023 0
  · exact (CounterDefense.vacant_cell x7_147023 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_147023 n

theorem complete_book_149878 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_149878 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_149878 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response109

theorem after_O7_149878 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_149878) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_149878 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_149878 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_149878 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_149878

theorem before_O7_149878 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_149878) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_149878 0
  · exact (CounterDefense.vacant_cell x7_149878 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_149878 n

theorem complete_book_149901 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_149901 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_149901 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response110

theorem after_O7_149901 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_149901) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_149901 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_149901 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_149901 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_149901

theorem before_O7_149901 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_149901) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_149901 0
  · exact (CounterDefense.vacant_cell x7_149901 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_149901 n

theorem complete_book_151996 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_151996 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_151996 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response111

theorem after_O7_151996 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_151996) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_151996 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_151996 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_151996 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_151996

theorem before_O7_151996 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_151996) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_151996 0
  · exact (CounterDefense.vacant_cell x7_151996 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_151996 n

theorem complete_book_156843 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_156843 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_156843 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response112

theorem after_O7_156843 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_156843) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_156843 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_156843 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_156843 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_156843

theorem before_O7_156843 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_156843) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_156843 0
  · exact (CounterDefense.vacant_cell x7_156843 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_156843 n

theorem complete_book_161311 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_161311 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_161311 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response113

theorem after_O7_161311 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_161311) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_161311 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_161311 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_161311 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_161311

theorem before_O7_161311 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_161311) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_161311 0
  · exact (CounterDefense.vacant_cell x7_161311 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_161311 n

theorem complete_book_161596 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_161596 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_161596 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response114

theorem after_O7_161596 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_161596) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_161596 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_161596 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_161596 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_161596

theorem before_O7_161596 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_161596) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_161596 0
  · exact (CounterDefense.vacant_cell x7_161596 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_161596 n

theorem complete_book_166351 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_166351 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_166351 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response115

theorem after_O7_166351 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_166351) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_166351 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_166351 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_166351 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_166351

theorem before_O7_166351 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_166351) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_166351 0
  · exact (CounterDefense.vacant_cell x7_166351 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_166351 n

theorem complete_book_166447 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_166447 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_166447 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response116

theorem after_O7_166447 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_166447) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_166447 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_166447 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_166447 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_166447

theorem before_O7_166447 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_166447) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_166447 0
  · exact (CounterDefense.vacant_cell x7_166447 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_166447 n

theorem complete_book_169593 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_169593 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_169593 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response117

theorem after_O7_169593 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_169593) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_169593 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_169593 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_169593 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_169593

theorem before_O7_169593 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_169593) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_169593 0
  · exact (CounterDefense.vacant_cell x7_169593 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_169593 n

theorem complete_book_171592 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_171592 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_171592 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response118

theorem after_O7_171592 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_171592) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_171592 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_171592 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_171592 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_171592

theorem before_O7_171592 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_171592) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_171592 0
  · exact (CounterDefense.vacant_cell x7_171592 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_171592 n

theorem complete_book_171844 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_171844 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_171844 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response119

theorem after_O7_171844 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_171844) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_171844 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_171844 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_171844 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_171844

theorem before_O7_171844 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_171844) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_171844 0
  · exact (CounterDefense.vacant_cell x7_171844 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_171844 n

theorem complete_book_181003 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_181003 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_181003 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response120

theorem after_O7_181003 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_181003) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_181003 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_181003 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_181003 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_181003

theorem before_O7_181003 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_181003) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_181003 0
  · exact (CounterDefense.vacant_cell x7_181003 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_181003 n

theorem complete_book_181128 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_181128 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_181128 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response121

theorem after_O7_181128 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_181128) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_181128 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_181128 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_181128 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_181128

theorem before_O7_181128 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_181128) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_181128 0
  · exact (CounterDefense.vacant_cell x7_181128 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_181128 n

theorem complete_book_181598 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_181598 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_181598 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response122

theorem after_O7_181598 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_181598) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_181598 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_181598 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_181598 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_181598

theorem before_O7_181598 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_181598) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_181598 0
  · exact (CounterDefense.vacant_cell x7_181598 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_181598 n

theorem complete_book_181793 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_181793 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_181793 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response123

theorem after_O7_181793 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_181793) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_181793 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_181793 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_181793 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_181793

theorem before_O7_181793 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_181793) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_181793 0
  · exact (CounterDefense.vacant_cell x7_181793 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_181793 n

theorem complete_book_182250 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_182250 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_182250 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response124

theorem after_O7_182250 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_182250) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_182250 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_182250 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_182250 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_182250

theorem before_O7_182250 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_182250) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_182250 0
  · exact (CounterDefense.vacant_cell x7_182250 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_182250 n

theorem complete_book_182556 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_182556 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_182556 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response125

theorem after_O7_182556 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_182556) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_182556 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_182556 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_182556 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_182556

theorem before_O7_182556 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_182556) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_182556 0
  · exact (CounterDefense.vacant_cell x7_182556 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_182556 n

theorem complete_book_187245 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_187245 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_187245 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response126

theorem after_O7_187245 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_187245) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_187245 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_187245 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_187245 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_187245

theorem before_O7_187245 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_187245) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_187245 0
  · exact (CounterDefense.vacant_cell x7_187245 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_187245 n

theorem complete_book_192016 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_192016 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_192016 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response127

theorem after_O7_192016 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_192016) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_192016 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_192016 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_192016 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_192016

theorem before_O7_192016 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_192016) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_192016 0
  · exact (CounterDefense.vacant_cell x7_192016 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_192016 n

theorem complete_book_198264 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_198264 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_198264 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response128

theorem after_O7_198264 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_198264) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_198264 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_198264 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_198264 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_198264

theorem before_O7_198264 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_198264) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_198264 0
  · exact (CounterDefense.vacant_cell x7_198264 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_198264 n

theorem complete_book_202762 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_202762 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_202762 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response129

theorem after_O7_202762 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_202762) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_202762 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_202762 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_202762 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_202762

theorem before_O7_202762 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_202762) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_202762 0
  · exact (CounterDefense.vacant_cell x7_202762 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_202762 n

theorem complete_book_202947 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_202947 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_202947 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response130

theorem after_O7_202947 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_202947) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_202947 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_202947 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_202947 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_202947

theorem before_O7_202947 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_202947) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_202947 0
  · exact (CounterDefense.vacant_cell x7_202947 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_202947 n

theorem complete_book_203232 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_203232 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_203232 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response131

theorem after_O7_203232 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_203232) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_203232 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_203232 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_203232 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_203232

theorem before_O7_203232 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_203232) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_203232 0
  · exact (CounterDefense.vacant_cell x7_203232 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_203232 n

theorem complete_book_203329 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_203329 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_203329 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response132

theorem after_O7_203329 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_203329) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_203329 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_203329 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_203329 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_203329

theorem before_O7_203329 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_203329) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_203329 0
  · exact (CounterDefense.vacant_cell x7_203329 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_203329 n

theorem complete_book_203427 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_203427 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_203427 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response133

theorem after_O7_203427 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_203427) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_203427 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_203427 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_203427 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_203427

theorem before_O7_203427 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_203427) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_203427 0
  · exact (CounterDefense.vacant_cell x7_203427 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_203427 n

theorem complete_book_203626 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_203626 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_203626 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response134

theorem after_O7_203626 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_203626) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_203626 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_203626 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_203626 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_203626

theorem before_O7_203626 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_203626) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_203626 0
  · exact (CounterDefense.vacant_cell x7_203626 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_203626 n

theorem complete_book_203829 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_203829 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_203829 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response135

theorem after_O7_203829 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_203829) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_203829 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_203829 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_203829 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_203829

theorem before_O7_203829 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_203829) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_203829 0
  · exact (CounterDefense.vacant_cell x7_203829 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_203829 n

theorem complete_book_205884 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_205884 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_205884 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response136

theorem after_O7_205884 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_205884) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_205884 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_205884 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_205884 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_205884

theorem before_O7_205884 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_205884) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_205884 0
  · exact (CounterDefense.vacant_cell x7_205884 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_205884 n

theorem complete_book_208903 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_208903 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_208903 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response137

theorem after_O7_208903 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_208903) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_208903 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_208903 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_208903 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_208903

theorem before_O7_208903 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_208903) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_208903 0
  · exact (CounterDefense.vacant_cell x7_208903 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_208903 n

theorem complete_book_209918 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_209918 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_209918 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response138

theorem after_O7_209918 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_209918) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_209918 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_209918 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_209918 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_209918

theorem before_O7_209918 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_209918) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_209918 0
  · exact (CounterDefense.vacant_cell x7_209918 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_209918 n

theorem complete_book_215939 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_215939 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_215939 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response139

theorem after_O7_215939 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_215939) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_215939 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_215939 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_215939 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_215939

theorem before_O7_215939 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_215939) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_215939 0
  · exact (CounterDefense.vacant_cell x7_215939 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_215939 n

theorem complete_book_220376 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_220376 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_220376 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response140

theorem after_O7_220376 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_220376) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_220376 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_220376 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_220376 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_220376

theorem before_O7_220376 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_220376) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_220376 0
  · exact (CounterDefense.vacant_cell x7_220376 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_220376 n

theorem complete_book_221723 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_221723 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_221723 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response141

theorem after_O7_221723 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_221723) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_221723 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_221723 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_221723 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_221723

theorem before_O7_221723 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_221723) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_221723 0
  · exact (CounterDefense.vacant_cell x7_221723 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_221723 n

theorem complete_book_228108 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_228108 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_228108 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response142

theorem after_O7_228108 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_228108) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_228108 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_228108 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_228108 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_228108

theorem before_O7_228108 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_228108) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_228108 0
  · exact (CounterDefense.vacant_cell x7_228108 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_228108 n

theorem complete_book_232289 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_232289 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_232289 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response143

theorem after_O7_232289 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_232289) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_232289 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_232289 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_232289 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_232289

theorem before_O7_232289 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_232289) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_232289 0
  · exact (CounterDefense.vacant_cell x7_232289 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_232289 n

theorem complete_book_241261 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_241261 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_241261 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response144

theorem after_O7_241261 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_241261) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_241261 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_241261 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_241261 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_241261

theorem before_O7_241261 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_241261) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_241261 0
  · exact (CounterDefense.vacant_cell x7_241261 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_241261 n

theorem complete_book_241342 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_241342 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_241342 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response145

theorem after_O7_241342 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_241342) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_241342 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_241342 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_241342 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_241342

theorem before_O7_241342 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_241342) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_241342 0
  · exact (CounterDefense.vacant_cell x7_241342 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_241342 n

theorem complete_book_242497 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_242497 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_242497 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) response146

theorem after_O7_242497 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_242497) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 100)
  · exact (CounterDefense.vacant_cell x7_242497 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_242497 (34 : Fin 125)) o7 (cellOf 100)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_242497 (100 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_242497

theorem before_O7_242497 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_242497) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_242497 0
  · exact (CounterDefense.vacant_cell x7_242497 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_242497 n

theorem complete_book_245211 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_245211 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_245211 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response147

theorem after_O7_245211 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_245211) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_245211 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_245211 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_245211 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_245211

theorem before_O7_245211 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_245211) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_245211 0
  · exact (CounterDefense.vacant_cell x7_245211 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_245211 n

theorem complete_book_245406 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_245406 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_245406 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response148

theorem after_O7_245406 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_245406) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_245406 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_245406 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_245406 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_245406

theorem before_O7_245406 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_245406) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_245406 0
  · exact (CounterDefense.vacant_cell x7_245406 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_245406 n

theorem complete_book_245808 : SixCube.LocalBook HasLine
    (BitboardDefense.marks (TicTacToe.Bitboard.put x7_245808 (34 : Fin 125))) (BitboardDefense.marks (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  BitboardDefense.book (TicTacToe.Bitboard.put x7_245808 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) response149

theorem after_O7_245808 (fuel : Nat) :
    ¬XWins fuel true (BitboardDefense.marks x7_245808) (BitboardDefense.marks o7) := by
  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf 20)
  · exact (CounterDefense.vacant_cell x7_245808 o7 (cellOf 34)).mp (by decide +kernel)
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.vacant_cell (TicTacToe.Bitboard.put x7_245808 (34 : Fin 125)) o7 (cellOf 20)).mp (by decide +kernel)
  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins
  · simpa only [BitboardDefense.marks_put] using
      (CounterDefense.no_line_of_bitboard_check (TicTacToe.Bitboard.put x7_245808 (20 : Fin 125)) (by decide +kernel))
  · simpa only [BitboardDefense.marks_put] using complete_book_245808

theorem before_O7_245808 (fuel : Nat) :
    ¬XWins fuel false (BitboardDefense.marks x7_245808) (BitboardDefense.marks o6) := by
  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)
  · exact after_O7_245808 0
  · exact (CounterDefense.vacant_cell x7_245808 o6 (cellOf 32)).mp (by decide +kernel)
  · intro n
    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_245808 n

theorem family_before_O7 (fuel : Nat) (entry : Nat × Nat)
    (selected : entry ∈ admitted) :
    ¬XWins fuel false (BitboardDefense.marks entry.2) (BitboardDefense.marks o6) := by
  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact before_O7_654 fuel
  · exact before_O7_660 fuel
  · exact before_O7_679 fuel
  · exact before_O7_1328 fuel
  · exact before_O7_1518 fuel
  · exact before_O7_2132 fuel
  · exact before_O7_2138 fuel
  · exact before_O7_2272 fuel
  · exact before_O7_2548 fuel
  · exact before_O7_5106 fuel
  · exact before_O7_5908 fuel
  · exact before_O7_7290 fuel
  · exact before_O7_9286 fuel
  · exact before_O7_9988 fuel
  · exact before_O7_9994 fuel
  · exact before_O7_10107 fuel
  · exact before_O7_11457 fuel
  · exact before_O7_11687 fuel
  · exact before_O7_12277 fuel
  · exact before_O7_13099 fuel
  · exact before_O7_13138 fuel
  · exact before_O7_14229 fuel
  · exact before_O7_14298 fuel
  · exact before_O7_14304 fuel
  · exact before_O7_15288 fuel
  · exact before_O7_15294 fuel
  · exact before_O7_15441 fuel
  · exact before_O7_15443 fuel
  · exact before_O7_15447 fuel
  · exact before_O7_16254 fuel
  · exact before_O7_16323 fuel
  · exact before_O7_16329 fuel
  · exact before_O7_29379 fuel
  · exact before_O7_29907 fuel
  · exact before_O7_32647 fuel
  · exact before_O7_32652 fuel
  · exact before_O7_32657 fuel
  · exact before_O7_33087 fuel
  · exact before_O7_33192 fuel
  · exact before_O7_34339 fuel
  · exact before_O7_34798 fuel
  · exact before_O7_38698 fuel
  · exact before_O7_41834 fuel
  · exact before_O7_42461 fuel
  · exact before_O7_42542 fuel
  · exact before_O7_45588 fuel
  · exact before_O7_45987 fuel
  · exact before_O7_50224 fuel
  · exact before_O7_50230 fuel
  · exact before_O7_52433 fuel
  · exact before_O7_52502 fuel
  · exact before_O7_52508 fuel
  · exact before_O7_52711 fuel
  · exact before_O7_54689 fuel
  · exact before_O7_54997 fuel
  · exact before_O7_55001 fuel
  · exact before_O7_55002 fuel
  · exact before_O7_55003 fuel
  · exact before_O7_55006 fuel
  · exact before_O7_55007 fuel
  · exact before_O7_55779 fuel
  · exact before_O7_55783 fuel
  · exact before_O7_55784 fuel
  · exact before_O7_55785 fuel
  · exact before_O7_55788 fuel
  · exact before_O7_55789 fuel
  · exact before_O7_59524 fuel
  · exact before_O7_59547 fuel
  · exact before_O7_59639 fuel
  · exact before_O7_75183 fuel
  · exact before_O7_75634 fuel
  · exact before_O7_76528 fuel
  · exact before_O7_84644 fuel
  · exact before_O7_104373 fuel
  · exact before_O7_106165 fuel
  · exact before_O7_106202 fuel
  · exact before_O7_106792 fuel
  · exact before_O7_106832 fuel
  · exact before_O7_106873 fuel
  · exact before_O7_107903 fuel
  · exact before_O7_108028 fuel
  · exact before_O7_110533 fuel
  · exact before_O7_113494 fuel
  · exact before_O7_117707 fuel
  · exact before_O7_119964 fuel
  · exact before_O7_121493 fuel
  · exact before_O7_121497 fuel
  · exact before_O7_121581 fuel
  · exact before_O7_121589 fuel
  · exact before_O7_122858 fuel
  · exact before_O7_122913 fuel
  · exact before_O7_123188 fuel
  · exact before_O7_123433 fuel
  · exact before_O7_123483 fuel
  · exact before_O7_123612 fuel
  · exact before_O7_123615 fuel
  · exact before_O7_124255 fuel
  · exact before_O7_124485 fuel
  · exact before_O7_124588 fuel
  · exact before_O7_124610 fuel
  · exact before_O7_124633 fuel
  · exact before_O7_124638 fuel
  · exact before_O7_124641 fuel
  · exact before_O7_124717 fuel
  · exact before_O7_125392 fuel
  · exact before_O7_125579 fuel
  · exact before_O7_138413 fuel
  · exact before_O7_142784 fuel
  · exact before_O7_147023 fuel
  · exact before_O7_149878 fuel
  · exact before_O7_149901 fuel
  · exact before_O7_151996 fuel
  · exact before_O7_156843 fuel
  · exact before_O7_161311 fuel
  · exact before_O7_161596 fuel
  · exact before_O7_166351 fuel
  · exact before_O7_166447 fuel
  · exact before_O7_169593 fuel
  · exact before_O7_171592 fuel
  · exact before_O7_171844 fuel
  · exact before_O7_181003 fuel
  · exact before_O7_181128 fuel
  · exact before_O7_181598 fuel
  · exact before_O7_181793 fuel
  · exact before_O7_182250 fuel
  · exact before_O7_182556 fuel
  · exact before_O7_187245 fuel
  · exact before_O7_192016 fuel
  · exact before_O7_198264 fuel
  · exact before_O7_202762 fuel
  · exact before_O7_202947 fuel
  · exact before_O7_203232 fuel
  · exact before_O7_203329 fuel
  · exact before_O7_203427 fuel
  · exact before_O7_203626 fuel
  · exact before_O7_203829 fuel
  · exact before_O7_205884 fuel
  · exact before_O7_208903 fuel
  · exact before_O7_209918 fuel
  · exact before_O7_215939 fuel
  · exact before_O7_220376 fuel
  · exact before_O7_221723 fuel
  · exact before_O7_228108 fuel
  · exact before_O7_232289 fuel
  · exact before_O7_241261 fuel
  · exact before_O7_241342 fuel
  · exact before_O7_242497 fuel
  · exact before_O7_245211 fuel
  · exact before_O7_245406 fuel
  · exact before_O7_245808 fuel

theorem family_after_O7 (fuel : Nat) (entry : Nat × Nat)
    (selected : entry ∈ admitted) :
    ¬XWins fuel true (BitboardDefense.marks entry.2) (BitboardDefense.marks o7) := by
  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected
  rcases selected with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact after_O7_654 fuel
  · exact after_O7_660 fuel
  · exact after_O7_679 fuel
  · exact after_O7_1328 fuel
  · exact after_O7_1518 fuel
  · exact after_O7_2132 fuel
  · exact after_O7_2138 fuel
  · exact after_O7_2272 fuel
  · exact after_O7_2548 fuel
  · exact after_O7_5106 fuel
  · exact after_O7_5908 fuel
  · exact after_O7_7290 fuel
  · exact after_O7_9286 fuel
  · exact after_O7_9988 fuel
  · exact after_O7_9994 fuel
  · exact after_O7_10107 fuel
  · exact after_O7_11457 fuel
  · exact after_O7_11687 fuel
  · exact after_O7_12277 fuel
  · exact after_O7_13099 fuel
  · exact after_O7_13138 fuel
  · exact after_O7_14229 fuel
  · exact after_O7_14298 fuel
  · exact after_O7_14304 fuel
  · exact after_O7_15288 fuel
  · exact after_O7_15294 fuel
  · exact after_O7_15441 fuel
  · exact after_O7_15443 fuel
  · exact after_O7_15447 fuel
  · exact after_O7_16254 fuel
  · exact after_O7_16323 fuel
  · exact after_O7_16329 fuel
  · exact after_O7_29379 fuel
  · exact after_O7_29907 fuel
  · exact after_O7_32647 fuel
  · exact after_O7_32652 fuel
  · exact after_O7_32657 fuel
  · exact after_O7_33087 fuel
  · exact after_O7_33192 fuel
  · exact after_O7_34339 fuel
  · exact after_O7_34798 fuel
  · exact after_O7_38698 fuel
  · exact after_O7_41834 fuel
  · exact after_O7_42461 fuel
  · exact after_O7_42542 fuel
  · exact after_O7_45588 fuel
  · exact after_O7_45987 fuel
  · exact after_O7_50224 fuel
  · exact after_O7_50230 fuel
  · exact after_O7_52433 fuel
  · exact after_O7_52502 fuel
  · exact after_O7_52508 fuel
  · exact after_O7_52711 fuel
  · exact after_O7_54689 fuel
  · exact after_O7_54997 fuel
  · exact after_O7_55001 fuel
  · exact after_O7_55002 fuel
  · exact after_O7_55003 fuel
  · exact after_O7_55006 fuel
  · exact after_O7_55007 fuel
  · exact after_O7_55779 fuel
  · exact after_O7_55783 fuel
  · exact after_O7_55784 fuel
  · exact after_O7_55785 fuel
  · exact after_O7_55788 fuel
  · exact after_O7_55789 fuel
  · exact after_O7_59524 fuel
  · exact after_O7_59547 fuel
  · exact after_O7_59639 fuel
  · exact after_O7_75183 fuel
  · exact after_O7_75634 fuel
  · exact after_O7_76528 fuel
  · exact after_O7_84644 fuel
  · exact after_O7_104373 fuel
  · exact after_O7_106165 fuel
  · exact after_O7_106202 fuel
  · exact after_O7_106792 fuel
  · exact after_O7_106832 fuel
  · exact after_O7_106873 fuel
  · exact after_O7_107903 fuel
  · exact after_O7_108028 fuel
  · exact after_O7_110533 fuel
  · exact after_O7_113494 fuel
  · exact after_O7_117707 fuel
  · exact after_O7_119964 fuel
  · exact after_O7_121493 fuel
  · exact after_O7_121497 fuel
  · exact after_O7_121581 fuel
  · exact after_O7_121589 fuel
  · exact after_O7_122858 fuel
  · exact after_O7_122913 fuel
  · exact after_O7_123188 fuel
  · exact after_O7_123433 fuel
  · exact after_O7_123483 fuel
  · exact after_O7_123612 fuel
  · exact after_O7_123615 fuel
  · exact after_O7_124255 fuel
  · exact after_O7_124485 fuel
  · exact after_O7_124588 fuel
  · exact after_O7_124610 fuel
  · exact after_O7_124633 fuel
  · exact after_O7_124638 fuel
  · exact after_O7_124641 fuel
  · exact after_O7_124717 fuel
  · exact after_O7_125392 fuel
  · exact after_O7_125579 fuel
  · exact after_O7_138413 fuel
  · exact after_O7_142784 fuel
  · exact after_O7_147023 fuel
  · exact after_O7_149878 fuel
  · exact after_O7_149901 fuel
  · exact after_O7_151996 fuel
  · exact after_O7_156843 fuel
  · exact after_O7_161311 fuel
  · exact after_O7_161596 fuel
  · exact after_O7_166351 fuel
  · exact after_O7_166447 fuel
  · exact after_O7_169593 fuel
  · exact after_O7_171592 fuel
  · exact after_O7_171844 fuel
  · exact after_O7_181003 fuel
  · exact after_O7_181128 fuel
  · exact after_O7_181598 fuel
  · exact after_O7_181793 fuel
  · exact after_O7_182250 fuel
  · exact after_O7_182556 fuel
  · exact after_O7_187245 fuel
  · exact after_O7_192016 fuel
  · exact after_O7_198264 fuel
  · exact after_O7_202762 fuel
  · exact after_O7_202947 fuel
  · exact after_O7_203232 fuel
  · exact after_O7_203329 fuel
  · exact after_O7_203427 fuel
  · exact after_O7_203626 fuel
  · exact after_O7_203829 fuel
  · exact after_O7_205884 fuel
  · exact after_O7_208903 fuel
  · exact after_O7_209918 fuel
  · exact after_O7_215939 fuel
  · exact after_O7_220376 fuel
  · exact after_O7_221723 fuel
  · exact after_O7_228108 fuel
  · exact after_O7_232289 fuel
  · exact after_O7_241261 fuel
  · exact after_O7_241342 fuel
  · exact after_O7_242497 fuel
  · exact after_O7_245211 fuel
  · exact after_O7_245406 fuel
  · exact after_O7_245808 fuel


end FiveCube.Primary006H7
