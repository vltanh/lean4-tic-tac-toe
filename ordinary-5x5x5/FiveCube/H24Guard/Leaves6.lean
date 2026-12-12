import FiveCube.H24Guard.Leaves5
import FiveCube.H24Guard.Positions

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts96 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[66, 51, 61, 76, 36, 6, 21, 101, 111], [0x7, 0x60, 0x8a, 0x114, 0x180]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[109, 104, 34, 84, 59, 29, 4, 39, 44, 64, 94, 89, 69], [0x3, 0x1d, 0x62, 0x1a4, 0x644, 0xa80, 0xc08, 0x1210, 0x1500]⟩,
   ⟨[7, 9], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 79], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 98], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[8, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[31, 49], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts96_defended : PartsProofs parts96 :=
  ⟨defense343, defense115, defense369, defense386, defense378, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response96 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (108 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (108 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts96 parts96_defended (by decide +kernel)

def parts97 : List (Part 125) :=
  [⟨[16, 18, 12, 7, 2, 8, 13, 11, 10, 6, 5], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[44, 41, 42, 40, 49, 25, 37, 26, 36, 27, 35], [0xf, 0x11, 0x70, 0x244, 0x2a0, 0x428, 0x540]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 79, 75, 78, 97, 89, 85, 88, 95, 98, 84], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[111, 116, 113, 104, 114, 106, 105, 108, 119, 112, 121, 123, 117], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[4, 29], [0x3]⟩,
   ⟨[30, 80], [0x3]⟩,
   ⟨[32, 82], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[34, 64], [0x3]⟩]

theorem parts97_defended : PartsProofs parts97 :=
  ⟨defense220, defense289, defense369, defense293, defense397, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response97 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (109 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (109 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts97 parts97_defended (by decide +kernel)

def parts98 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[66, 51, 61, 76, 36, 6, 21, 101, 111], [0x7, 0x60, 0x8a, 0x114, 0x180]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[109, 104, 34, 84, 59, 29, 4, 39, 44, 64, 94, 89, 69], [0x3, 0x1d, 0x62, 0x1a4, 0x644, 0xa80, 0xc08, 0x1210, 0x1500]⟩,
   ⟨[7, 9], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 79], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 98], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[112, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[8, 12], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[31, 49], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts98_defended : PartsProofs parts98 :=
  ⟨defense343, defense115, defense369, defense386, defense378, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response98 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (110 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (110 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts98 parts98_defended (by decide +kernel)

def parts99 : List (Part 125) :=
  [⟨[8, 18, 7, 6, 5, 12, 16, 17, 2, 11, 10], [0x3, 0x1d, 0x61, 0xc2, 0x1a4, 0x248, 0x620]⟩,
   ⟨[39, 37, 35, 36, 44, 42, 25, 27, 26, 49, 30], [0xf, 0x30, 0xa2, 0x1c0, 0x211, 0x242, 0x444]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 70, 56, 59, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 94, 75, 87, 97, 88, 98, 77, 78, 85, 95], [0x3, 0x98, 0x160, 0x184, 0x228, 0x450, 0x604]⟩,
   ⟨[107, 112, 106, 104, 109, 117, 115, 116, 114, 108, 122, 121, 113], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[29, 79], [0x3]⟩,
   ⟨[55, 80], [0x3]⟩,
   ⟨[32, 82], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 119], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[4, 64], [0x3]⟩]

theorem parts99_defended : PartsProofs parts99 :=
  ⟨defense226, defense309, defense369, defense251, defense397, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response99 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (111 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (111 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts99 parts99_defended (by decide +kernel)

def parts100 : List (Part 125) :=
  [⟨[16, 8, 4, 12, 18, 3, 2, 10, 7, 11, 6], [0xf, 0x11, 0x32, 0x148, 0x288, 0x502, 0x601]⟩,
   ⟨[44, 41, 42, 40, 49, 25, 37, 26, 36, 27, 35], [0xf, 0x11, 0x70, 0x244, 0x2a0, 0x428, 0x540]⟩,
   ⟨[50, 55, 56, 58, 59, 51, 53, 54, 70, 68, 69, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 88, 85, 87, 79, 98, 95, 97, 75, 77, 83], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[108, 116, 106, 111, 109, 121, 107, 113, 119, 123, 117, 114, 122], [0x3, 0x2e, 0x55, 0x281, 0x502, 0x888, 0x910, 0x1220, 0x1440]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[28, 78], [0x3]⟩,
   ⟨[29, 104], [0x3]⟩,
   ⟨[30, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[65, 90], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[34, 64], [0x3]⟩]

theorem parts100_defended : PartsProofs parts100 :=
  ⟨defense279, defense289, defense369, defense293, defense383, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response100 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (112 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (112 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts100 parts100_defended (by decide +kernel)

def parts101 : List (Part 125) :=
  [⟨[55, 60, 75, 30, 35, 80, 85, 70, 65, 45, 90], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[11, 36, 61, 111, 21, 51, 101, 56, 106], [0xf, 0x11, 0x60, 0xa4, 0x148]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[23, 83, 18, 3, 73, 68, 53, 98, 78, 63, 103, 13, 118], [0x91, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1024, 0x1400]⟩,
   ⟨[104, 109, 54, 29, 79, 69, 64, 84, 39, 34, 44, 89, 94], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[6, 8], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[25, 49], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 93], [0x3]⟩]

theorem parts101_defended : PartsProofs parts101 :=
  ⟨defense343, defense128, defense369, defense393, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response101 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (113 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (113 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts101 parts101_defended (by decide +kernel)

def parts102 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[66, 51, 61, 76, 36, 6, 21, 101, 111], [0x7, 0x60, 0x8a, 0x114, 0x180]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[109, 104, 34, 84, 59, 29, 4, 39, 44, 64, 94, 89, 69], [0x3, 0x1d, 0x62, 0x1a4, 0x644, 0xa80, 0xc08, 0x1210, 0x1500]⟩,
   ⟨[7, 9], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 79], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 98], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 112], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[8, 12], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[31, 49], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts102_defended : PartsProofs parts102 :=
  ⟨defense343, defense115, defense369, defense386, defense378, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response102 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (114 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (114 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts102 parts102_defended (by decide +kernel)

def parts103 : List (Part 125) :=
  [⟨[8, 16, 6, 18, 10, 2, 7, 13, 11, 17], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[44, 41, 42, 40, 49, 25, 37, 26, 36, 27, 35], [0xf, 0x11, 0x70, 0x244, 0x2a0, 0x428, 0x540]⟩,
   ⟨[50, 51, 71, 56, 66, 70, 55, 65, 53, 59, 69, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[80, 75, 85, 77, 78, 87, 88, 79, 89, 97, 98], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[111, 106, 104, 114, 109, 108, 112, 113, 107, 116, 121, 118, 122], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[29, 54], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts103_defended : PartsProofs parts103 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response103 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (115 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (115 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts103 parts103_defended (by decide +kernel)

def parts104 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[66, 51, 61, 76, 36, 6, 21, 101, 111], [0x7, 0x60, 0x8a, 0x114, 0x180]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[109, 104, 34, 84, 59, 29, 4, 39, 44, 64, 94, 89, 69], [0x3, 0x1d, 0x62, 0x1a4, 0x644, 0xa80, 0xc08, 0x1210, 0x1500]⟩,
   ⟨[7, 9], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 79], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 98], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[8, 12], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[31, 49], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts104_defended : PartsProofs parts104 :=
  ⟨defense343, defense115, defense369, defense386, defense378, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response104 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (116 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (116 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts104 parts104_defended (by decide +kernel)

def parts105 : List (Part 125) :=
  [⟨[8, 16, 6, 18, 10, 2, 7, 13, 11, 17], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[44, 41, 42, 40, 49, 25, 37, 26, 36, 27, 35], [0xf, 0x11, 0x70, 0x244, 0x2a0, 0x428, 0x540]⟩,
   ⟨[50, 51, 71, 56, 66, 70, 55, 65, 53, 59, 69, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[80, 75, 85, 77, 78, 87, 88, 79, 89, 97, 98], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[111, 106, 104, 114, 109, 108, 112, 113, 107, 116, 121, 118, 122], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[29, 54], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts105_defended : PartsProofs parts105 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response105 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (117 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (117 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts105 parts105_defended (by decide +kernel)

def parts106 : List (Part 125) :=
  [⟨[55, 60, 75, 30, 35, 80, 85, 70, 65, 45, 90], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[61, 51, 26, 11, 111, 101, 16, 21, 106], [0x3, 0x19, 0x26, 0xc8, 0x130]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 63, 3, 53, 73, 23, 78, 83, 98, 113, 18, 68, 103], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[6, 8], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[15, 19], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[36, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 57], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[37, 49], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts106_defended : PartsProofs parts106 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response106 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (118 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (118 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts106 parts106_defended (by decide +kernel)

def parts107 : List (Part 125) :=
  [⟨[8, 16, 6, 18, 10, 2, 7, 13, 11, 17], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[44, 41, 42, 40, 49, 25, 37, 26, 36, 27, 35], [0xf, 0x11, 0x70, 0x244, 0x2a0, 0x428, 0x540]⟩,
   ⟨[50, 51, 71, 56, 66, 70, 55, 65, 53, 59, 69, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[80, 75, 85, 77, 78, 87, 88, 79, 89, 97, 98], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[111, 106, 104, 114, 109, 108, 112, 113, 107, 116, 121, 118, 122], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[29, 54], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts107_defended : PartsProofs parts107 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response107 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (119 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (119 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts107 parts107_defended (by decide +kernel)

def parts108 : List (Part 125) :=
  [⟨[16, 18, 12, 7, 2, 8, 13, 11, 10, 6, 5], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[44, 41, 42, 40, 49, 25, 37, 26, 36, 27, 35], [0xf, 0x11, 0x70, 0x244, 0x2a0, 0x428, 0x540]⟩,
   ⟨[50, 55, 58, 56, 59, 53, 51, 54, 65, 71, 74, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 79, 89, 77, 78, 87, 88, 75, 85, 97, 98], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[123, 122, 114, 113, 112, 104, 111, 109, 119, 117, 108, 106, 116], [0x3, 0x5c, 0x1a4, 0x212, 0x409, 0xc80, 0x1300, 0x1430, 0x1840]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[4, 29], [0x3]⟩,
   ⟨[30, 80], [0x3]⟩,
   ⟨[32, 82], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[64, 94], [0x3]⟩]

theorem parts108_defended : PartsProofs parts108 :=
  ⟨defense220, defense289, defense369, defense268, defense385, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response108 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (121 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (121 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts108 parts108_defended (by decide +kernel)

def parts109 : List (Part 125) :=
  [⟨[55, 60, 75, 30, 35, 80, 85, 70, 65, 45, 90], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[61, 51, 26, 11, 111, 101, 16, 21, 106], [0x3, 0x19, 0x26, 0xc8, 0x130]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 63, 3, 53, 73, 23, 78, 83, 98, 113, 18, 68, 103], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[6, 8], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[15, 19], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[36, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 57], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 123], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[37, 49], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts109_defended : PartsProofs parts109 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response109 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (122 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (122 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts109 parts109_defended (by decide +kernel)

def parts110 : List (Part 125) :=
  [⟨[55, 60, 75, 30, 35, 80, 85, 70, 65, 45, 90], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[61, 51, 26, 11, 111, 101, 16, 21, 106], [0x3, 0x19, 0x26, 0xc8, 0x130]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 63, 3, 53, 73, 23, 78, 83, 98, 113, 18, 68, 103], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[6, 8], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[15, 19], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[36, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 57], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[37, 49], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts110_defended : PartsProofs parts110 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response110 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (123 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (123 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts110 parts110_defended (by decide +kernel)

def parts111 : List (Part 125) :=
  [⟨[20, 45, 70, 35, 40, 60, 65, 30, 55, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[21, 41, 101, 61, 6, 56, 106, 11, 51, 26, 111], [0xf, 0x70, 0x91, 0x128, 0x304, 0x444, 0x488]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 88, 13, 63, 103, 98, 23, 73, 3, 53, 83], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[7, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 78], [0x3]⟩,
   ⟨[80, 84], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[8, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts111_defended : PartsProofs parts111 :=
  ⟨defense268, defense327, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response111 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (2 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (2 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts111 parts111_defended (by decide +kernel)


end FiveCube.H24Guard
