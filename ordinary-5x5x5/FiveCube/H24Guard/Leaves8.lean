import FiveCube.H24Guard.Leaves7
import FiveCube.H24Guard.Positions

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts128 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[61, 36, 111, 11, 51, 31, 106, 6, 26, 101, 21], [0xf, 0x11, 0xe0, 0x244, 0x310, 0x488, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 63, 13, 88, 103, 73, 23, 98, 3, 78, 58], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 84, 29, 44, 89, 74, 39, 34, 94, 69, 64], [0x3, 0x15, 0x20a, 0x330, 0x44c, 0xc20, 0x1140, 0x1600, 0x1880]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 59], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[70, 71], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[82, 83], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts128_defended : PartsProofs parts128 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response128 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (19 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (19 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts128 parts128_defended (by decide +kernel)

def parts129 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[101, 61, 21, 41, 51, 56, 6, 31, 11, 111, 121], [0xf, 0x11, 0x32, 0xe0, 0x144, 0x302, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 13, 63, 88, 103, 23, 73, 98, 53, 78, 18], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[15, 19], [0x3]⟩,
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
   ⟨[115, 116], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[12, 16], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 83], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts129_defended : PartsProofs parts129 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response129 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (20 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (20 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts129 parts129_defended (by decide +kernel)

def parts130 : List (Part 125) :=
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
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 84], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[104, 109], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts130_defended : PartsProofs parts130 :=
  ⟨defense268, defense389, defense369, defense198, defense318, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response130 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (21 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (21 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts130 parts130_defended (by decide +kernel)

def parts131 : List (Part 125) :=
  [⟨[20, 45, 70, 30, 40, 55, 65, 35, 60, 80, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[51, 61, 66, 56, 26, 101, 21, 11, 6, 111, 106], [0xf, 0x31, 0x62, 0x1c0, 0x282, 0x508, 0x620]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 2, 117, 122, 7], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[63, 113, 13, 88, 73, 103, 3, 78, 23, 98, 108], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[17, 18], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[85, 86], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 123], [0x3]⟩,
   ⟨[12, 16], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts131_defended : PartsProofs parts131 :=
  ⟨defense268, defense316, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response131 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (22 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (22 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts131 parts131_defended (by decide +kernel)

def parts132 : List (Part 125) :=
  [⟨[13, 12, 10, 11, 8, 6, 17, 15, 16, 3, 2], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[39, 29, 42, 40, 25, 37, 35, 27], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[50, 65, 66, 68, 69, 51, 53, 54, 70, 58, 59, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 85, 97, 98, 95, 77, 78, 83, 80, 87, 89, 75, 84], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[107, 111, 106, 112, 113, 117, 118, 108, 116, 114, 122, 109, 121], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[79, 104], [0x3]⟩,
   ⟨[30, 55], [0x3]⟩,
   ⟨[31, 56], [0x3]⟩,
   ⟨[7, 32], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[20, 45], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[41, 93], [0x3]⟩,
   ⟨[4, 94], [0x3]⟩]

theorem parts132_defended : PartsProofs parts132 :=
  ⟨defense311, defense48, defense369, defense392, defense396, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response132 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (23 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (23 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts132 parts132_defended (by decide +kernel)

def parts133 : List (Part 125) :=
  [⟨[20, 45, 70, 35, 40, 60, 65, 30, 55, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[21, 41, 101, 61, 6, 56, 106, 11, 51, 26, 111], [0xf, 0x70, 0x91, 0x128, 0x304, 0x444, 0x488]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 88, 13, 63, 103, 98, 23, 73, 3, 53, 83], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[7, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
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

theorem parts133_defended : PartsProofs parts133 :=
  ⟨defense268, defense327, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response133 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (25 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (25 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts133 parts133_defended (by decide +kernel)

def parts134 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[101, 61, 21, 41, 51, 56, 6, 31, 11, 111, 121], [0xf, 0x11, 0x32, 0xe0, 0x144, 0x302, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 13, 63, 88, 103, 23, 73, 98, 53, 78, 18], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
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
   ⟨[115, 116], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 83], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts134_defended : PartsProofs parts134 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response134 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (26 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (26 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts134 parts134_defended (by decide +kernel)

def parts135 : List (Part 125) :=
  [⟨[20, 45, 70, 35, 40, 60, 65, 30, 55, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[11, 61, 111, 36, 6, 56, 101, 51, 26, 21, 121], [0xf, 0x30, 0xa2, 0x1c0, 0x211, 0x242, 0x444]⟩,
   ⟨[2, 77, 82, 92, 97, 7, 17, 22, 102, 42, 47, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[78, 103, 3, 53, 98, 113, 13, 63, 23, 73, 108], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[109, 104, 59, 34, 84, 54, 29, 39, 69, 44, 64, 89, 94], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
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

theorem parts135_defended : PartsProofs parts135 :=
  ⟨defense268, defense309, defense369, defense293, defense379, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response135 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (27 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (27 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts135 parts135_defended (by decide +kernel)

def parts136 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[101, 61, 21, 41, 51, 56, 6, 31, 11, 111, 121], [0xf, 0x11, 0x32, 0xe0, 0x144, 0x302, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 13, 63, 88, 103, 23, 73, 98, 53, 78, 18], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 29], [0x3]⟩,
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
   ⟨[115, 116], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 83], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts136_defended : PartsProofs parts136 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response136 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (28 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (28 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts136 parts136_defended (by decide +kernel)

def parts137 : List (Part 125) :=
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
   ⟨[115, 116], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 83], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts137_defended : PartsProofs parts137 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response137 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (29 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (29 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts137 parts137_defended (by decide +kernel)

def parts138 : List (Part 125) :=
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
   ⟨[25, 40], [0x3]⟩,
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

theorem parts138_defended : PartsProofs parts138 :=
  ⟨defense268, defense375, defense369, defense205, defense249, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response138 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (30 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (30 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts138 parts138_defended (by decide +kernel)

def parts139 : List (Part 125) :=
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

theorem parts139_defended : PartsProofs parts139 :=
  ⟨defense268, defense375, defense369, defense205, defense249, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response139 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (31 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (31 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts139 parts139_defended (by decide +kernel)

def parts140 : List (Part 125) :=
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
   ⟨[37, 42], [0x3]⟩,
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

theorem parts140_defended : PartsProofs parts140 :=
  ⟨defense268, defense375, defense369, defense205, defense249, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response140 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (32 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (32 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts140 parts140_defended (by decide +kernel)

def parts141 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 70, 80, 85, 90, 60, 65, 5], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[16, 36, 26, 21, 6, 56, 106, 51, 111, 61, 101], [0x19, 0x70, 0x2a0, 0x302, 0x484, 0x540, 0x608]⟩,
   ⟨[7, 17, 117, 42, 92, 107, 32, 82, 2, 47, 97, 102], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 63, 13, 88, 103, 73, 23, 98, 3, 78, 68], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[54, 69, 39, 29, 44, 89, 79, 104, 119, 64, 59, 94, 109], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 11], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
   ⟨[25, 27], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[55, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts141_defended : PartsProofs parts141 :=
  ⟨defense293, defense335, defense369, defense293, defense392, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response141 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (34 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts141 parts141_defended (by decide +kernel)

def parts142 : List (Part 125) :=
  [⟨[55, 30, 65, 70, 15, 40, 20, 45, 80, 60, 10, 90], [0xa2, 0xc8, 0x103, 0x20d, 0x600, 0x834, 0x900]⟩,
   ⟨[61, 101, 21, 41, 11, 56, 6, 106, 51, 26, 121], [0xf, 0x11, 0x54, 0xe0, 0x121, 0x302, 0x482]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 88, 13, 63, 103, 98, 23, 73, 3, 53, 93], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 29, 54, 89, 94, 59, 44, 34, 39, 69, 64], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
   ⟨[25, 27], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 78], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[85, 86], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 111], [0x3]⟩,
   ⟨[115, 116], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[4, 16], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts142_defended : PartsProofs parts142 :=
  ⟨defense371, defense282, defense369, defense293, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response142 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (35 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (35 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts142 parts142_defended (by decide +kernel)

def parts143 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[101, 61, 21, 41, 51, 56, 6, 31, 11, 111, 121], [0xf, 0x11, 0x32, 0xe0, 0x144, 0x302, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 13, 63, 88, 103, 23, 73, 98, 53, 78, 18], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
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
   ⟨[115, 116], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 83], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts143_defended : PartsProofs parts143 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response143 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (36 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (36 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts143 parts143_defended (by decide +kernel)


end FiveCube.H24Guard
