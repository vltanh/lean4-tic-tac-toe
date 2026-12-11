import FiveCube.Take31Postblock.Leaves0
import FiveCube.Take31Postblock.Positions

namespace FiveCube.Take31Postblock

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts16 : List (Part 125) :=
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
   ⟨[44, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[60, 120], [0x3]⟩]

theorem parts16_defended : PartsProofs parts16 :=
  ⟨defense371, defense676, defense2512, defense3491, defense3496, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response16 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (19 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (19 : Fin 125)) (TicTacToe.Bitboard.put o6 (24 : Fin 125)) parts16 parts16_defended (by decide +kernel)

def parts17 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 113, 107, 111, 117, 105, 123, 110, 122, 108, 101, 119], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[41, 81], [0x3]⟩,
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
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts17_defended : PartsProofs parts17 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response17 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (21 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (21 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts17 parts17_defended (by decide +kernel)

def parts18 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 117, 111, 107, 113, 101, 119, 102, 114, 116, 105, 123], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 60], [0x3]⟩]

theorem parts18_defended : PartsProofs parts18 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response18 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (22 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (22 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts18 parts18_defended (by decide +kernel)

def parts19 : List (Part 125) :=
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
   ⟨[48, 123], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 93], [0x3]⟩]

theorem parts19_defended : PartsProofs parts19 :=
  ⟨defense869, defense473, defense2512, defense3485, defense2733, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response19 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (23 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (23 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts19 parts19_defended (by decide +kernel)

def parts20 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 19, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[30, 32, 25, 35, 27, 37, 45, 47, 29, 39], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[53, 54, 59, 69, 74, 58, 68, 73, 51, 65, 70, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[96, 99, 97, 98, 95, 86, 79, 77, 84, 93, 92, 90, 87, 83, 80, 88, 85], [0x1f, 0x21, 0xc0, 0x142, 0xe00, 0x1202, 0x1484, 0x3050, 0x6100, 0xa208, 0x14810, 0x19020]⟩,
   ⟨[107, 113, 108, 112, 111, 117, 116, 106, 118, 114, 102, 109, 103], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[55, 105], [0x3]⟩,
   ⟨[57, 82], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[11, 36], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[17, 42], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts20_defended : PartsProofs parts20 :=
  ⟨defense1508, defense974, defense2512, defense3484, defense3143, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response20 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (24 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (24 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts20 parts20_defended (by decide +kernel)

def parts21 : List (Part 125) :=
  [⟨[18, 16, 12, 7, 22, 6, 11, 13, 10, 8, 5], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[42, 34, 37, 47, 39, 49, 27, 29, 35, 45], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[50, 53, 68, 58, 73, 65, 55, 70, 54, 56, 71, 69], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 76, 94, 84, 99, 87, 83, 90, 93, 82, 97, 96, 86, 80, 85, 98, 88], [0x3, 0x1d, 0x61, 0x130, 0x184, 0x620, 0x1802, 0x2248, 0x6080, 0x8c10, 0x15020, 0x18140]⟩,
   ⟨[106, 101, 109, 107, 108, 112, 118, 119, 114, 102, 103, 117, 113], [0x3, 0x1d, 0x61, 0x184, 0x602, 0x8c0, 0xa28, 0x1120, 0x1450]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[75, 100], [0x3]⟩,
   ⟨[26, 51], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts21_defended : PartsProofs parts21 :=
  ⟨defense1132, defense974, defense2512, defense3480, defense2727, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response21 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (25 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (25 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts21 parts21_defended (by decide +kernel)

def parts22 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 113, 107, 111, 117, 105, 123, 110, 122, 108, 101, 119], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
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
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts22_defended : PartsProofs parts22 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response22 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (26 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (26 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts22 parts22_defended (by decide +kernel)

def parts23 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[29, 34, 39, 49, 28, 35, 45, 32, 37, 47], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 95, 98, 96, 97, 79, 89, 83, 87, 93, 90, 88, 86, 80, 82, 75, 77], [0x1f, 0x61, 0x1a2, 0x600, 0xa84, 0x1008, 0x1940, 0x6080, 0x8301, 0xa402, 0x14110, 0x18020]⟩,
   ⟨[100, 124, 118, 103, 114, 109, 113, 117, 122, 119, 110, 105, 123, 106, 112, 101, 108], [0x232, 0x284, 0xc01, 0x1102, 0x4180, 0x4450, 0x6007, 0x8009, 0xa000, 0x1104c, 0x12820, 0x14000]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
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

theorem parts23_defended : PartsProofs parts23 :=
  ⟨defense371, defense676, defense2512, defense3491, defense3496, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response23 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (27 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (27 : Fin 125)) (TicTacToe.Bitboard.put o6 (24 : Fin 125)) parts23 parts23_defended (by decide +kernel)

def parts24 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 26, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 113, 107, 111, 117, 105, 123, 110, 122, 108, 101, 119], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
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
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts24_defended : PartsProofs parts24 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response24 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (28 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (28 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts24 parts24_defended (by decide +kernel)

def parts25 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[27, 32, 37, 47, 28, 35, 45, 44, 39, 49], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 95, 98, 96, 97, 79, 89, 83, 87, 93, 90, 88, 86, 80, 82, 75, 77], [0x1f, 0x61, 0x1a2, 0x600, 0xa84, 0x1008, 0x1940, 0x6080, 0x8301, 0xa402, 0x14110, 0x18020]⟩,
   ⟨[100, 124, 118, 103, 114, 109, 113, 117, 122, 119, 110, 105, 123, 106, 112, 101, 108], [0x232, 0x284, 0xc01, 0x1102, 0x4180, 0x4450, 0x6007, 0x8009, 0xa000, 0x1104c, 0x12820, 0x14000]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[60, 120], [0x3]⟩]

theorem parts25_defended : PartsProofs parts25 :=
  ⟨defense371, defense676, defense2512, defense3491, defense3496, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response25 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (29 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (29 : Fin 125)) (TicTacToe.Bitboard.put o6 (24 : Fin 125)) parts25 parts25_defended (by decide +kernel)

def parts26 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 117, 111, 107, 113, 101, 119, 102, 114, 116, 105, 123], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[60, 120], [0x3]⟩]

theorem parts26_defended : PartsProofs parts26 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response26 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (30 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (30 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts26 parts26_defended (by decide +kernel)

def parts27 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 19, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[28, 48, 27, 29, 47, 49, 25, 45, 37, 39], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[50, 54, 59, 69, 74, 55, 65, 70, 51, 68, 73, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[96, 99, 97, 98, 95, 86, 79, 77, 84, 93, 92, 90, 87, 83, 80, 88, 85], [0x1f, 0x21, 0xc0, 0x142, 0xe00, 0x1202, 0x1484, 0x3050, 0x6100, 0xa208, 0x14810, 0x19020]⟩,
   ⟨[107, 113, 108, 112, 111, 117, 116, 106, 118, 114, 102, 109, 103], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[75, 100], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[57, 82], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[35, 60], [0x3]⟩,
   ⟨[11, 36], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[17, 42], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts27_defended : PartsProofs parts27 :=
  ⟨defense1508, defense974, defense2512, defense3484, defense3143, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response27 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (32 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (32 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts27 parts27_defended (by decide +kernel)

def parts28 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[27, 32, 37, 47, 28, 35, 45, 44, 39, 49], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 95, 98, 96, 97, 79, 89, 83, 87, 93, 90, 88, 86, 80, 82, 75, 77], [0x1f, 0x61, 0x1a2, 0x600, 0xa84, 0x1008, 0x1940, 0x6080, 0x8301, 0xa402, 0x14110, 0x18020]⟩,
   ⟨[100, 124, 118, 103, 114, 109, 113, 117, 122, 119, 110, 105, 123, 106, 112, 101, 108], [0x232, 0x284, 0xc01, 0x1102, 0x4180, 0x4450, 0x6007, 0x8009, 0xa000, 0x1104c, 0x12820, 0x14000]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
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
   ⟨[19, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[60, 120], [0x3]⟩]

theorem parts28_defended : PartsProofs parts28 :=
  ⟨defense371, defense676, defense2512, defense3491, defense3496, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response28 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (34 : Fin 125)) (TicTacToe.Bitboard.put o6 (24 : Fin 125)) parts28 parts28_defended (by decide +kernel)

def parts29 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 19, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[28, 48, 27, 29, 47, 49, 25, 45, 37, 39], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[50, 54, 59, 69, 74, 55, 65, 70, 51, 68, 73, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[96, 99, 97, 98, 95, 86, 79, 77, 84, 93, 92, 90, 87, 83, 80, 88, 85], [0x1f, 0x21, 0xc0, 0x142, 0xe00, 0x1202, 0x1484, 0x3050, 0x6100, 0xa208, 0x14810, 0x19020]⟩,
   ⟨[107, 113, 108, 112, 111, 117, 116, 106, 118, 114, 102, 109, 103], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[75, 100], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[11, 36], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[17, 42], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts29_defended : PartsProofs parts29 :=
  ⟨defense1508, defense974, defense2512, defense3484, defense3143, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response29 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (35 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (35 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts29 parts29_defended (by decide +kernel)

def parts30 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[53, 54, 59, 69, 74, 58, 68, 73, 51, 65, 70, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 75, 82, 83, 80, 89, 79, 88, 85, 78, 93, 99, 92, 95], [0x1c, 0x1a1, 0x688, 0x860, 0xc03, 0x1005, 0x1400, 0x2049, 0x2112, 0x2800]⟩,
   ⟨[112, 100, 106, 124, 118, 110, 120, 122, 107, 102, 108, 123, 109, 101, 116, 119], [0x1f, 0x21, 0x62, 0x381, 0x8c8, 0xc10, 0x1504, 0x2202, 0x4441, 0x6004, 0x9008, 0xc010]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[55, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩]

theorem parts30_defended : PartsProofs parts30 :=
  ⟨defense869, defense473, defense2512, defense3280, defense3471, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response30 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (36 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (76 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (36 : Fin 125)) (TicTacToe.Bitboard.put o6 (76 : Fin 125)) parts30 parts30_defended (by decide +kernel)

def parts31 : List (Part 125) :=
  [⟨[6, 9, 8, 7, 11, 15, 17, 18, 14, 3, 12], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[29, 39, 38, 25, 27, 46, 35, 32, 45, 47], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[51, 53, 68, 58, 73, 66, 56, 71, 54, 55, 70, 69], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 81, 87, 93, 99, 83, 98, 78, 95, 80, 82, 85, 76, 86, 92, 79], [0x1f, 0xe8, 0x150, 0x622, 0xb01, 0x2804, 0x3002, 0x4008, 0x4404, 0x8010, 0x8124, 0x9081]⟩,
   ⟨[123, 106, 118, 124, 102, 113, 122, 105, 115, 119, 114, 108, 120, 112], [0x304, 0x608, 0x825, 0x882, 0x1049, 0x1180, 0x200e, 0x2050, 0x2420, 0x3800]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[50, 100], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[13, 63], [0x3]⟩,
   ⟨[64, 89], [0x3]⟩,
   ⟨[40, 65], [0x3]⟩,
   ⟨[16, 116], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[60, 90], [0x3]⟩]

theorem parts31_defended : PartsProofs parts31 :=
  ⟨defense1508, defense473, defense2512, defense3472, defense3354, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response31 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (37 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (37 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts31 parts31_defended (by decide +kernel)


end FiveCube.Take31Postblock
