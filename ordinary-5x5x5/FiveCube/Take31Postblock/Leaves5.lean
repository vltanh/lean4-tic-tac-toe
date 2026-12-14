import FiveCube.Take31Postblock.Leaves4
import FiveCube.Take31Postblock.Positions

namespace FiveCube.Take31Postblock

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts80 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 113, 107, 111, 117, 105, 123, 110, 122, 108, 101, 119], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts80_defended : PartsProofs parts80 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response80 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (89 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (89 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts80 parts80_defended (by decide +kernel)

def parts81 : List (Part 125) :=
  [⟨[17, 22, 7, 12, 6, 11, 18, 8, 13, 19], [0xf, 0x30, 0x94, 0x128, 0x1c0, 0x241]⟩,
   ⟨[25, 37, 47, 39, 49, 27, 29, 35, 45], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 87, 89, 88, 79, 98, 75, 93, 92, 94, 85, 95, 76, 82, 96, 83], [0xc3, 0x215, 0x380, 0x40e, 0xc40, 0x1050, 0x2102, 0x4821, 0x5000, 0x80a8, 0x8812, 0xa000]⟩,
   ⟨[124, 118, 106, 112, 115, 123, 114, 110, 109, 122, 117, 105, 103, 111, 102, 108, 113, 107], [0xf, 0x141, 0x221, 0x412, 0x890, 0x2004, 0x5000, 0x8008, 0x120c8, 0x19022, 0x24608, 0x28904]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[50, 100], [0x3]⟩,
   ⟨[26, 51], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 40], [0x3]⟩,
   ⟨[16, 116], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[72, 97], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts81_defended : PartsProofs parts81 :=
  ⟨defense802, defense371, defense2512, defense3475, defense3497, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response81 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (90 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (90 : Fin 125)) (TicTacToe.Bitboard.put o6 (24 : Fin 125)) parts81 parts81_defended (by decide +kernel)

def parts82 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 113, 107, 111, 117, 105, 123, 110, 122, 108, 101, 119], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts82_defended : PartsProofs parts82 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response82 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (92 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (92 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts82 parts82_defended (by decide +kernel)

def parts83 : List (Part 125) :=
  [⟨[18, 16, 12, 7, 22, 6, 11, 13, 10, 8, 5], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[45, 30, 25, 35, 29, 39, 47, 27, 37, 48], [0xf, 0x30, 0x94, 0x128, 0x1c0, 0x241]⟩,
   ⟨[53, 54, 59, 69, 74, 58, 68, 73, 51, 65, 70, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[86, 89, 88, 87, 85, 96, 79, 75, 99, 98, 97, 94, 83, 82, 80, 92, 90], [0x1f, 0x21, 0xc0, 0x188, 0x720, 0x942, 0x1048, 0x1204, 0x7000, 0xa408, 0x14090, 0x18800]⟩,
   ⟨[106, 112, 107, 102, 108, 117, 109, 101, 113, 116, 114, 103, 119], [0x3, 0x2e, 0x55, 0x281, 0x502, 0x888, 0x910, 0x1220, 0x1440]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[24, 84], [0x3]⟩,
   ⟨[50, 100], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[55, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[17, 42], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts83_defended : PartsProofs parts83 :=
  ⟨defense1132, defense802, defense2512, defense3485, defense2802, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response83 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (93 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (93 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts83 parts83_defended (by decide +kernel)

def parts84 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[29, 34, 39, 49, 28, 35, 45, 32, 37, 47], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 95, 98, 96, 97, 79, 89, 83, 87, 93, 90, 88, 86, 80, 82, 75, 77], [0x1f, 0x61, 0x1a2, 0x600, 0xa84, 0x1008, 0x1940, 0x6080, 0x8301, 0xa402, 0x14110, 0x18020]⟩,
   ⟨[100, 124, 118, 103, 114, 109, 113, 117, 122, 119, 110, 105, 123, 106, 112, 101, 108], [0x232, 0x284, 0xc01, 0x1102, 0x4180, 0x4450, 0x6007, 0x8009, 0xa000, 0x1104c, 0x12820, 0x14000]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[60, 120], [0x3]⟩]

theorem parts84_defended : PartsProofs parts84 :=
  ⟨defense371, defense676, defense2512, defense3491, defense3496, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response84 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (94 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (94 : Fin 125)) (TicTacToe.Bitboard.put o6 (24 : Fin 125)) parts84 parts84_defended (by decide +kernel)

def parts85 : List (Part 125) :=
  [⟨[10, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[47, 45, 30, 37, 27, 34, 35, 28, 39, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[86, 89, 88, 87, 85, 96, 79, 75, 99, 98, 97, 94, 83, 82, 80, 92, 90], [0x1f, 0x21, 0xc0, 0x188, 0x720, 0x942, 0x1048, 0x1204, 0x7000, 0xa408, 0x14090, 0x18800]⟩,
   ⟨[106, 116, 107, 108, 109, 112, 100, 102, 117, 103, 113, 119, 114], [0x3, 0x1d, 0x61, 0x1a4, 0x2c0, 0x608, 0x902, 0x1420, 0x1810]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[24, 44], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 93], [0x3]⟩]

theorem parts85_defended : PartsProofs parts85 :=
  ⟨defense869, defense473, defense2512, defense3485, defense2733, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response85 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (95 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (95 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts85 parts85_defended (by decide +kernel)

def parts86 : List (Part 125) :=
  [⟨[19, 16, 17, 18, 8, 13, 7, 11, 6, 12], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[25, 37, 47, 39, 49, 27, 29, 35, 45], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[51, 53, 58, 68, 73, 56, 66, 71, 54, 65, 70, 59], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 93, 79, 77, 78, 83, 90, 94, 82, 80, 88, 89, 99, 81, 95, 86], [0x1c, 0xc2, 0x109, 0x432, 0x1884, 0x2320, 0x3003, 0x4025, 0x4240, 0x5000, 0x8c01, 0xa000]⟩,
   ⟨[122, 107, 117, 123, 105, 110, 106, 113, 118, 103, 112, 120, 124, 119], [0x52, 0x388, 0x407, 0x4a0, 0x830, 0xc00, 0x1540, 0x1809, 0x2104, 0x3000]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 116], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 60], [0x3]⟩]

theorem parts86_defended : PartsProofs parts86 :=
  ⟨defense869, defense371, defense2512, defense3470, defense3307, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response86 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (96 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (96 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts86 parts86_defended (by decide +kernel)

def parts87 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 15, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[47, 45, 30, 37, 27, 34, 35, 28, 39, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 85, 86, 88, 89, 77, 82, 75, 79, 83, 93, 99, 90, 95, 96, 94, 98], [0x1f, 0x61, 0x1a0, 0x240, 0xc81, 0x2301, 0x3082, 0x4004, 0x8910, 0x9400, 0x10608, 0x16800]⟩,
   ⟨[107, 112, 108, 113, 111, 106, 103, 100, 101, 117, 109, 114, 118], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[24, 44], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[11, 36], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[17, 42], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts87_defended : PartsProofs parts87 :=
  ⟨defense1508, defense473, defense2512, defense3490, defense3158, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response87 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (97 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (97 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts87 parts87_defended (by decide +kernel)

def parts88 : List (Part 125) :=
  [⟨[22, 7, 17, 12, 11, 13, 16, 8, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[29, 34, 27, 25, 46, 38, 35, 47, 37, 45], [0x3, 0xd, 0x160, 0x184, 0x248, 0x290]⟩,
   ⟨[53, 54, 59, 69, 74, 58, 68, 73, 51, 65, 70, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[80, 95, 90, 75, 85, 83, 93, 84, 82, 79, 99, 89, 76, 96, 86, 92, 77], [0x1f, 0x60, 0x1a1, 0x222, 0x448, 0xe80, 0x2402, 0x4810, 0x7000, 0x8044, 0x11208, 0x18100]⟩,
   ⟨[124, 120, 112, 118, 106, 119, 114, 115, 102, 105, 103, 113, 107, 108], [0x3, 0x1d, 0x61, 0xa8, 0x282, 0x844, 0x1104, 0x2006, 0x2c08, 0x3210]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[50, 100], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[63, 88], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[15, 40], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 71], [0x3]⟩,
   ⟨[97, 122], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[30, 60], [0x3]⟩]

theorem parts88_defended : PartsProofs parts88 :=
  ⟨defense869, defense453, defense2512, defense3489, defense3207, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response88 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (98 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (98 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts88 parts88_defended (by decide +kernel)

def parts89 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[51, 53, 58, 68, 73, 56, 66, 71, 54, 65, 70, 59], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 113, 107, 111, 117, 105, 123, 110, 122, 108, 101, 119], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 116], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts89_defended : PartsProofs parts89 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response89 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (99 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (99 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts89 parts89_defended (by decide +kernel)

def parts90 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 19, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[40, 32, 25, 35, 27, 37, 45, 47, 29, 39], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[53, 54, 59, 69, 74, 58, 68, 73, 51, 65, 70, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[96, 99, 97, 98, 95, 86, 79, 77, 84, 93, 92, 90, 87, 83, 80, 88, 85], [0x1f, 0x21, 0xc0, 0x142, 0xe00, 0x1202, 0x1484, 0x3050, 0x6100, 0xa208, 0x14810, 0x19020]⟩,
   ⟨[107, 113, 108, 112, 111, 117, 116, 106, 118, 114, 102, 109, 103], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 55], [0x3]⟩,
   ⟨[57, 82], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[11, 36], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[17, 42], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts90_defended : PartsProofs parts90 :=
  ⟨defense1508, defense974, defense2512, defense3484, defense3143, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response90 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (100 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (100 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts90 parts90_defended (by decide +kernel)

def parts91 : List (Part 125) :=
  [⟨[17, 22, 7, 12, 6, 11, 18, 8, 13, 19], [0xf, 0x30, 0x94, 0x128, 0x1c0, 0x241]⟩,
   ⟨[25, 37, 47, 39, 49, 27, 29, 35, 45], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 87, 89, 88, 79, 98, 75, 93, 92, 94, 85, 95, 76, 82, 96, 83], [0xc3, 0x215, 0x380, 0x40e, 0xc40, 0x1050, 0x2102, 0x4821, 0x5000, 0x80a8, 0x8812, 0xa000]⟩,
   ⟨[124, 118, 106, 112, 115, 123, 114, 110, 109, 122, 117, 105, 103, 111, 102, 108, 113, 107], [0xf, 0x141, 0x221, 0x412, 0x890, 0x2004, 0x5000, 0x8008, 0x120c8, 0x19022, 0x24608, 0x28904]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[50, 100], [0x3]⟩,
   ⟨[26, 51], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[16, 116], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[72, 97], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts91_defended : PartsProofs parts91 :=
  ⟨defense802, defense371, defense2512, defense3475, defense3497, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response91 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (101 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (101 : Fin 125)) (TicTacToe.Bitboard.put o6 (24 : Fin 125)) parts91 parts91_defended (by decide +kernel)

def parts92 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 113, 107, 111, 117, 105, 123, 110, 122, 108, 101, 119], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts92_defended : PartsProofs parts92 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response92 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (102 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (102 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts92 parts92_defended (by decide +kernel)

def parts93 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 113, 107, 111, 117, 105, 123, 110, 122, 108, 101, 119], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts93_defended : PartsProofs parts93 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response93 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (103 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (103 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts93 parts93_defended (by decide +kernel)

def parts94 : List (Part 125) :=
  [⟨[6, 11, 18, 17, 15, 12, 13, 8, 23, 7, 22], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[47, 45, 30, 37, 27, 44, 35, 28, 39, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[96, 99, 95, 98, 97, 76, 75, 86, 85, 88, 87, 84, 94, 90, 83, 82, 93], [0x1f, 0x60, 0xa1, 0x780, 0x1802, 0x2144, 0x4404, 0x8410, 0xc800, 0x10442, 0x13000, 0x14208]⟩,
   ⟨[107, 108, 100, 102, 103, 118, 112, 117, 113, 106, 109, 116, 114], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[16, 66], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts94_defended : PartsProofs parts94 :=
  ⟨defense1132, defense473, defense2512, defense3488, defense3025, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response94 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (105 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (105 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts94 parts94_defended (by decide +kernel)

def parts95 : List (Part 125) :=
  [⟨[6, 16, 12, 13, 14, 18, 17, 7, 22, 8, 3], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[27, 29, 34, 47, 37, 30, 49, 36, 45, 35], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[50, 53, 68, 58, 73, 65, 55, 70, 54, 56, 71, 69], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 79, 92, 99, 78, 88, 89, 96, 93, 94, 76, 86, 83, 95, 82, 75], [0x24a, 0x304, 0x861, 0xc80, 0x1130, 0x2088, 0x3003, 0x4005, 0x5000, 0x8109, 0x8412, 0xa000]⟩,
   ⟨[109, 124, 107, 108, 105, 112, 102, 120, 116, 115, 110, 118, 113, 123], [0x3, 0x1d, 0x64, 0x1a8, 0x690, 0x822, 0xb00, 0x1420, 0x2082, 0x3808]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[25, 100], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[11, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[39, 114], [0x3]⟩,
   ⟨[15, 40], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[97, 122], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[60, 90], [0x3]⟩]

theorem parts95_defended : PartsProofs parts95 :=
  ⟨defense1132, defense473, defense2512, defense3478, defense3225, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response95 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (106 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (106 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts95 parts95_defended (by decide +kernel)


end FiveCube.Take31Postblock
