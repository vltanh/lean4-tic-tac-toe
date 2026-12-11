import FiveCube.Take31Postblock.Leaves6
import FiveCube.Take31Postblock.Positions

namespace FiveCube.Take31Postblock

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts112 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[27, 29, 34, 37, 47, 30, 39, 48, 35, 45], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[53, 58, 60, 50, 55, 54, 59, 68, 73, 51, 56, 69, 72], [0x1c, 0x183, 0x229, 0x452, 0x600, 0x860, 0x880, 0x1100]⟩,
   ⟨[87, 95, 90, 94, 92, 99, 85, 98, 97, 88, 89, 79, 83, 75, 82, 96, 86], [0x1c, 0xc28, 0x1280, 0x1803, 0x2021, 0x2046, 0x2800, 0x4111, 0x5000, 0x81a2, 0x10641, 0x18000]⟩,
   ⟨[109, 114, 106, 107, 108, 112, 113, 118, 102, 117, 101, 103, 116], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[24, 44], [0x3]⟩,
   ⟨[25, 100], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 65], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[19, 119], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 93], [0x3]⟩]

theorem parts112_defended : PartsProofs parts112 :=
  ⟨defense869, defense473, defense3029, defense3482, defense2749, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response112 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (124 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (124 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts112 parts112_defended (by decide +kernel)


end FiveCube.Take31Postblock
