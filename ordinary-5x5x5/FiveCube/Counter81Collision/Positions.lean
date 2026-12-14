import FiveCube.ForcedCounter

namespace FiveCube.Counter81Collision

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def initialX : Nat := 0x100080040000000000080000003
def initialO : Nat := 0x4000080200100010
def setup : Fin 125 := 81

def x0 : Nat := 0x100080040000000000080000003
def o0 : Nat := 0x200004000080200100010
def variants0 : Nat := 0x1dfffefff7fdbfff9feff7fd7befffec

theorem quiet_safe0 : TicTacToe.Ordinary.noWinAcross
    (TicTacToe.Bitboard.lineMasks 5 3) o0 x0 variants0 = true := by
  decide +kernel

theorem arrivals0 : ∀ p : Fin 125,
    TicTacToe.Bitboard.vacant x0 o0 p = true →
      variants0.testBit p.val = true ∨ p = 26 ∨ p = 52 ∨ p = 61 ∨ p = 121 ∨ False := by
  decide +kernel

def counterO0 : Nat := TicTacToe.Bitboard.put
  (TicTacToe.Bitboard.put o0 (24 : Fin 125)) (100 : Fin 125)

theorem counter_wins0 : HasLine (BitboardDefense.marks counterO0) := by
  apply (CounterDefense.common_iff counterO0).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def sourceX0_24 : Nat := TicTacToe.Bitboard.put x0 (24 : Fin 125)
def sourceO0_24 : Nat := TicTacToe.Bitboard.put o0 (100 : Fin 125)

def sourceX0_100 : Nat := TicTacToe.Bitboard.put x0 (100 : Fin 125)
def sourceO0_100 : Nat := TicTacToe.Bitboard.put o0 (24 : Fin 125)

def x1 : Nat := 0x100080040000000000084000003
def o1 : Nat := 0x200004010080200100010
def variants1 : Nat := 0x1dfffefff7fdbfff9feff7fd7befffec

theorem quiet_safe1 : TicTacToe.Ordinary.noWinAcross
    (TicTacToe.Bitboard.lineMasks 5 3) o1 x1 variants1 = true := by
  decide +kernel

theorem arrivals1 : ∀ p : Fin 125,
    TicTacToe.Bitboard.vacant x1 o1 p = true →
      variants1.testBit p.val = true ∨ p = 61 ∨ p = 121 ∨ False := by
  decide +kernel

def counterO1 : Nat := TicTacToe.Bitboard.put
  (TicTacToe.Bitboard.put o1 (24 : Fin 125)) (100 : Fin 125)

theorem counter_wins1 : HasLine (BitboardDefense.marks counterO1) := by
  apply (CounterDefense.common_iff counterO1).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def sourceX1_24 : Nat := TicTacToe.Bitboard.put x1 (24 : Fin 125)
def sourceO1_24 : Nat := TicTacToe.Bitboard.put o1 (100 : Fin 125)

def sourceX1_100 : Nat := TicTacToe.Bitboard.put x1 (100 : Fin 125)
def sourceO1_100 : Nat := TicTacToe.Bitboard.put o1 (24 : Fin 125)

def x2 : Nat := 0x100080040000010000080000003
def o2 : Nat := 0x200004000080204100010
def variants2 : Nat := 0x1dfffefff7fdbfff9feff7fd7befffec

theorem quiet_safe2 : TicTacToe.Ordinary.noWinAcross
    (TicTacToe.Bitboard.lineMasks 5 3) o2 x2 variants2 = true := by
  decide +kernel

theorem arrivals2 : ∀ p : Fin 125,
    TicTacToe.Bitboard.vacant x2 o2 p = true →
      variants2.testBit p.val = true ∨ p = 61 ∨ p = 121 ∨ False := by
  decide +kernel

def counterO2 : Nat := TicTacToe.Bitboard.put
  (TicTacToe.Bitboard.put o2 (24 : Fin 125)) (100 : Fin 125)

theorem counter_wins2 : HasLine (BitboardDefense.marks counterO2) := by
  apply (CounterDefense.common_iff counterO2).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def sourceX2_24 : Nat := TicTacToe.Bitboard.put x2 (24 : Fin 125)
def sourceO2_24 : Nat := TicTacToe.Bitboard.put o2 (100 : Fin 125)

def sourceX2_100 : Nat := TicTacToe.Bitboard.put x2 (100 : Fin 125)
def sourceO2_100 : Nat := TicTacToe.Bitboard.put o2 (24 : Fin 125)

def x3 : Nat := 0x100080040002000000080000003
def o3 : Nat := 0x2000000000200004000080200100010
def variants3 : Nat := 0x1dfffefff7fdbfff9feff7fd7befffec

theorem quiet_safe3 : TicTacToe.Ordinary.noWinAcross
    (TicTacToe.Bitboard.lineMasks 5 3) o3 x3 variants3 = true := by
  decide +kernel

theorem arrivals3 : ∀ p : Fin 125,
    TicTacToe.Bitboard.vacant x3 o3 p = true →
      variants3.testBit p.val = true ∨ p = 26 ∨ p = 52 ∨ False := by
  decide +kernel

def counterO3 : Nat := TicTacToe.Bitboard.put
  (TicTacToe.Bitboard.put o3 (24 : Fin 125)) (100 : Fin 125)

theorem counter_wins3 : HasLine (BitboardDefense.marks counterO3) := by
  apply (CounterDefense.common_iff counterO3).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def sourceX3_24 : Nat := TicTacToe.Bitboard.put x3 (24 : Fin 125)
def sourceO3_24 : Nat := TicTacToe.Bitboard.put o3 (100 : Fin 125)

def sourceX3_100 : Nat := TicTacToe.Bitboard.put x3 (100 : Fin 125)
def sourceO3_100 : Nat := TicTacToe.Bitboard.put o3 (24 : Fin 125)

def x4 : Nat := 0x2000100080040000000000080000003
def o4 : Nat := 0x200006000080200100010
def variants4 : Nat := 0x1dfffefff7fdbfff9feff7fd7befffec

theorem quiet_safe4 : TicTacToe.Ordinary.noWinAcross
    (TicTacToe.Bitboard.lineMasks 5 3) o4 x4 variants4 = true := by
  decide +kernel

theorem arrivals4 : ∀ p : Fin 125,
    TicTacToe.Bitboard.vacant x4 o4 p = true →
      variants4.testBit p.val = true ∨ p = 26 ∨ p = 52 ∨ False := by
  decide +kernel

def counterO4 : Nat := TicTacToe.Bitboard.put
  (TicTacToe.Bitboard.put o4 (24 : Fin 125)) (100 : Fin 125)

theorem counter_wins4 : HasLine (BitboardDefense.marks counterO4) := by
  apply (CounterDefense.common_iff counterO4).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def sourceX4_24 : Nat := TicTacToe.Bitboard.put x4 (24 : Fin 125)
def sourceO4_24 : Nat := TicTacToe.Bitboard.put o4 (100 : Fin 125)

def sourceX4_100 : Nat := TicTacToe.Bitboard.put x4 (100 : Fin 125)
def sourceO4_100 : Nat := TicTacToe.Bitboard.put o4 (24 : Fin 125)

def x5 : Nat := 0x100080040002000000084000003
def o5 : Nat := 0x2000000000200004010080200100010
def variants5 : Nat := 0x1dfffefff7fdbfff9feff7fd7befffec

theorem quiet_safe5 : TicTacToe.Ordinary.noWinAcross
    (TicTacToe.Bitboard.lineMasks 5 3) o5 x5 variants5 = true := by
  decide +kernel

theorem arrivals5 : ∀ p : Fin 125,
    TicTacToe.Bitboard.vacant x5 o5 p = true →
      variants5.testBit p.val = true ∨ False := by
  decide +kernel

def counterO5 : Nat := TicTacToe.Bitboard.put
  (TicTacToe.Bitboard.put o5 (24 : Fin 125)) (100 : Fin 125)

theorem counter_wins5 : HasLine (BitboardDefense.marks counterO5) := by
  apply (CounterDefense.common_iff counterO5).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def sourceX5_24 : Nat := TicTacToe.Bitboard.put x5 (24 : Fin 125)
def sourceO5_24 : Nat := TicTacToe.Bitboard.put o5 (100 : Fin 125)

def sourceX5_100 : Nat := TicTacToe.Bitboard.put x5 (100 : Fin 125)
def sourceO5_100 : Nat := TicTacToe.Bitboard.put o5 (24 : Fin 125)

def x6 : Nat := 0x2000100080040000000000084000003
def o6 : Nat := 0x200006010080200100010
def variants6 : Nat := 0x1dfffefff7fdbfff9feff7fd7befffec

theorem quiet_safe6 : TicTacToe.Ordinary.noWinAcross
    (TicTacToe.Bitboard.lineMasks 5 3) o6 x6 variants6 = true := by
  decide +kernel

theorem arrivals6 : ∀ p : Fin 125,
    TicTacToe.Bitboard.vacant x6 o6 p = true →
      variants6.testBit p.val = true ∨ False := by
  decide +kernel

def counterO6 : Nat := TicTacToe.Bitboard.put
  (TicTacToe.Bitboard.put o6 (24 : Fin 125)) (100 : Fin 125)

theorem counter_wins6 : HasLine (BitboardDefense.marks counterO6) := by
  apply (CounterDefense.common_iff counterO6).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def sourceX6_24 : Nat := TicTacToe.Bitboard.put x6 (24 : Fin 125)
def sourceO6_24 : Nat := TicTacToe.Bitboard.put o6 (100 : Fin 125)

def sourceX6_100 : Nat := TicTacToe.Bitboard.put x6 (100 : Fin 125)
def sourceO6_100 : Nat := TicTacToe.Bitboard.put o6 (24 : Fin 125)

def x7 : Nat := 0x100080040002010000080000003
def o7 : Nat := 0x2000000000200004000080204100010
def variants7 : Nat := 0x1dfffefff7fdbfff9feff7fd7befffec

theorem quiet_safe7 : TicTacToe.Ordinary.noWinAcross
    (TicTacToe.Bitboard.lineMasks 5 3) o7 x7 variants7 = true := by
  decide +kernel

theorem arrivals7 : ∀ p : Fin 125,
    TicTacToe.Bitboard.vacant x7 o7 p = true →
      variants7.testBit p.val = true ∨ False := by
  decide +kernel

def counterO7 : Nat := TicTacToe.Bitboard.put
  (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (100 : Fin 125)

theorem counter_wins7 : HasLine (BitboardDefense.marks counterO7) := by
  apply (CounterDefense.common_iff counterO7).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def sourceX7_24 : Nat := TicTacToe.Bitboard.put x7 (24 : Fin 125)
def sourceO7_24 : Nat := TicTacToe.Bitboard.put o7 (100 : Fin 125)

def sourceX7_100 : Nat := TicTacToe.Bitboard.put x7 (100 : Fin 125)
def sourceO7_100 : Nat := TicTacToe.Bitboard.put o7 (24 : Fin 125)

def x8 : Nat := 0x2000100080040000010000080000003
def o8 : Nat := 0x200006000080204100010
def variants8 : Nat := 0x1dfffefff7fdbfff9feff7fd7befffec

theorem quiet_safe8 : TicTacToe.Ordinary.noWinAcross
    (TicTacToe.Bitboard.lineMasks 5 3) o8 x8 variants8 = true := by
  decide +kernel

theorem arrivals8 : ∀ p : Fin 125,
    TicTacToe.Bitboard.vacant x8 o8 p = true →
      variants8.testBit p.val = true ∨ False := by
  decide +kernel

def counterO8 : Nat := TicTacToe.Bitboard.put
  (TicTacToe.Bitboard.put o8 (24 : Fin 125)) (100 : Fin 125)

theorem counter_wins8 : HasLine (BitboardDefense.marks counterO8) := by
  apply (CounterDefense.common_iff counterO8).mp
  apply (TicTacToe.Bitboard.hasLine_iff ..).mp
  decide +kernel

def sourceX8_24 : Nat := TicTacToe.Bitboard.put x8 (24 : Fin 125)
def sourceO8_24 : Nat := TicTacToe.Bitboard.put o8 (100 : Fin 125)

def sourceX8_100 : Nat := TicTacToe.Bitboard.put x8 (100 : Fin 125)
def sourceO8_100 : Nat := TicTacToe.Bitboard.put o8 (24 : Fin 125)


end FiveCube.Counter81Collision
