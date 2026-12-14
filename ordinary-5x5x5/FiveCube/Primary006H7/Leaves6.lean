import FiveCube.Primary006H7.Leaves5
import FiveCube.Primary006H7.Positions

namespace FiveCube.Primary006H7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts96 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 35, 37, 40, 41, 29, 45, 47, 26], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[95, 75, 99, 89, 86, 93, 88, 98, 79, 76, 80, 87, 97, 84], [0xe0, 0x302, 0x403, 0x826, 0x858, 0x1085, 0x1800, 0x210c, 0x2400]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts96_defended : PartsProofs parts96 :=
  ⟨defense784, defense548, defense2352, defense3290, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response96 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_124255 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_124255 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts96 parts96_defended (by decide +kernel)

def parts97 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[29, 49, 27, 28, 45, 47, 39, 40, 42, 37], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[95, 75, 99, 89, 86, 93, 88, 98, 79, 76, 80, 87, 97, 84], [0xe0, 0x302, 0x403, 0x826, 0x858, 0x1085, 0x1800, 0x210c, 0x2400]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts97_defended : PartsProofs parts97 :=
  ⟨defense784, defense548, defense2352, defense3290, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response97 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_124485 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_124485 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts97 parts97_defended (by decide +kernel)

def parts98 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[29, 39, 27, 28, 36, 37, 44, 45, 47, 40], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 84, 89, 95, 88, 97, 92, 80, 82, 85, 99, 79, 93, 78], [0x160, 0x182, 0x214, 0x288, 0x429, 0xc06, 0x1400, 0x2800, 0x3011]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts98_defended : PartsProofs parts98 :=
  ⟨defense784, defense548, defense2352, defense3302, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response98 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_124588 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_124588 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts98 parts98_defended (by decide +kernel)

def parts99 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[29, 39, 27, 28, 36, 37, 44, 45, 47, 40], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 84, 89, 95, 88, 97, 92, 80, 82, 85, 99, 79, 93, 78], [0x160, 0x182, 0x214, 0x288, 0x429, 0xc06, 0x1400, 0x2800, 0x3011]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts99_defended : PartsProofs parts99 :=
  ⟨defense784, defense548, defense2352, defense3302, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response99 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_124610 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_124610 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts99 parts99_defended (by decide +kernel)

def parts100 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[29, 39, 27, 28, 36, 37, 44, 45, 47, 40], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 84, 89, 95, 88, 97, 92, 80, 82, 85, 99, 79, 93, 78], [0x160, 0x182, 0x214, 0x288, 0x429, 0xc06, 0x1400, 0x2800, 0x3011]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts100_defended : PartsProofs parts100 :=
  ⟨defense784, defense548, defense2352, defense3302, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response100 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_124633 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_124633 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts100 parts100_defended (by decide +kernel)

def parts101 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 29, 44, 36, 37, 45, 47, 28, 40], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 81, 77, 97, 75, 99, 78, 98, 79, 95, 88, 89, 85], [0x3, 0xd, 0x32, 0x154, 0x2a8, 0x4c0, 0x920, 0x1210, 0x1c00]⟩,
   ⟨[113, 108, 106, 112, 107, 111, 119, 104, 102, 117, 101, 116, 124, 123, 105, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts101_defended : PartsProofs parts101 :=
  ⟨defense784, defense763, defense2352, defense2491, defense3563, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response101 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_124638 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_124638 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts101 parts101_defended (by decide +kernel)

def parts102 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 29, 44, 36, 37, 45, 47, 28, 40], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 81, 77, 97, 75, 99, 78, 98, 79, 95, 88, 89, 85], [0x3, 0xd, 0x32, 0x154, 0x2a8, 0x4c0, 0x920, 0x1210, 0x1c00]⟩,
   ⟨[113, 108, 106, 112, 107, 111, 119, 104, 102, 117, 101, 116, 124, 123, 105, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts102_defended : PartsProofs parts102 :=
  ⟨defense784, defense763, defense2352, defense2491, defense3563, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response102 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_124641 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_124641 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts102 parts102_defended (by decide +kernel)

def parts103 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 47, 28], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 87, 81, 75, 93, 79, 77, 97, 89, 84, 82, 85, 98], [0x1f, 0x68, 0x321, 0x4c2, 0x604, 0x808, 0x902, 0x1010, 0x1081]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 78], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts103_defended : PartsProofs parts103 :=
  ⟨defense784, defense548, defense2352, defense2986, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response103 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_124717 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_124717 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts103 parts103_defended (by decide +kernel)

def parts104 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 41, 29, 45, 47, 28], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 84, 80, 75, 78, 95, 96, 83, 99, 93, 89, 77, 82, 85], [0x160, 0x290, 0x308, 0x503, 0x819, 0x1086, 0x1800, 0x202c, 0x2400]⟩,
   ⟨[113, 108, 106, 112, 107, 111, 119, 104, 102, 117, 101, 116, 124, 123, 105, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 98], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts104_defended : PartsProofs parts104 :=
  ⟨defense784, defense548, defense2352, defense3304, defense3563, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response104 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_125392 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_125392 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts104 parts104_defended (by decide +kernel)

def parts105 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 47, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 79, 88, 87, 85, 93, 78, 75, 83, 97, 95, 96, 82, 80], [0x3, 0x1d, 0xa8, 0xc2, 0x164, 0xe00, 0x1208, 0x2490, 0x3100]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts105_defended : PartsProofs parts105 :=
  ⟨defense784, defense548, defense2352, defense3190, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response105 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_125579 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_125579 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts105 parts105_defended (by decide +kernel)

def parts106 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 29, 44, 36, 37, 45, 47, 28, 40], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 98, 89, 87, 85, 99, 95, 79, 82, 81, 80, 77, 75], [0x3, 0x1d, 0x62, 0xa4, 0x700, 0x908, 0x1228, 0x1450, 0x1880]⟩,
   ⟨[104, 101, 117, 119, 107, 106, 112, 122, 124, 121, 108, 115, 118, 105, 110, 113], [0x3, 0xd4, 0x109, 0x222, 0x380, 0x441, 0x1160, 0x180c, 0x2430, 0x6800, 0x9400, 0xc040]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts106_defended : PartsProofs parts106 :=
  ⟨defense784, defense763, defense2352, defense2599, defense3556, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response106 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_138413 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_138413 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts106 parts106_defended (by decide +kernel)

def parts107 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 36, 37, 45, 46, 29, 40, 42, 26], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[94, 79, 89, 77, 85, 80, 95, 82, 97, 75, 87, 83, 98], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[106, 111, 113, 118, 107, 108, 109, 123, 112, 124, 116, 119, 122, 105, 101, 103, 110], [0x309, 0x520, 0xa40, 0xc08, 0x1110, 0x1280, 0x2071, 0x4403, 0x80ac, 0xc000, 0x10106, 0x12000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[74, 99], [0x3]⟩]

theorem parts107_defended : PartsProofs parts107 :=
  ⟨defense784, defense548, defense2352, defense2700, defense3587, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response107 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_142784 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_142784 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts107 parts107_defended (by decide +kernel)

def parts108 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 46, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[50, 51, 56, 66, 71, 55, 65, 70, 53, 69, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 79, 97, 95, 98, 87, 81, 82, 77, 80, 85, 78, 88], [0x3, 0x1d, 0x61, 0x1a4, 0x2c0, 0x608, 0x902, 0x1420, 0x1810]⟩,
   ⟨[103, 113, 118, 123, 108, 101, 107, 122, 112, 109, 114, 119, 106, 110, 115, 124, 116], [0x1f, 0x21, 0x1c0, 0x1250, 0x2502, 0x6000, 0x8088, 0x8e00, 0x9104, 0x10110, 0x11020, 0x14804]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩]

theorem parts108_defended : PartsProofs parts108 :=
  ⟨defense784, defense548, defense2352, defense2591, defense3579, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response108 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_147023 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_147023 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts108 parts108_defended (by decide +kernel)

def parts109 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 47, 28], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[97, 95, 81, 82, 80, 75, 87, 77, 85, 99, 98, 79, 88], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[111, 112, 114, 113, 110, 124, 122, 108, 109, 107, 105, 116, 101, 119, 118, 102, 100], [0x1f, 0x60, 0x780, 0x882, 0x1801, 0x2124, 0x4088, 0x6800, 0x8242, 0x10410, 0x14022, 0x19000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts109_defended : PartsProofs parts109 :=
  ⟨defense784, defense548, defense2352, defense2969, defense3583, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response109 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_149878 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_149878 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts109 parts109_defended (by decide +kernel)

def parts110 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 47, 28], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[97, 95, 81, 82, 80, 75, 87, 77, 85, 99, 98, 79, 88], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[111, 112, 114, 113, 110, 124, 122, 108, 109, 107, 105, 116, 101, 119, 118, 102, 100], [0x1f, 0x60, 0x780, 0x882, 0x1801, 0x2124, 0x4088, 0x6800, 0x8242, 0x10410, 0x14022, 0x19000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts110_defended : PartsProofs parts110 :=
  ⟨defense784, defense548, defense2352, defense2969, defense3583, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response110 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_149901 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_149901 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts110 parts110_defended (by decide +kernel)

def parts111 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 53, 68, 58, 73, 66, 56, 71, 54, 55, 70, 69], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 99, 89, 87, 93, 80, 82, 83, 95, 85, 97, 88], [0x3, 0xd, 0x36, 0x1c0, 0x642, 0x890, 0xa04, 0x1120, 0x1418]⟩,
   ⟨[112, 124, 111, 114, 121, 109, 107, 110, 105, 116, 117, 108, 101, 102, 123, 115, 103], [0x3, 0x2a, 0x8d, 0x960, 0xa01, 0x1214, 0x2441, 0x4012, 0x8180, 0x8600, 0x13000, 0x14800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[65, 90], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts111_defended : PartsProofs parts111 :=
  ⟨defense784, defense548, defense2352, defense2508, defense3569, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response111 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_151996 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_151996 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts111 parts111_defended (by decide +kernel)


end FiveCube.Primary006H7
