import FiveCube.AdaptiveTenH7.Leaves11
import FiveCube.AdaptiveTenH7.Positions

namespace FiveCube.AdaptiveTenH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts384 : List (Part 125) :=
  [⟨[6, 7, 14, 16, 17, 11, 12, 8, 5, 18, 10], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 41, 46, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[51, 59, 68, 55, 65, 74, 73, 70, 56, 54, 53, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[77, 79, 99, 97, 96, 87, 89, 82, 84, 75, 78, 85, 83], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[108, 117, 107, 118, 116, 113, 111, 106, 112, 115, 123, 105, 122], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 124], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[71, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts384_defended : PartsProofs parts384 :=
  ⟨defense766, defense705, defense1109, defense1143, defense1153, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response384 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (69 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (69 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts384 parts384_defended (by decide +kernel)

def parts385 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 28, 25, 53, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[80, 82, 84, 7, 108, 55, 56, 57, 9, 109, 59], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[10, 38, 114, 36, 111, 88, 89, 86, 35, 13, 14, 110], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[69, 44, 68, 118, 117, 43, 42, 119, 19, 67, 18], [0x98, 0x183, 0x205, 0x250, 0x280, 0x42c, 0x500]⟩,
   ⟨[46, 47, 96, 21, 24, 22, 98, 124, 48, 23, 121, 122, 72, 45, 95, 74], [0x238, 0x340, 0x40d, 0xc80, 0x10c1, 0x1114, 0x1822, 0x2103, 0x4044, 0x6000, 0x8090, 0x9000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[94, 99], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts385_defended : PartsProofs parts385 :=
  ⟨defense766, defense705, defense1109, defense786, defense1266, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response385 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (70 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (70 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125)) parts385 parts385_defended (by decide +kernel)

def parts386 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[69, 44, 19, 119, 90, 65, 43, 42, 118, 18, 117, 15, 67], [0xf, 0xc2, 0x340, 0x508, 0x830, 0xa04, 0x1021, 0x1480, 0x1808]⟩,
   ⟨[24, 124, 48, 98, 97, 47, 23, 22, 96, 46, 123, 121, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts386_defended : PartsProofs parts386 :=
  ⟨defense682, defense77, defense1068, defense1140, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response386 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (71 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (71 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts386 parts386_defended (by decide +kernel)

def parts387 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 29, 39, 44, 47, 26, 27, 36, 37, 41, 42], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 89, 79, 87, 85, 97, 95, 75, 99, 88, 82, 78, 84], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[108, 106, 113, 124, 123, 107, 102, 112, 121, 118, 105, 110, 116], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts387_defended : PartsProofs parts387 :=
  ⟨defense724, defense720, defense1068, defense1153, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response387 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (72 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (72 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts387 parts387_defended (by decide +kernel)

def parts388 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 25, 28, 50, 78], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 81, 108, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[37, 110, 35, 111, 114, 39, 12, 11, 14, 113, 38, 85, 86], [0x130, 0x1c0, 0x21a, 0x425, 0x600, 0x806, 0x1088, 0x1800]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[96, 46, 23, 48, 98, 47, 97, 71, 72, 122, 124, 45, 95], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[53, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[106, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 123], [0x3]⟩]

theorem parts388_defended : PartsProofs parts388 :=
  ⟨defense766, defense705, defense1156, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response388 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (73 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (73 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts388 parts388_defended (by decide +kernel)

def parts389 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[109, 9, 59, 84, 108, 7, 8, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[35, 110, 114, 111, 113, 39, 36, 38, 10, 86, 88, 14], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[44, 19, 69, 119, 42, 18, 68, 118, 67, 117], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[21, 22, 121, 122, 45, 46, 47, 96, 48, 23, 95, 98, 24, 72, 124, 70], [0xa5, 0x170, 0xb00, 0xc80, 0x1203, 0x204a, 0x3180, 0x400c, 0x5000, 0x6820, 0x8410, 0xa000]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 123], [0x3]⟩]

theorem parts389_defended : PartsProofs parts389 :=
  ⟨defense682, defense720, defense1068, defense486, defense1264, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response389 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (74 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (74 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts389 parts389_defended (by decide +kernel)

def parts390 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[56, 57, 59, 7, 81, 105, 106, 108, 9, 84, 109], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[13, 14, 114, 88, 38, 61, 89, 35, 86, 36], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[68, 43, 69, 67, 65, 44, 42, 117, 19, 17, 119, 115, 15], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[124, 24, 46, 96, 97, 47, 121, 122, 98, 48, 21, 23, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[8, 18], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts390_defended : PartsProofs parts390 :=
  ⟨defense703, defense705, defense319, defense1136, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response390 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (75 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (75 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125)) parts390 parts390_defended (by decide +kernel)

def parts391 : List (Part 125) :=
  [⟨[5, 10, 6, 7, 8, 12, 13, 18, 22, 17, 21, 23, 16], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[41, 42, 44, 27, 46, 35, 36, 37, 29, 49, 39], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 95, 78, 77, 79, 87, 99, 88, 83, 89, 82, 97, 84], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[106, 108, 114, 116, 118, 111, 113, 105, 107, 115, 112], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[85, 110], [0x3]⟩,
   ⟨[11, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[47, 72], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[98, 123], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩]

theorem parts391_defended : PartsProofs parts391 :=
  ⟨defense1135, defense705, defense1068, defense1131, defense766, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response391 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (76 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (76 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (124 : Fin 125)) parts391 parts391_defended (by decide +kernel)

def parts392 : List (Part 125) :=
  [⟨[26, 28, 54, 76, 78, 51, 53, 25, 27, 75, 52], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[59, 84, 56, 57, 81, 82, 109, 6, 7, 106], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[71, 46, 22, 47, 72, 48, 73, 96, 98, 123, 124, 45, 70], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts392_defended : PartsProofs parts392 :=
  ⟨defense766, defense402, defense1068, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response392 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (77 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (77 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts392 parts392_defended (by decide +kernel)

def parts393 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[84, 9, 59, 109, 81, 6, 7, 56, 57, 106, 108], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[89, 114, 37, 35, 36, 85, 86, 110, 111, 14, 38, 88, 12], [0xa8, 0x150, 0x182, 0x203, 0x41c, 0x861, 0xc00, 0x1200]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[48, 98, 21, 96, 46, 97, 47, 73, 72, 122, 124, 95, 45], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[8, 13], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts393_defended : PartsProofs parts393 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response393 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (78 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (78 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts393 parts393_defended (by decide +kernel)

def parts394 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[69, 44, 19, 119, 90, 65, 43, 42, 118, 18, 117, 15, 67], [0xf, 0xc2, 0x340, 0x508, 0x830, 0xa04, 0x1021, 0x1480, 0x1808]⟩,
   ⟨[24, 124, 48, 98, 97, 47, 23, 22, 96, 46, 123, 121, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts394_defended : PartsProofs parts394 :=
  ⟨defense682, defense77, defense1068, defense1140, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response394 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (79 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (79 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts394 parts394_defended (by decide +kernel)

def parts395 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[81, 82, 84, 7, 108, 55, 56, 57, 9, 109, 59], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[10, 38, 114, 36, 111, 88, 89, 86, 35, 13, 14, 110], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[69, 44, 68, 118, 117, 43, 42, 119, 19, 67, 18], [0x98, 0x183, 0x205, 0x250, 0x280, 0x42c, 0x500]⟩,
   ⟨[46, 47, 96, 21, 24, 22, 98, 124, 48, 23, 121, 122, 72, 45, 95, 74], [0x238, 0x340, 0x40d, 0xc80, 0x10c1, 0x1114, 0x1822, 0x2103, 0x4044, 0x6000, 0x8090, 0x9000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[65, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts395_defended : PartsProofs parts395 :=
  ⟨defense682, defense705, defense1109, defense786, defense1266, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response395 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (80 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (80 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125)) parts395 parts395_defended (by decide +kernel)

def parts396 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[69, 44, 19, 119, 90, 65, 43, 42, 118, 18, 117, 15, 67], [0xf, 0xc2, 0x340, 0x508, 0x830, 0xa04, 0x1021, 0x1480, 0x1808]⟩,
   ⟨[24, 124, 48, 98, 97, 47, 23, 22, 96, 46, 123, 121, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts396_defended : PartsProofs parts396 :=
  ⟨defense682, defense77, defense1068, defense1140, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response396 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (81 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (81 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts396 parts396_defended (by decide +kernel)

def parts397 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[69, 44, 19, 119, 90, 65, 43, 42, 118, 18, 117, 15, 67], [0xf, 0xc2, 0x340, 0x508, 0x830, 0xa04, 0x1021, 0x1480, 0x1808]⟩,
   ⟨[24, 124, 48, 98, 97, 47, 23, 22, 96, 46, 123, 121, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts397_defended : PartsProofs parts397 :=
  ⟨defense682, defense77, defense1068, defense1140, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response397 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (82 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (82 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts397 parts397_defended (by decide +kernel)

def parts398 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[84, 9, 59, 109, 81, 6, 7, 56, 57, 106, 108], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[89, 114, 37, 35, 36, 85, 86, 110, 111, 14, 38, 88, 12], [0xa8, 0x150, 0x182, 0x203, 0x41c, 0x861, 0xc00, 0x1200]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[48, 98, 21, 96, 46, 97, 47, 73, 72, 122, 124, 95, 45], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[8, 13], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts398_defended : PartsProofs parts398 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response398 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (83 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (83 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts398 parts398_defended (by decide +kernel)

def parts399 : List (Part 125) :=
  [⟨[26, 28, 79, 51, 53, 76, 78, 27, 25, 52, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[9, 5, 6, 7, 109, 59, 108, 81, 82, 56, 57], [0xf, 0x31, 0x50, 0x180, 0x620]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 69, 65, 119, 117, 44, 42, 93, 19, 17, 118], [0x7, 0x89, 0x12a, 0x251, 0x300, 0x418, 0x480]⟩,
   ⟨[124, 24, 46, 96, 97, 47, 121, 122, 98, 48, 21, 23, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 88], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 123], [0x3]⟩]

theorem parts399_defended : PartsProofs parts399 :=
  ⟨defense766, defense748, defense1068, defense697, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response399 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (84 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (84 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125)) parts399 parts399_defended (by decide +kernel)

def parts400 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[56, 57, 59, 7, 81, 105, 106, 108, 9, 84, 109], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[13, 14, 114, 88, 38, 61, 89, 35, 86, 36], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[68, 43, 69, 67, 65, 44, 42, 117, 19, 17, 119, 115, 15], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[124, 24, 46, 96, 97, 47, 121, 122, 98, 48, 21, 23, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[8, 18], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts400_defended : PartsProofs parts400 :=
  ⟨defense703, defense705, defense319, defense1136, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response400 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (85 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (85 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125)) parts400 parts400_defended (by decide +kernel)

def parts401 : List (Part 125) :=
  [⟨[25, 28, 26, 27, 75, 53, 51, 52, 76, 77, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[109, 9, 59, 84, 107, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[11, 38, 114, 35, 110, 88, 89, 85, 36, 13, 14, 111], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[48, 46, 73, 124, 123, 47, 22, 72, 121, 98, 45, 70, 96], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩]

theorem parts401_defended : PartsProofs parts401 :=
  ⟨defense724, defense720, defense1109, defense1143, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response401 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (86 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (86 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts401 parts401_defended (by decide +kernel)

def parts402 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[69, 44, 19, 119, 90, 65, 43, 42, 118, 18, 117, 15, 67], [0xf, 0xc2, 0x340, 0x508, 0x830, 0xa04, 0x1021, 0x1480, 0x1808]⟩,
   ⟨[24, 124, 48, 98, 97, 47, 23, 22, 96, 46, 123, 121, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts402_defended : PartsProofs parts402 :=
  ⟨defense682, defense77, defense1068, defense1140, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response402 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (87 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (87 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts402 parts402_defended (by decide +kernel)

def parts403 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 25, 28, 50, 78], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[9, 59, 5, 7, 56, 57, 84, 106, 107, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 42, 67, 44, 69, 117, 119, 43, 68], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[24, 124, 72, 48, 96, 23, 22, 123, 70, 95, 97, 121, 45, 71, 47, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[6, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[53, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts403_defended : PartsProofs parts403 :=
  ⟨defense766, defense402, defense1068, defense625, defense1260, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response403 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (88 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (88 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts403 parts403_defended (by decide +kernel)

def parts404 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[69, 44, 19, 119, 90, 65, 43, 42, 118, 18, 117, 15, 67], [0xf, 0xc2, 0x340, 0x508, 0x830, 0xa04, 0x1021, 0x1480, 0x1808]⟩,
   ⟨[24, 124, 48, 98, 97, 47, 23, 22, 96, 46, 123, 121, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts404_defended : PartsProofs parts404 :=
  ⟨defense682, defense77, defense1068, defense1140, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response404 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (89 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (89 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts404 parts404_defended (by decide +kernel)

def parts405 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[56, 57, 59, 7, 81, 105, 106, 108, 9, 84, 109], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[13, 14, 114, 88, 38, 61, 89, 35, 86, 36], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[68, 43, 69, 67, 65, 44, 42, 117, 19, 17, 119, 115, 15], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[124, 24, 46, 96, 97, 47, 121, 122, 98, 48, 21, 23, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[8, 18], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 85], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts405_defended : PartsProofs parts405 :=
  ⟨defense703, defense705, defense319, defense1136, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response405 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (90 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (90 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125)) parts405 parts405_defended (by decide +kernel)

def parts406 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[69, 44, 19, 119, 90, 65, 43, 42, 118, 18, 117, 15, 67], [0xf, 0xc2, 0x340, 0x508, 0x830, 0xa04, 0x1021, 0x1480, 0x1808]⟩,
   ⟨[24, 124, 48, 98, 97, 47, 23, 22, 96, 46, 123, 121, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[82, 87], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts406_defended : PartsProofs parts406 :=
  ⟨defense682, defense77, defense1068, defense1140, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response406 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (92 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (92 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts406 parts406_defended (by decide +kernel)

def parts407 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 25, 28, 50, 78], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[9, 59, 5, 7, 56, 57, 84, 106, 107, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 42, 67, 44, 69, 117, 119, 43, 68], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[24, 124, 72, 48, 96, 23, 22, 123, 70, 95, 97, 121, 45, 71, 47, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[6, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[53, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts407_defended : PartsProofs parts407 :=
  ⟨defense766, defense402, defense1068, defense625, defense1260, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response407 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (93 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (93 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts407 parts407_defended (by decide +kernel)

def parts408 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[69, 44, 19, 119, 90, 65, 43, 42, 118, 18, 117, 15, 67], [0xf, 0xc2, 0x340, 0x508, 0x830, 0xa04, 0x1021, 0x1480, 0x1808]⟩,
   ⟨[24, 124, 48, 98, 97, 47, 23, 22, 96, 46, 123, 121, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts408_defended : PartsProofs parts408 :=
  ⟨defense682, defense77, defense1068, defense1140, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response408 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (94 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (94 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts408 parts408_defended (by decide +kernel)

def parts409 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 25, 28, 50, 78], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[107, 108, 109, 8, 82, 55, 56, 57, 9, 84, 59], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 41, 68, 69, 17, 18, 19, 42, 44, 15, 119, 65, 118], [0x91, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1024, 0x1400]⟩,
   ⟨[46, 121, 21, 72, 122, 48, 47, 45, 22, 73, 96, 124, 98, 24], [0xe1, 0x158, 0x407, 0x812, 0x1220, 0x1400, 0x1809, 0x2104, 0x2428, 0x2800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[53, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 123], [0x3]⟩]

theorem parts409_defended : PartsProofs parts409 :=
  ⟨defense766, defense705, defense1068, defense1150, defense1245, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response409 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (95 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (70 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (95 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (70 : Fin 125)) parts409 parts409_defended (by decide +kernel)

def parts410 : List (Part 125) :=
  [⟨[26, 28, 79, 51, 53, 76, 78, 27, 25, 52, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 82, 107, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[47, 72, 21, 71, 46, 73, 48, 97, 98, 123, 124, 70, 45], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts410_defended : PartsProofs parts410 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response410 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (96 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (96 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts410 parts410_defended (by decide +kernel)

def parts411 : List (Part 125) :=
  [⟨[25, 28, 26, 27, 75, 53, 51, 52, 76, 77, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[109, 9, 59, 84, 107, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[71, 46, 22, 47, 72, 48, 73, 96, 98, 123, 124, 45, 70], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[93, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[78, 88], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts411_defended : PartsProofs parts411 :=
  ⟨defense724, defense720, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response411 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (97 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (97 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts411 parts411_defended (by decide +kernel)

def parts412 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 25, 28, 50, 78], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[9, 59, 5, 7, 56, 57, 84, 106, 107, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 42, 67, 44, 69, 117, 119, 43, 68], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[24, 124, 72, 48, 96, 23, 22, 123, 70, 95, 97, 121, 45, 71, 47, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[6, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[53, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts412_defended : PartsProofs parts412 :=
  ⟨defense766, defense402, defense1068, defense625, defense1260, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response412 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (98 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (98 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts412 parts412_defended (by decide +kernel)

def parts413 : List (Part 125) :=
  [⟨[53, 28, 25, 50, 51, 52, 26, 27, 75, 76, 77], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[69, 44, 19, 119, 90, 65, 43, 42, 118, 18, 117, 15, 67], [0xf, 0xc2, 0x340, 0x508, 0x830, 0xa04, 0x1021, 0x1480, 0x1808]⟩,
   ⟨[24, 124, 48, 98, 97, 47, 23, 22, 96, 46, 123, 121, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts413_defended : PartsProofs parts413 :=
  ⟨defense682, defense77, defense1068, defense1140, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response413 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (99 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (99 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts413 parts413_defended (by decide +kernel)

def parts414 : List (Part 125) :=
  [⟨[26, 28, 54, 76, 78, 51, 53, 25, 27, 75, 52], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[109, 9, 59, 84, 106, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[37, 88, 38, 89, 85, 35, 112, 114, 110, 86, 36, 13, 14], [0x130, 0x1c0, 0x21a, 0x425, 0x600, 0x806, 0x1088, 0x1800]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[45, 70, 46, 47, 48, 72, 73, 98, 122, 97, 121, 123, 96], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[118, 124], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩]

theorem parts414_defended : PartsProofs parts414 :=
  ⟨defense766, defense720, defense1156, defense1138, defense1135, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response414 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (101 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (101 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts414 parts414_defended (by decide +kernel)

def parts415 : List (Part 125) :=
  [⟨[26, 28, 54, 76, 78, 51, 53, 25, 27, 75, 52], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[59, 84, 56, 57, 81, 82, 109, 6, 7, 106], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[71, 46, 22, 47, 72, 48, 73, 96, 98, 123, 124, 45, 70], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[107, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts415_defended : PartsProofs parts415 :=
  ⟨defense766, defense402, defense1068, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response415 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (102 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (102 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts415 parts415_defended (by decide +kernel)


end FiveCube.AdaptiveTenH7
