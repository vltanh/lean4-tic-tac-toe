import FiveCube.H24Guard.Leaves11
import FiveCube.H24Guard.Positions

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts192 : List (Part 125) :=
  [⟨[2, 27, 52, 26, 28, 51, 53, 29, 54, 76, 78], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[5, 105, 7, 9, 6, 57, 83, 82, 107, 84, 59, 106, 56], [0x3, 0x1d, 0x61, 0x1a4, 0x2c0, 0x608, 0x902, 0x1420, 0x1810]⟩,
   ⟨[10, 35, 39, 36, 38, 14, 11, 13, 110, 86, 88, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 65, 69, 67, 17, 117, 19, 115, 15, 119], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[123, 122, 23, 47, 20, 71, 99, 73, 97, 70, 95], [0x3, 0x85, 0x10a, 0x2a0, 0x540, 0x610]⟩,
   ⟨[4, 8], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[12, 22], [0x3]⟩,
   ⟨[3, 18], [0x3]⟩,
   ⟨[25, 30], [0x3]⟩,
   ⟨[32, 37], [0x3]⟩,
   ⟨[44, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[80, 85], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[111, 121], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[103, 113], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts192_defended : PartsProofs parts192 :=
  ⟨defense268, defense375, defense369, defense205, defense249, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response192 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (90 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (90 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts192 parts192_defended (by decide +kernel)

def parts193 : List (Part 125) :=
  [⟨[13, 12, 10, 11, 8, 6, 17, 15, 16, 3, 2], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[37, 27, 49, 30, 25, 39, 35, 29], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[50, 53, 73, 58, 68, 70, 55, 65, 51, 59, 69, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 75, 77, 85, 79, 97, 89, 95, 82, 78, 84, 98, 83], [0x3, 0x49, 0x8a, 0x125, 0x216, 0x450, 0x8a0, 0x1500, 0x1a00]⟩,
   ⟨[111, 112, 115, 117, 116, 107, 106, 113, 108, 109, 104, 122, 121], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[4, 54], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[31, 56], [0x3]⟩,
   ⟨[7, 32], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[41, 93], [0x3]⟩,
   ⟨[64, 94], [0x3]⟩]

theorem parts193_defended : PartsProofs parts193 :=
  ⟨defense311, defense48, defense369, defense384, defense390, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response193 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (92 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (92 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts193 parts193_defended (by decide +kernel)

def parts194 : List (Part 125) :=
  [⟨[20, 45, 70, 35, 40, 60, 65, 30, 55, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[11, 61, 111, 36, 6, 56, 101, 51, 26, 21, 121], [0xf, 0x30, 0xa2, 0x1c0, 0x211, 0x242, 0x444]⟩,
   ⟨[2, 77, 82, 92, 97, 7, 17, 22, 102, 42, 47, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[78, 103, 3, 53, 98, 113, 13, 63, 23, 73, 108], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[25, 27], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 79], [0x3]⟩,
   ⟨[80, 83], [0x3]⟩,
   ⟨[86, 88], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts194_defended : PartsProofs parts194 :=
  ⟨defense268, defense309, defense369, defense293, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response194 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (93 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (93 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts194 parts194_defended (by decide +kernel)

def parts195 : List (Part 125) :=
  [⟨[5, 30, 55, 35, 40, 60, 65, 45, 70, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[61, 101, 21, 41, 11, 56, 6, 106, 51, 26, 121], [0xf, 0x11, 0x54, 0xe0, 0x121, 0x302, 0x482]⟩,
   ⟨[2, 97, 117, 47, 42, 82, 107, 32, 22, 77, 102, 17], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[3, 53, 38, 23, 73, 13, 63, 78, 103, 98, 113], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[64, 34, 54, 59, 69, 114, 89, 104, 79, 29, 84, 119, 44], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[7, 9], [0x3]⟩,
   ⟨[10, 12], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[25, 27], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[80, 83], [0x3]⟩,
   ⟨[86, 88], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 111], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[4, 8], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[31, 109], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts195_defended : PartsProofs parts195 :=
  ⟨defense268, defense282, defense370, defense343, defense376, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response195 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (94 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (94 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts195 parts195_defended (by decide +kernel)

def parts196 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[16, 36, 26, 21, 6, 56, 106, 51, 111, 61, 101], [0x19, 0x70, 0x2a0, 0x302, 0x484, 0x540, 0x608]⟩,
   ⟨[2, 27, 47, 32, 42, 22, 7, 17, 102, 82, 92, 122], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 103, 113, 3, 78, 13, 88, 53, 63, 23, 98], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[104, 109, 79, 29, 54, 89, 94, 59, 44, 34, 39, 69, 64], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[70, 71], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[97, 99], [0x3]⟩,
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 116], [0x3]⟩,
   ⟨[121, 123], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts196_defended : PartsProofs parts196 :=
  ⟨defense288, defense335, defense369, defense268, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response196 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (95 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (95 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts196 parts196_defended (by decide +kernel)

def parts197 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[16, 36, 26, 21, 6, 56, 106, 51, 111, 61, 101], [0x19, 0x70, 0x2a0, 0x302, 0x484, 0x540, 0x608]⟩,
   ⟨[2, 27, 47, 32, 42, 22, 7, 17, 102, 82, 92, 122], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 103, 113, 3, 78, 13, 88, 53, 63, 23, 98], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[104, 109, 79, 29, 54, 89, 94, 59, 44, 34, 39, 69, 64], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[70, 71], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 116], [0x3]⟩,
   ⟨[121, 123], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts197_defended : PartsProofs parts197 :=
  ⟨defense288, defense335, defense369, defense268, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response197 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (97 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (97 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts197 parts197_defended (by decide +kernel)

def parts198 : List (Part 125) :=
  [⟨[20, 45, 70, 30, 40, 55, 65, 35, 60, 80, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[61, 66, 56, 51, 111, 16, 6, 21, 106, 26, 101], [0xf, 0x11, 0xe0, 0x144, 0x481, 0x510, 0x608]⟩,
   ⟨[2, 27, 47, 32, 42, 22, 7, 17, 77, 107, 117, 97], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 103, 113, 3, 53, 13, 63, 78, 88, 23, 73], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[104, 109, 79, 29, 54, 89, 94, 59, 44, 34, 39, 69, 64], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[82, 83], [0x3]⟩,
   ⟨[85, 86], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 119], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts198_defended : PartsProofs parts198 :=
  ⟨defense268, defense295, defense369, defense268, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response198 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (98 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (98 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts198 parts198_defended (by decide +kernel)

def parts199 : List (Part 125) :=
  [⟨[13, 12, 10, 11, 8, 6, 17, 15, 16, 3, 2], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[37, 27, 49, 30, 25, 39, 35, 29], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[50, 53, 73, 58, 68, 70, 55, 65, 51, 59, 69, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 75, 77, 85, 79, 97, 89, 95, 82, 78, 84, 98, 83], [0x3, 0x49, 0x8a, 0x125, 0x216, 0x450, 0x8a0, 0x1500, 0x1a00]⟩,
   ⟨[111, 112, 115, 117, 116, 107, 106, 113, 108, 109, 104, 122, 121], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[4, 54], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[31, 56], [0x3]⟩,
   ⟨[7, 32], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[64, 94], [0x3]⟩]

theorem parts199_defended : PartsProofs parts199 :=
  ⟨defense311, defense48, defense369, defense384, defense390, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response199 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (99 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (99 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts199 parts199_defended (by decide +kernel)

def parts200 : List (Part 125) :=
  [⟨[13, 12, 10, 11, 8, 6, 17, 15, 16, 3, 2], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[37, 27, 49, 30, 25, 39, 35, 29], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[50, 53, 73, 58, 68, 70, 55, 65, 51, 59, 69, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 75, 77, 85, 79, 97, 89, 95, 82, 78, 84, 98, 83], [0x3, 0x49, 0x8a, 0x125, 0x216, 0x450, 0x8a0, 0x1500, 0x1a00]⟩,
   ⟨[111, 112, 115, 117, 116, 107, 106, 113, 108, 109, 104, 122, 121], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[4, 54], [0x3]⟩,
   ⟨[80, 105], [0x3]⟩,
   ⟨[31, 56], [0x3]⟩,
   ⟨[7, 32], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[64, 94], [0x3]⟩]

theorem parts200_defended : PartsProofs parts200 :=
  ⟨defense311, defense48, defense369, defense384, defense390, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response200 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (101 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (101 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts200 parts200_defended (by decide +kernel)

def parts201 : List (Part 125) :=
  [⟨[10, 35, 60, 30, 40, 55, 65, 45, 70, 80, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[11, 61, 111, 36, 6, 56, 101, 51, 26, 21, 121], [0xf, 0x30, 0xa2, 0x1c0, 0x211, 0x242, 0x444]⟩,
   ⟨[27, 77, 97, 82, 92, 47, 32, 42, 2, 107, 117, 22], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[108, 103, 113, 3, 78, 13, 88, 53, 63, 23, 98], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[7, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 17], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 73], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[85, 86], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[8, 20], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts201_defended : PartsProofs parts201 :=
  ⟨defense268, defense309, defense369, defense268, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response201 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (102 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (102 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts201 parts201_defended (by decide +kernel)

def parts202 : List (Part 125) :=
  [⟨[2, 27, 52, 26, 28, 51, 53, 29, 54, 76, 78], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[5, 105, 7, 9, 6, 57, 83, 82, 107, 84, 59, 106, 56], [0x3, 0x1d, 0x61, 0x1a4, 0x2c0, 0x608, 0x902, 0x1420, 0x1810]⟩,
   ⟨[10, 35, 39, 36, 38, 14, 11, 13, 110, 86, 88, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 65, 69, 67, 17, 117, 19, 115, 15, 119], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[123, 122, 23, 47, 20, 71, 99, 73, 97, 70, 95], [0x3, 0x85, 0x10a, 0x2a0, 0x540, 0x610]⟩,
   ⟨[4, 8], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[12, 22], [0x3]⟩,
   ⟨[3, 18], [0x3]⟩,
   ⟨[25, 30], [0x3]⟩,
   ⟨[32, 37], [0x3]⟩,
   ⟨[44, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[80, 85], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[111, 121], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 118], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts202_defended : PartsProofs parts202 :=
  ⟨defense268, defense375, defense369, defense205, defense249, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response202 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (103 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (103 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts202 parts202_defended (by decide +kernel)

def parts203 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 29, 54, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[83, 5, 57, 80, 82, 105, 107, 55, 7, 31, 59, 9, 106], [0x19, 0xaa, 0x154, 0x207, 0x484, 0x902, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[10, 13, 88, 38, 113, 85, 35, 110, 14, 36, 111, 89], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 119, 19, 115, 68, 42, 17, 65, 69, 117], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[73, 23, 98, 123, 70, 71, 22, 47, 20, 95, 121], [0xf, 0x31, 0xc0, 0x204, 0x310, 0x408]⟩,
   ⟨[4, 16], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[6, 11], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[8, 18], [0x3]⟩,
   ⟨[25, 30], [0x3]⟩,
   ⟨[32, 37], [0x3]⟩,
   ⟨[39, 44], [0x3]⟩,
   ⟨[50, 60], [0x3]⟩,
   ⟨[56, 61], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 84], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts203_defended : PartsProofs parts203 :=
  ⟨defense268, defense389, defense369, defense198, defense318, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response203 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (104 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (104 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts203 parts203_defended (by decide +kernel)

def parts204 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[101, 61, 21, 41, 51, 56, 6, 31, 11, 111, 121], [0xf, 0x11, 0x32, 0xe0, 0x144, 0x302, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 13, 63, 88, 103, 23, 73, 98, 53, 78, 18], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[82, 84], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[106, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 83], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts204_defended : PartsProofs parts204 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response204 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (105 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (105 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts204 parts204_defended (by decide +kernel)

def parts205 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[101, 61, 21, 41, 51, 56, 6, 31, 11, 111, 121], [0xf, 0x11, 0x32, 0xe0, 0x144, 0x302, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 13, 63, 88, 103, 23, 73, 98, 53, 78, 18], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[82, 84], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 83], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts205_defended : PartsProofs parts205 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response205 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (106 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (106 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts205 parts205_defended (by decide +kernel)

def parts206 : List (Part 125) :=
  [⟨[10, 35, 60, 30, 40, 55, 65, 45, 70, 80, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[101, 51, 111, 106, 121, 61, 21, 11, 36, 6, 56], [0x3, 0x1d, 0x61, 0x1a4, 0x2c0, 0x422, 0x608]⟩,
   ⟨[27, 77, 92, 82, 97, 42, 32, 47, 102, 7, 22, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 88, 13, 63, 103, 98, 23, 73, 3, 53, 93], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[17, 18], [0x3]⟩,
   ⟨[25, 26], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 78], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[85, 86], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[16, 20], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts206_defended : PartsProofs parts206 :=
  ⟨defense268, defense234, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response206 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (107 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (107 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts206 parts206_defended (by decide +kernel)

def parts207 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[101, 61, 21, 41, 51, 56, 6, 31, 11, 111, 121], [0xf, 0x11, 0x32, 0xe0, 0x144, 0x302, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 13, 63, 88, 103, 23, 73, 98, 53, 78, 18], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[82, 84], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 83], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts207_defended : PartsProofs parts207 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response207 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (108 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (108 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts207 parts207_defended (by decide +kernel)


end FiveCube.H24Guard
