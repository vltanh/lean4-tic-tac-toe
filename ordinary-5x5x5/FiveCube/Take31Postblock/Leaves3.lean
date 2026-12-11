import FiveCube.Take31Postblock.Leaves2
import FiveCube.Take31Postblock.Positions

namespace FiveCube.Take31Postblock

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts48 : List (Part 125) :=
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
   ⟨[49, 74], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts48_defended : PartsProofs parts48 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response48 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (55 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (55 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts48 parts48_defended (by decide +kernel)

def parts49 : List (Part 125) :=
  [⟨[6, 16, 12, 18, 7, 8, 5, 13, 10, 17, 15], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[25, 37, 47, 39, 49, 27, 29, 35, 45], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[53, 54, 74, 59, 69, 73, 58, 68, 51, 55, 65, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[95, 85, 98, 88, 89, 90, 94, 93, 80, 83, 97, 87, 82, 96, 86, 75, 79], [0xe0, 0x28c, 0x1300, 0x1c00, 0x2405, 0x481a, 0x6000, 0x8123, 0x8880, 0x10050, 0x10a01, 0x18000]⟩,
   ⟨[107, 113, 108, 112, 111, 117, 116, 106, 118, 114, 102, 109, 103], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[24, 84], [0x3]⟩,
   ⟨[50, 100], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[11, 36], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[99, 124], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts49_defended : PartsProofs parts49 :=
  ⟨defense1087, defense371, defense2512, defense3495, defense3143, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response49 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (56 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (56 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts49 parts49_defended (by decide +kernel)

def parts50 : List (Part 125) :=
  [⟨[2, 7, 17, 12, 11, 13, 16, 8, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[45, 47, 32, 35, 25, 34, 37, 28, 39, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[51, 58, 74, 55, 70, 68, 69, 65, 56, 53, 54, 71], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[87, 85, 88, 86, 89, 92, 93, 77, 80, 83, 84, 98, 75, 96, 95, 99, 76], [0x1f, 0x60, 0xa1, 0x700, 0xa44, 0x4201, 0x5102, 0x8410, 0x9041, 0xe800, 0x11080, 0x12008]⟩,
   ⟨[113, 114, 110, 102, 123, 108, 109, 106, 119, 118, 115, 122, 112, 120], [0xe0, 0x142, 0x231, 0x700, 0x1007, 0x1280, 0x1808, 0x2404, 0x2810, 0x3020]⟩,
   ⟨[24, 44], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[50, 100], [0x3]⟩,
   ⟨[27, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 105], [0x3]⟩,
   ⟨[82, 107], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 40], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[30, 90], [0x3]⟩]

theorem parts50_defended : PartsProofs parts50 :=
  ⟨defense869, defense473, defense2600, defense3487, defense3332, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response50 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (57 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (57 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts50 parts50_defended (by decide +kernel)

def parts51 : List (Part 125) :=
  [⟨[6, 11, 18, 12, 8, 7, 5, 17, 15, 13, 14], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[45, 40, 25, 35, 47, 34, 29, 39, 27, 37], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[65, 70, 71, 73, 74, 66, 68, 69, 55, 53, 54, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 79, 85, 88, 97, 95, 77, 82, 78, 83, 99, 86, 87, 96], [0x142, 0x281, 0x308, 0x403, 0x10d0, 0x1222, 0x1400, 0x180c, 0x2430, 0x2800]⟩,
   ⟨[118, 124, 112, 108, 113, 123, 105, 110, 120, 109, 107, 119, 117, 100, 106, 103, 116], [0x94, 0x122, 0xa02, 0x1404, 0x21c0, 0x4648, 0x6007, 0x8039, 0xa000, 0x1010c, 0x11801, 0x14000]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[16, 41], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩]

theorem parts51_defended : PartsProofs parts51 :=
  ⟨defense1087, defense743, defense2512, defense3337, defense3493, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response51 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (58 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (90 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (58 : Fin 125)) (TicTacToe.Bitboard.put o6 (90 : Fin 125)) parts51 parts51_defended (by decide +kernel)

def parts52 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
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

theorem parts52_defended : PartsProofs parts52 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response52 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (59 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (59 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts52 parts52_defended (by decide +kernel)

def parts53 : List (Part 125) :=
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
   ⟨[30, 120], [0x3]⟩]

theorem parts53_defended : PartsProofs parts53 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response53 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (60 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (60 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts53 parts53_defended (by decide +kernel)

def parts54 : List (Part 125) :=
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
   ⟨[38, 113], [0x3]⟩,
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

theorem parts54_defended : PartsProofs parts54 :=
  ⟨defense869, defense473, defense2512, defense3280, defense3471, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response54 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (63 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (76 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (63 : Fin 125)) (TicTacToe.Bitboard.put o6 (76 : Fin 125)) parts54 parts54_defended (by decide +kernel)

def parts55 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 19, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[30, 32, 25, 35, 27, 37, 45, 47, 29, 39], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[53, 54, 59, 69, 74, 58, 68, 73, 51, 65, 70, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[96, 99, 97, 98, 95, 86, 79, 77, 84, 93, 92, 90, 87, 83, 80, 88, 85], [0x1f, 0x21, 0xc0, 0x142, 0xe00, 0x1202, 0x1484, 0x3050, 0x6100, 0xa208, 0x14810, 0x19020]⟩,
   ⟨[107, 113, 108, 112, 111, 117, 116, 106, 118, 114, 102, 109, 103], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[24, 44], [0x3]⟩,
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

theorem parts55_defended : PartsProofs parts55 :=
  ⟨defense1508, defense974, defense2512, defense3484, defense3143, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response55 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (64 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (64 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts55 parts55_defended (by decide +kernel)

def parts56 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[27, 29, 34, 37, 47, 30, 39, 48, 35, 45], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[53, 58, 60, 50, 55, 54, 59, 68, 73, 51, 56, 69, 72], [0x1c, 0x183, 0x229, 0x452, 0x600, 0x860, 0x880, 0x1100]⟩,
   ⟨[87, 95, 90, 94, 92, 99, 85, 98, 97, 88, 89, 79, 83, 75, 82, 96, 86], [0x1c, 0xc28, 0x1280, 0x1803, 0x2021, 0x2046, 0x2800, 0x4111, 0x5000, 0x81a2, 0x10641, 0x18000]⟩,
   ⟨[109, 114, 106, 107, 108, 112, 113, 118, 102, 117, 101, 103, 116], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[24, 44], [0x3]⟩,
   ⟨[25, 100], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 66], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[19, 119], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 93], [0x3]⟩]

theorem parts56_defended : PartsProofs parts56 :=
  ⟨defense869, defense473, defense3029, defense3482, defense2749, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response56 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (65 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (65 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts56 parts56_defended (by decide +kernel)

def parts57 : List (Part 125) :=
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
   ⟨[41, 116], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts57_defended : PartsProofs parts57 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response57 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (66 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (66 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts57 parts57_defended (by decide +kernel)

def parts58 : List (Part 125) :=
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
   ⟨[15, 41], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts58_defended : PartsProofs parts58 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response58 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (67 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (67 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts58 parts58_defended (by decide +kernel)

def parts59 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 75, 95, 98, 83, 88, 85, 97, 94, 93, 90, 84, 87, 82], [0x3, 0x238, 0x446, 0x700, 0x901, 0x1015, 0x1060, 0x1202, 0x2810, 0x3080]⟩,
   ⟨[106, 118, 112, 100, 124, 113, 107, 111, 117, 105, 123, 110, 122, 108, 101, 119], [0x1f, 0x8a4, 0xa08, 0x1144, 0x1410, 0x2004, 0x2241, 0x2422, 0x4008, 0x4081, 0x8010, 0x8102]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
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

theorem parts59_defended : PartsProofs parts59 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response59 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (68 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (68 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts59 parts59_defended (by decide +kernel)

def parts60 : List (Part 125) :=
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

theorem parts60_defended : PartsProofs parts60 :=
  ⟨defense371, defense676, defense2512, defense3491, defense3496, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response60 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (69 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (69 : Fin 125)) (TicTacToe.Bitboard.put o6 (24 : Fin 125)) parts60 parts60_defended (by decide +kernel)

def parts61 : List (Part 125) :=
  [⟨[24, 6, 12, 18, 8, 7, 11, 16, 13, 17], [0xf, 0x32, 0xc2, 0x118, 0x144, 0x224, 0x288]⟩,
   ⟨[35, 45, 46, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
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
   ⟨[9, 59], [0x3]⟩,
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

theorem parts61_defended : PartsProofs parts61 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response61 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (70 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (70 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts61 parts61_defended (by decide +kernel)

def parts62 : List (Part 125) :=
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
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 60], [0x3]⟩]

theorem parts62_defended : PartsProofs parts62 :=
  ⟨defense869, defense494, defense2512, defense3468, defense3239, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response62 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (71 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (71 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts62 parts62_defended (by decide +kernel)

def parts63 : List (Part 125) :=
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
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 60], [0x3]⟩]

theorem parts63_defended : PartsProofs parts63 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response63 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (72 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (72 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts63 parts63_defended (by decide +kernel)


end FiveCube.Take31Postblock
