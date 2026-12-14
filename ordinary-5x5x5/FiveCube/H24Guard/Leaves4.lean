import FiveCube.H24Guard.Leaves3
import FiveCube.H24Guard.Positions

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts64 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[116, 101, 111, 26, 36, 6, 21, 51, 61], [0x7, 0x60, 0x8a, 0x114, 0x180]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[13, 63, 3, 53, 73, 23, 78, 83, 98, 113, 18, 68, 103], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[104, 109, 54, 4, 79, 64, 69, 34, 94, 39, 89, 84, 44], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[5, 9], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[27, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[41, 42], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[70, 74], [0x3]⟩,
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

theorem parts64_defended : PartsProofs parts64 :=
  ⟨defense288, defense115, defense369, defense398, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response64 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (71 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (71 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts64 parts64_defended (by decide +kernel)

def parts65 : List (Part 125) :=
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
   ⟨[23, 123], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts65_defended : PartsProofs parts65 :=
  ⟨defense220, defense309, defense369, defense343, defense397, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response65 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (73 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (73 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts65 parts65_defended (by decide +kernel)

def parts66 : List (Part 125) :=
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

theorem parts66_defended : PartsProofs parts66 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response66 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (74 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (74 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts66 parts66_defended (by decide +kernel)

def parts67 : List (Part 125) :=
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
   ⟨[76, 77], [0x3]⟩,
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

theorem parts67_defended : PartsProofs parts67 :=
  ⟨defense293, defense128, defense369, defense386, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response67 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (75 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (75 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts67 parts67_defended (by decide +kernel)

def parts68 : List (Part 125) :=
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
   ⟨[77, 79], [0x3]⟩,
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

theorem parts68_defended : PartsProofs parts68 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response68 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (76 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (76 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts68 parts68_defended (by decide +kernel)

def parts69 : List (Part 125) :=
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
   ⟨[76, 79], [0x3]⟩,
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

theorem parts69_defended : PartsProofs parts69 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response69 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (77 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (77 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts69 parts69_defended (by decide +kernel)

def parts70 : List (Part 125) :=
  [⟨[55, 65, 60, 70, 30, 90, 85, 95, 35, 45, 15], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[36, 11, 61, 111, 26, 21, 71, 121, 51, 101, 6], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[2, 7, 82, 32, 107, 77, 27, 102, 22, 42, 117, 97], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[18, 8, 3, 13, 63, 103, 68, 118, 53, 113], [0xf, 0x30, 0xc1, 0x124, 0x150, 0x218, 0x2a0]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[5, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[17, 19], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[40, 41], [0x3]⟩,
   ⟨[46, 47], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[73, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 116], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[12, 16], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[25, 49], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts70_defended : PartsProofs parts70 :=
  ⟨defense293, defense293, defense369, defense204, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response70 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (78 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (98 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (78 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (98 : Fin 125)) parts70 parts70_defended (by decide +kernel)

def parts71 : List (Part 125) :=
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

theorem parts71_defended : PartsProofs parts71 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response71 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (79 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (79 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts71 parts71_defended (by decide +kernel)

def parts72 : List (Part 125) :=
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
   ⟨[30, 105], [0x3]⟩,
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

theorem parts72_defended : PartsProofs parts72 :=
  ⟨defense220, defense289, defense369, defense268, defense385, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response72 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (80 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (80 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts72 parts72_defended (by decide +kernel)

def parts73 : List (Part 125) :=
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

theorem parts73_defended : PartsProofs parts73 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response73 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (82 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (82 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts73 parts73_defended (by decide +kernel)

def parts74 : List (Part 125) :=
  [⟨[16, 17, 8, 13, 3, 12, 7, 6, 5, 11, 10], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[39, 37, 35, 36, 44, 42, 25, 27, 26, 49, 30], [0xf, 0x30, 0xa2, 0x1c0, 0x211, 0x242, 0x444]⟩,
   ⟨[50, 65, 66, 68, 69, 51, 53, 54, 70, 58, 59, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 77, 86, 95, 97, 85, 87, 78, 79, 98, 89], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[107, 112, 106, 104, 109, 117, 115, 116, 114, 108, 122, 121, 113], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[23, 63], [0x3]⟩,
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

theorem parts74_defended : PartsProofs parts74 :=
  ⟨defense220, defense309, defense369, defense343, defense397, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response74 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (83 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (83 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts74 parts74_defended (by decide +kernel)

def parts75 : List (Part 125) :=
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
   ⟨[9, 34], [0x3]⟩,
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

theorem parts75_defended : PartsProofs parts75 :=
  ⟨defense198, defense289, defense369, defense268, defense391, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response75 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (84 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (84 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts75 parts75_defended (by decide +kernel)

def parts76 : List (Part 125) :=
  [⟨[8, 18, 7, 6, 5, 12, 16, 17, 2, 11, 10], [0x3, 0x1d, 0x61, 0xc2, 0x1a4, 0x248, 0x620]⟩,
   ⟨[37, 38, 35, 39, 27, 41, 40, 44, 26, 25, 49], [0xf, 0x11, 0xe0, 0x244, 0x310, 0x488, 0x601]⟩,
   ⟨[51, 53, 58, 68, 73, 56, 66, 71, 54, 65, 70, 59], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 78, 86, 97, 98, 87, 88, 75, 79, 95, 89], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[111, 112, 115, 117, 116, 107, 106, 113, 108, 109, 104, 122, 121], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[4, 29], [0x3]⟩,
   ⟨[30, 55], [0x3]⟩,
   ⟨[32, 82], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[13, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[34, 64], [0x3]⟩]

theorem parts76_defended : PartsProofs parts76 :=
  ⟨defense226, defense299, defense369, defense343, defense390, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response76 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (85 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (85 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts76 parts76_defended (by decide +kernel)

def parts77 : List (Part 125) :=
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
   ⟨[87, 88], [0x3]⟩,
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

theorem parts77_defended : PartsProofs parts77 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response77 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (86 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (86 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts77 parts77_defended (by decide +kernel)

def parts78 : List (Part 125) :=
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
   ⟨[86, 88], [0x3]⟩,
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

theorem parts78_defended : PartsProofs parts78 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response78 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (87 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (87 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts78 parts78_defended (by decide +kernel)

def parts79 : List (Part 125) :=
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

theorem parts79_defended : PartsProofs parts79 :=
  ⟨defense343, defense85, defense369, defense398, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response79 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_43 (88 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_43 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_43 (88 : Fin 125)) (TicTacToe.Bitboard.put o7_43 (46 : Fin 125)) parts79 parts79_defended (by decide +kernel)


end FiveCube.H24Guard
