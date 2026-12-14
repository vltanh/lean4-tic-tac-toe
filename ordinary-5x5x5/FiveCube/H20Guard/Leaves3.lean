import FiveCube.H20Guard.Leaves2
import FiveCube.H20Guard.Positions

namespace FiveCube.H20Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts48 : List (Part 125) :=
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
   ⟨[15, 93], [0x3]⟩]

theorem parts48_defended : PartsProofs parts48 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response48 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (54 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (54 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts48 parts48_defended (by decide +kernel)

def parts49 : List (Part 125) :=
  [⟨[8, 5, 6, 7, 13, 15, 16, 17, 11, 12], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[27, 31, 26, 37, 42, 43, 29, 39, 44, 47, 25, 46, 35], [0x130, 0x1c0, 0x219, 0x42a, 0x445, 0x806, 0xa00, 0x1088, 0x1400]⟩,
   ⟨[53, 54, 69, 59, 74, 68, 58, 73, 50, 56, 71, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[121, 122, 111, 107, 110, 101, 102, 113, 112, 116, 108, 115, 100, 118], [0x3, 0x14a, 0x194, 0x225, 0x700, 0x1060, 0x1810, 0x2480, 0x2a00, 0x3100]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[81, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts49_defended : PartsProofs parts49 :=
  ⟨defense352, defense866, defense748, defense838, defense875, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response49 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (55 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (55 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts49 parts49_defended (by decide +kernel)

def parts50 : List (Part 125) :=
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
   ⟨[31, 81], [0x3]⟩,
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

theorem parts50_defended : PartsProofs parts50 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response50 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (56 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (56 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts50 parts50_defended (by decide +kernel)

def parts51 : List (Part 125) :=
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
   ⟨[31, 109], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩]

theorem parts51_defended : PartsProofs parts51 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response51 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (57 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (57 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts51 parts51_defended (by decide +kernel)

def parts52 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[50, 65, 69, 66, 68, 54, 51, 53, 55, 71, 73, 59], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 97, 75, 85, 80, 87, 77, 79, 78, 89, 88], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[102, 122, 103, 100, 117, 105, 110, 109, 114, 123, 118, 112, 121, 106, 104, 116], [0x68, 0x604, 0x813, 0x940, 0x1202, 0x20a0, 0x2c08, 0x400d, 0x4180, 0x8410, 0xb000, 0xc800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 56], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts52_defended : PartsProofs parts52 :=
  ⟨defense242, defense869, defense748, defense444, defense920, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response52 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (58 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (83 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (58 : Fin 125)) (TicTacToe.Bitboard.put o6 (83 : Fin 125)) parts52 parts52_defended (by decide +kernel)

def parts53 : List (Part 125) :=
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
   ⟨[34, 109], [0x3]⟩,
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

theorem parts53_defended : PartsProofs parts53 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response53 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (59 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (59 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts53 parts53_defended (by decide +kernel)

def parts54 : List (Part 125) :=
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
   ⟨[10, 110], [0x3]⟩,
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

theorem parts54_defended : PartsProofs parts54 :=
  ⟨defense341, defense869, defense748, defense794, defense890, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response54 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (60 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (60 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts54 parts54_defended (by decide +kernel)

def parts55 : List (Part 125) :=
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
   ⟨[36, 86], [0x3]⟩,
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

theorem parts55_defended : PartsProofs parts55 :=
  ⟨defense286, defense838, defense748, defense869, defense907, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response55 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (61 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (61 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts55 parts55_defended (by decide +kernel)

def parts56 : List (Part 125) :=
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
   ⟨[38, 113], [0x3]⟩,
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

theorem parts56_defended : PartsProofs parts56 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response56 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (63 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (63 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts56 parts56_defended (by decide +kernel)

def parts57 : List (Part 125) :=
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
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩]

theorem parts57_defended : PartsProofs parts57 :=
  ⟨defense242, defense582, defense748, defense869, defense921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response57 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (64 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (41 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (64 : Fin 125)) (TicTacToe.Bitboard.put o6 (41 : Fin 125)) parts57 parts57_defended (by decide +kernel)

def parts58 : List (Part 125) :=
  [⟨[5, 14, 6, 7, 11, 12, 8, 13, 16, 17], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[53, 54, 59, 69, 74, 58, 68, 73, 50, 66, 71, 55], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[115, 118, 107, 102, 111, 106, 113, 110, 103, 100, 116, 122, 112, 121], [0x142, 0x281, 0x308, 0x403, 0x10d0, 0x1222, 0x1400, 0x180c, 0x2430, 0x2800]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[31, 56], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[39, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts58_defended : PartsProofs parts58 :=
  ⟨defense406, defense869, defense748, defense838, defense897, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response58 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (65 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (65 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts58 parts58_defended (by decide +kernel)

def parts59 : List (Part 125) :=
  [⟨[8, 5, 6, 7, 13, 15, 16, 17, 11, 12], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[27, 31, 26, 37, 42, 43, 29, 39, 44, 47, 25, 46, 35], [0x130, 0x1c0, 0x219, 0x42a, 0x445, 0x806, 0xa00, 0x1088, 0x1400]⟩,
   ⟨[53, 54, 69, 59, 74, 68, 58, 73, 50, 56, 71, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[121, 122, 111, 107, 110, 101, 102, 113, 112, 116, 108, 115, 100, 118], [0x3, 0x14a, 0x194, 0x225, 0x700, 0x1060, 0x1810, 0x2480, 0x2a00, 0x3100]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 55], [0x3]⟩,
   ⟨[81, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts59_defended : PartsProofs parts59 :=
  ⟨defense352, defense866, defense748, defense838, defense875, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response59 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (66 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (66 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts59 parts59_defended (by decide +kernel)

def parts60 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[27, 42, 37, 47, 35, 39, 29, 40, 34, 25, 46], [0xf, 0x34, 0x160, 0x204, 0x241, 0x290, 0x408]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[121, 116, 111, 106, 101, 122, 114, 109, 112, 102, 107, 108, 110, 115, 100, 118, 103], [0x1f, 0x21, 0xc0, 0x720, 0x902, 0xc88, 0x1144, 0x7000, 0xa002, 0xc108, 0x14210, 0x18800]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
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
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩]

theorem parts60_defended : PartsProofs parts60 :=
  ⟨defense242, defense582, defense748, defense869, defense921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response60 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (67 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (41 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (67 : Fin 125)) (TicTacToe.Bitboard.put o6 (41 : Fin 125)) parts60 parts60_defended (by decide +kernel)

def parts61 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[50, 58, 69, 56, 66, 73, 74, 71, 55, 53, 54, 65], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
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
   ⟨[13, 38], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts61_defended : PartsProofs parts61 :=
  ⟨defense341, defense838, defense762, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response61 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (68 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (68 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts61 parts61_defended (by decide +kernel)

def parts62 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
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
   ⟨[19, 94], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts62_defended : PartsProofs parts62 :=
  ⟨defense242, defense838, defense748, defense838, defense898, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response62 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (69 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (69 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts62 parts62_defended (by decide +kernel)

def parts63 : List (Part 125) :=
  [⟨[16, 17, 2, 11, 6, 3, 12, 9, 13, 8], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[49, 46, 39, 29, 36, 28, 41, 37, 25, 35, 27, 40, 42], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[68, 69, 65, 66, 73, 72, 58, 54, 50, 51, 55, 56, 64], [0xf, 0x30, 0x51, 0x380, 0x504, 0xa08, 0xc40, 0x1082]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[122, 121, 105, 107, 106, 100, 108, 110, 115, 116, 112, 113, 118], [0x3, 0x5c, 0x1a4, 0x212, 0x409, 0xc80, 0x1300, 0x1430, 0x1840]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[53, 103], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 81], [0x3]⟩,
   ⟨[7, 32], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[74, 99], [0x3]⟩,
   ⟨[57, 109], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts63_defended : PartsProofs parts63 :=
  ⟨defense286, defense776, defense826, defense838, defense806, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response63 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (71 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (71 : Fin 125)) (TicTacToe.Bitboard.put o6 (104 : Fin 125)) parts63 parts63_defended (by decide +kernel)


end FiveCube.H20Guard
