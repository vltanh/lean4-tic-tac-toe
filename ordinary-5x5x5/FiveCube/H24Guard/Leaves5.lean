import FiveCube.H24Guard.Leaves4
import FiveCube.H24Guard.Positions

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts80 : List (Part 125) :=
  [⟨[65, 70, 55, 60, 90, 45, 30, 35, 80, 85, 20], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[111, 36, 61, 11, 101, 106, 26, 51, 6], [0xf, 0x31, 0x84, 0xd0, 0x108]⟩,
   ⟨[2, 77, 82, 92, 97, 7, 17, 22, 102, 42, 47, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 63, 3, 53, 73, 23, 78, 83, 98, 113, 18, 68, 103], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[104, 114, 79, 54, 29, 84, 94, 39, 69, 64, 59, 44, 34], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[27, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 57], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 109], [0x3]⟩,
   ⟨[110, 112], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[25, 49], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 93], [0x3]⟩]

theorem parts80_defended : PartsProofs parts80 :=
  ⟨defense293, defense167, defense369, defense398, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response80 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (89 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (89 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts80 parts80_defended (by decide +kernel)

def parts81 : List (Part 125) :=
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
   ⟨[15, 115], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts81_defended : PartsProofs parts81 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response81 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (90 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (90 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts81 parts81_defended (by decide +kernel)

def parts82 : List (Part 125) :=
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
   ⟨[67, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts82_defended : PartsProofs parts82 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response82 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (92 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (92 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts82 parts82_defended (by decide +kernel)

def parts83 : List (Part 125) :=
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
   ⟨[18, 118], [0x3]⟩,
   ⟨[19, 119], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts83_defended : PartsProofs parts83 :=
  ⟨defense220, defense309, defense369, defense343, defense397, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response83 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (93 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (93 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts83 parts83_defended (by decide +kernel)

def parts84 : List (Part 125) :=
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
   ⟨[19, 119], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts84_defended : PartsProofs parts84 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response84 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (94 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (94 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts84 parts84_defended (by decide +kernel)

def parts85 : List (Part 125) :=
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

theorem parts85_defended : PartsProofs parts85 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response85 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (95 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (95 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts85 parts85_defended (by decide +kernel)

def parts86 : List (Part 125) :=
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
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[4, 64], [0x3]⟩]

theorem parts86_defended : PartsProofs parts86 :=
  ⟨defense218, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response86 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (97 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (97 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts86 parts86_defended (by decide +kernel)

def parts87 : List (Part 125) :=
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
   ⟨[56, 57], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[25, 49], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts87_defended : PartsProofs parts87 :=
  ⟨defense293, defense128, defense369, defense386, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response87 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (98 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (98 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts87 parts87_defended (by decide +kernel)

def parts88 : List (Part 125) :=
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

theorem parts88_defended : PartsProofs parts88 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response88 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (99 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (99 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts88 parts88_defended (by decide +kernel)

def parts89 : List (Part 125) :=
  [⟨[8, 16, 6, 18, 10, 2, 7, 13, 11, 17], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[35, 36, 37, 39, 49, 27, 42, 26, 40, 25, 44], [0xf, 0x64, 0x214, 0x2a0, 0x301, 0x418, 0x540]⟩,
   ⟨[50, 59, 73, 56, 71, 69, 68, 66, 55, 54, 53, 70], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[89, 85, 87, 88, 84, 75, 95, 97, 98, 77, 78], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[111, 112, 106, 107, 117, 116, 109, 104, 119, 113, 121, 122, 108], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[29, 79], [0x3]⟩,
   ⟨[30, 80], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[65, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[4, 64], [0x3]⟩]

theorem parts89_defended : PartsProofs parts89 :=
  ⟨defense198, defense325, defense370, defense288, defense398, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response89 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (101 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (101 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts89 parts89_defended (by decide +kernel)

def parts90 : List (Part 125) :=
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
   ⟨[23, 73], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts90_defended : PartsProofs parts90 :=
  ⟨defense220, defense309, defense369, defense343, defense397, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response90 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (102 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (102 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts90 parts90_defended (by decide +kernel)

def parts91 : List (Part 125) :=
  [⟨[65, 70, 55, 60, 90, 45, 30, 35, 80, 85, 20], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[36, 61, 111, 56, 106, 6, 21, 51, 101], [0x7, 0x60, 0x8a, 0x114, 0x180]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 88, 18, 93, 98, 68, 73, 3, 113, 78, 118, 23, 63], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[7, 8], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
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
   ⟨[15, 119], [0x3]⟩]

theorem parts91_defended : PartsProofs parts91 :=
  ⟨defense293, defense115, defense369, defense400, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response91 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (103 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (103 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts91 parts91_defended (by decide +kernel)

def parts92 : List (Part 125) :=
  [⟨[65, 55, 60, 70, 90, 30, 35, 45, 85, 95, 5], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[51, 101, 66, 106, 6, 21, 61, 111, 11], [0x3, 0x45, 0x8a, 0x130, 0x1c0]⟩,
   ⟨[27, 77, 92, 82, 97, 42, 32, 47, 102, 7, 22, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[114, 109, 89, 39, 64, 84, 34, 94, 29, 44, 54, 4, 69], [0x3, 0x1d, 0x62, 0xa4, 0x348, 0x8d0, 0xd00, 0x1280, 0x1410]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 17], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[36, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[98, 99], [0x3]⟩,
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 112], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[25, 37], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts92_defended : PartsProofs parts92 :=
  ⟨defense293, defense99, defense369, defense386, defense377, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response92 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (104 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (104 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts92 parts92_defended (by decide +kernel)

def parts93 : List (Part 125) :=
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
   ⟨[5, 30], [0x3]⟩,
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

theorem parts93_defended : PartsProofs parts93 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response93 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (105 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (105 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts93 parts93_defended (by decide +kernel)

def parts94 : List (Part 125) :=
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
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[8, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[31, 49], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts94_defended : PartsProofs parts94 :=
  ⟨defense343, defense115, defense369, defense386, defense378, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response94 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (106 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (106 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts94 parts94_defended (by decide +kernel)

def parts95 : List (Part 125) :=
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

theorem parts95_defended : PartsProofs parts95 :=
  ⟨defense220, defense289, defense369, defense268, defense385, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response95 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (107 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (107 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts95 parts95_defended (by decide +kernel)


end FiveCube.H24Guard
