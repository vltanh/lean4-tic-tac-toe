import FiveCube.Hard131268Early24.Leaves1
import FiveCube.Hard131268Early24.Positions

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts32 : List (Part 125) :=
  [⟨[55, 35, 65, 85, 45, 5, 15, 95, 70, 10, 30, 40, 80, 90, 25, 105, 50, 110], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[6, 16, 26, 86, 121, 71, 51, 111, 21, 101, 61], [0x103, 0x130, 0x244, 0x290, 0x460, 0x488, 0x700]⟩,
   ⟨[2, 27, 42, 32, 47, 17, 7, 22, 77, 107, 122, 92], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[23, 63, 43, 103, 83, 73, 123, 13, 58, 38, 108, 98, 3, 118], [0x1f, 0x122, 0x282, 0x810, 0x861, 0x1008, 0x1081, 0x2004, 0x2448]⟩,
   ⟨[34, 49, 84, 59, 119, 14, 64, 94, 89, 69], [0x3, 0xd, 0x160, 0x184, 0x248, 0x290]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[11, 12], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 44], [0x3]⟩,
   ⟨[46, 48], [0x3]⟩,
   ⟨[53, 54], [0x3]⟩,
   ⟨[56, 57], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[72, 74], [0x3]⟩,
   ⟨[76, 79], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[81, 82], [0x3]⟩,
   ⟨[87, 88], [0x3]⟩,
   ⟨[96, 97], [0x3]⟩,
   ⟨[102, 104], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[106, 109], [0x3]⟩,
   ⟨[113, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩]

theorem parts32_defended : PartsProofs parts32 :=
  ⟨defense2963, defense1479, defense2145, defense2755, defense411, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response32 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (39 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (39 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts32 parts32_defended (by decide +kernel)

def parts33 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[48, 47, 49, 27, 37, 29, 39, 42, 44, 25, 35], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 53, 55, 70, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 98, 97, 83, 82, 99, 79, 87, 78], [0x98, 0x183, 0x205, 0x250, 0x280, 0x42c, 0x500]⟩,
   ⟨[104, 103, 124, 121, 123, 114, 109, 111, 106, 108, 102, 112, 116, 110, 105, 118], [0x1c, 0x65, 0x403, 0xc00, 0x1188, 0x1a01, 0x28a0, 0x4340, 0x6000, 0x8212, 0x8904, 0x9000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[65, 115], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts33_defended : PartsProofs parts33 :=
  ⟨defense1427, defense1169, defense2145, defense1469, defense2935, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response33 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (40 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (40 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (80 : Fin 125)) parts33 parts33_defended (by decide +kernel)

def parts34 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 48, 36, 37, 49, 39, 47], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[111, 116, 118, 112, 117, 113, 109, 104, 102, 107, 103, 108, 124, 121, 115, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts34_defended : PartsProofs parts34 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response34 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (41 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (41 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts34 parts34_defended (by decide +kernel)

def parts35 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 15, 18, 10, 8], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 59, 69, 74, 56, 66, 71, 53, 65, 70, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[118, 112, 113, 114, 108, 119, 106, 124, 122, 123, 111, 116, 105, 102, 115, 104], [0xc3, 0x215, 0x380, 0x40e, 0xc40, 0x1050, 0x2102, 0x4821, 0x5000, 0x80a8, 0x8812, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts35_defended : PartsProofs parts35 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2940, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response35 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (42 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (42 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts35 parts35_defended (by decide +kernel)

def parts36 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 48, 36, 37, 49, 39, 47], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 59, 69, 74, 56, 66, 71, 53, 65, 70, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[81, 87, 82, 84, 77, 79, 89, 94, 75, 99, 93, 85, 97, 88], [0xd, 0x130, 0x2e8, 0x703, 0x900, 0x1016, 0x1200, 0x2400, 0x2842]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[78, 104], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[55, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[44, 119], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 124], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[73, 98], [0x3]⟩]

theorem parts36_defended : PartsProofs parts36 :=
  ⟨defense1427, defense77, defense2145, defense2712, defense2958, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response36 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (43 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (43 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts36 parts36_defended (by decide +kernel)

def parts37 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 15, 18, 10, 8], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 59, 69, 74, 56, 66, 71, 53, 65, 70, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[118, 112, 113, 114, 108, 119, 106, 124, 122, 123, 111, 116, 105, 102, 115, 104], [0xc3, 0x215, 0x380, 0x40e, 0xc40, 0x1050, 0x2102, 0x4821, 0x5000, 0x80a8, 0x8812, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts37_defended : PartsProofs parts37 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2940, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response37 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (44 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (44 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts37 parts37_defended (by decide +kernel)

def parts38 : List (Part 125) :=
  [⟨[23, 8, 18, 6, 7, 16, 17, 5, 15, 11, 12], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[111, 116, 118, 112, 117, 113, 109, 104, 102, 107, 103, 108, 124, 121, 115, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[55, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts38_defended : PartsProofs parts38 :=
  ⟨defense1169, defense77, defense2145, defense2612, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response38 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (45 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (45 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts38 parts38_defended (by decide +kernel)

def parts39 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 48, 36, 37, 49, 39, 47], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[111, 116, 118, 112, 117, 113, 109, 104, 102, 107, 103, 108, 124, 121, 115, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts39_defended : PartsProofs parts39 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response39 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (46 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (46 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts39 parts39_defended (by decide +kernel)

def parts40 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 29, 39, 44, 48, 25, 27, 37, 42, 35, 40], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 53, 55, 70, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 98, 97, 83, 82, 99, 79, 87, 78], [0x98, 0x183, 0x205, 0x250, 0x280, 0x42c, 0x500]⟩,
   ⟨[104, 103, 124, 121, 123, 114, 109, 111, 106, 108, 102, 112, 116, 110, 105, 118], [0x1c, 0x65, 0x403, 0xc00, 0x1188, 0x1a01, 0x28a0, 0x4340, 0x6000, 0x8212, 0x8904, 0x9000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[65, 115], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts40_defended : PartsProofs parts40 :=
  ⟨defense1427, defense1236, defense2145, defense1469, defense2935, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response40 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (47 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (47 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (80 : Fin 125)) parts40 parts40_defended (by decide +kernel)

def parts41 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 15, 18, 10, 8], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 89, 95, 80, 85, 97, 82, 83, 88, 99, 79, 87, 78], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[106, 112, 111, 114, 116, 119, 118, 124, 122, 113, 121, 108, 102, 105, 115, 104], [0xc3, 0x20e, 0x415, 0x580, 0xa40, 0x1102, 0x2801, 0x4070, 0x6000, 0x80a8, 0x8812, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts41_defended : PartsProofs parts41 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2939, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response41 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (48 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (48 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts41 parts41_defended (by decide +kernel)

def parts42 : List (Part 125) :=
  [⟨[65, 35, 55, 85, 45, 15, 5, 95, 70, 10, 40, 30, 90, 80, 25, 115, 50, 110], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[11, 61, 111, 86, 6, 21, 101, 51, 76, 71, 121], [0xf, 0x31, 0x62, 0x1c0, 0x282, 0x444, 0x620]⟩,
   ⟨[2, 27, 42, 32, 47, 17, 7, 22, 77, 107, 122, 92], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[23, 3, 123, 73, 103, 28, 113, 58, 38, 63, 18, 98, 83, 118], [0x32, 0x288, 0x340, 0x403, 0x80d, 0x1211, 0x1800, 0x2054, 0x2400]⟩,
   ⟨[14, 109, 64, 89, 59, 84, 39, 34, 69, 94], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 13], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[26, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[43, 44], [0x3]⟩,
   ⟨[46, 48], [0x3]⟩,
   ⟨[53, 54], [0x3]⟩,
   ⟨[56, 57], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[72, 74], [0x3]⟩,
   ⟨[75, 79], [0x3]⟩,
   ⟨[93, 99], [0x3]⟩,
   ⟨[81, 82], [0x3]⟩,
   ⟨[87, 88], [0x3]⟩,
   ⟨[96, 97], [0x3]⟩,
   ⟨[102, 104], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[112, 114], [0x3]⟩,
   ⟨[117, 119], [0x3]⟩]

theorem parts42_defended : PartsProofs parts42 :=
  ⟨defense2963, defense1350, defense2145, defense2763, defense967, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response42 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (49 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (49 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts42 parts42_defended (by decide +kernel)

def parts43 : List (Part 125) :=
  [⟨[16, 17, 14, 6, 7, 11, 12, 18, 15, 8, 10], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[27, 37, 32, 42, 29, 28, 49, 48, 36, 44], [0xf, 0x31, 0xc0, 0x102, 0x250]⟩,
   ⟨[51, 54, 59, 69, 74, 56, 66, 71, 53, 65, 70, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[118, 112, 113, 114, 108, 109, 106, 124, 122, 111, 123, 116, 102, 115, 105, 104], [0xc3, 0x20e, 0x415, 0x580, 0xa40, 0x1102, 0x2801, 0x4070, 0x6000, 0x80a8, 0x8812, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[39, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts43_defended : PartsProofs parts43 :=
  ⟨defense1427, defense827, defense2145, defense2612, defense2939, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response43 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (50 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (50 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts43 parts43_defended (by decide +kernel)

def parts44 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 48, 36, 37, 49, 39, 47], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[111, 116, 118, 112, 117, 113, 109, 104, 102, 107, 103, 108, 124, 121, 115, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts44_defended : PartsProofs parts44 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response44 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (51 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (51 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts44 parts44_defended (by decide +kernel)

def parts45 : List (Part 125) :=
  [⟨[11, 13, 19, 6, 8, 16, 18, 12, 10, 7, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 89, 95, 80, 85, 97, 82, 83, 88, 99, 79, 87, 78], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[105, 106, 107, 108, 109, 115, 111, 113, 114, 112, 116, 102, 122, 103, 119, 118, 124], [0x1f, 0x21, 0x3c0, 0x442, 0x608, 0x1a04, 0x2800, 0xa088, 0xc420, 0x11000, 0x14110, 0x18202]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[17, 42], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts45_defended : PartsProofs parts45 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2950, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response45 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (52 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (52 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts45 parts45_defended (by decide +kernel)

def parts46 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 15, 18, 10, 8], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 89, 95, 80, 85, 97, 82, 83, 88, 99, 79, 87, 78], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[106, 112, 111, 114, 116, 119, 118, 124, 122, 113, 121, 108, 102, 105, 115, 104], [0xc3, 0x20e, 0x415, 0x580, 0xa40, 0x1102, 0x2801, 0x4070, 0x6000, 0x80a8, 0x8812, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts46_defended : PartsProofs parts46 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2939, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response46 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (53 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (53 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts46 parts46_defended (by decide +kernel)

def parts47 : List (Part 125) :=
  [⟨[55, 5, 50, 10, 65, 15, 25, 75, 35, 85, 30, 80, 110, 115, 45, 95, 40, 90], [0x15, 0x2a, 0xc4, 0xc03, 0x1308, 0x3000, 0xc000, 0x10800, 0x14540, 0x20400, 0x28a80, 0x32030]⟩,
   ⟨[11, 61, 111, 86, 6, 21, 101, 51, 76, 71, 121], [0xf, 0x31, 0x62, 0x1c0, 0x282, 0x444, 0x620]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[23, 63, 43, 103, 83, 73, 123, 13, 58, 38, 108, 98, 3, 118], [0x1f, 0x122, 0x282, 0x810, 0x861, 0x1008, 0x1081, 0x2004, 0x2448]⟩,
   ⟨[64, 39, 29, 59, 69, 79, 34, 19, 84, 94], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 44], [0x3]⟩,
   ⟨[48, 49], [0x3]⟩,
   ⟨[52, 53], [0x3]⟩,
   ⟨[56, 57], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[70, 74], [0x3]⟩,
   ⟨[77, 78], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[81, 82], [0x3]⟩,
   ⟨[88, 89], [0x3]⟩,
   ⟨[96, 99], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[105, 109], [0x3]⟩,
   ⟨[113, 114], [0x3]⟩,
   ⟨[116, 117], [0x3]⟩,
   ⟨[122, 124], [0x3]⟩]

theorem parts47_defended : PartsProofs parts47 :=
  ⟨defense2962, defense1350, defense2145, defense2755, defense433, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response47 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (54 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (54 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) parts47 parts47_defended (by decide +kernel)


end FiveCube.Hard131268Early24
