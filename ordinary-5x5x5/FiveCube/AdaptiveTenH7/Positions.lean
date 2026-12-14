import FiveCube.OneEndpointDefense

namespace FiveCube.AdaptiveTenH7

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

def x7_121692 : Nat := 0x1000010000000001000000000900003
def x7_121998 : Nat := 0x1000010000000001000004000100003
def x7_122168 : Nat := 0x1000010000000001000080000100003
def x7_122828 : Nat := 0x1000010000000001400000000100003
def x7_122987 : Nat := 0x1000010000000009000000000100003
def x7_123272 : Nat := 0x1000010000000101000000000100003
def x7_124277 : Nat := 0x1000010000800001000000000100003
def x7_124662 : Nat := 0x1000010010000001000000000100003
def x7_124988 : Nat := 0x1000010200000001000000000100003
def x7_138156 : Nat := 0x1000090000000001000000000100003

def admitted : List (Nat × Nat) :=
  [(121692, x7_121692), (121998, x7_121998), (122168, x7_122168), (122828, x7_122828), (122987, x7_122987), (123272, x7_123272), (124277, x7_124277), (124662, x7_124662), (124988, x7_124988), (138156, x7_138156)]

theorem scope_size : admitted.length = 10 := by decide +kernel
theorem scope_unique : (admitted.map Prod.fst).Nodup := by decide +kernel
theorem positions_unique : (admitted.map Prod.snd).Nodup := by decide +kernel

end FiveCube.AdaptiveTenH7
