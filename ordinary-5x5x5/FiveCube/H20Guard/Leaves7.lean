import FiveCube.H20Guard.Leaves6
import FiveCube.H20Guard.Positions

namespace FiveCube.H20Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts112 : List (Part 125) :=
  [⟨[9, 14, 6, 7, 11, 12, 8, 13, 16, 17], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts112_defended : PartsProofs parts112 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response112 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (123 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (123 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts112 parts112_defended (by decide +kernel)


end FiveCube.H20Guard
