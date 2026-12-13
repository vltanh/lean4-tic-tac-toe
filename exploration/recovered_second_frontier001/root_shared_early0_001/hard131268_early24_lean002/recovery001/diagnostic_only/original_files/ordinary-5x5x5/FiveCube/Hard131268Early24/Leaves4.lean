import FiveCube.Hard131268Early24.Leaves3
import FiveCube.Hard131268Early24.Positions

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts64 : List (Part 125) :=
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
   ⟨[98, 123], [0x3]⟩]

theorem parts64_defended : PartsProofs parts64 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response64 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (73 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (73 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts64 parts64_defended (by decide +kernel)

def parts65 : List (Part 125) :=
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

theorem parts65_defended : PartsProofs parts65 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response65 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (74 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (74 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts65 parts65_defended (by decide +kernel)

def parts66 : List (Part 125) :=
  [⟨[16, 17, 14, 6, 7, 11, 12, 18, 15, 8, 10], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[27, 37, 32, 42, 29, 28, 49, 48, 36, 44], [0xf, 0x31, 0xc0, 0x102, 0x250]⟩,
   ⟨[51, 54, 59, 69, 74, 56, 66, 71, 53, 65, 70, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[118, 112, 113, 114, 108, 109, 106, 124, 122, 111, 123, 116, 102, 115, 105, 104], [0xc3, 0x20e, 0x415, 0x580, 0xa40, 0x1102, 0x2801, 0x4070, 0x6000, 0x80a8, 0x8812, 0x9000]⟩,
   ⟨[25, 50], [0x3]⟩,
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

theorem parts66_defended : PartsProofs parts66 :=
  ⟨defense1427, defense827, defense2145, defense2612, defense2939, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response66 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (75 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (75 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts66 parts66_defended (by decide +kernel)

def parts67 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 48, 36, 37, 49, 39, 47], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[111, 116, 118, 112, 117, 113, 109, 104, 102, 107, 103, 108, 124, 121, 115, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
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

theorem parts67_defended : PartsProofs parts67 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response67 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (76 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (76 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts67 parts67_defended (by decide +kernel)

def parts68 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 44, 39, 49, 28, 37, 47, 36, 46], [0xf, 0x11, 0x60, 0xa4, 0x148]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 89, 95, 80, 85, 97, 82, 83, 88, 99, 79, 87, 78], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[111, 116, 118, 112, 117, 113, 109, 104, 102, 107, 103, 108, 124, 121, 115, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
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

theorem parts68_defended : PartsProofs parts68 :=
  ⟨defense1427, defense247, defense2145, defense2548, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response68 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (77 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (77 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts68 parts68_defended (by decide +kernel)

def parts69 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 48, 36, 37, 49, 39, 47], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 59, 69, 74, 56, 66, 71, 53, 65, 70, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[81, 87, 82, 84, 77, 79, 89, 94, 75, 99, 93, 85, 97, 88], [0xd, 0x130, 0x2e8, 0x703, 0x900, 0x1016, 0x1200, 0x2400, 0x2842]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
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
   ⟨[98, 124], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts69_defended : PartsProofs parts69 :=
  ⟨defense1427, defense77, defense2145, defense2712, defense2958, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response69 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (78 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (78 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts69 parts69_defended (by decide +kernel)

def parts70 : List (Part 125) :=
  [⟨[55, 85, 65, 35, 95, 105, 115, 45, 70, 110, 80, 90, 30, 40, 75, 5, 50, 10], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[61, 56, 51, 71, 11, 106, 121, 101, 16, 26, 21], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[103, 43, 78, 3, 113, 88, 38, 118, 18, 8, 63, 23, 53, 98], [0x91, 0x182, 0x470, 0xb08, 0xc03, 0x100d, 0x1400, 0x2024, 0x2800]⟩,
   ⟨[39, 14, 64, 89, 69, 94, 34, 59, 84, 29], [0xf, 0x30, 0x94, 0x128, 0x1c0, 0x241]⟩,
   ⟨[6, 9], [0x3]⟩,
   ⟨[12, 13], [0x3]⟩,
   ⟨[15, 19], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 44], [0x3]⟩,
   ⟨[48, 49], [0x3]⟩,
   ⟨[52, 54], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[73, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[81, 93], [0x3]⟩,
   ⟨[82, 83], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[96, 99], [0x3]⟩,
   ⟨[112, 124], [0x3]⟩,
   ⟨[108, 109], [0x3]⟩,
   ⟨[111, 114], [0x3]⟩,
   ⟨[116, 117], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩]

theorem parts70_defended : PartsProofs parts70 :=
  ⟨defense2963, defense1272, defense2145, defense2808, defense789, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response70 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (79 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (79 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) parts70 parts70_defended (by decide +kernel)

def parts71 : List (Part 125) :=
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

theorem parts71_defended : PartsProofs parts71 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2940, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response71 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (80 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (80 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts71 parts71_defended (by decide +kernel)

def parts72 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 15, 18, 10, 8], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 97, 79, 78, 77, 89, 88, 83, 82, 99, 95, 87, 80], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[118, 117, 107, 106, 113, 108, 123, 109, 112, 124, 116, 121, 114, 103, 115, 105, 102], [0x309, 0x520, 0xa40, 0xc08, 0x1110, 0x1280, 0x2071, 0x4403, 0x80ac, 0xc000, 0x10106, 0x12000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 84], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts72_defended : PartsProofs parts72 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2960, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response72 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (81 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (81 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts72 parts72_defended (by decide +kernel)

def parts73 : List (Part 125) :=
  [⟨[65, 115, 70, 110, 55, 105, 45, 95, 35, 85, 40, 90, 10, 5, 25, 75, 30, 80], [0x15, 0x2a, 0xc4, 0xc03, 0x1308, 0x3000, 0xc000, 0x10800, 0x14540, 0x20400, 0x28a80, 0x32030]⟩,
   ⟨[71, 56, 61, 51, 11, 111, 121, 6, 116, 21, 26], [0xf, 0x34, 0x160, 0x204, 0x241, 0x290, 0x408]⟩,
   ⟨[2, 27, 42, 32, 47, 17, 7, 22, 77, 107, 122, 92], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[103, 123, 78, 53, 3, 63, 23, 88, 93, 98, 38, 68, 18], [0x3, 0x1d, 0x61, 0x242, 0x384, 0x4a0, 0x828, 0x1050, 0x1900]⟩,
   ⟨[49, 74, 39, 44, 64, 69, 34, 59, 89, 94], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 13], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 43], [0x3]⟩,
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
   ⟨[117, 118], [0x3]⟩]

theorem parts73_defended : PartsProofs parts73 :=
  ⟨defense2962, defense1370, defense2145, defense2383, defense967, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response73 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (82 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (82 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts73 parts73_defended (by decide +kernel)

def parts74 : List (Part 125) :=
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
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 98], [0x3]⟩]

theorem parts74_defended : PartsProofs parts74 :=
  ⟨defense1427, defense77, defense2145, defense2712, defense2958, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response74 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (83 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (83 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts74 parts74_defended (by decide +kernel)

def parts75 : List (Part 125) :=
  [⟨[65, 115, 70, 110, 55, 105, 45, 95, 35, 85, 40, 90, 10, 5, 25, 75, 30, 80], [0x15, 0x2a, 0xc4, 0xc03, 0x1308, 0x3000, 0xc000, 0x10800, 0x14540, 0x20400, 0x28a80, 0x32030]⟩,
   ⟨[71, 56, 61, 51, 11, 111, 121, 6, 116, 21, 26], [0xf, 0x34, 0x160, 0x204, 0x241, 0x290, 0x408]⟩,
   ⟨[2, 27, 42, 32, 47, 17, 7, 22, 77, 107, 122, 92], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[103, 123, 78, 53, 3, 63, 23, 88, 93, 98, 38, 68, 18], [0x3, 0x1d, 0x61, 0x242, 0x384, 0x4a0, 0x828, 0x1050, 0x1900]⟩,
   ⟨[49, 74, 39, 44, 64, 69, 34, 59, 89, 94], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 13], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 43], [0x3]⟩,
   ⟨[46, 48], [0x3]⟩,
   ⟨[50, 54], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[72, 73], [0x3]⟩,
   ⟨[76, 79], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[82, 83], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[96, 97], [0x3]⟩,
   ⟨[101, 102], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[106, 109], [0x3]⟩,
   ⟨[113, 114], [0x3]⟩,
   ⟨[117, 118], [0x3]⟩]

theorem parts75_defended : PartsProofs parts75 :=
  ⟨defense2962, defense1370, defense2145, defense2383, defense967, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response75 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (84 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (84 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts75 parts75_defended (by decide +kernel)

def parts76 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 15, 18, 10, 8], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 97, 79, 78, 77, 89, 88, 83, 82, 99, 95, 87, 80], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[118, 117, 107, 106, 113, 108, 123, 109, 112, 124, 116, 121, 114, 103, 115, 105, 102], [0x309, 0x520, 0xa40, 0xc08, 0x1110, 0x1280, 0x2071, 0x4403, 0x80ac, 0xc000, 0x10106, 0x12000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 84], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts76_defended : PartsProofs parts76 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2960, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response76 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (85 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (85 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts76 parts76_defended (by decide +kernel)

def parts77 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 15, 18, 10, 8], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 36, 28, 27, 39, 29, 37], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 50, 58, 73, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 97, 79, 78, 77, 89, 88, 83, 82, 99, 95, 87, 80], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[118, 117, 107, 106, 113, 108, 123, 109, 112, 124, 116, 121, 114, 103, 115, 105, 102], [0x309, 0x520, 0xa40, 0xc08, 0x1110, 0x1280, 0x2071, 0x4403, 0x80ac, 0xc000, 0x10106, 0x12000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 84], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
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
   ⟨[23, 48], [0x3]⟩]

theorem parts77_defended : PartsProofs parts77 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2960, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response77 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (86 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (86 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts77 parts77_defended (by decide +kernel)

def parts78 : List (Part 125) :=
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
   ⟨[88, 89], [0x3]⟩,
   ⟨[96, 97], [0x3]⟩,
   ⟨[102, 104], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[106, 109], [0x3]⟩,
   ⟨[112, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩]

theorem parts78_defended : PartsProofs parts78 :=
  ⟨defense2963, defense1350, defense2145, defense2763, defense433, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response78 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (87 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (87 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts78 parts78_defended (by decide +kernel)

def parts79 : List (Part 125) :=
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
   ⟨[87, 89], [0x3]⟩,
   ⟨[96, 97], [0x3]⟩,
   ⟨[102, 104], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[106, 109], [0x3]⟩,
   ⟨[112, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩]

theorem parts79_defended : PartsProofs parts79 :=
  ⟨defense2963, defense1350, defense2145, defense2763, defense433, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response79 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (88 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (88 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (124 : Fin 125)) parts79 parts79_defended (by decide +kernel)


end FiveCube.Hard131268Early24
