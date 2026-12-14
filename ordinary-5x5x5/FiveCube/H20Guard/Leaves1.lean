import FiveCube.H20Guard.Leaves0
import FiveCube.H20Guard.Positions

namespace FiveCube.H20Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts16 : List (Part 125) :=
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
   ⟨[94, 119], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[15, 93], [0x3]⟩]

theorem parts16_defended : PartsProofs parts16 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response16 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (19 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (19 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts16 parts16_defended (by decide +kernel)

def parts17 : List (Part 125) :=
  [⟨[6, 16, 15, 7, 8, 14, 17, 3, 12, 13], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[37, 25, 27, 29, 39, 30, 35, 26, 36, 49, 43, 47, 41], [0x62, 0x8e, 0x151, 0x218, 0x603, 0x805, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[116, 111, 112, 108, 117, 118, 115, 107, 113, 110, 121, 101, 122, 100], [0xd, 0x71, 0x128, 0x306, 0xc03, 0x1094, 0x1400, 0x2024, 0x2240, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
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
   ⟨[11, 86], [0x3]⟩,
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

theorem parts17_defended : PartsProofs parts17 :=
  ⟨defense286, defense856, defense748, defense838, defense879, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response17 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (21 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (21 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts17 parts17_defended (by decide +kernel)

def parts18 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 99, 83, 78, 88, 82, 80, 79, 89, 75, 87, 77, 85], [0x3, 0x1d, 0x64, 0x182, 0x602, 0xa88, 0xc20, 0x1240, 0x1510]⟩,
   ⟨[117, 102, 100, 115, 105, 118, 108, 116, 101, 104, 112, 122, 113, 121], [0x1c, 0xa9, 0x306, 0x424, 0x6c0, 0xc03, 0x1060, 0x1400, 0x2180, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[39, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[72, 97], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts18_defended : PartsProofs parts18 :=
  ⟨defense341, defense869, defense748, defense794, defense890, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response18 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (22 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (22 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts18 parts18_defended (by decide +kernel)

def parts19 : List (Part 125) :=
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
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts19_defended : PartsProofs parts19 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response19 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (23 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (23 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts19 parts19_defended (by decide +kernel)

def parts20 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 99, 83, 78, 88, 82, 80, 79, 89, 75, 87, 77, 85], [0x3, 0x1d, 0x64, 0x182, 0x602, 0xa88, 0xc20, 0x1240, 0x1510]⟩,
   ⟨[117, 102, 100, 115, 105, 118, 108, 116, 101, 104, 112, 122, 113, 121], [0x1c, 0xa9, 0x306, 0x424, 0x6c0, 0xc03, 0x1060, 0x1400, 0x2180, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[39, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts20_defended : PartsProofs parts20 :=
  ⟨defense341, defense869, defense748, defense794, defense890, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response20 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (24 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (24 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts20 parts20_defended (by decide +kernel)

def parts21 : List (Part 125) :=
  [⟨[8, 5, 6, 7, 16, 17, 13, 11, 12, 3], [0xf, 0x30, 0x94, 0x128, 0x1c0, 0x241]⟩,
   ⟨[39, 43, 44, 37, 36, 31, 29, 27, 26, 35, 49, 40, 47], [0x130, 0x1c0, 0x219, 0x42a, 0x445, 0x806, 0xa00, 0x1088, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[121, 122, 111, 107, 110, 101, 102, 113, 112, 116, 108, 115, 100, 118], [0x3, 0x14a, 0x194, 0x225, 0x700, 0x1060, 0x1810, 0x2480, 0x2a00, 0x3100]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[81, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[74, 99], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts21_defended : PartsProofs parts21 :=
  ⟨defense363, defense866, defense748, defense838, defense875, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response21 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (25 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (25 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts21 parts21_defended (by decide +kernel)

def parts22 : List (Part 125) :=
  [⟨[16, 18, 3, 11, 6, 2, 13, 9, 12, 7], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[49, 46, 39, 29, 36, 28, 41, 37, 25, 35, 27, 40, 42], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[112, 106, 104, 116, 108, 114, 119, 110, 122, 123, 121, 115, 117, 105], [0x3, 0x1d, 0x64, 0xa1, 0x40a, 0x700, 0x1101, 0x1848, 0x2012, 0x2880]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 56], [0x3]⟩,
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
   ⟨[57, 109], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩]

theorem parts22_defended : PartsProofs parts22 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response22 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (26 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (26 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts22 parts22_defended (by decide +kernel)

def parts23 : List (Part 125) :=
  [⟨[9, 10, 6, 7, 11, 12, 8, 13, 16, 17], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[49, 47, 44, 29, 39, 25, 37, 40, 41, 42, 30, 26, 36], [0x3, 0x1d, 0x61, 0x242, 0x384, 0x4a0, 0x828, 0x1050, 0x1900]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[111, 106, 107, 102, 113, 118, 110, 103, 115, 100, 116, 121, 112, 123], [0x288, 0x340, 0x520, 0xc03, 0x100c, 0x1051, 0x1222, 0x1400, 0x20b0, 0x2800]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 105], [0x3]⟩,
   ⟨[31, 81], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[35, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts23_defended : PartsProofs parts23 :=
  ⟨defense406, defense787, defense748, defense838, defense898, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response23 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (27 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (27 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts23 parts23_defended (by decide +kernel)

def parts24 : List (Part 125) :=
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
   ⟨[3, 103], [0x3]⟩,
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

theorem parts24_defended : PartsProofs parts24 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response24 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (28 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (28 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts24 parts24_defended (by decide +kernel)

def parts25 : List (Part 125) :=
  [⟨[18, 3, 8, 13, 16, 2, 7, 12, 6, 11], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[43, 31, 37, 25, 49, 40, 42, 35, 36, 39, 34, 46, 27], [0x1f, 0x61, 0xa8, 0x384, 0x610, 0x810, 0x902, 0x1008, 0x1044]⟩,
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
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩,
   ⟨[57, 109], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩]

theorem parts25_defended : PartsProofs parts25 :=
  ⟨defense352, defense842, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response25 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (29 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (29 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts25 parts25_defended (by decide +kernel)

def parts26 : List (Part 125) :=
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
   ⟨[5, 105], [0x3]⟩,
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

theorem parts26_defended : PartsProofs parts26 :=
  ⟨defense341, defense838, defense748, defense869, defense879, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response26 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (30 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (30 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts26 parts26_defended (by decide +kernel)

def parts27 : List (Part 125) :=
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
   ⟨[57, 109], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩]

theorem parts27_defended : PartsProofs parts27 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response27 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (31 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (31 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts27 parts27_defended (by decide +kernel)

def parts28 : List (Part 125) :=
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
   ⟨[57, 107], [0x3]⟩,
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
   ⟨[31, 109], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩]

theorem parts28_defended : PartsProofs parts28 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response28 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (32 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (32 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts28 parts28_defended (by decide +kernel)

def parts29 : List (Part 125) :=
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
   ⟨[59, 109], [0x3]⟩,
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

theorem parts29_defended : PartsProofs parts29 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response29 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (34 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts29 parts29_defended (by decide +kernel)

def parts30 : List (Part 125) :=
  [⟨[17, 2, 7, 12, 16, 3, 8, 13, 6, 11], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[43, 37, 41, 36, 26, 39, 29, 27, 38, 25, 49, 40, 47], [0x1c, 0x12a, 0x2d0, 0x460, 0x603, 0x805, 0xa00, 0x1082, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[112, 106, 104, 116, 108, 114, 119, 110, 122, 123, 121, 115, 117, 105], [0x3, 0x1d, 0x64, 0xa1, 0x40a, 0x700, 0x1101, 0x1848, 0x2012, 0x2880]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 96], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 81], [0x3]⟩,
   ⟨[32, 107], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[63, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[74, 99], [0x3]⟩,
   ⟨[57, 109], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩]

theorem parts30_defended : PartsProofs parts30 :=
  ⟨defense352, defense839, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response30 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (35 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (35 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts30 parts30_defended (by decide +kernel)

def parts31 : List (Part 125) :=
  [⟨[16, 17, 2, 11, 6, 3, 12, 9, 13, 8], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[109, 108, 106, 107, 105, 114, 112, 110, 111, 118, 123, 116, 115, 122, 121], [0x1f, 0x21, 0x1e0, 0x244, 0x602, 0x842, 0x1090, 0x1a00, 0x2048, 0x6400]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[56, 81], [0x3]⟩,
   ⟨[7, 32], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts31_defended : PartsProofs parts31 :=
  ⟨defense286, defense838, defense748, defense869, defense907, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response31 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (36 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (36 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts31 parts31_defended (by decide +kernel)


end FiveCube.H20Guard
