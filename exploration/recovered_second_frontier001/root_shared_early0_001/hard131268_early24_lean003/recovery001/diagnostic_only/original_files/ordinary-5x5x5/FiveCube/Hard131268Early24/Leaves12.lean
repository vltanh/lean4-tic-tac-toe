import FiveCube.Hard131268Early24.Leaves11
import FiveCube.Hard131268Early24.Positions

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts192 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[47, 49, 27, 37, 28, 29, 36, 39], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts192_defended : PartsProofs parts192 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response192 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (94 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (94 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts192 parts192_defended (by decide +kernel)

def parts193 : List (Part 125) :=
  [⟨[6, 8, 19, 11, 13, 16, 18, 7, 5, 12, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[37, 42, 27, 47, 36, 39, 29, 49], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 97, 79, 84, 89, 75, 87, 78, 83, 82, 80, 88, 85], [0x3, 0x1d, 0x61, 0xa4, 0x242, 0x708, 0x980, 0x1420, 0x1850]⟩,
   ⟨[108, 116, 118, 114, 124, 119, 110, 111, 105, 115, 106, 121, 104, 112, 103, 122], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts193_defended : PartsProofs parts193 :=
  ⟨defense1427, defense128, defense2145, defense2381, defense2944, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response193 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (95 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (95 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts193 parts193_defended (by decide +kernel)

def parts194 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[47, 49, 27, 37, 28, 29, 36, 39], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts194_defended : PartsProofs parts194 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response194 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (96 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (96 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts194 parts194_defended (by decide +kernel)

def parts195 : List (Part 125) :=
  [⟨[53, 28, 103, 29, 51, 52, 26, 2, 50, 25, 76, 77], [0x7, 0x131, 0x24a, 0x300, 0x450, 0x8a0, 0xc00]⟩,
   ⟨[57, 82, 7, 107, 58, 59, 83, 84, 9, 109], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 14, 89, 39, 114, 86, 36, 111, 13, 35, 110, 88], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[19, 17, 41, 44, 42, 67, 119, 69, 117, 15, 18, 65, 118], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[47, 48, 122, 121, 96, 71, 123, 73, 99, 74, 46, 45, 72, 95], [0x4c, 0xc2, 0x438, 0xc03, 0x1005, 0x12a0, 0x1400, 0x2110, 0x2800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[12, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[27, 37], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 85], [0x3]⟩,
   ⟨[81, 93], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[78, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 124], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩]

theorem parts195_defended : PartsProofs parts195 :=
  ⟨defense1799, defense833, defense2145, defense2547, defense2780, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response195 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (97 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (97 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (104 : Fin 125)) parts195 parts195_defended (by decide +kernel)

def parts196 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[26, 29, 36, 39, 48, 49, 27, 37], [0x30, 0x43, 0x8c, 0xc0]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 97, 80, 84, 85, 89, 95, 79, 83, 75, 99, 88], [0x7, 0x219, 0x4a8, 0x502, 0x884, 0x950, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[108, 116, 118, 109, 114, 124, 105, 106, 115, 121, 110, 111, 104, 112, 103, 122], [0xc9, 0x106, 0x540, 0xa82, 0x1038, 0x20a4, 0x2c10, 0x3003, 0x4005, 0x5000, 0x8220, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts196_defended : PartsProofs parts196 :=
  ⟨defense1427, defense149, defense2145, defense2434, defense2941, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response196 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (98 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (98 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts196 parts196_defended (by decide +kernel)

def parts197 : List (Part 125) :=
  [⟨[52, 2, 29, 54, 26, 28, 78, 76, 53, 51, 102, 25, 75, 104], [0x160, 0x290, 0x309, 0x403, 0x834, 0x10c0, 0x1800, 0x2051, 0x2400]⟩,
   ⟨[7, 57, 6, 9, 56, 59, 82, 106, 109, 84], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[36, 111, 38, 113, 13, 39, 114, 12, 14, 86, 35, 110, 88], [0x160, 0x190, 0x203, 0x425, 0x84a, 0xc00, 0x101c, 0x1200]⟩,
   ⟨[67, 41, 68, 69, 18, 43, 19, 42, 44, 15, 119, 65, 117], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[45, 48, 46, 47, 70, 98, 96, 97, 71, 72, 123], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[17, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[27, 37], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[85, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[107, 122], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩]

theorem parts197_defended : PartsProofs parts197 :=
  ⟨defense2834, defense573, defense2610, defense2571, defense1266, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response197 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (99 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (99 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (124 : Fin 125)) parts197 parts197_defended (by decide +kernel)

def parts198 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[47, 49, 27, 37, 28, 29, 36, 39], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[65, 70, 71, 73, 74, 66, 68, 69, 55, 53, 54, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 115, 105, 111, 114, 106, 118, 123, 124, 109], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0xa10, 0x1090, 0x3020, 0x5804, 0x6008, 0x8920, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts198_defended : PartsProofs parts198 :=
  ⟨defense1427, defense49, defense2145, defense2571, defense2929, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response198 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (101 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (101 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts198 parts198_defended (by decide +kernel)

def parts199 : List (Part 125) :=
  [⟨[6, 8, 19, 11, 13, 16, 18, 7, 5, 12, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[37, 42, 27, 47, 36, 39, 29, 49], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 97, 79, 84, 89, 75, 87, 78, 83, 82, 80, 88, 85], [0x3, 0x1d, 0x61, 0xa4, 0x242, 0x708, 0x980, 0x1420, 0x1850]⟩,
   ⟨[108, 116, 118, 114, 124, 119, 110, 111, 105, 115, 106, 121, 104, 112, 103, 122], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts199_defended : PartsProofs parts199 :=
  ⟨defense1427, defense128, defense2145, defense2381, defense2944, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response199 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (102 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (102 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts199 parts199_defended (by decide +kernel)

def parts200 : List (Part 125) :=
  [⟨[13, 8, 5, 10, 11, 12, 6, 7, 15, 16, 17], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[27, 29, 37, 47, 36, 39, 48, 49], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 80, 79, 78, 99, 87, 81, 89, 98, 97, 83, 86, 82, 92], [0x3, 0xd, 0x71, 0x94, 0x310, 0x508, 0x8a0, 0x1442, 0x3220]⟩,
   ⟨[118, 106, 113, 108, 104, 114, 109, 115, 116, 101, 110, 105, 124, 112, 123, 102], [0x181, 0x302, 0x84a, 0xc80, 0x1070, 0x2118, 0x2424, 0x3003, 0x400d, 0x5000, 0x8210, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts200_defended : PartsProofs parts200 :=
  ⟨defense1125, defense49, defense2145, defense2627, defense2943, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response200 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (103 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (103 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts200 parts200_defended (by decide +kernel)

def parts201 : List (Part 125) :=
  [⟨[6, 8, 19, 11, 13, 16, 18, 7, 5, 12, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[37, 42, 27, 47, 38, 39, 29, 49], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[50, 54, 74, 59, 69, 70, 55, 65, 53, 56, 66, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 97, 81, 89, 86, 84, 99, 93, 83, 98, 77, 85, 80, 79], [0xc5, 0x242, 0x380, 0x403, 0x819, 0x1124, 0x1800, 0x2068, 0x2400]⟩,
   ⟨[101, 102, 107, 117, 106, 121, 119, 114, 105, 115, 110, 116, 113, 112, 123, 108, 124], [0x3, 0x700, 0x831, 0xa48, 0x200e, 0x3480, 0x8114, 0xa800, 0xd000, 0x100c0, 0x12010, 0x14020]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 82], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[63, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[68, 118], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts201_defended : PartsProofs parts201 :=
  ⟨defense1427, defense128, defense2145, defense2818, defense2948, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response201 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (104 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (104 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts201 parts201_defended (by decide +kernel)

def parts202 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[27, 29, 37, 47, 36, 39, 45, 49], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[112, 124, 116, 113, 114, 119, 101, 103, 104, 121, 123, 117, 102, 106, 110, 115, 108], [0x132, 0x602, 0x11c0, 0x1801, 0x2003, 0x2244, 0x4019, 0x8824, 0xc000, 0x10105, 0x10488, 0x12000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 118], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts202_defended : PartsProofs parts202 :=
  ⟨defense1427, defense49, defense2145, defense2612, defense2956, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response202 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (105 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (105 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts202 parts202_defended (by decide +kernel)

def parts203 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[37, 39, 27, 47, 28, 29, 48, 49], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[93, 87, 99, 88, 98, 85, 95, 89, 97, 81, 79, 77, 80], [0x19, 0xaa, 0x154, 0x207, 0x484, 0x902, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[124, 121, 107, 109, 117, 116, 112, 102, 104, 101, 118, 105, 108, 115, 110, 113], [0x3, 0xd4, 0x109, 0x222, 0x380, 0x441, 0x1160, 0x180c, 0x2430, 0x6800, 0x9400, 0xc040]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[57, 82], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts203_defended : PartsProofs parts203 :=
  ⟨defense1427, defense49, defense2145, defense2531, defense2933, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response203 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (106 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (106 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts203 parts203_defended (by decide +kernel)

def parts204 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[26, 29, 36, 39, 48, 49, 27, 37], [0x30, 0x43, 0x8c, 0xc0]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 83, 85, 89, 87, 80, 84, 95, 79, 77, 97, 75, 99], [0x3, 0x1d, 0x62, 0x610, 0x8a4, 0xb00, 0x1148, 0x1480, 0x1810]⟩,
   ⟨[108, 116, 118, 109, 114, 124, 105, 106, 115, 121, 110, 111, 104, 112, 103, 122], [0xc9, 0x106, 0x540, 0xa82, 0x1038, 0x20a4, 0x2c10, 0x3003, 0x4005, 0x5000, 0x8220, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 82], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts204_defended : PartsProofs parts204 :=
  ⟨defense1427, defense149, defense2145, defense2390, defense2941, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response204 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (107 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (107 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts204 parts204_defended (by decide +kernel)

def parts205 : List (Part 125) :=
  [⟨[52, 2, 29, 54, 26, 28, 78, 76, 53, 51, 102, 25, 75, 104], [0x160, 0x290, 0x309, 0x403, 0x834, 0x10c0, 0x1800, 0x2051, 0x2400]⟩,
   ⟨[7, 57, 6, 9, 56, 59, 82, 106, 109, 84], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[36, 111, 38, 113, 13, 39, 114, 12, 14, 86, 35, 110, 88], [0x160, 0x190, 0x203, 0x425, 0x84a, 0xc00, 0x101c, 0x1200]⟩,
   ⟨[67, 41, 68, 69, 18, 43, 19, 42, 44, 15, 119, 65, 117], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[45, 48, 46, 47, 70, 98, 96, 97, 71, 72, 123], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[17, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[27, 37], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[85, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[107, 122], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩]

theorem parts205_defended : PartsProofs parts205 :=
  ⟨defense2834, defense573, defense2610, defense2571, defense1266, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response205 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (108 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (108 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (124 : Fin 125)) parts205 parts205_defended (by decide +kernel)

def parts206 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[47, 49, 27, 37, 28, 29, 36, 39], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts206_defended : PartsProofs parts206 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response206 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (109 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (109 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts206 parts206_defended (by decide +kernel)

def parts207 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[27, 29, 37, 47, 36, 39, 45, 49], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[115, 105, 117, 116, 119, 112, 102, 104, 108, 124, 114, 123, 121, 106, 113, 103, 101], [0x3, 0x1d, 0x64, 0x1a8, 0x690, 0x1a00, 0x2102, 0x2220, 0x4420, 0xc900, 0x13008, 0x180c0]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 118], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts207_defended : PartsProofs parts207 :=
  ⟨defense1427, defense49, defense2145, defense2612, defense2946, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response207 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (110 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (110 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts207 parts207_defended (by decide +kernel)


end FiveCube.Hard131268Early24
