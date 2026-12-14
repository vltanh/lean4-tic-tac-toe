import FiveCube.OneEndpointDefense

namespace FiveCube.RegularTwoH7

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

def x7_2251 : Nat := 0x1000000000000001000000009100003
def x7_142514 : Nat := 0x1000110000000001000000000000083

def admitted : List (Nat × Nat) :=
  [(2251, x7_2251), (142514, x7_142514)]

theorem scope_size : admitted.length = 2 := by decide +kernel
theorem scope_unique : (admitted.map Prod.fst).Nodup := by decide +kernel
theorem positions_unique : (admitted.map Prod.snd).Nodup := by decide +kernel

end FiveCube.RegularTwoH7
