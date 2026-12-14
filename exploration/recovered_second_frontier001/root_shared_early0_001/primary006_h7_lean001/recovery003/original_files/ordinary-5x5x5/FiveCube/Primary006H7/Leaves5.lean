import FiveCube.Primary006H7.Leaves4
import FiveCube.Primary006H7.Positions

namespace FiveCube.Primary006H7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts80 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 56, 57, 80, 81, 9, 105, 107, 8], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 43, 65, 67, 69, 40, 42, 17, 115, 117, 15, 19, 119], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[24, 48, 124, 74, 23, 22, 21, 98, 123, 95, 97, 46, 70, 45, 47, 71, 121], [0x3, 0xd, 0x71, 0x192, 0x680, 0x884, 0x3200, 0x4420, 0x6802, 0x9008, 0x10104, 0x18840]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 104], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts80_defended : PartsProofs parts80 :=
  ⟨defense784, defense548, defense2352, defense2600, defense3565, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response80 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_108028 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_108028 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts80 parts80_defended (by decide +kernel)

def parts81 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[6, 8, 81, 82, 56, 105, 107, 57, 9, 84], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[37, 88, 38, 89, 85, 35, 112, 114, 110, 86, 36, 13, 14], [0x130, 0x1c0, 0x21a, 0x425, 0x600, 0x806, 0x1088, 0x1800]⟩,
   ⟨[40, 65, 19, 44, 69, 17, 42, 43, 68, 15, 115, 67, 118], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[48, 98, 24, 96, 72, 45, 49, 95, 122, 22, 124, 121, 21, 70, 74, 71], [0x3, 0x1d, 0x61, 0x8a, 0x310, 0x412, 0xd00, 0x1204, 0x20a0, 0x4444, 0x9808, 0xe010]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[109, 119], [0x3]⟩]

theorem parts81_defended : PartsProofs parts81 :=
  ⟨defense784, defense877, defense3107, defense2970, defense3552, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response81 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_110533 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_110533 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts81 parts81_defended (by decide +kernel)

def parts82 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 56, 57, 80, 81, 9, 105, 107, 8], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[10, 38, 114, 36, 111, 88, 89, 86, 35, 13, 14, 110], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[67, 69, 65, 68, 119, 115, 118, 19, 42, 40, 43, 17, 16], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[48, 46, 47, 45, 49, 72, 21, 121, 71, 23, 22, 98, 122, 95, 99, 70, 74], [0x1f, 0x21, 0x1c2, 0x640, 0x822, 0xa01, 0x1080, 0x1424, 0x6800, 0xa008, 0x14010, 0x18120]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[12, 24], [0x3]⟩,
   ⟨[6, 11], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 18], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 104], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts82_defended : PartsProofs parts82 :=
  ⟨defense784, defense548, defense2438, defense2766, defense3580, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response82 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_113494 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_113494 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts82 parts82_defended (by decide +kernel)

def parts83 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[6, 8, 55, 57, 80, 105, 108, 82, 9, 59], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[115, 117, 67, 65, 66, 15, 17, 40, 42, 119, 118, 19, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[47, 72, 122, 46, 49, 48, 71, 74, 73, 96, 98, 121, 124, 22, 45, 95, 21], [0x1c2, 0x222, 0x520, 0x1090, 0x140a, 0x1804, 0x2007, 0x4039, 0x8600, 0xc000, 0x10a48, 0x12000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 70], [0x3]⟩,
   ⟨[56, 61], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts83_defended : PartsProofs parts83 :=
  ⟨defense784, defense877, defense2352, defense2967, defense3585, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response83 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_117707 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_117707 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts83 parts83_defended (by decide +kernel)

def parts84 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[27, 28, 37, 38, 40, 45, 47, 42, 29, 39], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 80, 92, 82, 95, 87, 81, 89, 84, 97, 88, 75, 79, 98], [0x14a, 0x22c, 0x4a1, 0x813, 0x860, 0x1180, 0x1800, 0x2210, 0x2400]⟩,
   ⟨[124, 100, 118, 106, 112, 104, 103, 108, 105, 107, 121, 116, 110, 115, 111, 122], [0x1f, 0x21, 0x62, 0xc4, 0x388, 0x8b0, 0x2804, 0x3102, 0x4c08, 0x5010, 0x8210, 0x8401]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[63, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[67, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts84_defended : PartsProofs parts84 :=
  ⟨defense784, defense877, defense2352, defense3298, defense3557, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response84 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_119964 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_119964 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts84 parts84_defended (by decide +kernel)

def parts85 : List (Part 125) :=
  [⟨[6, 18, 24, 12, 8, 23, 2, 10, 17, 11, 16], [0xf, 0x11, 0x32, 0x148, 0x288, 0x502, 0x601]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 47, 28], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[97, 98, 82, 95, 77, 89, 88, 83, 79, 80, 99, 87, 75], [0xc2, 0x284, 0x40b, 0x520, 0x815, 0x860, 0x1110, 0x1208, 0x1c00]⟩,
   ⟨[113, 108, 106, 112, 107, 111, 119, 104, 102, 117, 101, 116, 124, 123, 105, 110], [0x318, 0x580, 0x88a, 0xa40, 0xc24, 0x100c, 0x10c0, 0x2003, 0x3000, 0x4016, 0x8029, 0xc000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[27, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts85_defended : PartsProofs parts85 :=
  ⟨defense1197, defense548, defense2352, defense3087, defense3563, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response85 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_121493 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_121493 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts85 parts85_defended (by decide +kernel)

def parts86 : List (Part 125) :=
  [⟨[7, 12, 2, 17, 6, 16, 13, 3, 18, 9, 10], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 46, 25], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 97, 79, 78, 77, 89, 88, 83, 82, 99, 95, 87, 80], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[108, 113, 107, 111, 119, 116, 117, 112, 106, 121, 122, 124, 103, 105, 110, 104], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[27, 102], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[84, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[11, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts86_defended : PartsProofs parts86 :=
  ⟨defense1434, defense548, defense2352, defense2970, defense3559, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response86 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_121497 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_121497 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts86 parts86_defended (by decide +kernel)

def parts87 : List (Part 125) :=
  [⟨[12, 14, 13, 11, 7, 19, 16, 18, 5, 3, 6], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 46, 25], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 87, 97, 77, 98, 82, 95, 79, 88, 84, 85, 78, 80], [0x3, 0x2e, 0x55, 0x281, 0x502, 0x888, 0x910, 0x1220, 0x1440]⟩,
   ⟨[104, 124, 108, 122, 103, 102, 107, 112, 113, 121, 106, 118, 105, 116, 110, 115], [0x3, 0x31, 0xe8, 0x20a, 0x914, 0xc82, 0x1444, 0x2085, 0x2600, 0x4180, 0xa800, 0xd000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts87_defended : PartsProofs parts87 :=
  ⟨defense1326, defense548, defense2352, defense2650, defense3555, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response87 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_121581 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_121581 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts87 parts87_defended (by decide +kernel)

def parts88 : List (Part 125) :=
  [⟨[6, 5, 8, 7, 11, 15, 19, 18, 13, 2, 12], [0xf, 0x11, 0xe0, 0x184, 0x481, 0x510, 0x608]⟩,
   ⟨[39, 49, 36, 37, 45, 48, 29, 41, 42, 26], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 80, 85, 95, 87, 99, 82, 83, 97, 88, 89, 98], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[104, 124, 106, 107, 102, 101, 122, 121, 108, 112, 116, 105, 115, 110, 118, 113], [0x3, 0x31, 0xc2, 0x258, 0x4a4, 0x701, 0x90c, 0x3800, 0x4206, 0x5400, 0xa200, 0xc100]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[27, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts88_defended : PartsProofs parts88 :=
  ⟨defense1312, defense548, defense2352, defense2585, defense3554, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response88 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_121589 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_121589 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts88 parts88_defended (by decide +kernel)

def parts89 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 35, 37, 40, 41, 29, 45, 47, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 54, 59, 69, 74, 56, 66, 71, 50, 68, 73, 55], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 78, 83, 88, 99, 87, 95, 80, 90, 79, 77, 89, 82], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[108, 113, 107, 111, 119, 116, 117, 112, 106, 121, 122, 124, 103, 105, 110, 104], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[65, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩]

theorem parts89_defended : PartsProofs parts89 :=
  ⟨defense784, defense548, defense2352, defense2841, defense3559, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response89 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_122858 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_122858 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts89 parts89_defended (by decide +kernel)

def parts90 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 42, 43, 29, 45, 47, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[65, 67, 69, 66, 55, 58, 57, 73, 53, 51, 74, 54, 71], [0xf, 0x11, 0x70, 0x1a0, 0xb00, 0xc04, 0x1208, 0x1480]⟩,
   ⟨[81, 99, 83, 80, 88, 89, 85, 98, 95, 87, 75, 82, 79], [0x94, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1022, 0x1400]⟩,
   ⟨[101, 102, 121, 122, 105, 106, 107, 116, 108, 103, 115, 118, 104, 112, 124, 110], [0xa5, 0x170, 0xb00, 0xc80, 0x1203, 0x204a, 0x3180, 0x400c, 0x5000, 0x6820, 0x8410, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩]

theorem parts90_defended : PartsProofs parts90 :=
  ⟨defense784, defense548, defense2781, defense3068, defense3560, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response90 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_122913 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_122913 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts90 parts90_defended (by decide +kernel)

def parts91 : List (Part 125) :=
  [⟨[3, 8, 13, 18, 16, 17, 11, 7, 6, 12], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 46, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[74, 73, 54, 59, 53, 58, 57, 71, 70, 69, 67, 51, 55], [0x32, 0x183, 0x20d, 0x600, 0x814, 0x880, 0x1068, 0x1100]⟩,
   ⟨[75, 79, 80, 85, 95, 87, 99, 82, 83, 97, 88, 89, 98], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[124, 104, 106, 102, 121, 122, 107, 112, 111, 103, 108, 116, 105, 118, 110, 115], [0x3, 0x31, 0xe8, 0x20a, 0x914, 0xc82, 0x1444, 0x2085, 0x2600, 0x4180, 0xa800, 0xd000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 78], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[65, 90], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩]

theorem parts91_defended : PartsProofs parts91 :=
  ⟨defense784, defense548, defense3007, defense2585, defense3555, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response91 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_123188 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_123188 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts91 parts91_defended (by decide +kernel)

def parts92 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[27, 28, 37, 38, 40, 45, 47, 42, 29, 39], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[51, 54, 59, 69, 74, 56, 66, 71, 50, 68, 73, 55], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 89, 95, 80, 85, 97, 82, 83, 88, 99, 79, 87, 78], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[63, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩]

theorem parts92_defended : PartsProofs parts92 :=
  ⟨defense784, defense877, defense2352, defense2970, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response92 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_123433 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_123433 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts92 parts92_defended (by decide +kernel)

def parts93 : List (Part 125) :=
  [⟨[9, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[29, 44, 27, 28, 40, 41, 39, 45, 47, 37], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[57, 68, 58, 69, 65, 55, 72, 74, 70, 66, 56, 53, 54], [0x130, 0x1c0, 0x21a, 0x425, 0x600, 0x806, 0x1088, 0x1800]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[124, 104, 106, 102, 121, 122, 107, 112, 111, 103, 108, 116, 105, 118, 110, 115], [0x3, 0x31, 0xe8, 0x20a, 0x914, 0xc82, 0x1444, 0x2085, 0x2600, 0x4180, 0xa800, 0xd000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 78], [0x3]⟩,
   ⟨[59, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩]

theorem parts93_defended : PartsProofs parts93 :=
  ⟨defense784, defense548, defense3107, defense2582, defense3555, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response93 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_123483 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_123483 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts93 parts93_defended (by decide +kernel)

def parts94 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 35, 37, 40, 41, 29, 45, 47, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 50, 58, 68, 70], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 78, 83, 88, 99, 87, 95, 80, 90, 79, 77, 89, 82], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[108, 113, 107, 111, 119, 116, 117, 112, 106, 121, 122, 124, 103, 105, 110, 104], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[65, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩]

theorem parts94_defended : PartsProofs parts94 :=
  ⟨defense784, defense548, defense2352, defense2841, defense3559, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response94 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_123612 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_123612 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts94 parts94_defended (by decide +kernel)

def parts95 : List (Part 125) :=
  [⟨[7, 6, 8, 5, 22, 12, 18, 16, 19, 11, 13], [0xf, 0x31, 0x62, 0x1c0, 0x282, 0x444, 0x620]⟩,
   ⟨[39, 44, 36, 37, 40, 42, 29, 45, 47, 28], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[58, 57, 59, 55, 68, 66, 67, 71, 51, 50, 74, 54, 70], [0xf, 0x11, 0x70, 0x1a0, 0xb00, 0xc04, 0x1208, 0x1480]⟩,
   ⟨[87, 89, 85, 88, 99, 95, 98, 79, 82, 80, 83, 77, 76], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 101], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[65, 90], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[97, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩]

theorem parts95_defended : PartsProofs parts95 :=
  ⟨defense1466, defense548, defense2781, defense2766, defense3553, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response95 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_123615 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_123615 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts95 parts95_defended (by decide +kernel)


end FiveCube.Primary006H7
