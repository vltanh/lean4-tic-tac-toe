import FiveCube.OneEndpointDefense

namespace FiveCube.AdaptiveFiveH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def o6 : Nat := 0x800000040000002c0000010
def reply7 : Fin 125 := 32
def o7 : Nat := TicTacToe.Bitboard.put o6 reply7
def counter_win : Nat := TicTacToe.Bitboard.put o7 (34 : Fin 125)

theorem counter_wins : HasLine (BitboardDefense.marks counter_win) := by
  apply (CounterDefense.common_iff counter_win).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def x7_123213 : Nat := 0x1000010000000081000000000100003
def x7_124583 : Nat := 0x1000010008000001000000000100003
def x7_124905 : Nat := 0x1000010100000001000000000100003
def x7_125507 : Nat := 0x1000018000000001000000000100003
def x7_219932 : Nat := 0x1800010000000001000000000100003

def admitted : List (Nat × Nat) :=
  [(123213, x7_123213), (124583, x7_124583), (124905, x7_124905), (125507, x7_125507), (219932, x7_219932)]

theorem scope_size : admitted.length = 5 := by decide +kernel
theorem scope_unique : (admitted.map Prod.fst).Nodup := by decide +kernel
theorem positions_unique : (admitted.map Prod.snd).Nodup := by decide +kernel

end FiveCube.AdaptiveFiveH7
