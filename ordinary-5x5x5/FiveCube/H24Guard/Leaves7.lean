import FiveCube.H24Guard.Leaves6
import FiveCube.H24Guard.Positions

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts112 : List (Part 125) :=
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

theorem parts112_defended : PartsProofs parts112 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response112 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (3 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (3 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts112 parts112_defended (by decide +kernel)

def parts113 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[61, 36, 111, 11, 51, 31, 106, 6, 26, 101, 21], [0xf, 0x11, 0xe0, 0x244, 0x310, 0x488, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 63, 13, 88, 103, 73, 23, 98, 3, 78, 58], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 84, 29, 44, 89, 74, 39, 34, 94, 69, 64], [0x3, 0x15, 0x20a, 0x330, 0x44c, 0xc20, 0x1140, 0x1600, 0x1880]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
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
   ⟨[12, 16], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts113_defended : PartsProofs parts113 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response113 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (4 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (4 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts113 parts113_defended (by decide +kernel)

def parts114 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 29, 54, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[31, 83, 59, 9, 55, 56, 84, 6, 80, 57, 109, 7, 105], [0xa1, 0x142, 0x234, 0x44c, 0x603, 0x888, 0xa00, 0x1110, 0x1400]⟩,
   ⟨[10, 13, 88, 38, 113, 85, 35, 110, 14, 36, 111, 89], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[18, 17, 19, 15, 65, 115, 69, 117, 67, 119], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[123, 122, 22, 98, 73, 45, 97, 71, 95, 70], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[16, 20], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[11, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[25, 30], [0x3]⟩,
   ⟨[32, 37], [0x3]⟩,
   ⟨[39, 44], [0x3]⟩,
   ⟨[50, 60], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[4, 34], [0x3]⟩]

theorem parts114_defended : PartsProofs parts114 :=
  ⟨defense268, defense394, defense369, defense205, defense197, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response114 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (5 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (5 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts114 parts114_defended (by decide +kernel)

def parts115 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 29, 54, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[83, 5, 57, 80, 82, 105, 107, 55, 7, 31, 59, 9, 106], [0x19, 0xaa, 0x154, 0x207, 0x484, 0x902, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[10, 13, 88, 38, 113, 85, 35, 110, 14, 36, 111, 89], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 119, 19, 115, 68, 42, 17, 65, 69, 117], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[73, 23, 98, 123, 70, 71, 22, 47, 20, 95, 121], [0xf, 0x31, 0xc0, 0x204, 0x310, 0x408]⟩,
   ⟨[4, 16], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[11, 21], [0x3]⟩,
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

theorem parts115_defended : PartsProofs parts115 :=
  ⟨defense268, defense389, defense369, defense198, defense318, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response115 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (6 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (6 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts115 parts115_defended (by decide +kernel)

def parts116 : List (Part 125) :=
  [⟨[20, 45, 70, 35, 40, 60, 65, 30, 55, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[21, 41, 101, 61, 6, 56, 106, 11, 51, 26, 111], [0xf, 0x70, 0x91, 0x128, 0x304, 0x444, 0x488]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 88, 13, 63, 103, 98, 23, 73, 3, 53, 83], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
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
   ⟨[12, 16], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts116_defended : PartsProofs parts116 :=
  ⟨defense268, defense327, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response116 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (7 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (7 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts116 parts116_defended (by decide +kernel)

def parts117 : List (Part 125) :=
  [⟨[20, 45, 70, 35, 40, 60, 65, 30, 55, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[21, 41, 101, 61, 6, 56, 106, 11, 51, 26, 111], [0xf, 0x70, 0x91, 0x128, 0x304, 0x444, 0x488]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 88, 13, 63, 103, 98, 23, 73, 3, 53, 83], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[7, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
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
   ⟨[12, 16], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts117_defended : PartsProofs parts117 :=
  ⟨defense268, defense327, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response117 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (8 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (8 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts117 parts117_defended (by decide +kernel)

def parts118 : List (Part 125) :=
  [⟨[20, 45, 70, 35, 40, 60, 65, 30, 55, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[21, 41, 101, 61, 6, 56, 106, 11, 51, 26, 111], [0xf, 0x70, 0x91, 0x128, 0x304, 0x444, 0x488]⟩,
   ⟨[27, 77, 82, 92, 97, 32, 42, 47, 102, 17, 22, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 88, 13, 63, 103, 98, 23, 73, 3, 53, 83], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[7, 8], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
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
   ⟨[12, 16], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts118_defended : PartsProofs parts118 :=
  ⟨defense268, defense327, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response118 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (9 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (9 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts118 parts118_defended (by decide +kernel)

def parts119 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[61, 36, 111, 11, 51, 31, 106, 6, 26, 101, 21], [0xf, 0x11, 0xe0, 0x244, 0x310, 0x488, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 63, 13, 88, 103, 73, 23, 98, 3, 78, 58], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 84, 29, 44, 89, 74, 39, 34, 94, 69, 64], [0x3, 0x15, 0x20a, 0x330, 0x44c, 0xc20, 0x1140, 0x1600, 0x1880]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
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
   ⟨[4, 16], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts119_defended : PartsProofs parts119 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response119 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (10 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (10 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts119 parts119_defended (by decide +kernel)

def parts120 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 29, 54, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[83, 5, 57, 80, 82, 105, 107, 55, 7, 31, 59, 9, 106], [0x19, 0xaa, 0x154, 0x207, 0x484, 0x902, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[10, 13, 88, 38, 113, 85, 35, 110, 14, 36, 111, 89], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 119, 19, 115, 68, 42, 17, 65, 69, 117], [0x3, 0x45, 0x89, 0x106, 0x190, 0x20a, 0x260]⟩,
   ⟨[73, 23, 98, 123, 70, 71, 22, 47, 20, 95, 121], [0xf, 0x31, 0xc0, 0x204, 0x310, 0x408]⟩,
   ⟨[4, 16], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[6, 21], [0x3]⟩,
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

theorem parts120_defended : PartsProofs parts120 :=
  ⟨defense268, defense389, defense369, defense198, defense318, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response120 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (11 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (11 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts120 parts120_defended (by decide +kernel)

def parts121 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[61, 36, 111, 11, 51, 31, 106, 6, 26, 101, 21], [0xf, 0x11, 0xe0, 0x244, 0x310, 0x488, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 63, 13, 88, 103, 73, 23, 98, 3, 78, 58], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 84, 29, 44, 89, 74, 39, 34, 94, 69, 64], [0x3, 0x15, 0x20a, 0x330, 0x44c, 0xc20, 0x1140, 0x1600, 0x1880]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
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
   ⟨[4, 16], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts121_defended : PartsProofs parts121 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response121 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (12 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (12 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts121 parts121_defended (by decide +kernel)

def parts122 : List (Part 125) :=
  [⟨[55, 60, 65, 70, 80, 35, 40, 45, 90, 95, 10], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[61, 66, 56, 51, 111, 16, 6, 21, 106, 26, 101], [0xf, 0x11, 0xe0, 0x144, 0x481, 0x510, 0x608]⟩,
   ⟨[2, 77, 97, 82, 92, 22, 7, 17, 27, 107, 117, 47], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[53, 103, 38, 73, 123, 63, 113, 3, 78, 23, 88], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[104, 109, 79, 29, 54, 89, 94, 59, 44, 34, 39, 69, 64], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[11, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[85, 86], [0x3]⟩,
   ⟨[98, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts122_defended : PartsProofs parts122 :=
  ⟨defense293, defense295, defense369, defense343, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response122 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (13 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (13 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts122 parts122_defended (by decide +kernel)

def parts123 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[61, 36, 111, 11, 51, 31, 106, 6, 26, 101, 21], [0xf, 0x11, 0xe0, 0x244, 0x310, 0x488, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 63, 13, 88, 103, 73, 23, 98, 3, 78, 58], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 84, 29, 44, 89, 74, 39, 34, 94, 69, 64], [0x3, 0x15, 0x20a, 0x330, 0x44c, 0xc20, 0x1140, 0x1600, 0x1880]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 12], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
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
   ⟨[4, 16], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts123_defended : PartsProofs parts123 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response123 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (14 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (14 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts123 parts123_defended (by decide +kernel)

def parts124 : List (Part 125) :=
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
   ⟨[66, 68], [0x3]⟩,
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
   ⟨[41, 67], [0x3]⟩]

theorem parts124_defended : PartsProofs parts124 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response124 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (15 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (15 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts124 parts124_defended (by decide +kernel)

def parts125 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[61, 36, 111, 11, 51, 31, 106, 6, 26, 101, 21], [0xf, 0x11, 0xe0, 0x244, 0x310, 0x488, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 63, 13, 88, 103, 73, 23, 98, 3, 78, 58], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 84, 29, 44, 89, 74, 39, 34, 94, 69, 64], [0x3, 0x15, 0x20a, 0x330, 0x44c, 0xc20, 0x1140, 0x1600, 0x1880]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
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

theorem parts125_defended : PartsProofs parts125 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response125 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (16 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (16 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts125 parts125_defended (by decide +kernel)

def parts126 : List (Part 125) :=
  [⟨[10, 35, 60, 30, 40, 55, 65, 45, 70, 80, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[101, 51, 111, 106, 121, 61, 21, 11, 36, 6, 56], [0x3, 0x1d, 0x61, 0x1a4, 0x2c0, 0x422, 0x608]⟩,
   ⟨[27, 77, 92, 82, 97, 42, 32, 47, 102, 7, 22, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 88, 13, 63, 103, 98, 23, 73, 3, 53, 93], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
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
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 116], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[16, 20], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts126_defended : PartsProofs parts126 :=
  ⟨defense268, defense234, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response126 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (17 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (17 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts126 parts126_defended (by decide +kernel)

def parts127 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[61, 36, 111, 11, 51, 31, 106, 6, 26, 101, 21], [0xf, 0x11, 0xe0, 0x244, 0x310, 0x488, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 63, 13, 88, 103, 73, 23, 98, 3, 78, 58], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 84, 29, 44, 89, 74, 39, 34, 94, 69, 64], [0x3, 0x15, 0x20a, 0x330, 0x44c, 0xc20, 0x1140, 0x1600, 0x1880]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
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

theorem parts127_defended : PartsProofs parts127 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response127 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (18 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (18 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts127 parts127_defended (by decide +kernel)


end FiveCube.H24Guard
