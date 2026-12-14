import FiveCube.Primary006H7.Leaves6
import FiveCube.Primary006H7.Positions

namespace FiveCube.Primary006H7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts112 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 98, 89, 87, 85, 99, 95, 79, 82, 81, 80, 77, 75], [0x3, 0x1d, 0x62, 0xa4, 0x700, 0x908, 0x1228, 0x1450, 0x1880]⟩,
   ⟨[112, 118, 122, 102, 114, 119, 113, 104, 123, 116, 121, 101, 109, 110, 115, 108, 105], [0x3, 0xd, 0x504, 0x888, 0xe00, 0x10b0, 0x2051, 0x4222, 0x8142, 0x8281, 0x16000, 0x19000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[24, 44], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts112_defended : PartsProofs parts112 :=
  ⟨defense784, defense548, defense2352, defense2599, defense3567, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response112 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_156843 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_156843 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts112 parts112_defended (by decide +kernel)

def parts113 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 99, 75, 78, 81, 87, 98, 95, 88, 85, 80, 97, 82], [0x3, 0xd, 0x36, 0x148, 0x320, 0x684, 0x8c2, 0x1410, 0x1820]⟩,
   ⟨[110, 105, 114, 109, 107, 119, 113, 106, 122, 121, 102, 101, 123, 112, 116, 104, 118], [0x3, 0x9a, 0x1300, 0x2045, 0x2510, 0x4a80, 0x802c, 0x8c00, 0xe000, 0x11040, 0x12080, 0x14020]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts113_defended : PartsProofs parts113 :=
  ⟨defense784, defense548, defense2352, defense2506, defense3572, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response113 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_161311 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_161311 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts113 parts113_defended (by decide +kernel)

def parts114 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[111, 114, 121, 123, 122, 116, 101, 119, 104, 109, 107, 103, 102, 112, 110, 118, 105], [0x1c, 0x65, 0x382, 0x1940, 0x2120, 0x3410, 0x6003, 0x80a0, 0x8808, 0xa000, 0x10600, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[67, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts114_defended : PartsProofs parts114 :=
  ⟨defense784, defense548, defense2438, defense2582, defense3576, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response114 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_161596 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_161596 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts114 parts114_defended (by decide +kernel)

def parts115 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 36, 37, 45, 46, 29, 41, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 85, 80, 95, 87, 82, 97, 89, 78, 83, 98, 79, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[123, 118, 113, 108, 103, 122, 106, 111, 101, 116, 107, 110, 119, 115, 102, 112, 104], [0x1f, 0x21, 0x3c0, 0x448, 0x2800, 0x3202, 0x8042, 0x8884, 0xc420, 0x11000, 0x14110, 0x18208]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[99, 124], [0x3]⟩]

theorem parts115_defended : PartsProofs parts115 :=
  ⟨defense784, defense548, defense2352, defense2766, defense3581, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response115 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_166351 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_166351 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts115 parts115_defended (by decide +kernel)

def parts116 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[80, 85, 79, 84, 89, 77, 82, 83, 88, 75, 95, 87, 98], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[112, 122, 102, 107, 117, 110, 105, 111, 113, 121, 116, 124, 104, 103, 108, 119, 118], [0x1f, 0x60, 0x1a1, 0x680, 0xa02, 0x3004, 0x4048, 0x5401, 0x9800, 0x10801, 0x16100, 0x18410]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩]

theorem parts116_defended : PartsProofs parts116 :=
  ⟨defense784, defense548, defense2438, defense2970, defense3582, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response116 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_166447 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_166447 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts116 parts116_defended (by decide +kernel)

def parts117 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[7, 8, 57, 58, 80, 105, 107, 82, 9, 59], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[11, 14, 39, 89, 114, 36, 86, 111, 10, 88, 113, 35], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[44, 69, 115, 40, 65, 117, 42, 43, 68, 119, 19, 67, 18], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[24, 124, 72, 48, 96, 23, 22, 123, 70, 95, 97, 121, 45, 71, 47, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[63, 73], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩]

theorem parts117_defended : PartsProofs parts117 :=
  ⟨defense784, defense877, defense2352, defense2970, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response117 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_169593 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_169593 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts117 parts117_defended (by decide +kernel)

def parts118 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[44, 49, 29, 39, 40, 42, 45, 47, 28, 37], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[50, 51, 66, 56, 71, 65, 55, 70, 54, 58, 73, 69], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 87, 97, 89, 77, 95, 79, 85, 98, 82, 78, 80, 83], [0x3, 0x49, 0x8a, 0x125, 0x216, 0x450, 0x8a0, 0x1500, 0x1a00]⟩,
   ⟨[115, 105, 107, 116, 118, 119, 113, 123, 103, 106, 111, 122, 121, 109, 102, 112, 104], [0x3, 0x39, 0x1d0, 0x1608, 0x1880, 0x2206, 0x8210, 0x8440, 0xc804, 0x12020, 0x14100, 0x18008]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts118_defended : PartsProofs parts118 :=
  ⟨defense784, defense763, defense2352, defense2658, defense3571, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response118 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_171592 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_171592 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts118 parts118_defended (by decide +kernel)

def parts119 : List (Part 125) :=
  [⟨[29, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[9, 84, 7, 8, 80, 81, 59, 105, 107, 57], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[37, 88, 38, 89, 85, 35, 112, 114, 110, 86, 36, 13, 14], [0x130, 0x1c0, 0x21a, 0x425, 0x600, 0x806, 0x1088, 0x1800]⟩,
   ⟨[15, 19, 65, 115, 40, 67, 119, 68, 69, 118, 43, 42, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[124, 24, 46, 22, 121, 122, 47, 72, 71, 23, 48, 96, 45, 98, 70, 95], [0x3, 0x31, 0xe8, 0x20a, 0x914, 0xc82, 0x1444, 0x2085, 0x2600, 0x4180, 0xa800, 0xd000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 18], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[39, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩]

theorem parts119_defended : PartsProofs parts119 :=
  ⟨defense784, defense548, defense3107, defense2582, defense3555, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response119 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_171844 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_171844 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts119 parts119_defended (by decide +kernel)

def parts120 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 46, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[50, 55, 58, 56, 59, 53, 51, 54, 70, 66, 69, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 89, 95, 80, 85, 97, 82, 83, 88, 99, 79, 87, 78], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[124, 106, 119, 104, 121, 122, 123, 111, 116, 110, 113, 115, 105, 102, 107, 103, 108], [0x3, 0xd, 0x71, 0x192, 0x680, 0x904, 0x1a00, 0x6020, 0xa008, 0x10108, 0x15002, 0x18440]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts120_defended : PartsProofs parts120 :=
  ⟨defense784, defense548, defense2352, defense2970, defense3566, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response120 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_181003 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_181003 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts120 parts120_defended (by decide +kernel)

def parts121 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 35, 37, 40, 41, 29, 45, 47, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[78, 88, 83, 98, 75, 87, 94, 79, 89, 80, 95, 82, 97], [0xf, 0x30, 0x91, 0x122, 0x1c0, 0x610, 0xa04, 0x1408, 0x1820]⟩,
   ⟨[105, 110, 108, 106, 107, 118, 114, 111, 119, 116, 117, 103, 123, 124, 104, 102, 121], [0x3, 0x1d, 0xc2, 0x720, 0x1824, 0x2028, 0x4204, 0x6140, 0x8410, 0xc800, 0x10288, 0x13000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[24, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩]

theorem parts121_defended : PartsProofs parts121 :=
  ⟨defense784, defense548, defense2352, defense2862, defense3568, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response121 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_181128 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_181128 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts121 parts121_defended (by decide +kernel)

def parts122 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 47, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 79, 95, 97, 98, 75, 87, 80, 85, 82, 83, 86, 78], [0x3, 0x1d, 0x61, 0x1a4, 0x248, 0x680, 0x940, 0x1022, 0x1410]⟩,
   ⟨[118, 124, 109, 103, 115, 122, 107, 102, 105, 113, 114, 121, 108, 104, 101, 116, 110], [0x3, 0xe0, 0x822, 0x1144, 0x1209, 0x2406, 0x6088, 0x8011, 0xb000, 0xc800, 0x10110, 0x10600]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts122_defended : PartsProofs parts122 :=
  ⟨defense784, defense548, defense2352, defense2587, defense3574, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response122 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_181598 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_181598 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts122 parts122_defended (by decide +kernel)

def parts123 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[26, 28, 41, 42, 36, 45, 47, 37, 29, 44], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[94, 79, 89, 77, 85, 80, 95, 82, 97, 75, 87, 83, 98], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[104, 116, 101, 102, 114, 109, 124, 106, 121, 107, 117, 113, 110, 105, 115, 118, 123], [0x3, 0xd, 0x71, 0x186, 0x608, 0x1810, 0x22a0, 0x7000, 0x80c0, 0xc402, 0x10140, 0x18800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩]

theorem parts123_defended : PartsProofs parts123 :=
  ⟨defense784, defense877, defense2352, defense2700, defense3564, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response123 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_181793 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_181793 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts123 parts123_defended (by decide +kernel)

def parts124 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 55, 57, 80, 81, 9, 105, 107, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 14, 114, 39, 89, 111, 36, 86, 10, 38, 88, 110], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 18, 43, 68, 119, 67, 115, 40, 90, 19, 17, 69, 42], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[48, 73, 47, 71, 99, 96, 97, 72, 46, 121, 122, 124, 23, 45, 70, 24], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[85, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩]

theorem parts124_defended : PartsProofs parts124 :=
  ⟨defense784, defense548, defense2352, defense2841, defense3559, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response124 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_182250 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_182250 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts124 parts124_defended (by decide +kernel)

def parts125 : List (Part 125) :=
  [⟨[27, 26, 28, 25, 102, 52, 78, 76, 79, 51, 53], [0xf, 0x31, 0x62, 0x1c0, 0x282, 0x444, 0x620]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 107, 8], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[38, 37, 39, 35, 88, 86, 87, 111, 11, 10, 114, 14, 110], [0xf, 0x11, 0x70, 0x1a0, 0xb00, 0xc04, 0x1208, 0x1480]⟩,
   ⟨[67, 69, 65, 68, 119, 115, 118, 19, 42, 40, 43, 17, 16], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[24, 124, 72, 48, 96, 23, 22, 123, 70, 95, 97, 121, 45, 71, 47, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 21], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[117, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩]

theorem parts125_defended : PartsProofs parts125 :=
  ⟨defense1466, defense548, defense2781, defense2766, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response125 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_182556 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_182556 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts125 parts125_defended (by decide +kernel)

def parts126 : List (Part 125) :=
  [⟨[12, 18, 13, 17, 5, 21, 11, 7, 8, 16], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[39, 49, 29, 44, 36, 37, 45, 47, 28, 42], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[95, 97, 87, 85, 86, 75, 77, 80, 82, 99, 98, 79, 83], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[104, 124, 116, 106, 107, 117, 101, 102, 108, 118, 121, 123, 114, 105, 115, 112], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts126_defended : PartsProofs parts126 :=
  ⟨defense496, defense763, defense2352, defense2967, defense3561, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response126 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_187245 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_187245 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts126 parts126_defended (by decide +kernel)

def parts127 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 46, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 99, 75, 78, 81, 87, 98, 95, 88, 85, 80, 97, 82], [0x3, 0xd, 0x36, 0x148, 0x320, 0x684, 0x8c2, 0x1410, 0x1820]⟩,
   ⟨[105, 108, 106, 109, 107, 110, 103, 102, 112, 113, 111, 116, 118, 124, 121, 122, 119], [0x1f, 0x21, 0xc0, 0x720, 0x902, 0x1242, 0x3104, 0x4c04, 0x8190, 0xe000, 0x11800, 0x12008]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts127_defended : PartsProofs parts127 :=
  ⟨defense784, defense548, defense2352, defense2506, defense3577, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response127 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_192016 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_192016 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts127 parts127_defended (by decide +kernel)


end FiveCube.Primary006H7
