import FiveCube.H24Guard.Leaves8
import FiveCube.H24Guard.Positions

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts144 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 65, 70, 90, 45], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[101, 61, 21, 41, 51, 56, 6, 31, 11, 111, 121], [0xf, 0x11, 0x32, 0xe0, 0x144, 0x302, 0x601]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 13, 63, 88, 103, 23, 73, 98, 53, 78, 18], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 79, 4, 54, 94, 89, 34, 64, 44, 69, 59, 39], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[26, 28], [0x3]⟩,
   ⟨[36, 38], [0x3]⟩,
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

theorem parts144_defended : PartsProofs parts144 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response144 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (37 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (37 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts144 parts144_defended (by decide +kernel)

def parts145 : List (Part 125) :=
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

theorem parts145_defended : PartsProofs parts145 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response145 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (38 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (38 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts145 parts145_defended (by decide +kernel)

def parts146 : List (Part 125) :=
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
   ⟨[44, 49], [0x3]⟩,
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
   ⟨[104, 109], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts146_defended : PartsProofs parts146 :=
  ⟨defense268, defense389, defense369, defense198, defense318, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response146 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (39 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (39 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts146 parts146_defended (by decide +kernel)

def parts147 : List (Part 125) :=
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

theorem parts147_defended : PartsProofs parts147 :=
  ⟨defense343, defense277, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response147 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (40 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (40 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts147 parts147_defended (by decide +kernel)

def parts148 : List (Part 125) :=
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
   ⟨[15, 67], [0x3]⟩]

theorem parts148_defended : PartsProofs parts148 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response148 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (41 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (41 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts148 parts148_defended (by decide +kernel)

def parts149 : List (Part 125) :=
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

theorem parts149_defended : PartsProofs parts149 :=
  ⟨defense268, defense375, defense369, defense205, defense249, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response149 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (42 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (42 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts149 parts149_defended (by decide +kernel)

def parts150 : List (Part 125) :=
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
   ⟨[39, 49], [0x3]⟩,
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
   ⟨[104, 109], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts150_defended : PartsProofs parts150 :=
  ⟨defense268, defense389, defense369, defense198, defense318, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response150 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (44 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (44 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts150 parts150_defended (by decide +kernel)

def parts151 : List (Part 125) :=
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

theorem parts151_defended : PartsProofs parts151 :=
  ⟨defense268, defense375, defense369, defense205, defense249, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response151 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (45 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (45 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts151 parts151_defended (by decide +kernel)

def parts152 : List (Part 125) :=
  [⟨[55, 60, 25, 80, 85, 30, 35, 70, 65, 95, 40], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[101, 121, 106, 111, 21, 6, 11, 71, 26, 31, 36, 51, 66], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[63, 53, 118, 18, 3, 113, 13, 103], [0x3, 0x58, 0x61, 0x92, 0xa4]⟩,
   ⟨[104, 109, 79, 29, 54, 89, 94, 59, 44, 34, 39, 69, 64], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 19], [0x3]⟩,
   ⟨[27, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[45, 49], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[73, 74], [0x3]⟩,
   ⟨[76, 78], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[86, 88], [0x3]⟩,
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 116], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[5, 57], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts152_defended : PartsProofs parts152 :=
  ⟨defense343, defense388, defense369, defense48, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response152 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (46 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (98 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (46 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (98 : Fin 125)) parts152 parts152_defended (by decide +kernel)

def parts153 : List (Part 125) :=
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

theorem parts153_defended : PartsProofs parts153 :=
  ⟨defense268, defense394, defense369, defense205, defense197, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response153 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (47 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (47 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts153 parts153_defended (by decide +kernel)

def parts154 : List (Part 125) :=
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

theorem parts154_defended : PartsProofs parts154 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response154 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (49 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (49 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts154 parts154_defended (by decide +kernel)

def parts155 : List (Part 125) :=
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
   ⟨[52, 53], [0x3]⟩,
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

theorem parts155_defended : PartsProofs parts155 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response155 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (50 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (50 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts155 parts155_defended (by decide +kernel)

def parts156 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 70, 80, 85, 90, 60, 65, 5], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[21, 41, 11, 6, 111, 36, 106, 121, 61, 101, 56, 26], [0xd, 0x134, 0x2d0, 0x303, 0x448, 0x500, 0xa00]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[103, 53, 3, 78, 113, 73, 23, 98, 13, 88, 68], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 54, 4, 79, 64, 69, 34, 94, 39, 89, 84, 44], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[55, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[82, 83], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 108], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[12, 20], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts156_defended : PartsProofs parts156 :=
  ⟨defense293, defense368, defense369, defense293, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response156 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (51 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (51 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts156 parts156_defended (by decide +kernel)

def parts157 : List (Part 125) :=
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
   ⟨[50, 53], [0x3]⟩,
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

theorem parts157_defended : PartsProofs parts157 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response157 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (52 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (52 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts157 parts157_defended (by decide +kernel)

def parts158 : List (Part 125) :=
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

theorem parts158_defended : PartsProofs parts158 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response158 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (53 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (53 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts158 parts158_defended (by decide +kernel)

def parts159 : List (Part 125) :=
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

theorem parts159_defended : PartsProofs parts159 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response159 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (54 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (54 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts159 parts159_defended (by decide +kernel)


end FiveCube.H24Guard
