import FiveCube.Primary006H7.Leaves3
import FiveCube.Primary006H7.Positions

namespace FiveCube.Primary006H7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts64 : List (Part 125) :=
  [⟨[6, 11, 18, 12, 8, 7, 5, 17, 19, 13, 10], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 40, 42, 27, 45], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 79, 97, 95, 98, 87, 75, 82, 77, 80, 83, 88, 86], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts64_defended : PartsProofs parts64 :=
  ⟨defense968, defense763, defense2352, defense2582, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response64 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55788 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55788 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts64 parts64_defended (by decide +kernel)

def parts65 : List (Part 125) :=
  [⟨[12, 7, 18, 6, 13, 11, 10, 16, 19, 8, 5], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[39, 49, 29, 44, 36, 37, 45, 47, 27, 40], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 81, 77, 95, 98, 97, 80, 83, 82, 99, 87, 79, 88], [0x49, 0x1c2, 0x238, 0x524, 0x603, 0x805, 0xa00, 0x1090, 0x1400]⟩,
   ⟨[124, 112, 100, 106, 118, 114, 110, 105, 107, 121, 101, 122, 117, 116, 108, 103], [0x1f, 0x21, 0x62, 0xc4, 0xa01, 0x1902, 0x2608, 0x3010, 0x4188, 0x6002, 0x8404, 0xc010]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts65_defended : PartsProofs parts65 :=
  ⟨defense968, defense763, defense2352, defense3025, defense3558, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response65 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_55789 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_55789 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts65 parts65_defended (by decide +kernel)

def parts66 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[29, 39, 27, 28, 35, 37, 44, 45, 46, 42], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 85, 90, 95, 80, 76, 88, 93, 87, 94, 99, 84, 97, 82], [0x1f, 0x21, 0xc0, 0x142, 0x581, 0xe00, 0x1408, 0x2810, 0x3100]⟩,
   ⟨[104, 100, 112, 116, 108, 119, 114, 115, 122, 123, 113, 105, 121, 107, 111, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 40], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 118], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩]

theorem parts66_defended : PartsProofs parts66 :=
  ⟨defense784, defense548, defense2352, defense3260, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response66 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_59524 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_59524 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts66 parts66_defended (by decide +kernel)

def parts67 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[29, 39, 27, 28, 35, 37, 44, 45, 46, 42], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 85, 90, 95, 80, 76, 88, 93, 87, 94, 99, 84, 97, 82], [0x1f, 0x21, 0xc0, 0x142, 0x581, 0xe00, 0x1408, 0x2810, 0x3100]⟩,
   ⟨[104, 100, 112, 116, 108, 119, 114, 115, 122, 123, 113, 105, 121, 107, 111, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 40], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 118], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩]

theorem parts67_defended : PartsProofs parts67 :=
  ⟨defense784, defense548, defense2352, defense3260, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response67 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_59547 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_59547 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts67 parts67_defended (by decide +kernel)

def parts68 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[29, 39, 27, 28, 35, 37, 44, 45, 46, 42], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 85, 90, 95, 80, 76, 88, 93, 87, 94, 99, 84, 97, 82], [0x1f, 0x21, 0xc0, 0x142, 0x581, 0xe00, 0x1408, 0x2810, 0x3100]⟩,
   ⟨[104, 100, 112, 116, 108, 119, 114, 115, 122, 123, 113, 105, 121, 107, 111, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 40], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 118], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩]

theorem parts68_defended : PartsProofs parts68 :=
  ⟨defense784, defense548, defense2352, defense3260, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response68 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_59639 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_59639 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts68 parts68_defended (by decide +kernel)

def parts69 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 106, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[10, 35, 38, 36, 39, 13, 11, 14, 110, 86, 89, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[44, 69, 115, 40, 65, 117, 42, 43, 68, 119, 19, 67, 18], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[124, 46, 99, 24, 121, 122, 123, 71, 96, 70, 73, 95, 45, 22, 47, 23, 48], [0x3, 0xd, 0x71, 0x192, 0x680, 0x904, 0x1a00, 0x6020, 0xa008, 0x10108, 0x15002, 0x18440]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts69_defended : PartsProofs parts69 :=
  ⟨defense784, defense548, defense2352, defense2970, defense3566, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response69 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_75183 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_75183 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts69 parts69_defended (by decide +kernel)

def parts70 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 29, 44, 37, 38, 45, 47, 27, 40], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 75, 84, 80, 82, 79, 76, 95, 97, 92, 87, 93, 89, 98], [0x1c, 0x62, 0x8a, 0x710, 0xc03, 0x1025, 0x1400, 0x2181, 0x2800]⟩,
   ⟨[116, 117, 111, 107, 103, 108, 113, 112, 106, 105, 110, 100, 119, 121, 122, 104], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[63, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts70_defended : PartsProofs parts70 :=
  ⟨defense784, defense763, defense2352, defense3252, defense3559, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response70 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_75634 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_75634 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts70 parts70_defended (by decide +kernel)

def parts71 : List (Part 125) :=
  [⟨[3, 28, 53, 78, 76, 77, 51, 27, 26, 52], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 106, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[114, 113, 14, 39, 13, 38, 37, 111, 110, 89, 87, 11, 35], [0x32, 0x183, 0x20d, 0x600, 0x814, 0x880, 0x1068, 0x1100]⟩,
   ⟨[15, 19, 40, 65, 115, 67, 119, 42, 43, 117, 68, 69, 118], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[124, 24, 46, 22, 121, 122, 47, 72, 71, 23, 48, 96, 45, 98, 70, 95], [0x3, 0x31, 0xe8, 0x20a, 0x914, 0xc82, 0x1444, 0x2085, 0x2600, 0x4180, 0xa800, 0xd000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[8, 18], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 123], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩]

theorem parts71_defended : PartsProofs parts71 :=
  ⟨defense784, defense548, defense3007, defense2585, defense3555, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response71 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_76528 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_76528 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts71 parts71_defended (by decide +kernel)

def parts72 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[25, 27, 35, 37, 40, 45, 47, 42, 29, 39], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 83, 99, 95, 97, 94, 80, 82, 75, 87, 79, 89, 76, 86], [0x3, 0x1d, 0xc2, 0x148, 0x290, 0x304, 0xc24, 0x1500, 0x2a00]⟩,
   ⟨[108, 113, 107, 111, 119, 116, 117, 112, 106, 121, 122, 124, 103, 105, 110, 104], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[50, 100], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts72_defended : PartsProofs parts72 :=
  ⟨defense784, defense877, defense2352, defense3191, defense3559, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response72 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_84644 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_84644 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts72 parts72_defended (by decide +kernel)

def parts73 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[9, 109, 59, 84, 7, 8, 105, 107, 57, 80], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[117, 115, 41, 42, 40, 15, 67, 17, 65, 119, 118, 19, 68], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[45, 70, 48, 46, 47, 98, 74, 71, 99, 96, 97, 23, 123, 124, 24, 22, 121], [0x3, 0x1d, 0xc2, 0x720, 0x1824, 0x2028, 0x4204, 0x6140, 0x8410, 0xc800, 0x10288, 0x13000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts73_defended : PartsProofs parts73 :=
  ⟨defense784, defense763, defense2352, defense2969, defense3568, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response73 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_104373 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_104373 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts73 parts73_defended (by decide +kernel)

def parts74 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[9, 109, 7, 8, 105, 106, 84, 56, 57, 80], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 19, 40, 65, 115, 67, 119, 42, 43, 117, 68, 69, 118], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[22, 122, 72, 97, 47, 24, 124, 123, 46, 98, 71, 95, 70, 45, 48, 99, 74], [0x1f, 0x21, 0xc2, 0x344, 0x500, 0x3800, 0x4024, 0x4280, 0x6110, 0x8a08, 0x11404, 0x18060]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[111, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts74_defended : PartsProofs parts74 :=
  ⟨defense784, defense548, defense2352, defense2585, defense3578, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response74 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_106165 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_106165 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts74 parts74_defended (by decide +kernel)

def parts75 : List (Part 125) :=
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

theorem parts75_defended : PartsProofs parts75 :=
  ⟨defense784, defense763, defense2352, defense2599, defense3556, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response75 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_106202 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_106202 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts75 parts75_defended (by decide +kernel)

def parts76 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[9, 59, 7, 8, 55, 57, 84, 105, 106, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 19, 118, 117, 115, 67, 15, 68, 43, 18, 66, 42, 40], [0x3, 0x1d, 0x61, 0x242, 0x384, 0x4a0, 0x828, 0x1050, 0x1900]⟩,
   ⟨[48, 72, 47, 49, 74, 45, 70, 122, 22, 71, 99, 98, 124, 23, 95, 121, 21], [0x3, 0x2d, 0x186, 0x252, 0x1418, 0x1802, 0x2801, 0x4060, 0x4c00, 0x9080, 0x12100, 0x18200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 24], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 61], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts76_defended : PartsProofs parts76 :=
  ⟨defense784, defense548, defense2352, defense2595, defense3570, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response76 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_106792 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_106792 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts76 parts76_defended (by decide +kernel)

def parts77 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 56, 57, 80, 82, 9, 105, 107, 8], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[117, 115, 41, 42, 40, 15, 67, 17, 65, 119, 118, 19, 68], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[22, 72, 46, 49, 21, 71, 23, 74, 48, 121, 124, 123, 24, 97, 45, 70, 98], [0x234, 0xe00, 0x1051, 0x1102, 0x1488, 0x2003, 0x410c, 0x80a2, 0xc000, 0x10406, 0x10940, 0x12000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts77_defended : PartsProofs parts77 :=
  ⟨defense784, defense548, defense2352, defense2969, defense3586, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response77 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_106832 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_106832 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts77 parts77_defended (by decide +kernel)

def parts78 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[9, 84, 7, 8, 80, 81, 59, 105, 107, 57], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[94, 19, 69, 17, 65, 40, 115, 42, 117, 15, 67, 43, 118], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[72, 24, 73, 71, 46, 47, 23, 21, 49, 123, 121, 124, 70, 98, 45, 97, 95], [0x3, 0xc2, 0x498, 0x902, 0xe00, 0x100d, 0x2244, 0x2811, 0x4130, 0x8021, 0x15000, 0x1a000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 18], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[109, 119], [0x3]⟩]

theorem parts78_defended : PartsProofs parts78 :=
  ⟨defense784, defense548, defense2352, defense2700, defense3573, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response78 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_106873 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_106873 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts78 parts78_defended (by decide +kernel)

def parts79 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[6, 8, 105, 107, 56, 82, 83, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[94, 19, 69, 17, 65, 40, 115, 42, 117, 15, 67, 43, 118], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[47, 97, 72, 49, 48, 46, 99, 74, 73, 71, 123, 121, 124, 22, 45, 95, 24], [0x384, 0x510, 0xa20, 0x1024, 0x1c00, 0x2007, 0x4039, 0x8042, 0xc000, 0x10014, 0x110c8, 0x12000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 84], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 119], [0x3]⟩]

theorem parts79_defended : PartsProofs parts79 :=
  ⟨defense784, defense877, defense2352, defense2700, defense3588, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response79 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_107903 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_107903 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts79 parts79_defended (by decide +kernel)


end FiveCube.Primary006H7
