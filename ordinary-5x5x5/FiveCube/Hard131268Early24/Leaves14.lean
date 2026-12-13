import FiveCube.Hard131268Early24.Leaves13
import FiveCube.Hard131268Early24.Positions

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts224 : List (Part 125) :=
  [⟨[15, 18, 17, 16, 5, 14, 12, 11, 8, 23, 7, 21], [0xf, 0x11, 0xe0, 0x302, 0x444, 0x510, 0x888]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 27, 45], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[50, 55, 56, 58, 59, 51, 53, 54, 65, 73, 74, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[124, 104, 106, 102, 121, 122, 107, 112, 111, 103, 108, 116, 105, 118, 110, 115], [0x3, 0x31, 0xe8, 0x20a, 0x914, 0xc82, 0x1444, 0x2085, 0x2600, 0x4180, 0xa800, 0xd000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts224_defended : PartsProofs parts224 :=
  ⟨defense1937, defense128, defense2145, defense2612, defense2932, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response224 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (6 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (6 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts224 parts224_defended (by decide +kernel)

def parts225 : List (Part 125) :=
  [⟨[5, 15, 14, 8, 3, 23, 6, 17, 22, 16, 12, 11], [0x3, 0x38, 0x49, 0x282, 0x580, 0xa40, 0xc04]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 27, 45], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[113, 108, 106, 112, 107, 111, 119, 104, 102, 117, 101, 116, 124, 123, 105, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[47, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts225_defended : PartsProofs parts225 :=
  ⟨defense1708, defense128, defense2145, defense2612, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response225 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (7 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (7 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts225 parts225_defended (by decide +kernel)

def parts226 : List (Part 125) :=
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

theorem parts226_defended : PartsProofs parts226 :=
  ⟨defense1427, defense49, defense2275, defense2385, defense2941, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response226 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (8 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (8 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts226 parts226_defended (by decide +kernel)

def parts227 : List (Part 125) :=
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
   ⟨[84, 109], [0x3]⟩,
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

theorem parts227_defended : PartsProofs parts227 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response227 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (9 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (9 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts227 parts227_defended (by decide +kernel)

def parts228 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 39, 49, 36, 37, 45, 48], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[112, 107, 117, 102, 122, 113, 108, 118, 106, 116, 101, 121, 105, 115, 104, 124], [0x1f, 0x21, 0xe0, 0xf00, 0x1142, 0x2284, 0x3000, 0x4241, 0x4408, 0x8181, 0x8810, 0xc000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts228_defended : PartsProofs parts228 :=
  ⟨defense1427, defense49, defense2145, defense2612, defense2936, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response228 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (10 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (10 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts228 parts228_defended (by decide +kernel)

def parts229 : List (Part 125) :=
  [⟨[6, 7, 16, 21, 17, 12, 14, 22, 5, 8, 15, 13], [0xd, 0xb2, 0x303, 0x414, 0x500, 0x860, 0xa00]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 27, 45], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[50, 65, 66, 68, 69, 51, 53, 54, 55, 73, 74, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[111, 116, 118, 112, 117, 113, 109, 104, 102, 107, 103, 108, 124, 121, 115, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[47, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts229_defended : PartsProofs parts229 :=
  ⟨defense1821, defense128, defense2145, defense2612, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response229 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (11 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (11 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts229 parts229_defended (by decide +kernel)

def parts230 : List (Part 125) :=
  [⟨[21, 16, 6, 14, 19, 15, 17, 13, 3, 23, 5, 7, 8], [0x7, 0x72, 0x88, 0x420, 0x840, 0x1380, 0x1c04]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 27, 45], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[104, 124, 116, 122, 101, 102, 117, 112, 111, 123, 118, 106, 115, 108, 110, 105], [0x3, 0x31, 0xe8, 0x20a, 0x914, 0xc82, 0x1444, 0x2085, 0x2600, 0x4180, 0xa800, 0xd000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[11, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts230_defended : PartsProofs parts230 :=
  ⟨defense2430, defense128, defense2145, defense2612, defense2932, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response230 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (12 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (12 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts230 parts230_defended (by decide +kernel)

def parts231 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 10, 18, 16, 17, 11, 12, 23], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[39, 44, 29, 49, 35, 37, 27, 45], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 80, 79, 78, 99, 87, 81, 89, 98, 97, 83, 86, 82, 92], [0x3, 0xd, 0x71, 0x94, 0x310, 0x508, 0x8a0, 0x1442, 0x3220]⟩,
   ⟨[108, 112, 113, 114, 118, 119, 116, 104, 102, 111, 103, 106, 122, 105, 115, 124], [0xc3, 0x20e, 0x415, 0x580, 0xa40, 0x1102, 0x2801, 0x4070, 0x6000, 0x80a8, 0x8812, 0x9000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[85, 110], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts231_defended : PartsProofs parts231 :=
  ⟨defense1266, defense128, defense2145, defense2627, defense2939, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response231 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (13 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (13 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts231 parts231_defended (by decide +kernel)

def parts232 : List (Part 125) :=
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
   ⟨[39, 64], [0x3]⟩,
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

theorem parts232_defended : PartsProofs parts232 :=
  ⟨defense1427, defense91, defense2145, defense2548, defense2944, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response232 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (14 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (14 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts232 parts232_defended (by decide +kernel)

def parts233 : List (Part 125) :=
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
   ⟨[40, 65], [0x3]⟩,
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

theorem parts233_defended : PartsProofs parts233 :=
  ⟨defense1266, defense833, defense2145, defense1469, defense2930, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response233 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (15 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (15 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (80 : Fin 125)) parts233 parts233_defended (by decide +kernel)

def parts234 : List (Part 125) :=
  [⟨[5, 7, 6, 8, 15, 12, 11, 13, 19, 17, 21, 23], [0xf, 0x11, 0xe0, 0x222, 0x310, 0x444, 0x888]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 89, 85, 88, 99, 95, 98, 79, 82, 80, 83, 77, 76], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 115, 105, 111, 114, 106, 118, 123, 124, 109], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0xa10, 0x1090, 0x3020, 0x5804, 0x6008, 0x8920, 0xc402]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts234_defended : PartsProofs parts234 :=
  ⟨defense1925, defense49, defense2145, defense2455, defense2929, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response234 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (16 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (16 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts234 parts234_defended (by decide +kernel)

def parts235 : List (Part 125) :=
  [⟨[8, 6, 13, 23, 11, 16, 19, 21, 7, 5, 12, 15], [0xd, 0xb2, 0x303, 0x414, 0x500, 0x860, 0xa00]⟩,
   ⟨[29, 44, 39, 49, 25, 27, 37, 45], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[122, 124, 112, 102, 106, 118, 110, 115, 105, 111, 114, 116, 103, 108, 104, 109], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts235_defended : PartsProofs parts235 :=
  ⟨defense1821, defense128, defense2145, defense2612, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response235 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (17 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (17 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts235 parts235_defended (by decide +kernel)

def parts236 : List (Part 125) :=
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
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts236_defended : PartsProofs parts236 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response236 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (18 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (18 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts236 parts236_defended (by decide +kernel)

def parts237 : List (Part 125) :=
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
   ⟨[69, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts237_defended : PartsProofs parts237 :=
  ⟨defense1266, defense128, defense2145, defense2612, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response237 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (19 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (19 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts237 parts237_defended (by decide +kernel)

def parts238 : List (Part 125) :=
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
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts238_defended : PartsProofs parts238 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response238 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (21 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (21 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts238 parts238_defended (by decide +kernel)

def parts239 : List (Part 125) :=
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
   ⟨[47, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts239_defended : PartsProofs parts239 :=
  ⟨defense1427, defense49, defense2145, defense2434, defense2941, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response239 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (22 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (22 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts239 parts239_defended (by decide +kernel)


end FiveCube.Hard131268Early24
