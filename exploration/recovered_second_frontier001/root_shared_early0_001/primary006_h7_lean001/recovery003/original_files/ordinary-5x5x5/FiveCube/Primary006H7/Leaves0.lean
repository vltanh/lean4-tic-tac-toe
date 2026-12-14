import FiveCube.Primary006H7.Local32
import FiveCube.Primary006H7.Positions

namespace FiveCube.Primary006H7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts0 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[9, 59, 7, 8, 55, 57, 84, 105, 106, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 65, 90, 115, 40, 16, 68, 93, 67, 94, 119, 44, 117, 42], [0x1f, 0x21, 0xc0, 0x142, 0x581, 0xe00, 0x1408, 0x2810, 0x3100]⟩,
   ⟨[24, 20, 72, 96, 48, 99, 74, 95, 122, 123, 73, 45, 121, 47, 71, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 21], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 80], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts0_defended : PartsProofs parts0 :=
  ⟨defense784, defense548, defense2352, defense3260, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response0 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_654 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_654 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts0 parts0_defended (by decide +kernel)

def parts1 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[9, 59, 7, 8, 55, 57, 84, 105, 106, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 65, 90, 115, 40, 16, 68, 93, 67, 94, 119, 44, 117, 42], [0x1f, 0x21, 0xc0, 0x142, 0x581, 0xe00, 0x1408, 0x2810, 0x3100]⟩,
   ⟨[24, 20, 72, 96, 48, 99, 74, 95, 122, 123, 73, 45, 121, 47, 71, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 18], [0x3]⟩,
   ⟨[11, 21], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 80], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts1_defended : PartsProofs parts1 :=
  ⟨defense784, defense548, defense2352, defense3260, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_660 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_660 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts1 parts1_defended (by decide +kernel)

def parts2 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[9, 59, 7, 8, 55, 57, 84, 105, 106, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 65, 90, 115, 40, 16, 68, 93, 67, 94, 119, 44, 117, 42], [0x1f, 0x21, 0xc0, 0x142, 0x581, 0xe00, 0x1408, 0x2810, 0x3100]⟩,
   ⟨[24, 20, 72, 96, 48, 99, 74, 95, 122, 123, 73, 45, 121, 47, 71, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 21], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 80], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts2_defended : PartsProofs parts2 :=
  ⟨defense784, defense548, defense2352, defense3260, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response2 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_679 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_679 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts2 parts2_defended (by decide +kernel)

def parts3 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 109, 9, 84, 56, 57, 105, 107, 8, 80], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 118, 69, 67, 65, 119, 115, 19, 42, 41, 40, 17, 15], [0x3, 0x1d, 0x62, 0xa4, 0x700, 0x908, 0x1228, 0x1450, 0x1880]⟩,
   ⟨[24, 21, 97, 99, 47, 46, 72, 122, 124, 121, 48, 95, 98, 45, 70, 73], [0x3, 0xd4, 0x109, 0x222, 0x380, 0x441, 0x1160, 0x180c, 0x2430, 0x6800, 0x9400, 0xc040]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts3_defended : PartsProofs parts3 :=
  ⟨defense784, defense763, defense2352, defense2599, defense3556, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response3 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_1328 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_1328 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts3 parts3_defended (by decide +kernel)

def parts4 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 109, 56, 57, 105, 106, 9, 80, 82, 6], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[94, 19, 69, 17, 65, 40, 115, 42, 117, 15, 67, 43, 118], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[46, 71, 73, 98, 47, 48, 49, 123, 72, 124, 96, 99, 122, 45, 21, 23, 70], [0x309, 0x520, 0xa40, 0xc08, 0x1110, 0x1280, 0x2071, 0x4403, 0x80ac, 0xc000, 0x10106, 0x12000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 84], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 119], [0x3]⟩]

theorem parts4_defended : PartsProofs parts4 :=
  ⟨defense784, defense548, defense2352, defense2700, defense3587, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response4 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_1518 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_1518 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts4 parts4_defended (by decide +kernel)

def parts5 : List (Part 125) :=
  [⟨[52, 77, 26, 78, 51, 53, 50, 28, 25, 76, 75], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 17, 42, 117, 15, 40, 115, 19, 68, 43, 118, 69, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[103, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[104, 119], [0x3]⟩]

theorem parts5_defended : PartsProofs parts5 :=
  ⟨defense968, defense548, defense2352, defense2766, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response5 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_2132 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_2132 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts5 parts5_defended (by decide +kernel)

def parts6 : List (Part 125) :=
  [⟨[52, 77, 26, 78, 51, 53, 50, 28, 25, 76, 75], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 17, 42, 117, 15, 40, 115, 19, 68, 43, 118, 69, 94], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[124, 72, 20, 46, 98, 74, 70, 45, 47, 121, 21, 122, 97, 96, 48, 23], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[103, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[104, 119], [0x3]⟩]

theorem parts6_defended : PartsProofs parts6 :=
  ⟨defense968, defense548, defense2352, defense2766, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response6 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_2138 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_2138 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts6 parts6_defended (by decide +kernel)

def parts7 : List (Part 125) :=
  [⟨[26, 78, 104, 52, 28, 103, 2, 50, 77, 51, 76], [0xf, 0x11, 0x32, 0x148, 0x288, 0x502, 0x601]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 107, 8], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[117, 118, 42, 115, 17, 69, 68, 43, 19, 40, 119, 67, 15], [0xc2, 0x284, 0x40b, 0x520, 0x815, 0x860, 0x1110, 0x1208, 0x1c00]⟩,
   ⟨[73, 48, 46, 72, 47, 71, 99, 24, 22, 97, 21, 96, 124, 123, 45, 70], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[7, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[53, 58], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts7_defended : PartsProofs parts7 :=
  ⟨defense1197, defense548, defense2352, defense3087, defense3563, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response7 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_2272 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_2272 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts7 parts7_defended (by decide +kernel)

def parts8 : List (Part 125) :=
  [⟨[27, 52, 2, 77, 26, 76, 53, 3, 78, 29, 50], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 106, 5], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 117, 19, 18, 17, 69, 68, 43, 42, 119, 115, 67, 40], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[48, 73, 47, 71, 99, 96, 97, 72, 46, 121, 122, 124, 23, 45, 70, 24], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[7, 22], [0x3]⟩,
   ⟨[8, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[44, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[51, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts8_defended : PartsProofs parts8 :=
  ⟨defense1434, defense548, defense2352, defense2970, defense3559, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response8 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_2548 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_2548 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts8 parts8_defended (by decide +kernel)

def parts9 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 55, 57, 80, 81, 9, 105, 107, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 14, 39, 89, 114, 36, 86, 111, 10, 88, 113, 35], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 18, 43, 68, 119, 67, 115, 40, 90, 19, 17, 69, 42], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[48, 73, 47, 71, 99, 96, 97, 72, 46, 121, 122, 124, 23, 45, 70, 24], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[85, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩]

theorem parts9_defended : PartsProofs parts9 :=
  ⟨defense784, defense548, defense2352, defense2841, defense3559, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response9 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_5106 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_5106 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts9 parts9_defended (by decide +kernel)

def parts10 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 56, 57, 82, 83, 9, 105, 107, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[85, 87, 89, 86, 35, 38, 37, 113, 13, 11, 114, 14, 111], [0xf, 0x11, 0x70, 0x1a0, 0xb00, 0xc04, 0x1208, 0x1480]⟩,
   ⟨[41, 119, 43, 40, 68, 69, 65, 118, 115, 67, 15, 42, 19], [0x94, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1022, 0x1400]⟩,
   ⟨[21, 22, 121, 122, 45, 46, 47, 96, 48, 23, 95, 98, 24, 72, 124, 70], [0xa5, 0x170, 0xb00, 0xc80, 0x1203, 0x204a, 0x3180, 0x400c, 0x5000, 0x6820, 0x8410, 0xa000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩]

theorem parts10_defended : PartsProofs parts10 :=
  ⟨defense784, defense548, defense2781, defense3068, defense3560, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response10 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_5908 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_5908 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts10 parts10_defended (by decide +kernel)

def parts11 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 55, 57, 80, 81, 9, 105, 107, 6], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[115, 15, 119, 69, 66, 93, 68, 118, 19, 16, 40, 67, 117, 44], [0xe0, 0x302, 0x403, 0x826, 0x858, 0x1085, 0x1800, 0x210c, 0x2400]⟩,
   ⟨[24, 124, 72, 48, 96, 23, 22, 123, 70, 95, 97, 121, 45, 71, 47, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 21], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 61], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 113], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts11_defended : PartsProofs parts11 :=
  ⟨defense784, defense548, defense2352, defense3290, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response11 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_7290 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_7290 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts11 parts11_defended (by decide +kernel)

def parts12 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 106, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[10, 11, 36, 86, 111, 35, 85, 110, 13, 89, 114, 38], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 19, 117, 115, 118, 67, 41, 42, 17, 40, 65, 18, 68], [0x3, 0x1d, 0x61, 0x1a4, 0x2c0, 0x608, 0x902, 0x1420, 0x1810]⟩,
   ⟨[23, 73, 98, 123, 48, 21, 47, 122, 72, 49, 74, 99, 46, 70, 95, 124, 96], [0x1f, 0x21, 0x1c0, 0x1250, 0x2502, 0x6000, 0x8088, 0x8e00, 0x9104, 0x10110, 0x11020, 0x14804]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[12, 24], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 113], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩]

theorem parts12_defended : PartsProofs parts12 :=
  ⟨defense784, defense548, defense2352, defense2591, defense3579, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response12 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_9286 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_9286 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts12 parts12_defended (by decide +kernel)

def parts13 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 107, 8], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[117, 115, 41, 42, 40, 15, 67, 17, 65, 119, 118, 19, 68], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[71, 72, 74, 73, 70, 124, 122, 48, 49, 47, 45, 96, 21, 99, 98, 22, 20], [0x1f, 0x60, 0x780, 0x882, 0x1801, 0x2124, 0x4088, 0x6800, 0x8242, 0x10410, 0x14022, 0x19000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 121], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts13_defended : PartsProofs parts13 :=
  ⟨defense784, defense548, defense2352, defense2969, defense3583, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response13 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_9988 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_9988 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts13 parts13_defended (by decide +kernel)

def parts14 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 107, 8], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[117, 115, 41, 42, 40, 15, 67, 17, 65, 119, 118, 19, 68], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[71, 72, 74, 73, 70, 124, 122, 48, 49, 47, 45, 96, 21, 99, 98, 22, 20], [0x1f, 0x60, 0x780, 0x882, 0x1801, 0x2124, 0x4088, 0x6800, 0x8242, 0x10410, 0x14022, 0x19000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 24], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 121], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts14_defended : PartsProofs parts14 :=
  ⟨defense784, defense548, defense2352, defense2969, defense3583, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response14 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_9994 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_9994 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts14 parts14_defended (by decide +kernel)

def parts15 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 13, 88, 38, 113, 86, 36, 111, 14, 35, 110, 89], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[19, 15, 119, 69, 67, 93, 40, 42, 43, 115, 65, 117, 68], [0x3, 0xd, 0x36, 0x1c0, 0x642, 0x890, 0xa04, 0x1120, 0x1418]⟩,
   ⟨[72, 124, 71, 74, 121, 49, 47, 70, 45, 96, 97, 48, 21, 22, 123, 95, 23], [0x3, 0x2a, 0x8d, 0x960, 0xa01, 0x1214, 0x2441, 0x4012, 0x8180, 0x8600, 0x13000, 0x14800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts15_defended : PartsProofs parts15 :=
  ⟨defense784, defense548, defense2352, defense2508, defense3569, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response15 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_10107 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_10107 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts15 parts15_defended (by decide +kernel)


end FiveCube.Primary006H7
