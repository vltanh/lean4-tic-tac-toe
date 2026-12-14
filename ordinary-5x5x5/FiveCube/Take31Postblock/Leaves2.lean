import FiveCube.Take31Postblock.Leaves1
import FiveCube.Take31Postblock.Positions

namespace FiveCube.Take31Postblock

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts32 : List (Part 125) :=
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
   ⟨[36, 86], [0x3]⟩,
   ⟨[63, 113], [0x3]⟩,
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

theorem parts32_defended : PartsProofs parts32 :=
  ⟨defense869, defense473, defense2512, defense3280, defense3471, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response32 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (38 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (76 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (38 : Fin 125)) (TicTacToe.Bitboard.put o6 (76 : Fin 125)) parts32 parts32_defended (by decide +kernel)

def parts33 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 19, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[40, 32, 25, 45, 27, 47, 35, 37, 29, 49], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[50, 53, 68, 58, 73, 65, 55, 70, 54, 56, 71, 69], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[96, 99, 97, 98, 95, 86, 79, 77, 84, 93, 92, 90, 87, 83, 80, 88, 85], [0x1f, 0x21, 0xc0, 0x142, 0xe00, 0x1202, 0x1484, 0x3050, 0x6100, 0xa208, 0x14810, 0x19020]⟩,
   ⟨[107, 113, 108, 112, 111, 117, 116, 106, 118, 114, 102, 109, 103], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[75, 100], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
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
   ⟨[21, 46], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts33_defended : PartsProofs parts33 :=
  ⟨defense1508, defense974, defense2512, defense3484, defense3143, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response33 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (39 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (39 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts33 parts33_defended (by decide +kernel)

def parts34 : List (Part 125) :=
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
   ⟨[15, 115], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts34_defended : PartsProofs parts34 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response34 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (40 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (40 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts34 parts34_defended (by decide +kernel)

def parts35 : List (Part 125) :=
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
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts35_defended : PartsProofs parts35 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response35 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (41 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (41 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts35 parts35_defended (by decide +kernel)

def parts36 : List (Part 125) :=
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
   ⟨[67, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts36_defended : PartsProofs parts36 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response36 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (42 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (42 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts36 parts36_defended (by decide +kernel)

def parts37 : List (Part 125) :=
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
   ⟨[19, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[60, 120], [0x3]⟩]

theorem parts37_defended : PartsProofs parts37 :=
  ⟨defense371, defense676, defense2512, defense3491, defense3496, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response37 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (44 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (44 : Fin 125)) (TicTacToe.Bitboard.put o6 (24 : Fin 125)) parts37 parts37_defended (by decide +kernel)

def parts38 : List (Part 125) :=
  [⟨[18, 16, 12, 7, 22, 6, 11, 13, 10, 8, 5], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[42, 34, 27, 37, 29, 39, 47, 49, 25, 35], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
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

theorem parts38_defended : PartsProofs parts38 :=
  ⟨defense1132, defense974, defense2512, defense3480, defense2727, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response38 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (45 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (45 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts38 parts38_defended (by decide +kernel)

def parts39 : List (Part 125) :=
  [⟨[10, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 45, 32, 37, 47, 26, 28, 39, 49, 29], [0x3, 0x1c, 0x89, 0x112, 0x260, 0x380]⟩,
   ⟨[50, 55, 58, 56, 59, 53, 51, 54, 70, 66, 69, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 87, 83, 93, 84, 81, 82, 79, 95, 94, 76, 77, 96, 90, 75, 97], [0x3, 0xd, 0x74, 0x186, 0x290, 0x1420, 0x2208, 0x402a, 0x4c80, 0x6100, 0x8842, 0x9100]⟩,
   ⟨[112, 117, 113, 111, 108, 118, 106, 114, 115, 105, 123, 109, 120, 124], [0x3, 0x8d, 0x122, 0x434, 0xa50, 0x1011, 0x1300, 0x2061, 0x2880, 0x3400]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[25, 100], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[85, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 65], [0x3]⟩,
   ⟨[41, 116], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 119], [0x3]⟩,
   ⟨[21, 71], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 60], [0x3]⟩]

theorem parts39_defended : PartsProofs parts39 :=
  ⟨defense869, defense494, defense2512, defense3468, defense3239, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response39 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (46 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (46 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts39 parts39_defended (by decide +kernel)

def parts40 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 15, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[49, 45, 30, 39, 29, 42, 35, 28, 37, 27], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 73, 71, 74, 58, 56, 59, 65, 51, 54, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 85, 86, 88, 89, 77, 82, 75, 79, 83, 93, 99, 90, 95, 96, 94, 98], [0x1f, 0x61, 0x1a0, 0x240, 0xc81, 0x2301, 0x3082, 0x4004, 0x8910, 0x9400, 0x10608, 0x16800]⟩,
   ⟨[107, 112, 108, 113, 111, 106, 103, 100, 101, 117, 109, 114, 118], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[11, 36], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[72, 97], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts40_defended : PartsProofs parts40 :=
  ⟨defense1508, defense473, defense2512, defense3490, defense3158, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response40 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (47 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (47 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts40 parts40_defended (by decide +kernel)

def parts41 : List (Part 125) :=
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
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 93], [0x3]⟩]

theorem parts41_defended : PartsProofs parts41 :=
  ⟨defense869, defense473, defense2512, defense3485, defense2733, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response41 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (48 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (48 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts41 parts41_defended (by decide +kernel)

def parts42 : List (Part 125) :=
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
   ⟨[74, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts42_defended : PartsProofs parts42 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response42 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (49 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (49 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts42 parts42_defended (by decide +kernel)

def parts43 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 19, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[40, 32, 25, 35, 27, 37, 45, 47, 29, 39], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[53, 54, 59, 69, 74, 58, 68, 73, 51, 65, 70, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[96, 99, 97, 98, 95, 86, 79, 77, 84, 93, 92, 90, 87, 83, 80, 88, 85], [0x1f, 0x21, 0xc0, 0x142, 0xe00, 0x1202, 0x1484, 0x3050, 0x6100, 0xa208, 0x14810, 0x19020]⟩,
   ⟨[107, 113, 108, 112, 111, 117, 116, 106, 118, 114, 102, 109, 103], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[75, 100], [0x3]⟩,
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

theorem parts43_defended : PartsProofs parts43 :=
  ⟨defense1508, defense974, defense2512, defense3484, defense3143, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response43 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (50 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (50 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts43 parts43_defended (by decide +kernel)

def parts44 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 113, 107, 111, 117, 105, 123, 110, 122, 108, 101, 119], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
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

theorem parts44_defended : PartsProofs parts44 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response44 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (51 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (51 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts44 parts44_defended (by decide +kernel)

def parts45 : List (Part 125) :=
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
   ⟨[26, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts45_defended : PartsProofs parts45 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response45 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (52 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (52 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts45 parts45_defended (by decide +kernel)

def parts46 : List (Part 125) :=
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
   ⟨[3, 103], [0x3]⟩,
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

theorem parts46_defended : PartsProofs parts46 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response46 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (53 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (53 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts46 parts46_defended (by decide +kernel)

def parts47 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 19, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[40, 32, 25, 35, 27, 37, 45, 47, 29, 39], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[50, 53, 58, 68, 73, 55, 65, 70, 51, 69, 74, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[96, 99, 97, 98, 95, 86, 79, 77, 84, 93, 92, 90, 87, 83, 80, 88, 85], [0x1f, 0x21, 0xc0, 0x142, 0xe00, 0x1202, 0x1484, 0x3050, 0x6100, 0xa208, 0x14810, 0x19020]⟩,
   ⟨[107, 113, 108, 112, 111, 117, 116, 106, 118, 114, 102, 109, 103], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[75, 100], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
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

theorem parts47_defended : PartsProofs parts47 :=
  ⟨defense1508, defense974, defense2512, defense3484, defense3143, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response47 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (54 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (54 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts47 parts47_defended (by decide +kernel)


end FiveCube.Take31Postblock
