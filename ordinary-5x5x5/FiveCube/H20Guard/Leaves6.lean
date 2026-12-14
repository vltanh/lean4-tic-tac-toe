import FiveCube.H20Guard.Leaves5
import FiveCube.H20Guard.Positions

namespace FiveCube.H20Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts96 : List (Part 125) :=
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
   ⟨[6, 31], [0x3]⟩,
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

theorem parts96_defended : PartsProofs parts96 :=
  ⟨defense286, defense838, defense748, defense869, defense875, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response96 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (106 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (106 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts96 parts96_defended (by decide +kernel)

def parts97 : List (Part 125) :=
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
   ⟨[32, 57], [0x3]⟩,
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

theorem parts97_defended : PartsProofs parts97 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response97 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (107 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (107 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts97 parts97_defended (by decide +kernel)

def parts98 : List (Part 125) :=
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

theorem parts98_defended : PartsProofs parts98 :=
  ⟨defense242, defense869, defense748, defense444, defense920, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response98 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (108 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (83 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (108 : Fin 125)) (TicTacToe.Bitboard.put o6 (83 : Fin 125)) parts98 parts98_defended (by decide +kernel)

def parts99 : List (Part 125) :=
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

theorem parts99_defended : PartsProofs parts99 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response99 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (109 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (109 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts99 parts99_defended (by decide +kernel)

def parts100 : List (Part 125) :=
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
   ⟨[48, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts100_defended : PartsProofs parts100 :=
  ⟨defense341, defense869, defense748, defense794, defense890, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response100 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (110 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (110 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts100 parts100_defended (by decide +kernel)

def parts101 : List (Part 125) :=
  [⟨[16, 18, 3, 11, 6, 2, 13, 9, 12, 7], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[49, 46, 39, 29, 36, 28, 41, 37, 25, 35, 27, 40, 42], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[112, 106, 104, 116, 108, 114, 119, 110, 122, 123, 121, 115, 117, 105], [0x3, 0x1d, 0x64, 0xa1, 0x40a, 0x700, 0x1101, 0x1848, 0x2012, 0x2880]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 56], [0x3]⟩,
   ⟨[32, 107], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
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

theorem parts101_defended : PartsProofs parts101 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response101 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (111 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (111 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts101 parts101_defended (by decide +kernel)

def parts102 : List (Part 125) :=
  [⟨[12, 14, 11, 13, 2, 16, 18, 9, 6, 8], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[108, 106, 107, 105, 109, 123, 122, 118, 103, 110, 111, 100, 117, 115, 116, 114], [0x1f, 0x60, 0x1a1, 0x882, 0x1044, 0x2a08, 0x4001, 0x7080, 0x8010, 0x8600]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 96], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[56, 81], [0x3]⟩,
   ⟨[7, 32], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[39, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts102_defended : PartsProofs parts102 :=
  ⟨defense341, defense869, defense748, defense869, defense919, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response102 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (112 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (112 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts102 parts102_defended (by decide +kernel)

def parts103 : List (Part 125) :=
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

theorem parts103_defended : PartsProofs parts103 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response103 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (113 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (113 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts103 parts103_defended (by decide +kernel)

def parts104 : List (Part 125) :=
  [⟨[7, 9, 6, 8, 16, 18, 12, 11, 13, 2], [0xf, 0x30, 0x94, 0x128, 0x1c0, 0x241]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[111, 107, 116, 117, 113, 108, 105, 106, 110, 112, 100, 104, 122, 119, 123], [0xe2, 0x311, 0x540, 0x680, 0xa24, 0x120a, 0x200c, 0x2800, 0x4030, 0x5000]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[56, 81], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[31, 109], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts104_defended : PartsProofs parts104 :=
  ⟨defense363, defense838, defense748, defense869, defense914, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response104 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (114 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (114 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts104 parts104_defended (by decide +kernel)

def parts105 : List (Part 125) :=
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
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts105_defended : PartsProofs parts105 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response105 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (115 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (115 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts105 parts105_defended (by decide +kernel)

def parts106 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[50, 55, 56, 58, 59, 51, 53, 54, 65, 73, 74, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 89, 84, 79, 85, 80, 83, 78, 87, 97, 75, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[113, 110, 123, 118, 106, 107, 121, 115, 122, 100, 102, 114, 112, 108, 119], [0x144, 0x282, 0x1218, 0x1520, 0x1803, 0x200d, 0x2030, 0x3000, 0x4088, 0x4800]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 96], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[31, 81], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[21, 71], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[5, 109], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩]

theorem parts106_defended : PartsProofs parts106 :=
  ⟨defense242, defense869, defense748, defense838, defense915, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response106 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (116 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (116 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts106 parts106_defended (by decide +kernel)

def parts107 : List (Part 125) :=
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
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩]

theorem parts107_defended : PartsProofs parts107 :=
  ⟨defense242, defense582, defense748, defense869, defense921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response107 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (117 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (41 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (117 : Fin 125)) (TicTacToe.Bitboard.put o6 (41 : Fin 125)) parts107 parts107_defended (by decide +kernel)

def parts108 : List (Part 125) :=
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
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[31, 109], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts108_defended : PartsProofs parts108 :=
  ⟨defense363, defense869, defense748, defense838, defense914, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response108 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (118 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (118 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts108 parts108_defended (by decide +kernel)

def parts109 : List (Part 125) :=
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

theorem parts109_defended : PartsProofs parts109 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response109 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (119 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (119 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts109 parts109_defended (by decide +kernel)

def parts110 : List (Part 125) :=
  [⟨[9, 14, 6, 7, 11, 12, 8, 13, 16, 17], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[113, 107, 102, 106, 118, 112, 110, 100, 108, 115, 116, 114, 122, 123, 109], [0xb8, 0x2c0, 0x520, 0x610, 0x861, 0x1026, 0x2111, 0x3000, 0x410a, 0x4800]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[56, 81], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[39, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts110_defended : PartsProofs parts110 :=
  ⟨defense406, defense869, defense748, defense869, defense913, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response110 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (121 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (121 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts110 parts110_defended (by decide +kernel)

def parts111 : List (Part 125) :=
  [⟨[13, 10, 11, 12, 8, 15, 16, 17, 6, 7], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[29, 25, 28, 27, 49, 47, 35, 36, 37, 34, 30], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 93, 78, 87, 82, 81, 79, 89, 84, 97, 75, 98, 85], [0x130, 0x1c0, 0x219, 0x42a, 0x445, 0x806, 0xa00, 0x1088, 0x1400]⟩,
   ⟨[116, 115, 119, 118, 117, 121, 123, 111, 101, 114, 112, 105, 108, 107, 100, 104, 102], [0x1f, 0x60, 0x1a1, 0x680, 0x1048, 0x3800, 0x4408, 0x4802, 0x8204, 0x9401, 0x12410, 0x1c100]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[56, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩,
   ⟨[31, 109], [0x3]⟩]

theorem parts111_defended : PartsProofs parts111 :=
  ⟨defense352, defense558, defense748, defense866, defense923, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response111 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (122 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (41 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (122 : Fin 125)) (TicTacToe.Bitboard.put o6 (41 : Fin 125)) parts111 parts111_defended (by decide +kernel)


end FiveCube.H20Guard
