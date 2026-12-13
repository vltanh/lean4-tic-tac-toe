import FiveCube.Hard131268Early24.Leaves16
import FiveCube.Hard131268Early24.Positions

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts272 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[50, 51, 71, 56, 66, 70, 55, 65, 54, 58, 68, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[104, 103, 124, 121, 123, 114, 109, 111, 106, 108, 102, 112, 116, 110, 105, 118], [0x1c, 0x65, 0x403, 0xc00, 0x1188, 0x1a01, 0x28a0, 0x4340, 0x6000, 0x8212, 0x8904, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts272_defended : PartsProofs parts272 :=
  ⟨defense1427, defense49, defense2145, defense2612, defense2935, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response272 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (63 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (63 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts272 parts272_defended (by decide +kernel)

def parts273 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 18, 15, 13, 5], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 44, 25, 27, 49, 35, 37, 48], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 97, 79, 78, 77, 89, 88, 83, 82, 99, 95, 87, 80], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[108, 116, 118, 114, 124, 119, 110, 111, 105, 115, 106, 121, 104, 112, 103, 122], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[84, 109], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts273_defended : PartsProofs parts273 :=
  ⟨defense1427, defense91, defense2145, defense2548, defense2944, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response273 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (64 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (64 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts273 parts273_defended (by decide +kernel)

def parts274 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 10, 18, 16, 17, 11, 12, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[39, 44, 29, 49, 37, 38, 42, 43, 27, 47], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 50, 58, 68, 70], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 98, 97, 83, 82, 99, 79, 87, 78], [0x98, 0x183, 0x205, 0x250, 0x280, 0x42c, 0x500]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 40], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts274_defended : PartsProofs parts274 :=
  ⟨defense1266, defense833, defense2145, defense1469, defense2930, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response274 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (65 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (65 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (80 : Fin 125)) parts274 parts274_defended (by decide +kernel)

def parts275 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 18, 15, 13, 5], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[50, 56, 69, 58, 68, 71, 74, 73, 55, 51, 54, 65], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[87, 99, 88, 89, 85, 82, 77, 83, 78, 98, 79, 80, 95], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[108, 116, 118, 109, 114, 124, 105, 106, 115, 121, 110, 111, 104, 112, 103, 122], [0xc9, 0x106, 0x540, 0xa82, 0x1038, 0x20a4, 0x2c10, 0x3003, 0x4005, 0x5000, 0x8220, 0xa000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[59, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts275_defended : PartsProofs parts275 :=
  ⟨defense1427, defense49, defense2275, defense2385, defense2941, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response275 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (66 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (66 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts275 parts275_defended (by decide +kernel)

def parts276 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 93], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts276_defended : PartsProofs parts276 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response276 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (67 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (67 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts276 parts276_defended (by decide +kernel)

def parts277 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts277_defended : PartsProofs parts277 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response277 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (68 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (68 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts277 parts277_defended (by decide +kernel)

def parts278 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 27, 45], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[51, 53, 68, 58, 73, 66, 56, 71, 50, 59, 74, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts278_defended : PartsProofs parts278 :=
  ⟨defense1266, defense128, defense2145, defense2612, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response278 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (69 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (69 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts278 parts278_defended (by decide +kernel)

def parts279 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 26, 27, 37, 38], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[105, 110, 108, 107, 106, 112, 116, 118, 117, 103, 102, 101, 114, 123, 121, 119, 124], [0x3, 0x1d, 0x64, 0x528, 0xe00, 0x1022, 0x2284, 0x4850, 0x81c0, 0x100b0, 0x16000, 0x19000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[63, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts279_defended : PartsProofs parts279 :=
  ⟨defense1427, defense49, defense2145, defense2612, defense2947, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response279 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (70 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (70 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts279 parts279_defended (by decide +kernel)

def parts280 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 39, 49, 36, 37, 45, 47], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[50, 65, 66, 68, 69, 51, 53, 54, 55, 73, 74, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[104, 103, 124, 121, 123, 114, 109, 111, 106, 108, 102, 112, 116, 110, 105, 118], [0x1c, 0x65, 0x403, 0xc00, 0x1188, 0x1a01, 0x28a0, 0x4340, 0x6000, 0x8212, 0x8904, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts280_defended : PartsProofs parts280 :=
  ⟨defense1427, defense49, defense2145, defense2612, defense2935, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response280 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (71 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (71 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts280 parts280_defended (by decide +kernel)

def parts281 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 48, 29, 39, 26, 27, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 97, 80, 84, 85, 89, 95, 79, 83, 75, 99, 88], [0x7, 0x219, 0x4a8, 0x502, 0x884, 0x950, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[108, 116, 118, 109, 114, 124, 105, 106, 115, 121, 110, 111, 104, 112, 103, 122], [0xc9, 0x106, 0x540, 0xa82, 0x1038, 0x20a4, 0x2c10, 0x3003, 0x4005, 0x5000, 0x8220, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts281_defended : PartsProofs parts281 :=
  ⟨defense1427, defense49, defense2145, defense2434, defense2941, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response281 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (72 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (72 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts281 parts281_defended (by decide +kernel)

def parts282 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[50, 51, 71, 56, 66, 70, 55, 65, 54, 58, 68, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[104, 103, 124, 121, 123, 114, 109, 111, 106, 108, 102, 112, 116, 110, 105, 118], [0x1c, 0x65, 0x403, 0xc00, 0x1188, 0x1a01, 0x28a0, 0x4340, 0x6000, 0x8212, 0x8904, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts282_defended : PartsProofs parts282 :=
  ⟨defense1427, defense49, defense2145, defense2612, defense2935, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response282 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (73 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (73 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts282 parts282_defended (by decide +kernel)

def parts283 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 80, 83, 82, 99, 87, 79, 78, 76, 95, 85, 97, 88], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[106, 111, 107, 113, 119, 118, 117, 112, 108, 103, 102, 104, 121, 105, 110, 124], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts283_defended : PartsProofs parts283 :=
  ⟨defense1427, defense49, defense2145, defense2491, defense2938, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response283 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (74 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (74 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts283 parts283_defended (by decide +kernel)

def parts284 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 39, 49, 36, 37, 47, 48], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 70, 74, 71, 73, 59, 56, 58, 65, 51, 53, 69], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[102, 112, 107, 122, 117, 104, 103, 108, 116, 106, 105, 121, 110, 115, 114, 119, 111], [0x1f, 0x61, 0xc0, 0x1a2, 0x202, 0x684, 0x808, 0x3400, 0xa110, 0xc020, 0x10b00, 0x15002]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 124], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts284_defended : PartsProofs parts284 :=
  ⟨defense1427, defense49, defense2145, defense2612, defense2953, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response284 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (75 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (75 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts284 parts284_defended (by decide +kernel)

def parts285 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[65, 70, 71, 73, 74, 66, 68, 69, 55, 53, 54, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 115, 105, 111, 114, 106, 118, 123, 124, 109], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0xa10, 0x1090, 0x3020, 0x5804, 0x6008, 0x8920, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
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

theorem parts285_defended : PartsProofs parts285 :=
  ⟨defense1427, defense49, defense2145, defense2571, defense2929, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response285 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (76 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (76 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts285 parts285_defended (by decide +kernel)

def parts286 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 15, 18, 10, 8], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 28, 39, 49, 37, 38, 47, 48], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[58, 57, 56, 55, 53, 54, 63, 74, 69, 65, 71, 66, 70], [0xf, 0x30, 0x51, 0x1a0, 0xb00, 0xc04, 0x1208, 0x1480]⟩,
   ⟨[75, 80, 87, 99, 81, 79, 78, 89, 88, 86, 82, 92, 98, 96], [0x3, 0x1d, 0x61, 0xa8, 0x384, 0x412, 0xc04, 0x1140, 0x3008]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 115, 105, 111, 114, 106, 118, 123, 124, 109], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0xa10, 0x1090, 0x3020, 0x5804, 0x6008, 0x8920, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[59, 84], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[13, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts286_defended : PartsProofs parts286 :=
  ⟨defense1427, defense49, defense2488, defense2642, defense2929, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response286 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (77 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (77 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts286 parts286_defended (by decide +kernel)

def parts287 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 89, 85, 88, 99, 95, 98, 79, 82, 80, 83, 77, 76], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[113, 118, 116, 112, 117, 111, 109, 124, 122, 107, 121, 106, 104, 103, 115, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts287_defended : PartsProofs parts287 :=
  ⟨defense1427, defense49, defense2145, defense2455, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response287 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (78 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (78 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts287 parts287_defended (by decide +kernel)


end FiveCube.Hard131268Early24
