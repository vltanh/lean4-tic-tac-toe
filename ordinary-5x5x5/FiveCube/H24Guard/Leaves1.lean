import FiveCube.H24Guard.Leaves0
import FiveCube.H24Guard.Positions

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts16 : List (Part 125) :=
  [⟨[16, 17, 8, 13, 3, 12, 7, 6, 5, 11, 10], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[39, 37, 35, 36, 44, 42, 25, 27, 26, 49, 30], [0xf, 0x30, 0xa2, 0x1c0, 0x211, 0x242, 0x444]⟩,
   ⟨[50, 65, 66, 68, 69, 51, 53, 54, 70, 58, 59, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 77, 86, 95, 97, 85, 87, 78, 79, 98, 89], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[107, 112, 106, 104, 109, 117, 115, 116, 114, 108, 122, 121, 113], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[4, 29], [0x3]⟩,
   ⟨[55, 80], [0x3]⟩,
   ⟨[32, 82], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 119], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts16_defended : PartsProofs parts16 :=
  ⟨defense220, defense309, defense369, defense343, defense397, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response16 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (18 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (18 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts16 parts16_defended (by decide +kernel)

def parts17 : List (Part 125) :=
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
   ⟨[94, 119], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts17_defended : PartsProofs parts17 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response17 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (19 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (19 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts17 parts17_defended (by decide +kernel)

def parts18 : List (Part 125) :=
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
   ⟨[45, 95], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts18_defended : PartsProofs parts18 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response18 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (20 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (20 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts18 parts18_defended (by decide +kernel)

def parts19 : List (Part 125) :=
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

theorem parts19_defended : PartsProofs parts19 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response19 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (21 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (21 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts19 parts19_defended (by decide +kernel)

def parts20 : List (Part 125) :=
  [⟨[8, 13, 16, 12, 6, 7, 9, 17, 15, 11, 10], [0x3, 0xd, 0x71, 0xa8, 0x184, 0x214, 0x60a]⟩,
   ⟨[44, 41, 42, 40, 49, 25, 37, 26, 36, 27, 35], [0xf, 0x11, 0x70, 0x244, 0x2a0, 0x428, 0x540]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 50, 59, 69, 70], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 87, 75, 78, 85, 88, 79, 89, 95, 98], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[111, 106, 104, 114, 109, 108, 112, 113, 107, 116, 121, 118, 122], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[29, 54], [0x3]⟩,
   ⟨[30, 55], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[34, 84], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[65, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[47, 97], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[4, 64], [0x3]⟩]

theorem parts20_defended : PartsProofs parts20 :=
  ⟨defense218, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response20 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (22 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (22 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts20 parts20_defended (by decide +kernel)

def parts21 : List (Part 125) :=
  [⟨[16, 17, 8, 13, 3, 12, 7, 6, 5, 11, 10], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[39, 37, 35, 36, 44, 42, 25, 27, 26, 49, 30], [0xf, 0x30, 0xa2, 0x1c0, 0x211, 0x242, 0x444]⟩,
   ⟨[50, 65, 66, 68, 69, 51, 53, 54, 70, 58, 59, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 77, 86, 95, 97, 85, 87, 78, 79, 98, 89], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[107, 112, 106, 104, 109, 117, 115, 116, 114, 108, 122, 121, 113], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[4, 29], [0x3]⟩,
   ⟨[55, 80], [0x3]⟩,
   ⟨[32, 82], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 119], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts21_defended : PartsProofs parts21 :=
  ⟨defense220, defense309, defense369, defense343, defense397, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response21 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (23 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (23 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts21 parts21_defended (by decide +kernel)

def parts22 : List (Part 125) :=
  [⟨[65, 70, 55, 60, 90, 45, 30, 35, 80, 85, 20], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[11, 36, 61, 111, 21, 51, 101, 66, 106], [0xf, 0x11, 0x60, 0xa4, 0x148]⟩,
   ⟨[7, 17, 92, 42, 117, 82, 32, 107, 22, 27, 102, 97], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[6, 8], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 98], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[31, 49], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts22_defended : PartsProofs parts22 :=
  ⟨defense293, defense128, defense369, defense386, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response22 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (25 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (25 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts22 parts22_defended (by decide +kernel)

def parts23 : List (Part 125) :=
  [⟨[65, 70, 55, 60, 90, 45, 30, 35, 80, 85, 20], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[11, 36, 61, 111, 21, 51, 101, 66, 106], [0xf, 0x11, 0x60, 0xa4, 0x148]⟩,
   ⟨[7, 17, 92, 42, 117, 82, 32, 107, 22, 27, 102, 97], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[6, 8], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 98], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[31, 49], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts23_defended : PartsProofs parts23 :=
  ⟨defense293, defense128, defense369, defense386, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response23 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (26 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (26 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts23 parts23_defended (by decide +kernel)

def parts24 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[116, 101, 111, 26, 36, 6, 21, 51, 61], [0x7, 0x60, 0x8a, 0x114, 0x180]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 63, 3, 53, 73, 23, 78, 83, 98, 113, 18, 68, 103], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[104, 109, 54, 4, 79, 64, 69, 34, 94, 39, 89, 84, 44], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[5, 9], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[41, 42], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[70, 71], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[8, 12], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[25, 49], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 93], [0x3]⟩]

theorem parts24_defended : PartsProofs parts24 :=
  ⟨defense288, defense115, defense369, defense398, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response24 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (27 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (27 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts24 parts24_defended (by decide +kernel)

def parts25 : List (Part 125) :=
  [⟨[65, 70, 55, 60, 90, 45, 30, 35, 80, 85, 20], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[11, 36, 61, 111, 21, 51, 101, 66, 106], [0xf, 0x11, 0x60, 0xa4, 0x148]⟩,
   ⟨[7, 17, 92, 42, 117, 82, 32, 107, 22, 27, 102, 97], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[6, 8], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[25, 26], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 98], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[31, 49], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts25_defended : PartsProofs parts25 :=
  ⟨defense293, defense128, defense369, defense386, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response25 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (28 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (28 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts25 parts25_defended (by decide +kernel)

def parts26 : List (Part 125) :=
  [⟨[8, 16, 6, 18, 10, 2, 7, 13, 11, 17], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[44, 41, 42, 40, 49, 25, 37, 26, 36, 27, 35], [0xf, 0x11, 0x70, 0x244, 0x2a0, 0x428, 0x540]⟩,
   ⟨[50, 51, 71, 56, 66, 70, 55, 65, 53, 59, 69, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[80, 75, 85, 77, 78, 87, 88, 79, 89, 97, 98], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[111, 106, 104, 114, 109, 108, 112, 113, 107, 116, 121, 118, 122], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[4, 54], [0x3]⟩,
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
   ⟨[34, 64], [0x3]⟩]

theorem parts26_defended : PartsProofs parts26 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response26 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (29 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (29 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts26 parts26_defended (by decide +kernel)

def parts27 : List (Part 125) :=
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
   ⟨[5, 105], [0x3]⟩,
   ⟨[32, 82], [0x3]⟩,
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
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts27_defended : PartsProofs parts27 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response27 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (30 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (30 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts27 parts27_defended (by decide +kernel)

def parts28 : List (Part 125) :=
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
   ⟨[32, 82], [0x3]⟩,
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
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts28_defended : PartsProofs parts28 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response28 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (31 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (31 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts28 parts28_defended (by decide +kernel)

def parts29 : List (Part 125) :=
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
   ⟨[57, 82], [0x3]⟩,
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

theorem parts29_defended : PartsProofs parts29 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response29 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (32 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (32 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts29 parts29_defended (by decide +kernel)

def parts30 : List (Part 125) :=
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
   ⟨[4, 64], [0x3]⟩]

theorem parts30_defended : PartsProofs parts30 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response30 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (34 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts30 parts30_defended (by decide +kernel)

def parts31 : List (Part 125) :=
  [⟨[70, 60, 55, 65, 45, 85, 80, 90, 30, 40, 10], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[61, 36, 111, 11, 51, 56, 76, 101, 6], [0xf, 0x31, 0x84, 0xd0, 0x108]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[104, 109, 54, 4, 29, 64, 69, 34, 94, 89, 39, 84, 44], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xb00, 0x1140, 0x1490]⟩,
   ⟨[5, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 27], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[41, 42], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[58, 59], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 79], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 98], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 116], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[8, 20], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[25, 49], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts31_defended : PartsProofs parts31 :=
  ⟨defense293, defense167, defense369, defense386, defense380, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response31 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (35 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (35 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts31 parts31_defended (by decide +kernel)


end FiveCube.H24Guard
