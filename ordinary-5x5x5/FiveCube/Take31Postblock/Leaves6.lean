import FiveCube.Take31Postblock.Leaves5
import FiveCube.Take31Postblock.Positions

namespace FiveCube.Take31Postblock

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts96 : List (Part 125) :=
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
   ⟨[57, 82], [0x3]⟩,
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

theorem parts96_defended : PartsProofs parts96 :=
  ⟨defense869, defense473, defense2600, defense3487, defense3332, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response96 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (107 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (107 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts96 parts96_defended (by decide +kernel)

def parts97 : List (Part 125) :=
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
   ⟨[30, 60], [0x3]⟩]

theorem parts97_defended : PartsProofs parts97 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response97 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (108 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (108 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts97 parts97_defended (by decide +kernel)

def parts98 : List (Part 125) :=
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

theorem parts98_defended : PartsProofs parts98 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response98 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (109 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (109 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts98 parts98_defended (by decide +kernel)

def parts99 : List (Part 125) :=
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
   ⟨[10, 60], [0x3]⟩,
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

theorem parts99_defended : PartsProofs parts99 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response99 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (110 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (110 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts99 parts99_defended (by decide +kernel)

def parts100 : List (Part 125) :=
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

theorem parts100_defended : PartsProofs parts100 :=
  ⟨defense869, defense473, defense2512, defense3280, defense3471, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response100 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (111 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (76 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (111 : Fin 125)) (TicTacToe.Bitboard.put o6 (76 : Fin 125)) parts100 parts100_defended (by decide +kernel)

def parts101 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 15, 2, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[27, 29, 34, 37, 47, 30, 39, 48, 35, 45], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[73, 58, 68, 70, 55, 65, 74, 64, 72, 53, 56, 66, 54], [0x38, 0x149, 0x207, 0x412, 0x824, 0xc00, 0x10c0, 0x1200]⟩,
   ⟨[87, 95, 90, 94, 92, 99, 85, 98, 97, 88, 89, 79, 83, 75, 82, 96, 86], [0x1c, 0xc28, 0x1280, 0x1803, 0x2021, 0x2046, 0x2800, 0x4111, 0x5000, 0x81a2, 0x10641, 0x18000]⟩,
   ⟨[108, 106, 118, 100, 124, 103, 109, 101, 119, 113, 107, 111, 117], [0x1e, 0xa8, 0x150, 0x225, 0x443, 0x882, 0xa00, 0x1104, 0x1400]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[77, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[11, 36], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 116], [0x3]⟩,
   ⟨[17, 42], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[24, 49], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩]

theorem parts101_defended : PartsProofs parts101 :=
  ⟨defense1508, defense473, defense3075, defense3482, defense3034, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response101 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (112 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (112 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts101 parts101_defended (by decide +kernel)

def parts102 : List (Part 125) :=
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

theorem parts102_defended : PartsProofs parts102 :=
  ⟨defense869, defense473, defense2512, defense3280, defense3471, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response102 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (113 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (76 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (113 : Fin 125)) (TicTacToe.Bitboard.put o6 (76 : Fin 125)) parts102 parts102_defended (by decide +kernel)

def parts103 : List (Part 125) :=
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

theorem parts103_defended : PartsProofs parts103 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response103 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (114 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (114 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts103 parts103_defended (by decide +kernel)

def parts104 : List (Part 125) :=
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
   ⟨[15, 40], [0x3]⟩,
   ⟨[66, 116], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts104_defended : PartsProofs parts104 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response104 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (115 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (115 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts104 parts104_defended (by decide +kernel)

def parts105 : List (Part 125) :=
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
   ⟨[41, 66], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[30, 120], [0x3]⟩]

theorem parts105_defended : PartsProofs parts105 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response105 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (116 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (116 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts105 parts105_defended (by decide +kernel)

def parts106 : List (Part 125) :=
  [⟨[6, 12, 7, 11, 15, 23, 8, 16, 17, 13], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[35, 45, 48, 37, 39, 28, 47, 34, 27, 29], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 75, 79, 88, 83, 78, 86, 85, 96, 76, 95, 80, 93, 87, 94, 82], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[118, 112, 124, 100, 106, 122, 123, 115, 107, 120, 108, 119, 113, 114, 116, 102], [0x1f, 0x264, 0x288, 0x510, 0x1441, 0x2804, 0x3002, 0x4010, 0x4602, 0x4881, 0x8008, 0x8122]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[73, 98], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[30, 60], [0x3]⟩]

theorem parts106_defended : PartsProofs parts106 :=
  ⟨defense538, defense473, defense2512, defense3477, defense3473, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response106 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (117 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (41 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (117 : Fin 125)) (TicTacToe.Bitboard.put o6 (41 : Fin 125)) parts106 parts106_defended (by decide +kernel)

def parts107 : List (Part 125) :=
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

theorem parts107_defended : PartsProofs parts107 :=
  ⟨defense869, defense473, defense2512, defense3485, defense2733, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response107 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (118 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (118 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts107 parts107_defended (by decide +kernel)

def parts108 : List (Part 125) :=
  [⟨[6, 5, 7, 8, 16, 10, 13, 12, 19, 22, 18], [0xf, 0x11, 0xe0, 0x284, 0x448, 0x481, 0x510]⟩,
   ⟨[30, 32, 25, 35, 27, 37, 45, 47, 29, 39], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[53, 54, 59, 69, 74, 58, 68, 73, 51, 65, 70, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[96, 99, 97, 98, 95, 86, 79, 77, 84, 93, 92, 90, 87, 83, 80, 88, 85], [0x1f, 0x21, 0xc0, 0x142, 0xe00, 0x1202, 0x1484, 0x3050, 0x6100, 0xa208, 0x14810, 0x19020]⟩,
   ⟨[107, 113, 108, 112, 111, 117, 116, 106, 118, 114, 102, 109, 103], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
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
   ⟨[44, 94], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[72, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts108_defended : PartsProofs parts108 :=
  ⟨defense1508, defense974, defense2512, defense3484, defense3143, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response108 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (119 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (119 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts108 parts108_defended (by decide +kernel)

def parts109 : List (Part 125) :=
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
   ⟨[30, 60], [0x3]⟩]

theorem parts109_defended : PartsProofs parts109 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response109 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (120 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (120 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts109 parts109_defended (by decide +kernel)

def parts110 : List (Part 125) :=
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
   ⟨[30, 60], [0x3]⟩]

theorem parts110_defended : PartsProofs parts110 :=
  ⟨defense854, defense473, defense2512, defense3242, defense3474, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response110 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (122 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (96 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (122 : Fin 125)) (TicTacToe.Bitboard.put o6 (96 : Fin 125)) parts110 parts110_defended (by decide +kernel)

def parts111 : List (Part 125) :=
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

theorem parts111_defended : PartsProofs parts111 :=
  ⟨defense869, defense473, defense2512, defense3485, defense2733, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response111 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (123 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (120 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (123 : Fin 125)) (TicTacToe.Bitboard.put o6 (120 : Fin 125)) parts111 parts111_defended (by decide +kernel)


end FiveCube.Take31Postblock
