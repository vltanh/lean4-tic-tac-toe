import FiveCube.Hard131268Early24.Local26
import FiveCube.Hard131268Early24.Positions

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts0 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 44, 39, 49, 28, 37, 47, 36, 46], [0xf, 0x11, 0x60, 0xa4, 0x148]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 89, 95, 80, 85, 97, 82, 83, 88, 99, 79, 87, 78], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[111, 116, 118, 112, 117, 113, 109, 104, 102, 107, 103, 108, 124, 121, 115, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[27, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[55, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts0_defended : PartsProofs parts0 :=
  ⟨defense1427, defense247, defense2145, defense2548, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response0 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (2 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (2 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts0 parts0_defended (by decide +kernel)

def parts1 : List (Part 125) :=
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
   ⟨[53, 103], [0x3]⟩,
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

theorem parts1_defended : PartsProofs parts1 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2939, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (3 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (3 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts1 parts1_defended (by decide +kernel)

def parts2 : List (Part 125) :=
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
   ⟨[55, 80], [0x3]⟩,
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

theorem parts2_defended : PartsProofs parts2 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2940, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response2 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (5 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (5 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts2 parts2_defended (by decide +kernel)

def parts3 : List (Part 125) :=
  [⟨[65, 15, 70, 10, 55, 5, 45, 95, 35, 85, 40, 90, 110, 105, 25, 75, 30, 80], [0x15, 0x2a, 0xc4, 0xc03, 0x1308, 0x3000, 0xc000, 0x10800, 0x14540, 0x20400, 0x28a80, 0x32030]⟩,
   ⟨[21, 11, 101, 61, 121, 71, 46, 51, 76, 111, 86], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[2, 27, 42, 32, 47, 17, 7, 22, 77, 107, 122, 92], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[23, 63, 43, 103, 83, 73, 123, 13, 58, 38, 108, 98, 3, 118], [0x1f, 0x122, 0x282, 0x810, 0x861, 0x1008, 0x1081, 0x2004, 0x2448]⟩,
   ⟨[69, 54, 59, 64, 34, 39, 94, 84, 89, 19], [0xf, 0x30, 0x94, 0x128, 0x1c0, 0x241]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 44], [0x3]⟩,
   ⟨[48, 49], [0x3]⟩,
   ⟨[50, 53], [0x3]⟩,
   ⟨[56, 57], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[72, 74], [0x3]⟩,
   ⟨[78, 79], [0x3]⟩,
   ⟨[93, 99], [0x3]⟩,
   ⟨[81, 82], [0x3]⟩,
   ⟨[87, 88], [0x3]⟩,
   ⟨[96, 97], [0x3]⟩,
   ⟨[102, 104], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[106, 109], [0x3]⟩,
   ⟨[113, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩]

theorem parts3_defended : PartsProofs parts3 :=
  ⟨defense2962, defense1047, defense2145, defense2755, defense789, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response3 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (6 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (6 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts3 parts3_defended (by decide +kernel)

def parts4 : List (Part 125) :=
  [⟨[65, 15, 70, 10, 55, 5, 45, 95, 35, 85, 40, 90, 110, 105, 25, 75, 30, 80], [0x15, 0x2a, 0xc4, 0xc03, 0x1308, 0x3000, 0xc000, 0x10800, 0x14540, 0x20400, 0x28a80, 0x32030]⟩,
   ⟨[71, 56, 61, 51, 11, 111, 121, 6, 116, 21, 26], [0xf, 0x34, 0x160, 0x204, 0x241, 0x290, 0x408]⟩,
   ⟨[2, 47, 92, 32, 82, 122, 117, 107, 27, 22, 17, 77], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[103, 123, 78, 53, 3, 63, 23, 88, 93, 98, 38, 68, 18], [0x3, 0x1d, 0x61, 0x242, 0x384, 0x4a0, 0x828, 0x1050, 0x1900]⟩,
   ⟨[49, 74, 39, 44, 64, 69, 34, 59, 89, 94], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 13], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[42, 43], [0x3]⟩,
   ⟨[46, 48], [0x3]⟩,
   ⟨[50, 54], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[72, 73], [0x3]⟩,
   ⟨[76, 79], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[96, 97], [0x3]⟩,
   ⟨[101, 102], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[106, 109], [0x3]⟩,
   ⟨[113, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩]

theorem parts4_defended : PartsProofs parts4 :=
  ⟨defense2962, defense1370, defense2275, defense2383, defense967, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response4 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (7 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (7 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts4 parts4_defended (by decide +kernel)

def parts5 : List (Part 125) :=
  [⟨[65, 15, 70, 10, 55, 5, 45, 95, 35, 85, 40, 90, 110, 105, 25, 75, 30, 80], [0x15, 0x2a, 0xc4, 0xc03, 0x1308, 0x3000, 0xc000, 0x10800, 0x14540, 0x20400, 0x28a80, 0x32030]⟩,
   ⟨[71, 56, 61, 51, 11, 111, 121, 6, 116, 21, 26], [0xf, 0x34, 0x160, 0x204, 0x241, 0x290, 0x408]⟩,
   ⟨[2, 47, 92, 32, 82, 122, 117, 107, 27, 22, 17, 77], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[103, 123, 78, 53, 3, 63, 23, 88, 93, 98, 38, 68, 18], [0x3, 0x1d, 0x61, 0x242, 0x384, 0x4a0, 0x828, 0x1050, 0x1900]⟩,
   ⟨[49, 74, 39, 44, 64, 69, 34, 59, 89, 94], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[7, 9], [0x3]⟩,
   ⟨[12, 13], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[42, 43], [0x3]⟩,
   ⟨[46, 48], [0x3]⟩,
   ⟨[50, 54], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[72, 73], [0x3]⟩,
   ⟨[76, 79], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[96, 97], [0x3]⟩,
   ⟨[101, 102], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[106, 109], [0x3]⟩,
   ⟨[113, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩]

theorem parts5_defended : PartsProofs parts5 :=
  ⟨defense2962, defense1370, defense2275, defense2383, defense967, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response5 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (8 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (8 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts5 parts5_defended (by decide +kernel)

def parts6 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 48, 36, 37, 49, 39, 47], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 93, 88, 92, 76, 82, 85, 84, 77, 89, 79, 75, 99, 87], [0x7, 0xa0, 0x840, 0xd10, 0x1001, 0x1680, 0x2128, 0x2244, 0x3802]⟩,
   ⟨[107, 108, 106, 113, 111, 112, 118, 116, 102, 122, 103, 121, 110, 104, 124, 115], [0x7, 0x321, 0x44a, 0x894, 0x1038, 0x20a2, 0x2500, 0x4064, 0x4a00, 0x6000, 0x80c0, 0x9000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts6_defended : PartsProofs parts6 :=
  ⟨defense1427, defense77, defense2145, defense2690, defense2934, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response6 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (9 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (9 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts6 parts6_defended (by decide +kernel)

def parts7 : List (Part 125) :=
  [⟨[85, 95, 110, 70, 35, 45, 105, 115, 55, 65, 80, 90, 50, 25, 5, 15, 30, 40], [0x15, 0x2a, 0xc4, 0xc03, 0x1308, 0x3000, 0xc000, 0x10800, 0x14540, 0x20400, 0x28a80, 0x32030]⟩,
   ⟨[51, 61, 56, 71, 101, 121, 11, 6, 21, 26, 86], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[78, 28, 3, 53, 103, 93, 13, 113, 63, 43, 18, 23, 73, 108], [0x1f, 0x21, 0x1c0, 0x620, 0xb10, 0xc44, 0x1108, 0x1800, 0x2090]⟩,
   ⟨[34, 64, 89, 69, 94, 39, 44, 59, 84], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[46, 124], [0x3]⟩,
   ⟨[27, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 42], [0x3]⟩,
   ⟨[48, 49], [0x3]⟩,
   ⟨[52, 54], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[72, 74], [0x3]⟩,
   ⟨[76, 79], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[81, 83], [0x3]⟩,
   ⟨[87, 88], [0x3]⟩,
   ⟨[96, 98], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[107, 109], [0x3]⟩,
   ⟨[111, 114], [0x3]⟩,
   ⟨[116, 118], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩]

theorem parts7_defended : PartsProofs parts7 :=
  ⟨defense2962, defense1339, defense2145, defense2750, defense333, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response7 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (10 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (10 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) parts7 parts7_defended (by decide +kernel)

def parts8 : List (Part 125) :=
  [⟨[6, 16, 21, 19, 7, 8, 17, 23, 5, 15, 12, 13], [0x7, 0x131, 0x24a, 0x300, 0x450, 0x8a0, 0xc00]⟩,
   ⟨[38, 37, 39, 42, 44, 27, 47, 29, 49], [0x7, 0x6a, 0xa0, 0x140, 0x194]⟩,
   ⟨[51, 54, 59, 69, 74, 56, 66, 71, 53, 65, 70, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 115, 105, 111, 114, 106, 118, 123, 124, 109], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0xa10, 0x1090, 0x3020, 0x5804, 0x6008, 0x8920, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[55, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[63, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts8_defended : PartsProofs parts8 :=
  ⟨defense1799, defense223, defense2145, defense2571, defense2929, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response8 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (11 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (11 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts8 parts8_defended (by decide +kernel)

def parts9 : List (Part 125) :=
  [⟨[85, 95, 110, 70, 35, 45, 105, 115, 55, 65, 80, 90, 50, 25, 5, 15, 30, 40], [0x15, 0x2a, 0xc4, 0xc03, 0x1308, 0x3000, 0xc000, 0x10800, 0x14540, 0x20400, 0x28a80, 0x32030]⟩,
   ⟨[51, 61, 56, 71, 101, 121, 11, 6, 21, 26, 86], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[78, 28, 3, 53, 103, 93, 13, 113, 63, 43, 18, 23, 73, 108], [0x1f, 0x21, 0x1c0, 0x620, 0xb10, 0xc44, 0x1108, 0x1800, 0x2090]⟩,
   ⟨[34, 64, 89, 69, 94, 39, 44, 59, 84], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[46, 124], [0x3]⟩,
   ⟨[27, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 42], [0x3]⟩,
   ⟨[48, 49], [0x3]⟩,
   ⟨[52, 54], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[72, 74], [0x3]⟩,
   ⟨[76, 79], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[81, 83], [0x3]⟩,
   ⟨[87, 88], [0x3]⟩,
   ⟨[96, 98], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[107, 109], [0x3]⟩,
   ⟨[111, 114], [0x3]⟩,
   ⟨[116, 118], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩]

theorem parts9_defended : PartsProofs parts9 :=
  ⟨defense2962, defense1339, defense2145, defense2750, defense333, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response9 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (12 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (12 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) parts9 parts9_defended (by decide +kernel)

def parts10 : List (Part 125) :=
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
   ⟨[38, 63], [0x3]⟩,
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
   ⟨[23, 103], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts10_defended : PartsProofs parts10 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2939, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response10 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (13 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (13 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts10 parts10_defended (by decide +kernel)

def parts11 : List (Part 125) :=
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
   ⟨[64, 114], [0x3]⟩,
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

theorem parts11_defended : PartsProofs parts11 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response11 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (14 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (14 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts11 parts11_defended (by decide +kernel)

def parts12 : List (Part 125) :=
  [⟨[55, 35, 65, 85, 45, 105, 115, 95, 70, 110, 30, 40, 80, 90, 25, 5, 50, 10], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[51, 61, 56, 71, 101, 121, 11, 6, 21, 26, 86], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[78, 28, 3, 53, 103, 93, 13, 113, 63, 43, 18, 23, 73, 108], [0x1f, 0x21, 0x1c0, 0x620, 0xb10, 0xc44, 0x1108, 0x1800, 0x2090]⟩,
   ⟨[34, 64, 89, 69, 94, 39, 44, 59, 84], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[46, 124], [0x3]⟩,
   ⟨[27, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 42], [0x3]⟩,
   ⟨[48, 49], [0x3]⟩,
   ⟨[52, 54], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[72, 74], [0x3]⟩,
   ⟨[76, 79], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[81, 83], [0x3]⟩,
   ⟨[87, 88], [0x3]⟩,
   ⟨[96, 98], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[107, 109], [0x3]⟩,
   ⟨[111, 114], [0x3]⟩,
   ⟨[116, 118], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩]

theorem parts12_defended : PartsProofs parts12 :=
  ⟨defense2963, defense1339, defense2145, defense2750, defense333, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response12 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (15 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (15 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) parts12 parts12_defended (by decide +kernel)

def parts13 : List (Part 125) :=
  [⟨[55, 35, 65, 85, 45, 105, 115, 95, 70, 110, 30, 40, 80, 90, 25, 5, 50, 10], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[51, 61, 56, 71, 101, 121, 11, 6, 21, 26, 86], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[78, 28, 3, 53, 103, 93, 13, 113, 63, 43, 18, 23, 73, 108], [0x1f, 0x21, 0x1c0, 0x620, 0xb10, 0xc44, 0x1108, 0x1800, 0x2090]⟩,
   ⟨[34, 64, 89, 69, 94, 39, 44, 59, 84], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[15, 19], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[46, 124], [0x3]⟩,
   ⟨[27, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 42], [0x3]⟩,
   ⟨[48, 49], [0x3]⟩,
   ⟨[52, 54], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[72, 74], [0x3]⟩,
   ⟨[76, 79], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[81, 83], [0x3]⟩,
   ⟨[87, 88], [0x3]⟩,
   ⟨[96, 98], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[107, 109], [0x3]⟩,
   ⟨[111, 114], [0x3]⟩,
   ⟨[116, 118], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩]

theorem parts13_defended : PartsProofs parts13 :=
  ⟨defense2963, defense1339, defense2145, defense2750, defense333, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response13 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (16 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (16 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) parts13 parts13_defended (by decide +kernel)

def parts14 : List (Part 125) :=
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
   ⟨[42, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts14_defended : PartsProofs parts14 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2951, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response14 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (17 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (17 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts14 parts14_defended (by decide +kernel)

def parts15 : List (Part 125) :=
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
   ⟨[43, 68], [0x3]⟩,
   ⟨[44, 119], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 124], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[73, 98], [0x3]⟩]

theorem parts15_defended : PartsProofs parts15 :=
  ⟨defense1427, defense77, defense2145, defense2712, defense2958, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response15 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (18 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (18 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts15 parts15_defended (by decide +kernel)


end FiveCube.Hard131268Early24
