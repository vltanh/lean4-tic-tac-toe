import FiveCube.Primary006H7.Leaves0
import FiveCube.Primary006H7.Positions

namespace FiveCube.Primary006H7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts16 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 118, 69, 67, 65, 119, 115, 19, 42, 41, 40, 17, 15], [0x3, 0x1d, 0x62, 0xa4, 0x700, 0x908, 0x1228, 0x1450, 0x1880]⟩,
   ⟨[72, 98, 122, 22, 74, 99, 73, 24, 123, 96, 121, 21, 49, 70, 95, 48, 45], [0x3, 0xd, 0x504, 0x888, 0xe00, 0x10b0, 0x2051, 0x4222, 0x8142, 0x8281, 0x16000, 0x19000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[84, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 113], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts16_defended : PartsProofs parts16 :=
  ⟨defense784, defense548, defense2352, defense2599, defense3567, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response16 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_11457 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_11457 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts16 parts16_defended (by decide +kernel)

def parts17 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[19, 119, 15, 18, 41, 67, 118, 115, 68, 65, 40, 117, 42], [0x3, 0xd, 0x36, 0x148, 0x320, 0x684, 0x8c2, 0x1410, 0x1820]⟩,
   ⟨[70, 45, 74, 49, 47, 99, 73, 46, 122, 121, 22, 21, 123, 72, 96, 24, 98], [0x3, 0x9a, 0x1300, 0x2045, 0x2510, 0x4a80, 0x802c, 0x8c00, 0xe000, 0x11040, 0x12080, 0x14020]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts17_defended : PartsProofs parts17 :=
  ⟨defense784, defense548, defense2352, defense2506, defense3572, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response17 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_11687 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_11687 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts17 parts17_defended (by decide +kernel)

def parts18 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[15, 19, 65, 115, 40, 67, 119, 68, 69, 118, 43, 42, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[71, 74, 121, 123, 122, 96, 21, 99, 24, 49, 47, 23, 22, 72, 70, 98, 45], [0x1c, 0x65, 0x382, 0x1940, 0x2120, 0x3410, 0x6003, 0x80a0, 0x8808, 0xa000, 0x10600, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts18_defended : PartsProofs parts18 :=
  ⟨defense784, defense548, defense2438, defense2582, defense3576, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response18 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_12277 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_12277 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts18 parts18_defended (by decide +kernel)

def parts19 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 109, 56, 57, 105, 106, 9, 81, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 65, 40, 115, 67, 42, 117, 69, 18, 43, 118, 19, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[123, 98, 73, 48, 23, 122, 46, 71, 21, 96, 47, 70, 99, 95, 22, 72, 24], [0x1f, 0x21, 0x3c0, 0x448, 0x2800, 0x3202, 0x8042, 0x8884, 0xc420, 0x11000, 0x14110, 0x18208]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[119, 124], [0x3]⟩]

theorem parts19_defended : PartsProofs parts19 :=
  ⟨defense784, defense548, defense2352, defense2766, defense3581, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response19 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_13099 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_13099 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts19 parts19_defended (by decide +kernel)

def parts20 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[40, 65, 19, 44, 69, 17, 42, 43, 68, 15, 115, 67, 118], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[72, 122, 22, 47, 97, 70, 45, 71, 73, 121, 96, 124, 24, 23, 48, 99, 98], [0x1f, 0x60, 0x1a1, 0x680, 0xa02, 0x3004, 0x4048, 0x5401, 0x9800, 0x10801, 0x16100, 0x18410]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 119], [0x3]⟩]

theorem parts20_defended : PartsProofs parts20 :=
  ⟨defense784, defense548, defense2438, defense2970, defense3582, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response20 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_13138 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_13138 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts20 parts20_defended (by decide +kernel)

def parts21 : List (Part 125) :=
  [⟨[26, 76, 28, 27, 25, 52, 78, 53, 50, 54, 77], [0x3, 0x1d, 0x61, 0xc4, 0x3a0, 0x428, 0x442]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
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
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[64, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts21_defended : PartsProofs parts21 :=
  ⟨defense1025, defense548, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response21 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_14229 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_14229 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts21 parts21_defended (by decide +kernel)

def parts22 : List (Part 125) :=
  [⟨[26, 76, 28, 27, 25, 52, 78, 53, 50, 54, 77], [0x3, 0x1d, 0x61, 0xc4, 0x3a0, 0x428, 0x442]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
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
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[64, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts22_defended : PartsProofs parts22 :=
  ⟨defense1025, defense548, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response22 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_14298 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_14298 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts22 parts22_defended (by decide +kernel)

def parts23 : List (Part 125) :=
  [⟨[26, 76, 28, 27, 25, 52, 78, 53, 50, 54, 77], [0x3, 0x1d, 0x61, 0xc4, 0x3a0, 0x428, 0x442]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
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
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[64, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts23_defended : PartsProofs parts23 :=
  ⟨defense1025, defense548, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response23 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_14304 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_14304 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts23 parts23_defended (by decide +kernel)

def parts24 : List (Part 125) :=
  [⟨[26, 78, 28, 76, 50, 102, 27, 51, 53, 77], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 106, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 19, 117, 115, 118, 67, 15, 42, 17, 40, 43, 68, 66], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[107, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[104, 108], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts24_defended : PartsProofs parts24 :=
  ⟨defense496, defense548, defense2352, defense2582, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response24 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_15288 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_15288 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts24 parts24_defended (by decide +kernel)

def parts25 : List (Part 125) :=
  [⟨[26, 78, 28, 76, 50, 102, 27, 51, 53, 77], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 106, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 19, 117, 115, 118, 67, 15, 42, 17, 40, 43, 68, 66], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[107, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[104, 108], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts25_defended : PartsProofs parts25 :=
  ⟨defense496, defense548, defense2352, defense2582, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response25 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_15294 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_15294 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts25 parts25_defended (by decide +kernel)

def parts26 : List (Part 125) :=
  [⟨[6, 16, 8, 7, 5, 12, 18, 13, 10, 14, 17], [0x3, 0x1d, 0x61, 0xc4, 0x3a0, 0x428, 0x442]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 81, 77, 95, 98, 97, 80, 83, 82, 99, 87, 79, 88], [0x49, 0x1c2, 0x238, 0x524, 0x603, 0x805, 0xa00, 0x1090, 0x1400]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[78, 104], [0x3]⟩,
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

theorem parts26_defended : PartsProofs parts26 :=
  ⟨defense1025, defense548, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response26 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_15441 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_15441 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts26 parts26_defended (by decide +kernel)

def parts27 : List (Part 125) :=
  [⟨[18, 8, 16, 17, 12, 6, 24, 11, 10, 7, 5], [0x3, 0xd, 0x71, 0xa4, 0x190, 0x218, 0x622]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 77, 82, 97, 75, 80, 95, 79, 88, 83, 98, 89, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[78, 104], [0x3]⟩,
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

theorem parts27_defended : PartsProofs parts27 :=
  ⟨defense967, defense548, defense2352, defense2766, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response27 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_15443 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_15443 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts27 parts27_defended (by decide +kernel)

def parts28 : List (Part 125) :=
  [⟨[12, 7, 18, 6, 13, 11, 10, 16, 19, 8, 5], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[39, 49, 29, 44, 36, 37, 45, 47, 27, 40], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 81, 77, 95, 98, 97, 80, 83, 82, 99, 87, 79, 88], [0x49, 0x1c2, 0x238, 0x524, 0x603, 0x805, 0xa00, 0x1090, 0x1400]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[78, 104], [0x3]⟩,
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

theorem parts28_defended : PartsProofs parts28 :=
  ⟨defense968, defense763, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response28 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_15447 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_15447 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts28 parts28_defended (by decide +kernel)

def parts29 : List (Part 125) :=
  [⟨[78, 28, 76, 77, 52, 26, 104, 51, 50, 27, 25], [0x3, 0xd, 0x71, 0xa4, 0x190, 0x218, 0x622]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 17, 42, 117, 15, 40, 115, 19, 68, 43, 118, 69, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[18, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 99], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[114, 119], [0x3]⟩]

theorem parts29_defended : PartsProofs parts29 :=
  ⟨defense967, defense548, defense2352, defense2766, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response29 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_16254 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_16254 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts29 parts29_defended (by decide +kernel)

def parts30 : List (Part 125) :=
  [⟨[78, 28, 76, 77, 52, 26, 104, 51, 50, 27, 25], [0x3, 0xd, 0x71, 0xa4, 0x190, 0x218, 0x622]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 17, 42, 117, 15, 40, 115, 19, 68, 43, 118, 69, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 99], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[114, 119], [0x3]⟩]

theorem parts30_defended : PartsProofs parts30 :=
  ⟨defense967, defense548, defense2352, defense2766, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response30 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_16323 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_16323 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts30 parts30_defended (by decide +kernel)

def parts31 : List (Part 125) :=
  [⟨[78, 28, 76, 77, 52, 26, 104, 51, 50, 27, 25], [0x3, 0xd, 0x71, 0xa4, 0x190, 0x218, 0x622]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 17, 42, 117, 15, 40, 115, 19, 68, 43, 118, 69, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 99], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[114, 119], [0x3]⟩]

theorem parts31_defended : PartsProofs parts31 :=
  ⟨defense967, defense548, defense2352, defense2766, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response31 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_16329 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_16329 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts31 parts31_defended (by decide +kernel)


end FiveCube.Primary006H7
