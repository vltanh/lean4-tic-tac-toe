import FiveCube.OneEndpointDefense

namespace FiveCube.Primary009010H7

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

def x7_121632 : Nat := 0x1000010000000001000000000104003
def x7_121637 : Nat := 0x1000010000000001000000000180003
def x7_122630 : Nat := 0x1000010000000001040000000100003
def x7_123042 : Nat := 0x1000010000000011000000000100003
def x7_123332 : Nat := 0x1000010000000201000000000100003
def x7_123647 : Nat := 0x1000010000004001000000000100003
def x7_123987 : Nat := 0x1000010000080001000000000100003
def x7_124742 : Nat := 0x1000010020000001000000000100003
def x7_125072 : Nat := 0x1000010400000001000000000100003
def x7_191572 : Nat := 0x1040010000000001000000000100003

def admitted : List (Nat × Nat) :=
  [(121632, x7_121632), (121637, x7_121637), (122630, x7_122630), (123042, x7_123042), (123332, x7_123332), (123647, x7_123647), (123987, x7_123987), (124742, x7_124742), (125072, x7_125072), (191572, x7_191572)]

theorem scope_size : admitted.length = 10 := by decide +kernel
theorem scope_unique : (admitted.map Prod.fst).Nodup := by decide +kernel
theorem positions_unique : (admitted.map Prod.snd).Nodup := by decide +kernel

end FiveCube.Primary009010H7
