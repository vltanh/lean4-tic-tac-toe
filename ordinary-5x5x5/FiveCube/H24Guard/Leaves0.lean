import FiveCube.H24Guard.Local3
import FiveCube.H24Guard.Positions

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts0 : List (Part 125) :=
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
   ⟨[95, 98], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[25, 49], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts0_defended : PartsProofs parts0 :=
  ⟨defense293, defense128, defense369, defense386, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response0 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (2 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (2 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts0 parts0_defended (by decide +kernel)

def parts1 : List (Part 125) :=
  [⟨[8, 18, 7, 6, 5, 12, 16, 17, 2, 11, 10], [0x3, 0x1d, 0x61, 0xc2, 0x1a4, 0x248, 0x620]⟩,
   ⟨[39, 37, 35, 36, 44, 42, 25, 27, 26, 49, 30], [0xf, 0x30, 0xa2, 0x1c0, 0x211, 0x242, 0x444]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 70, 56, 59, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 94, 75, 87, 97, 88, 98, 77, 78, 85, 95], [0x3, 0x98, 0x160, 0x184, 0x228, 0x450, 0x604]⟩,
   ⟨[107, 112, 106, 104, 109, 117, 115, 116, 114, 108, 122, 121, 113], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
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

theorem parts1_defended : PartsProofs parts1 :=
  ⟨defense226, defense309, defense369, defense251, defense397, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (3 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (3 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts1 parts1_defended (by decide +kernel)

def parts2 : List (Part 125) :=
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
   ⟨[34, 64], [0x3]⟩]

theorem parts2_defended : PartsProofs parts2 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response2 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (4 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (4 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts2 parts2_defended (by decide +kernel)

def parts3 : List (Part 125) :=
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
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts3_defended : PartsProofs parts3 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response3 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (5 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (5 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts3 parts3_defended (by decide +kernel)

def parts4 : List (Part 125) :=
  [⟨[55, 60, 75, 30, 35, 80, 85, 70, 65, 45, 90], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[61, 51, 26, 11, 111, 101, 16, 21, 106], [0x3, 0x19, 0x26, 0xc8, 0x130]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 63, 3, 53, 73, 23, 78, 83, 98, 113, 18, 68, 103], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[8, 9], [0x3]⟩,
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

theorem parts4_defended : PartsProofs parts4 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response4 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (6 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (6 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts4 parts4_defended (by decide +kernel)

def parts5 : List (Part 125) :=
  [⟨[65, 70, 55, 60, 90, 45, 30, 35, 80, 85, 20], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[36, 61, 111, 56, 106, 6, 21, 51, 101], [0x7, 0x60, 0x8a, 0x114, 0x180]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 88, 18, 93, 98, 68, 73, 3, 113, 78, 118, 23, 63], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[8, 9], [0x3]⟩,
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

theorem parts5_defended : PartsProofs parts5 :=
  ⟨defense293, defense115, defense369, defense400, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response5 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (7 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (7 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts5 parts5_defended (by decide +kernel)

def parts6 : List (Part 125) :=
  [⟨[55, 60, 75, 30, 35, 80, 85, 70, 65, 45, 90], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[61, 51, 26, 11, 111, 101, 16, 21, 106], [0x3, 0x19, 0x26, 0xc8, 0x130]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 63, 3, 53, 73, 23, 78, 83, 98, 113, 18, 68, 103], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[6, 9], [0x3]⟩,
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

theorem parts6_defended : PartsProofs parts6 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response6 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (8 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (8 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts6 parts6_defended (by decide +kernel)

def parts7 : List (Part 125) :=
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
   ⟨[34, 84], [0x3]⟩,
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

theorem parts7_defended : PartsProofs parts7 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response7 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (9 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (9 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts7 parts7_defended (by decide +kernel)

def parts8 : List (Part 125) :=
  [⟨[55, 60, 75, 30, 35, 80, 85, 70, 65, 45, 90], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[61, 51, 26, 11, 111, 101, 16, 21, 106], [0x3, 0x19, 0x26, 0xc8, 0x130]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 63, 3, 53, 73, 23, 78, 83, 98, 113, 18, 68, 103], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[6, 8], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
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
   ⟨[4, 20], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[37, 49], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts8_defended : PartsProofs parts8 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response8 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (10 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (10 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts8 parts8_defended (by decide +kernel)

def parts9 : List (Part 125) :=
  [⟨[65, 70, 55, 60, 90, 45, 30, 35, 80, 85, 20], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[36, 61, 111, 56, 106, 6, 21, 51, 101], [0x7, 0x60, 0x8a, 0x114, 0x180]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 88, 18, 93, 98, 68, 73, 3, 113, 78, 118, 23, 63], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[7, 8], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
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

theorem parts9_defended : PartsProofs parts9 :=
  ⟨defense293, defense115, defense369, defense400, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response9 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (11 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (11 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts9 parts9_defended (by decide +kernel)

def parts10 : List (Part 125) :=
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

theorem parts10_defended : PartsProofs parts10 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response10 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (12 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (12 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts10 parts10_defended (by decide +kernel)

def parts11 : List (Part 125) :=
  [⟨[8, 18, 7, 6, 5, 12, 16, 17, 2, 11, 10], [0x3, 0x1d, 0x61, 0xc2, 0x1a4, 0x248, 0x620]⟩,
   ⟨[39, 37, 35, 36, 44, 42, 25, 27, 26, 49, 30], [0xf, 0x30, 0xa2, 0x1c0, 0x211, 0x242, 0x444]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 70, 56, 59, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 94, 75, 87, 97, 88, 98, 77, 78, 85, 95], [0x3, 0x98, 0x160, 0x184, 0x228, 0x450, 0x604]⟩,
   ⟨[107, 112, 106, 104, 109, 117, 115, 116, 114, 108, 122, 121, 113], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[29, 79], [0x3]⟩,
   ⟨[55, 80], [0x3]⟩,
   ⟨[32, 82], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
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

theorem parts11_defended : PartsProofs parts11 :=
  ⟨defense226, defense309, defense369, defense251, defense397, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response11 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (13 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (13 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts11 parts11_defended (by decide +kernel)

def parts12 : List (Part 125) :=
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
   ⟨[39, 64], [0x3]⟩,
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

theorem parts12_defended : PartsProofs parts12 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response12 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (14 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (14 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts12 parts12_defended (by decide +kernel)

def parts13 : List (Part 125) :=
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
   ⟨[67, 119], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts13_defended : PartsProofs parts13 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response13 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (15 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (15 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts13 parts13_defended (by decide +kernel)

def parts14 : List (Part 125) :=
  [⟨[65, 55, 60, 70, 90, 30, 35, 45, 85, 95, 5], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[51, 101, 66, 106, 6, 21, 61, 111, 11], [0x3, 0x45, 0x8a, 0x130, 0x1c0]⟩,
   ⟨[27, 77, 92, 82, 97, 42, 32, 47, 102, 7, 22, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[114, 109, 89, 39, 64, 84, 34, 94, 29, 44, 54, 4, 69], [0x3, 0x1d, 0x62, 0xa4, 0x348, 0x8d0, 0xd00, 0x1280, 0x1410]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[17, 19], [0x3]⟩,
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
   ⟨[115, 116], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[104, 108], [0x3]⟩,
   ⟨[25, 37], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts14_defended : PartsProofs parts14 :=
  ⟨defense293, defense99, defense369, defense386, defense377, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response14 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (16 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (16 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts14 parts14_defended (by decide +kernel)

def parts15 : List (Part 125) :=
  [⟨[65, 55, 60, 70, 90, 30, 35, 45, 85, 95, 5], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[51, 101, 66, 106, 6, 21, 61, 111, 11], [0x3, 0x45, 0x8a, 0x130, 0x1c0]⟩,
   ⟨[27, 77, 92, 82, 97, 42, 32, 47, 102, 7, 22, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[73, 53, 63, 113, 93, 18, 88, 13, 23, 83, 78, 103, 3], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[114, 109, 89, 39, 64, 84, 34, 94, 29, 44, 54, 4, 69], [0x3, 0x1d, 0x62, 0xa4, 0x348, 0x8d0, 0xd00, 0x1280, 0x1410]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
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
   ⟨[115, 116], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[104, 108], [0x3]⟩,
   ⟨[25, 37], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts15_defended : PartsProofs parts15 :=
  ⟨defense293, defense99, defense369, defense386, defense377, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response15 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (17 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (17 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts15 parts15_defended (by decide +kernel)


end FiveCube.H24Guard
