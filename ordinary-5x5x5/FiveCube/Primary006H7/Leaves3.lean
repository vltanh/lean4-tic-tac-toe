import FiveCube.Primary006H7.Leaves2
import FiveCube.Primary006H7.Positions

namespace FiveCube.Primary006H7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts48 : List (Part 125) :=
  [⟨[26, 51, 78, 52, 28, 27, 25, 77, 79, 53, 50], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 80, 82, 7, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 19, 117, 115, 118, 67, 15, 42, 17, 40, 43, 68, 66], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[94, 99], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts48_defended : PartsProofs parts48 :=
  ⟨defense968, defense763, defense2352, defense2582, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response48 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_50230 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_50230 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts48 parts48_defended (by decide +kernel)

def parts49 : List (Part 125) :=
  [⟨[52, 27, 78, 26, 53, 51, 50, 76, 79, 28, 25], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[59, 109, 9, 84, 56, 57, 105, 107, 7, 80], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 41, 17, 115, 118, 117, 40, 43, 42, 119, 67, 19, 68], [0x49, 0x1c2, 0x238, 0x524, 0x603, 0x805, 0xa00, 0x1090, 0x1400]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[18, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[94, 99], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts49_defended : PartsProofs parts49 :=
  ⟨defense968, defense763, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response49 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_52433 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_52433 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts49 parts49_defended (by decide +kernel)

def parts50 : List (Part 125) :=
  [⟨[52, 27, 78, 26, 53, 51, 50, 76, 79, 28, 25], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[59, 109, 9, 84, 56, 57, 105, 107, 7, 80], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 41, 17, 115, 118, 117, 40, 43, 42, 119, 67, 19, 68], [0x49, 0x1c2, 0x238, 0x524, 0x603, 0x805, 0xa00, 0x1090, 0x1400]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[94, 99], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts50_defended : PartsProofs parts50 :=
  ⟨defense968, defense763, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response50 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_52502 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_52502 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts50 parts50_defended (by decide +kernel)

def parts51 : List (Part 125) :=
  [⟨[52, 27, 78, 26, 53, 51, 50, 76, 79, 28, 25], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[59, 109, 9, 84, 56, 57, 105, 107, 7, 80], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 41, 17, 115, 118, 117, 40, 43, 42, 119, 67, 19, 68], [0x49, 0x1c2, 0x238, 0x524, 0x603, 0x805, 0xa00, 0x1090, 0x1400]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[94, 99], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts51_defended : PartsProofs parts51 :=
  ⟨defense968, defense763, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response51 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_52508 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_52508 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts51 parts51_defended (by decide +kernel)

def parts52 : List (Part 125) :=
  [⟨[52, 54, 53, 51, 27, 79, 76, 78, 25, 3, 26], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 106, 5], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 67, 117, 17, 118, 42, 115, 19, 68, 44, 65, 18, 40], [0x3, 0x2e, 0x55, 0x281, 0x502, 0x888, 0x910, 0x1220, 0x1440]⟩,
   ⟨[24, 124, 48, 122, 23, 22, 47, 72, 73, 121, 46, 98, 45, 96, 70, 95], [0x3, 0x31, 0xe8, 0x20a, 0x914, 0xc82, 0x1444, 0x2085, 0x2600, 0x4180, 0xa800, 0xd000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[8, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[69, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[94, 99], [0x3]⟩,
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts52_defended : PartsProofs parts52 :=
  ⟨defense1326, defense548, defense2352, defense2650, defense3555, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response52 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_52711 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_52711 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts52 parts52_defended (by decide +kernel)

def parts53 : List (Part 125) :=
  [⟨[26, 25, 28, 27, 51, 75, 79, 78, 53, 2, 52], [0xf, 0x11, 0xe0, 0x184, 0x481, 0x510, 0x608]⟩,
   ⟨[59, 109, 56, 57, 105, 108, 9, 81, 82, 6], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 19, 40, 65, 115, 67, 119, 42, 43, 117, 68, 69, 118], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[24, 124, 46, 47, 22, 21, 122, 121, 48, 72, 96, 45, 95, 70, 98, 73], [0x3, 0x31, 0xc2, 0x258, 0x4a4, 0x701, 0x90c, 0x3800, 0x4206, 0x5400, 0xa200, 0xc100]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[7, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[84, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts53_defended : PartsProofs parts53 :=
  ⟨defense1312, defense548, defense2352, defense2585, defense3554, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response53 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_54689 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_54689 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts53 parts53_defended (by decide +kernel)

def parts54 : List (Part 125) :=
  [⟨[12, 17, 6, 18, 11, 13, 10, 8, 5, 16, 15], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 77, 82, 97, 75, 80, 95, 79, 88, 83, 98, 89, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩]

theorem parts54_defended : PartsProofs parts54 :=
  ⟨defense968, defense548, defense2352, defense2766, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response54 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_54997 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_54997 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts54 parts54_defended (by decide +kernel)

def parts55 : List (Part 125) :=
  [⟨[6, 16, 8, 7, 5, 12, 18, 13, 10, 14, 17], [0x3, 0x1d, 0x61, 0xc4, 0x3a0, 0x428, 0x442]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 81, 77, 95, 98, 97, 80, 83, 82, 99, 87, 79, 88], [0x49, 0x1c2, 0x238, 0x524, 0x603, 0x805, 0xa00, 0x1090, 0x1400]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[64, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts55_defended : PartsProofs parts55 :=
  ⟨defense1025, defense548, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response55 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55001 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55001 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts55 parts55_defended (by decide +kernel)

def parts56 : List (Part 125) :=
  [⟨[6, 18, 8, 16, 10, 22, 7, 11, 13, 17], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 46, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 79, 97, 95, 98, 87, 75, 82, 77, 80, 83, 88, 86], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[47, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts56_defended : PartsProofs parts56 :=
  ⟨defense496, defense548, defense2352, defense2582, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response56 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55002 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55002 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts56 parts56_defended (by decide +kernel)

def parts57 : List (Part 125) :=
  [⟨[18, 8, 16, 17, 12, 6, 24, 11, 10, 7, 5], [0x3, 0xd, 0x71, 0xa4, 0x190, 0x218, 0x622]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 77, 82, 97, 75, 80, 95, 79, 88, 83, 98, 89, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 119], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[74, 99], [0x3]⟩]

theorem parts57_defended : PartsProofs parts57 :=
  ⟨defense967, defense548, defense2352, defense2766, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response57 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55003 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55003 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts57 parts57_defended (by decide +kernel)

def parts58 : List (Part 125) :=
  [⟨[6, 11, 18, 12, 8, 7, 5, 17, 19, 13, 10], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 40, 42, 27, 45], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 79, 97, 95, 98, 87, 75, 82, 77, 80, 83, 88, 86], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts58_defended : PartsProofs parts58 :=
  ⟨defense968, defense763, defense2352, defense2582, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response58 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55006 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55006 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts58 parts58_defended (by decide +kernel)

def parts59 : List (Part 125) :=
  [⟨[12, 7, 18, 6, 13, 11, 10, 16, 19, 8, 5], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[39, 49, 29, 44, 36, 37, 45, 47, 27, 40], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 81, 77, 95, 98, 97, 80, 83, 82, 99, 87, 79, 88], [0x49, 0x1c2, 0x238, 0x524, 0x603, 0x805, 0xa00, 0x1090, 0x1400]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts59_defended : PartsProofs parts59 :=
  ⟨defense968, defense763, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response59 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55007 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55007 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts59 parts59_defended (by decide +kernel)

def parts60 : List (Part 125) :=
  [⟨[12, 17, 6, 18, 11, 13, 10, 8, 5, 16, 15], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 77, 82, 97, 75, 80, 95, 79, 88, 83, 98, 89, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩]

theorem parts60_defended : PartsProofs parts60 :=
  ⟨defense968, defense548, defense2352, defense2766, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response60 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55779 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55779 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts60 parts60_defended (by decide +kernel)

def parts61 : List (Part 125) :=
  [⟨[6, 16, 8, 7, 5, 12, 18, 13, 10, 14, 17], [0x3, 0x1d, 0x61, 0xc4, 0x3a0, 0x428, 0x442]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 81, 77, 95, 98, 97, 80, 83, 82, 99, 87, 79, 88], [0x49, 0x1c2, 0x238, 0x524, 0x603, 0x805, 0xa00, 0x1090, 0x1400]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[64, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts61_defended : PartsProofs parts61 :=
  ⟨defense1025, defense548, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response61 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55783 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55783 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts61 parts61_defended (by decide +kernel)

def parts62 : List (Part 125) :=
  [⟨[6, 18, 8, 16, 10, 22, 7, 11, 13, 17], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 46, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 79, 97, 95, 98, 87, 75, 82, 77, 80, 83, 88, 86], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[47, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts62_defended : PartsProofs parts62 :=
  ⟨defense496, defense548, defense2352, defense2582, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response62 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55784 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55784 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts62 parts62_defended (by decide +kernel)

def parts63 : List (Part 125) :=
  [⟨[18, 8, 16, 17, 12, 6, 24, 11, 10, 7, 5], [0x3, 0xd, 0x71, 0xa4, 0x190, 0x218, 0x622]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 77, 82, 97, 75, 80, 95, 79, 88, 83, 98, 89, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 119], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[74, 99], [0x3]⟩]

theorem parts63_defended : PartsProofs parts63 :=
  ⟨defense967, defense548, defense2352, defense2766, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response63 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55785 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55785 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts63 parts63_defended (by decide +kernel)


end FiveCube.Primary006H7
