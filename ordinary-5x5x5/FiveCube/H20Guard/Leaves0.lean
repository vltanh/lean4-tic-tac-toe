import FiveCube.H20Guard.Local8
import FiveCube.H20Guard.Positions

namespace FiveCube.H20Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts0 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[116, 111, 112, 108, 117, 118, 115, 107, 113, 110, 121, 101, 122, 100], [0xd, 0x71, 0x128, 0x306, 0xc03, 0x1094, 0x1400, 0x2024, 0x2240, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts0_defended : PartsProofs parts0 :=
  ⟨defense341, defense838, defense748, defense869, defense879, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response0 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (2 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (2 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts0 parts0_defended (by decide +kernel)

def parts1 : List (Part 125) :=
  [⟨[9, 14, 6, 7, 11, 12, 8, 13, 16, 17], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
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
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts1_defended : PartsProofs parts1 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (3 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (3 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts1 parts1_defended (by decide +kernel)

def parts2 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[116, 111, 112, 108, 117, 118, 115, 107, 113, 110, 121, 101, 122, 100], [0xd, 0x71, 0x128, 0x306, 0xc03, 0x1094, 0x1400, 0x2024, 0x2240, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts2_defended : PartsProofs parts2 :=
  ⟨defense341, defense838, defense748, defense869, defense879, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response2 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (5 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (5 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts2 parts2_defended (by decide +kernel)

def parts3 : List (Part 125) :=
  [⟨[16, 11, 14, 17, 18, 9, 12, 3, 7, 8], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[121, 122, 111, 107, 110, 101, 102, 113, 112, 116, 108, 115, 100, 118], [0x3, 0x14a, 0x194, 0x225, 0x700, 0x1060, 0x1810, 0x2480, 0x2a00, 0x3100]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts3_defended : PartsProofs parts3 :=
  ⟨defense286, defense838, defense748, defense869, defense875, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response3 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (6 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (6 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts3 parts3_defended (by decide +kernel)

def parts4 : List (Part 125) :=
  [⟨[17, 12, 14, 16, 18, 5, 11, 3, 6, 8], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[121, 122, 111, 107, 110, 101, 102, 113, 112, 116, 108, 115, 100, 118], [0x3, 0x14a, 0x194, 0x225, 0x700, 0x1060, 0x1810, 0x2480, 0x2a00, 0x3100]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts4_defended : PartsProofs parts4 :=
  ⟨defense286, defense838, defense748, defense869, defense875, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response4 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (7 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (7 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts4 parts4_defended (by decide +kernel)

def parts5 : List (Part 125) :=
  [⟨[16, 18, 3, 11, 6, 2, 13, 9, 12, 7], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[49, 46, 39, 29, 36, 28, 41, 37, 25, 35, 27, 40, 42], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[112, 106, 104, 116, 108, 114, 119, 110, 122, 123, 121, 115, 117, 105], [0x3, 0x1d, 0x64, 0xa1, 0x40a, 0x700, 0x1101, 0x1848, 0x2012, 0x2880]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[56, 81], [0x3]⟩,
   ⟨[32, 107], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩]

theorem parts5_defended : PartsProofs parts5 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response5 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (8 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (8 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts5 parts5_defended (by decide +kernel)

def parts6 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[31, 37, 41, 42, 44, 27, 29, 39, 32, 49, 25, 46, 35], [0x1c, 0x12a, 0x2d0, 0x460, 0x603, 0x805, 0xa00, 0x1082, 0x1400]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[56, 106], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts6_defended : PartsProofs parts6 :=
  ⟨defense242, defense839, defense748, defense838, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response6 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (9 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (9 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts6 parts6_defended (by decide +kernel)

def parts7 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 99, 83, 78, 88, 82, 80, 79, 89, 75, 87, 77, 85], [0x3, 0x1d, 0x64, 0x182, 0x602, 0xa88, 0xc20, 0x1240, 0x1510]⟩,
   ⟨[117, 102, 100, 115, 105, 118, 108, 116, 101, 104, 112, 122, 113, 121], [0x1c, 0xa9, 0x306, 0x424, 0x6c0, 0xc03, 0x1060, 0x1400, 0x2180, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[39, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts7_defended : PartsProofs parts7 :=
  ⟨defense341, defense869, defense748, defense794, defense890, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response7 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (10 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (10 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts7 parts7_defended (by decide +kernel)

def parts8 : List (Part 125) :=
  [⟨[6, 16, 15, 7, 8, 14, 17, 3, 12, 13], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[37, 25, 27, 29, 39, 30, 35, 26, 36, 49, 43, 47, 41], [0x62, 0x8e, 0x151, 0x218, 0x603, 0x805, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[116, 111, 112, 108, 117, 118, 115, 107, 113, 110, 121, 101, 122, 100], [0xd, 0x71, 0x128, 0x306, 0xc03, 0x1094, 0x1400, 0x2024, 0x2240, 0x2800]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 105], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[74, 99], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts8_defended : PartsProofs parts8 :=
  ⟨defense286, defense856, defense748, defense838, defense879, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response8 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (11 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (11 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts8 parts8_defended (by decide +kernel)

def parts9 : List (Part 125) :=
  [⟨[9, 19, 6, 8, 16, 18, 7, 17, 11, 13], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[50, 55, 56, 58, 59, 51, 53, 54, 65, 73, 74, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[111, 106, 107, 102, 113, 118, 110, 103, 115, 100, 116, 121, 112, 123], [0x288, 0x340, 0x520, 0xc03, 0x100c, 0x1051, 0x1222, 0x1400, 0x20b0, 0x2800]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 81], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts9_defended : PartsProofs parts9 :=
  ⟨defense406, defense838, defense748, defense838, defense898, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response9 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (12 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (12 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts9 parts9_defended (by decide +kernel)

def parts10 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 99, 83, 78, 88, 82, 80, 79, 89, 75, 87, 77, 85], [0x3, 0x1d, 0x64, 0x182, 0x602, 0xa88, 0xc20, 0x1240, 0x1510]⟩,
   ⟨[117, 102, 100, 115, 105, 118, 108, 116, 101, 104, 112, 122, 113, 121], [0x1c, 0xa9, 0x306, 0x424, 0x6c0, 0xc03, 0x1060, 0x1400, 0x2180, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[39, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts10_defended : PartsProofs parts10 :=
  ⟨defense341, defense869, defense748, defense794, defense890, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response10 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (13 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (13 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts10 parts10_defended (by decide +kernel)

def parts11 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[27, 42, 37, 47, 35, 39, 29, 40, 34, 25, 46], [0xf, 0x34, 0x160, 0x204, 0x241, 0x290, 0x408]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[121, 116, 111, 106, 101, 122, 114, 109, 112, 102, 107, 108, 110, 115, 100, 118, 103], [0x1f, 0x21, 0xc0, 0x720, 0x902, 0xc88, 0x1144, 0x7000, 0xa002, 0xc108, 0x14210, 0x18800]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[44, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[56, 81], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[64, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩]

theorem parts11_defended : PartsProofs parts11 :=
  ⟨defense242, defense582, defense748, defense869, defense921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response11 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (14 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (41 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (14 : Fin 125)) (TicTacToe.Bitboard.put o6 (41 : Fin 125)) parts11 parts11_defended (by decide +kernel)

def parts12 : List (Part 125) :=
  [⟨[9, 14, 6, 7, 11, 12, 8, 13, 16, 17], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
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
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts12_defended : PartsProofs parts12 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response12 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (15 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (15 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts12 parts12_defended (by decide +kernel)

def parts13 : List (Part 125) :=
  [⟨[9, 14, 7, 8, 12, 13, 6, 11, 17, 18], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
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
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts13_defended : PartsProofs parts13 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response13 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (16 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (16 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts13 parts13_defended (by decide +kernel)

def parts14 : List (Part 125) :=
  [⟨[7, 9, 6, 8, 16, 18, 12, 11, 13, 2], [0xf, 0x30, 0x94, 0x128, 0x1c0, 0x241]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[111, 107, 116, 117, 113, 108, 105, 106, 110, 112, 100, 104, 122, 119, 123], [0xe2, 0x311, 0x540, 0x680, 0xa24, 0x120a, 0x200c, 0x2800, 0x4030, 0x5000]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[56, 81], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[31, 109], [0x3]⟩,
   ⟨[15, 93], [0x3]⟩]

theorem parts14_defended : PartsProofs parts14 :=
  ⟨defense363, defense869, defense748, defense838, defense914, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response14 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (17 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (17 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts14 parts14_defended (by decide +kernel)

def parts15 : List (Part 125) :=
  [⟨[9, 14, 6, 7, 11, 12, 8, 13, 16, 17], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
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
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts15_defended : PartsProofs parts15 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response15 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (18 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (18 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts15 parts15_defended (by decide +kernel)


end FiveCube.H20Guard
