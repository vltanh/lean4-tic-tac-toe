import FiveCube.Hard131268Early24.Leaves5
import FiveCube.Hard131268Early24.Positions

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts96 : List (Part 125) :=
  [⟨[55, 35, 65, 85, 45, 105, 115, 95, 70, 110, 30, 40, 80, 90, 25, 5, 50, 10], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[51, 61, 56, 71, 101, 121, 11, 6, 21, 26, 86], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[3, 53, 28, 103, 78, 23, 73, 63, 43, 13, 18, 68, 113, 93], [0x1f, 0x60, 0x1a8, 0x621, 0x8c2, 0x1008, 0x1280, 0x2010, 0x2d00]⟩,
   ⟨[34, 64, 89, 69, 94, 39, 44, 59, 84], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[46, 124], [0x3]⟩,
   ⟨[27, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 42], [0x3]⟩,
   ⟨[48, 49], [0x3]⟩,
   ⟨[52, 54], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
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

theorem parts96_defended : PartsProofs parts96 :=
  ⟨defense2963, defense1339, defense2145, defense2751, defense333, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response96 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (108 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (108 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) parts96 parts96_defended (by decide +kernel)

def parts97 : List (Part 125) :=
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
   ⟨[9, 34], [0x3]⟩,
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

theorem parts97_defended : PartsProofs parts97 :=
  ⟨defense1427, defense77, defense2145, defense2690, defense2934, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response97 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (109 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (109 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts97 parts97_defended (by decide +kernel)

def parts98 : List (Part 125) :=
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

theorem parts98_defended : PartsProofs parts98 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2960, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response98 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (110 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (110 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts98 parts98_defended (by decide +kernel)

def parts99 : List (Part 125) :=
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
   ⟨[23, 48], [0x3]⟩]

theorem parts99_defended : PartsProofs parts99 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2960, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response99 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (111 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (111 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts99 parts99_defended (by decide +kernel)

def parts100 : List (Part 125) :=
  [⟨[55, 35, 65, 85, 45, 105, 115, 95, 70, 110, 30, 40, 80, 90, 25, 5, 50, 10], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[51, 61, 56, 71, 101, 121, 11, 6, 21, 26, 86], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[78, 28, 3, 53, 103, 93, 13, 113, 63, 43, 18, 23, 73, 108], [0x1f, 0x21, 0x1c0, 0x620, 0xb10, 0xc44, 0x1108, 0x1800, 0x2090]⟩,
   ⟨[34, 64, 89, 69, 94, 39, 44, 59, 84], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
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
   ⟨[106, 118], [0x3]⟩,
   ⟨[107, 109], [0x3]⟩,
   ⟨[111, 114], [0x3]⟩,
   ⟨[116, 119], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩]

theorem parts100_defended : PartsProofs parts100 :=
  ⟨defense2963, defense1339, defense2145, defense2750, defense333, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response100 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (112 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (112 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) parts100 parts100_defended (by decide +kernel)

def parts101 : List (Part 125) :=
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
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 124], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts101_defended : PartsProofs parts101 :=
  ⟨defense1266, defense1169, defense2145, defense2246, defense2952, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response101 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (113 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (90 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (113 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (90 : Fin 125)) parts101 parts101_defended (by decide +kernel)

def parts102 : List (Part 125) :=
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

theorem parts102_defended : PartsProofs parts102 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response102 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (114 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (114 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts102 parts102_defended (by decide +kernel)

def parts103 : List (Part 125) :=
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
   ⟨[40, 65], [0x3]⟩,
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

theorem parts103_defended : PartsProofs parts103 :=
  ⟨defense1427, defense1169, defense2145, defense1469, defense2935, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response103 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (115 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (115 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (80 : Fin 125)) parts103 parts103_defended (by decide +kernel)

def parts104 : List (Part 125) :=
  [⟨[55, 35, 65, 85, 45, 105, 115, 95, 70, 110, 30, 40, 80, 90, 25, 5, 50, 10], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[51, 61, 56, 71, 101, 121, 11, 6, 21, 26, 86], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[78, 28, 3, 53, 103, 93, 13, 113, 63, 43, 18, 23, 73, 108], [0x1f, 0x21, 0x1c0, 0x620, 0xb10, 0xc44, 0x1108, 0x1800, 0x2090]⟩,
   ⟨[34, 64, 89, 69, 94, 39, 44, 59, 84], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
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
   ⟨[118, 119], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩]

theorem parts104_defended : PartsProofs parts104 :=
  ⟨defense2963, defense1339, defense2145, defense2750, defense333, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response104 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (116 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (116 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) parts104 parts104_defended (by decide +kernel)

def parts105 : List (Part 125) :=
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

theorem parts105_defended : PartsProofs parts105 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2940, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response105 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (117 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (117 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts105 parts105_defended (by decide +kernel)

def parts106 : List (Part 125) :=
  [⟨[55, 35, 65, 85, 45, 105, 115, 95, 70, 110, 30, 40, 80, 90, 25, 5, 50, 10], [0x190, 0x260, 0x1800, 0x2400, 0x2844, 0x3088, 0x4c12, 0x9421, 0x10105, 0x14000, 0x2020a, 0x28000]⟩,
   ⟨[51, 61, 56, 71, 101, 121, 11, 6, 21, 26, 86], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[78, 28, 3, 53, 103, 93, 13, 113, 63, 43, 18, 23, 73, 108], [0x1f, 0x21, 0x1c0, 0x620, 0xb10, 0xc44, 0x1108, 0x1800, 0x2090]⟩,
   ⟨[34, 64, 89, 69, 94, 39, 44, 59, 84], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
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
   ⟨[116, 119], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩]

theorem parts106_defended : PartsProofs parts106 :=
  ⟨defense2963, defense1339, defense2145, defense2750, defense333, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response106 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (118 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (118 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (104 : Fin 125)) parts106 parts106_defended (by decide +kernel)

def parts107 : List (Part 125) :=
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
   ⟨[41, 67], [0x3]⟩,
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

theorem parts107_defended : PartsProofs parts107 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response107 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (119 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (119 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts107 parts107_defended (by decide +kernel)

def parts108 : List (Part 125) :=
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
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts108_defended : PartsProofs parts108 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2929, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response108 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (121 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (121 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts108 parts108_defended (by decide +kernel)

def parts109 : List (Part 125) :=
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
   ⟨[46, 98], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts109_defended : PartsProofs parts109 :=
  ⟨defense1427, defense77, defense2145, defense2571, defense2945, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response109 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (122 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (122 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts109 parts109_defended (by decide +kernel)

def parts110 : List (Part 125) :=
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
   ⟨[23, 48], [0x3]⟩]

theorem parts110_defended : PartsProofs parts110 :=
  ⟨defense1427, defense77, defense2145, defense2548, defense2939, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response110 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (123 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (123 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts110 parts110_defended (by decide +kernel)

def parts111 : List (Part 125) :=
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
   ⟨[46, 98], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts111_defended : PartsProofs parts111 :=
  ⟨defense1427, defense77, defense2145, defense2712, defense2958, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response111 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x0 (124 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o0 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x0 (124 : Fin 125)) (TicTacToe.Bitboard.put base_o0 (40 : Fin 125)) parts111 parts111_defended (by decide +kernel)


end FiveCube.Hard131268Early24
