import FiveCube.Hard131268Early24.Leaves4
import FiveCube.Hard131268Early24.Positions

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts80 : List (Part 125) :=
  [⟨[55, 35, 65, 85, 45, 5, 15, 95, 70, 10, 30, 40, 80, 90, 25, 105, 50, 110], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[11, 61, 111, 86, 6, 21, 101, 51, 76, 71, 121], [0xf, 0x31, 0x62, 0x1c0, 0x282, 0x444, 0x620]⟩,
   ⟨[2, 27, 42, 32, 47, 17, 7, 22, 77, 107, 122, 92], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[23, 3, 123, 73, 103, 28, 113, 58, 38, 63, 18, 98, 83, 118], [0x32, 0x288, 0x340, 0x403, 0x80d, 0x1211, 0x1800, 0x2054, 0x2400]⟩,
   ⟨[84, 94, 119, 59, 34, 14, 69, 49, 64, 39], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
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
   ⟨[106, 109], [0x3]⟩,
   ⟨[112, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩]

theorem parts80_defended : PartsProofs parts80 :=
  ⟨defense2963, defense1350, defense2145, defense2763, defense433, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response80 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (89 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (89 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts80 parts80_defended (by decide +kernel)

def parts81 : List (Part 125) :=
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
   ⟨[42, 117], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts81_defended : PartsProofs parts81 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2940, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response81 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (92 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (92 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts81 parts81_defended (by decide +kernel)

def parts82 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[26, 27, 29, 37, 47, 39, 49, 42, 44, 35, 45], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 87, 81, 82, 88, 86, 83, 99, 79, 97, 78], [0x65, 0x9a, 0x10c, 0x303, 0x414, 0x500, 0x8a0, 0xa00]⟩,
   ⟨[108, 107, 105, 109, 106, 103, 102, 118, 115, 119, 116, 123, 110, 114, 112, 122, 121], [0x1f, 0x60, 0x780, 0x8a1, 0x1104, 0x2208, 0x4090, 0x4401, 0x7000, 0xc042, 0x10410, 0x18800]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[30, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[98, 124], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts82_defended : PartsProofs parts82 :=
  ⟨defense1266, defense1169, defense2145, defense2246, defense2952, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response82 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (93 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (90 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (93 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (90 : Fin 125)) parts82 parts82_defended (by decide +kernel)

def parts83 : List (Part 125) :=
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
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts83_defended : PartsProofs parts83 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2940, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response83 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (94 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (94 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts83 parts83_defended (by decide +kernel)

def parts84 : List (Part 125) :=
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
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts84_defended : PartsProofs parts84 :=
  ⟨defense1169, defense77, defense2145, defense2612, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response84 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (95 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (95 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts84 parts84_defended (by decide +kernel)

def parts85 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[53, 54, 59, 69, 74, 58, 68, 73, 51, 65, 70, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 115, 105, 111, 114, 106, 118, 123, 124, 109], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0xa10, 0x1090, 0x3020, 0x5804, 0x6008, 0x8920, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[55, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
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
   ⟨[71, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts85_defended : PartsProofs parts85 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2929, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response85 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (96 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (96 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts85 parts85_defended (by decide +kernel)

def parts86 : List (Part 125) :=
  [⟨[55, 35, 65, 85, 45, 5, 15, 95, 70, 10, 30, 40, 80, 90, 25, 105, 50, 110], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[11, 61, 111, 86, 6, 21, 101, 51, 76, 71, 121], [0xf, 0x31, 0x62, 0x1c0, 0x282, 0x444, 0x620]⟩,
   ⟨[2, 27, 42, 32, 47, 17, 7, 22, 77, 107, 122, 92], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[23, 3, 123, 73, 103, 28, 113, 58, 38, 63, 18, 98, 83, 118], [0x32, 0x288, 0x340, 0x403, 0x80d, 0x1211, 0x1800, 0x2054, 0x2400]⟩,
   ⟨[84, 94, 119, 59, 34, 14, 69, 49, 64, 39], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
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
   ⟨[87, 93], [0x3]⟩,
   ⟨[81, 82], [0x3]⟩,
   ⟨[88, 89], [0x3]⟩,
   ⟨[96, 99], [0x3]⟩,
   ⟨[102, 104], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[106, 109], [0x3]⟩,
   ⟨[112, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩]

theorem parts86_defended : PartsProofs parts86 :=
  ⟨defense2963, defense1350, defense2145, defense2763, defense433, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response86 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (97 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (97 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts86 parts86_defended (by decide +kernel)

def parts87 : List (Part 125) :=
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
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts87_defended : PartsProofs parts87 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response87 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (98 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (98 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts87 parts87_defended (by decide +kernel)

def parts88 : List (Part 125) :=
  [⟨[55, 35, 65, 85, 45, 5, 15, 95, 70, 10, 30, 40, 80, 90, 25, 105, 50, 110], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[11, 61, 111, 86, 6, 21, 101, 51, 76, 71, 121], [0xf, 0x31, 0x62, 0x1c0, 0x282, 0x444, 0x620]⟩,
   ⟨[2, 27, 42, 32, 47, 17, 7, 22, 77, 107, 122, 92], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[23, 3, 123, 73, 103, 28, 113, 58, 38, 63, 18, 98, 83, 118], [0x32, 0x288, 0x340, 0x403, 0x80d, 0x1211, 0x1800, 0x2054, 0x2400]⟩,
   ⟨[84, 94, 119, 59, 34, 14, 69, 49, 64, 39], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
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
   ⟨[87, 93], [0x3]⟩,
   ⟨[81, 82], [0x3]⟩,
   ⟨[88, 89], [0x3]⟩,
   ⟨[96, 97], [0x3]⟩,
   ⟨[102, 104], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[106, 109], [0x3]⟩,
   ⟨[112, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩]

theorem parts88_defended : PartsProofs parts88 :=
  ⟨defense2963, defense1350, defense2145, defense2763, defense433, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response88 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (99 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (99 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts88 parts88_defended (by decide +kernel)

def parts89 : List (Part 125) :=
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
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts89_defended : PartsProofs parts89 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response89 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (101 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (101 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts89 parts89_defended (by decide +kernel)

def parts90 : List (Part 125) :=
  [⟨[11, 13, 19, 6, 8, 16, 18, 12, 10, 7, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 89, 95, 80, 85, 97, 82, 83, 88, 99, 79, 87, 78], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[105, 107, 108, 109, 106, 115, 112, 111, 113, 114, 122, 116, 101, 103, 119, 118, 124], [0x1f, 0x21, 0x3c0, 0x442, 0x844, 0x1890, 0x3000, 0xa104, 0xc820, 0x10400, 0x14208, 0x18050]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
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

theorem parts90_defended : PartsProofs parts90 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2951, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response90 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (102 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (102 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts90 parts90_defended (by decide +kernel)

def parts91 : List (Part 125) :=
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
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts91_defended : PartsProofs parts91 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2939, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response91 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (103 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (103 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts91 parts91_defended (by decide +kernel)

def parts92 : List (Part 125) :=
  [⟨[11, 13, 19, 6, 8, 16, 18, 12, 10, 7, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 89, 95, 80, 85, 97, 82, 83, 88, 99, 79, 87, 78], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[105, 106, 107, 108, 109, 115, 111, 113, 114, 112, 116, 102, 122, 103, 119, 118, 124], [0x1f, 0x21, 0x3c0, 0x442, 0x608, 0x1a04, 0x2800, 0xa088, 0xc420, 0x11000, 0x14110, 0x18202]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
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

theorem parts92_defended : PartsProofs parts92 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2950, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response92 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (104 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (104 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts92 parts92_defended (by decide +kernel)

def parts93 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[26, 27, 29, 37, 47, 39, 49, 42, 44, 35, 45], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 87, 81, 82, 88, 86, 83, 99, 79, 97, 78], [0x65, 0x9a, 0x10c, 0x303, 0x414, 0x500, 0x8a0, 0xa00]⟩,
   ⟨[107, 111, 118, 108, 116, 106, 119, 123, 114, 122, 109, 121, 112, 103, 115, 102, 110], [0x429, 0x540, 0x832, 0xa80, 0x1018, 0x1024, 0x208c, 0x4054, 0x9201, 0xa000, 0x11102, 0x14000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[30, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[98, 124], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts93_defended : PartsProofs parts93 :=
  ⟨defense1266, defense1169, defense2145, defense2246, defense2961, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response93 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (105 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (90 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (105 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (90 : Fin 125)) parts93 parts93_defended (by decide +kernel)

def parts94 : List (Part 125) :=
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
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 98], [0x3]⟩]

theorem parts94_defended : PartsProofs parts94 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response94 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (106 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (106 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts94 parts94_defended (by decide +kernel)

def parts95 : List (Part 125) :=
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
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts95_defended : PartsProofs parts95 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2940, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response95 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (107 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (107 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts95 parts95_defended (by decide +kernel)


end FiveCube.Hard131268Early24
