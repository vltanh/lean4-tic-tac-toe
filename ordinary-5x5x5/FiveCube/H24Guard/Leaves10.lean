import FiveCube.H24Guard.Leaves9
import FiveCube.H24Guard.Positions

namespace FiveCube.H24Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts160 : List (Part 125) :=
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
   ⟨[50, 60], [0x3]⟩,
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

theorem parts160_defended : PartsProofs parts160 :=
  ⟨defense268, defense375, defense369, defense205, defense249, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response160 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (55 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (55 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts160 parts160_defended (by decide +kernel)

def parts161 : List (Part 125) :=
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
   ⟨[61, 66], [0x3]⟩,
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

theorem parts161_defended : PartsProofs parts161 :=
  ⟨defense268, defense389, defense369, defense198, defense318, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response161 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (56 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (56 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts161 parts161_defended (by decide +kernel)

def parts162 : List (Part 125) :=
  [⟨[20, 45, 70, 35, 40, 60, 65, 30, 55, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[21, 41, 101, 61, 6, 56, 106, 11, 51, 26, 111], [0xf, 0x70, 0x91, 0x128, 0x304, 0x444, 0x488]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 113, 13, 63, 98, 103, 3, 53, 23, 73, 108], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 54, 29, 79, 69, 64, 84, 39, 34, 44, 89, 94], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[25, 27], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[58, 59], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 78], [0x3]⟩,
   ⟨[80, 83], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts162_defended : PartsProofs parts162 :=
  ⟨defense268, defense327, defense369, defense293, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response162 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (57 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (57 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts162 parts162_defended (by decide +kernel)

def parts163 : List (Part 125) :=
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
   ⟨[63, 68], [0x3]⟩,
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

theorem parts163_defended : PartsProofs parts163 :=
  ⟨defense268, defense394, defense369, defense205, defense197, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response163 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (58 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (58 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts163 parts163_defended (by decide +kernel)

def parts164 : List (Part 125) :=
  [⟨[20, 45, 70, 35, 40, 60, 65, 30, 55, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[21, 41, 101, 61, 6, 56, 106, 11, 51, 26, 111], [0xf, 0x70, 0x91, 0x128, 0x304, 0x444, 0x488]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 113, 13, 63, 98, 103, 3, 53, 23, 73, 108], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[104, 109, 54, 29, 79, 69, 64, 84, 39, 34, 44, 89, 94], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[25, 27], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[76, 78], [0x3]⟩,
   ⟨[80, 83], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩]

theorem parts164_defended : PartsProofs parts164 :=
  ⟨defense268, defense327, defense369, defense293, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response164 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (59 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (59 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts164 parts164_defended (by decide +kernel)

def parts165 : List (Part 125) :=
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

theorem parts165_defended : PartsProofs parts165 :=
  ⟨defense268, defense375, defense369, defense205, defense249, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response165 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (60 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (60 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts165 parts165_defended (by decide +kernel)

def parts166 : List (Part 125) :=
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
   ⟨[21, 41], [0x3]⟩,
   ⟨[34, 94], [0x3]⟩]

theorem parts166_defended : PartsProofs parts166 :=
  ⟨defense268, defense389, defense369, defense198, defense318, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response166 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (61 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (61 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts166 parts166_defended (by decide +kernel)

def parts167 : List (Part 125) :=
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
   ⟨[58, 68], [0x3]⟩,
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

theorem parts167_defended : PartsProofs parts167 :=
  ⟨defense268, defense394, defense369, defense205, defense197, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response167 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (63 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (63 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts167 parts167_defended (by decide +kernel)

def parts168 : List (Part 125) :=
  [⟨[45, 30, 35, 40, 20, 55, 80, 85, 90, 60, 65], [0xf, 0x11, 0x62, 0x1c0, 0x284, 0x508, 0x620]⟩,
   ⟨[61, 51, 66, 21, 41, 11, 26, 16, 101, 111, 6, 31], [0x7, 0x119, 0x142, 0x221, 0x300, 0x4a8, 0xc00]⟩,
   ⟨[2, 27, 32, 42, 47, 7, 17, 22, 102, 92, 97, 107], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[113, 63, 13, 88, 103, 73, 23, 98, 3, 78, 58], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[74, 59, 69, 84, 44, 29, 39, 79, 89, 34, 94, 104, 114], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[18, 19], [0x3]⟩,
   ⟨[25, 28], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[56, 57], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[70, 71], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[82, 83], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 112], [0x3]⟩,
   ⟨[115, 117], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 109], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts168_defended : PartsProofs parts168 :=
  ⟨defense288, defense367, defense369, defense293, defense387, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response168 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (64 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (64 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts168 parts168_defended (by decide +kernel)

def parts169 : List (Part 125) :=
  [⟨[45, 40, 30, 35, 70, 90, 80, 85, 55, 60, 115], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[101, 51, 76, 61, 111, 66, 121, 21, 56, 106, 11], [0x7, 0x89, 0x12a, 0x251, 0x300, 0x418, 0x480]⟩,
   ⟨[2, 27, 42, 32, 47, 17, 7, 22, 102, 82, 97, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[3, 53, 38, 23, 73, 13, 63, 78, 103, 98, 113], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[104, 109, 79, 29, 54, 89, 94, 59, 44, 34, 39, 69, 64], [0x3, 0x1d, 0x64, 0x282, 0x708, 0x940, 0x1240, 0x1420, 0x1890]⟩,
   ⟨[6, 8], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[25, 26], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[67, 68], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 77], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[86, 88], [0x3]⟩,
   ⟨[95, 99], [0x3]⟩,
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[116, 118], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts169_defended : PartsProofs parts169 :=
  ⟨defense293, defense262, defense369, defense343, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response169 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (65 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (65 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts169 parts169_defended (by decide +kernel)

def parts170 : List (Part 125) :=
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
   ⟨[67, 68], [0x3]⟩,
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

theorem parts170_defended : PartsProofs parts170 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response170 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (66 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (66 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts170 parts170_defended (by decide +kernel)

def parts171 : List (Part 125) :=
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
   ⟨[15, 41], [0x3]⟩]

theorem parts171_defended : PartsProofs parts171 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response171 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (67 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (67 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts171 parts171_defended (by decide +kernel)

def parts172 : List (Part 125) :=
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

theorem parts172_defended : PartsProofs parts172 :=
  ⟨defense288, defense299, defense369, defense293, defense373, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response172 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (68 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (68 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts172 parts172_defended (by decide +kernel)

def parts173 : List (Part 125) :=
  [⟨[20, 45, 70, 35, 40, 60, 65, 30, 55, 85, 90], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[11, 61, 111, 36, 6, 56, 101, 51, 26, 21, 121], [0xf, 0x30, 0xa2, 0x1c0, 0x211, 0x242, 0x444]⟩,
   ⟨[2, 77, 92, 82, 97, 17, 7, 22, 102, 32, 47, 117], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 103, 113, 3, 53, 13, 63, 78, 88, 23, 73], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[39, 34, 79, 4, 89, 54, 84, 64, 59, 44, 104, 114, 94], [0x142, 0x1a0, 0x203, 0x42c, 0x891, 0xc00, 0x1054, 0x108a, 0x1200]⟩,
   ⟨[5, 9], [0x3]⟩,
   ⟨[10, 14], [0x3]⟩,
   ⟨[16, 18], [0x3]⟩,
   ⟨[25, 27], [0x3]⟩,
   ⟨[37, 38], [0x3]⟩,
   ⟨[50, 52], [0x3]⟩,
   ⟨[57, 58], [0x3]⟩,
   ⟨[66, 67], [0x3]⟩,
   ⟨[71, 74], [0x3]⟩,
   ⟨[75, 76], [0x3]⟩,
   ⟨[80, 83], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 98], [0x3]⟩,
   ⟨[105, 106], [0x3]⟩,
   ⟨[110, 112], [0x3]⟩,
   ⟨[115, 119], [0x3]⟩,
   ⟨[122, 123], [0x3]⟩,
   ⟨[8, 12], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[93, 99], [0x3]⟩,
   ⟨[31, 109], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts173_defended : PartsProofs parts173 :=
  ⟨defense268, defense309, defense369, defense268, defense399, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response173 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (69 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (69 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts173 parts173_defended (by decide +kernel)

def parts174 : List (Part 125) :=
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
   ⟨[71, 73], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[86, 87], [0x3]⟩,
   ⟨[95, 97], [0x3]⟩,
   ⟨[105, 107], [0x3]⟩,
   ⟨[110, 114], [0x3]⟩,
   ⟨[115, 116], [0x3]⟩,
   ⟨[121, 123], [0x3]⟩,
   ⟨[4, 12], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[75, 93], [0x3]⟩,
   ⟨[5, 31], [0x3]⟩,
   ⟨[15, 41], [0x3]⟩]

theorem parts174_defended : PartsProofs parts174 :=
  ⟨defense288, defense335, defense369, defense268, defense382, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response174 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (70 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (70 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts174 parts174_defended (by decide +kernel)

def parts175 : List (Part 125) :=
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
   ⟨[73, 74], [0x3]⟩,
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

theorem parts175_defended : PartsProofs parts175 :=
  ⟨defense268, defense309, defense369, defense268, defense381, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response175 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_81 (71 : Fin 125))) (marked (TicTacToe.Bitboard.put o7_81 (46 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_81 (71 : Fin 125)) (TicTacToe.Bitboard.put o7_81 (46 : Fin 125)) parts175 parts175_defended (by decide +kernel)


end FiveCube.H24Guard
