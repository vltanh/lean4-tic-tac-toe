import FiveCube.AdaptiveTenH7.Leaves29
import FiveCube.AdaptiveTenH7.Positions

namespace FiveCube.AdaptiveTenH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts960 : List (Part 125) :=
  [⟨[3, 8, 13, 6, 7, 11, 12, 5, 10, 16, 17], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[44, 29, 39, 49, 41, 26, 27, 36, 37, 46, 48], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[69, 74, 57, 55, 56, 65, 66, 70, 71, 54, 58, 68, 52], [0xa8, 0x150, 0x182, 0x203, 0x41c, 0x861, 0xc00, 0x1200]⟩,
   ⟨[77, 79, 99, 97, 96, 87, 89, 82, 84, 75, 78, 85, 83], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[108, 118, 101, 116, 106, 117, 107, 113, 112, 122, 124, 115, 105], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts960_defended : PartsProofs parts960 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response960 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (103 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (103 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts960 parts960_defended (by decide +kernel)

def parts961 : List (Part 125) :=
  [⟨[28, 77, 27, 78, 76, 53, 51, 26, 52, 75, 103, 25, 102], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[6, 7, 9, 81, 106, 56, 57, 58, 84, 109, 59], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[46, 47, 74, 96, 97, 71, 72, 48, 45, 98, 70], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 88], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[107, 122], [0x3]⟩,
   ⟨[118, 123], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩]

theorem parts961_defended : PartsProofs parts961 :=
  ⟨defense1153, defense705, defense1068, defense1138, defense766, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response961 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (104 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (104 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (124 : Fin 125)) parts961 parts961_defended (by decide +kernel)

def parts962 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 28, 25, 53, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 82, 107, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[48, 46, 73, 124, 123, 47, 22, 72, 121, 98, 45, 70, 96], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 83], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts962_defended : PartsProofs parts962 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response962 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (105 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (105 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts962 parts962_defended (by decide +kernel)

def parts963 : List (Part 125) :=
  [⟨[25, 28, 26, 27, 75, 53, 51, 52, 76, 77, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[109, 9, 59, 84, 107, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[11, 14, 114, 39, 89, 111, 36, 86, 13, 35, 85, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 69, 19, 67, 65, 117, 115, 15, 119, 68, 42, 18, 44], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[48, 46, 73, 124, 123, 47, 22, 72, 121, 98, 45, 70, 96], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 88], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 110], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts963_defended : PartsProofs parts963 :=
  ⟨defense724, defense720, defense1068, defense1153, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response963 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (106 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (106 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts963 parts963_defended (by decide +kernel)

def parts964 : List (Part 125) :=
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
   ⟨[23, 63], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 88], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts964_defended : PartsProofs parts964 :=
  ⟨defense766, defense402, defense1068, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response964 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (107 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (107 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts964 parts964_defended (by decide +kernel)

def parts965 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[56, 57, 59, 81, 107, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[89, 114, 37, 35, 36, 85, 86, 110, 111, 14, 38, 88, 12], [0xa8, 0x150, 0x182, 0x203, 0x41c, 0x861, 0xc00, 0x1200]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[96, 47, 97, 46, 48, 71, 73, 98, 72, 45, 121, 95, 122], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[13, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 83], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[118, 124], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts965_defended : PartsProofs parts965 :=
  ⟨defense703, defense705, defense1152, defense1143, defense1153, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response965 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (108 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (108 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts965 parts965_defended (by decide +kernel)

def parts966 : List (Part 125) :=
  [⟨[5, 7, 19, 10, 12, 15, 17, 8, 6, 13, 16], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[39, 44, 36, 37, 29, 45, 47, 27], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 98, 87, 75, 81, 89, 79, 85, 88, 90, 77, 83, 82], [0x3, 0x1d, 0x61, 0x1a4, 0x288, 0x448, 0x902, 0x1404, 0x1810]⟩,
   ⟨[124, 104, 106, 116, 117, 107, 121, 122, 118, 108, 101, 103, 114, 115, 105, 112], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[11, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts966_defended : PartsProofs parts966 :=
  ⟨defense766, defense77, defense1068, defense1132, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response966 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (109 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (109 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125)) parts966 parts966_defended (by decide +kernel)

def parts967 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[40, 42, 44, 27, 48, 35, 36, 37, 29, 49, 39], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[50, 58, 74, 56, 71, 68, 69, 66, 55, 53, 54, 70], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[89, 84, 88, 98, 97, 83, 82, 99, 79, 87, 78], [0x98, 0x183, 0x205, 0x250, 0x280, 0x42c, 0x500]⟩,
   ⟨[106, 107, 116, 101, 104, 102, 118, 124, 108, 103, 121, 122, 112, 105, 115, 114], [0x238, 0x340, 0x40d, 0xc80, 0x10c1, 0x1114, 0x1822, 0x2103, 0x4044, 0x6000, 0x8090, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[65, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts967_defended : PartsProofs parts967 :=
  ⟨defense766, defense705, defense1109, defense786, defense1266, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response967 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (110 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (110 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125)) parts967 parts967_defended (by decide +kernel)

def parts968 : List (Part 125) :=
  [⟨[5, 7, 19, 10, 12, 15, 17, 8, 6, 13, 16], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[39, 44, 36, 37, 29, 45, 47, 27], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 98, 87, 75, 81, 89, 79, 85, 88, 90, 77, 83, 82], [0x3, 0x1d, 0x61, 0x1a4, 0x288, 0x448, 0x902, 0x1404, 0x1810]⟩,
   ⟨[124, 104, 106, 116, 117, 107, 121, 122, 118, 108, 101, 103, 114, 115, 105, 112], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[11, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts968_defended : PartsProofs parts968 :=
  ⟨defense766, defense77, defense1068, defense1132, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response968 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (111 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (111 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125)) parts968 parts968_defended (by decide +kernel)

def parts969 : List (Part 125) :=
  [⟨[25, 28, 26, 27, 75, 53, 51, 52, 76, 77, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[109, 9, 59, 84, 107, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[11, 14, 114, 39, 89, 111, 36, 86, 13, 35, 85, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 69, 19, 67, 65, 117, 115, 15, 119, 68, 42, 18, 44], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[48, 46, 73, 124, 123, 47, 22, 72, 121, 98, 45, 70, 96], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 88], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 110], [0x3]⟩,
   ⟨[106, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts969_defended : PartsProofs parts969 :=
  ⟨defense724, defense720, defense1068, defense1153, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response969 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (112 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (112 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts969 parts969_defended (by decide +kernel)

def parts970 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 5, 8, 10, 18], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 39, 25, 27, 36, 37, 44, 46, 47, 42], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 79, 82, 87, 84, 89, 97, 99, 83, 88], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[104, 124, 112, 108, 116, 103, 102, 123, 110, 115, 117, 121, 105, 111, 107, 106], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[68, 118], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts970_defended : PartsProofs parts970 :=
  ⟨defense766, defense402, defense1068, defense625, defense1260, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response970 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (113 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (75 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (113 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (75 : Fin 125)) parts970 parts970_defended (by decide +kernel)

def parts971 : List (Part 125) :=
  [⟨[3, 8, 13, 6, 7, 11, 12, 5, 10, 16, 17], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[29, 39, 44, 49, 27, 28, 36, 37, 42, 45], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[50, 58, 69, 56, 66, 73, 74, 71, 55, 53, 54, 65], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[85, 79, 97, 98, 82, 83, 84, 87, 88, 99], [0x70, 0x94, 0x128, 0x181, 0x20c, 0x242]⟩,
   ⟨[112, 107, 117, 102, 122, 113, 108, 118, 106, 116, 101, 121, 105, 115, 104, 124], [0x1f, 0x21, 0xe0, 0xf00, 0x1142, 0x2284, 0x3000, 0x4241, 0x4408, 0x8181, 0x8810, 0xc000]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts971_defended : PartsProofs parts971 :=
  ⟨defense703, defense542, defense1109, defense634, defense1262, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response971 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (114 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (75 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (114 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (75 : Fin 125)) parts971 parts971_defended (by decide +kernel)

def parts972 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 28, 25, 53, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 82, 107, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[48, 46, 73, 124, 123, 47, 22, 72, 121, 98, 45, 70, 96], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 83], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 110], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts972_defended : PartsProofs parts972 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response972 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (115 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (115 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts972 parts972_defended (by decide +kernel)

def parts973 : List (Part 125) :=
  [⟨[6, 8, 19, 11, 13, 16, 18, 7, 5, 12, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[107, 112, 101, 111, 106, 113, 108, 117, 118, 123, 124, 110, 105], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts973_defended : PartsProofs parts973 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response973 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (116 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (116 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts973 parts973_defended (by decide +kernel)

def parts974 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 46, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[57, 56, 59, 66, 71, 69, 74, 58, 63, 51, 54, 65, 70], [0x87, 0x180, 0x21a, 0x464, 0x600, 0x828, 0x1050, 0x1800]⟩,
   ⟨[77, 79, 99, 97, 96, 87, 89, 82, 84, 75, 78, 85, 83], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[111, 106, 113, 108, 107, 112, 123, 124, 122, 116, 110, 105, 118], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts974_defended : PartsProofs parts974 :=
  ⟨defense766, defense705, defense1149, defense1143, defense1155, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response974 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (117 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (117 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts974 parts974_defended (by decide +kernel)

def parts975 : List (Part 125) :=
  [⟨[25, 28, 26, 27, 75, 53, 51, 52, 76, 77, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[109, 9, 59, 84, 107, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[11, 14, 114, 39, 89, 111, 36, 86, 13, 35, 85, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 69, 19, 67, 65, 117, 115, 15, 119, 68, 42, 18, 44], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[48, 46, 73, 124, 123, 47, 22, 72, 121, 98, 45, 70, 96], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 88], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 110], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts975_defended : PartsProofs parts975 :=
  ⟨defense724, defense720, defense1068, defense1153, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response975 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (118 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (118 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts975 parts975_defended (by decide +kernel)

def parts976 : List (Part 125) :=
  [⟨[3, 8, 13, 6, 7, 11, 12, 5, 10, 16, 17], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[36, 37, 39, 27, 41, 45, 46, 48, 29, 44, 49], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[53, 54, 74, 68, 58, 61, 69, 55, 66, 56], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[88, 83, 89, 87, 85, 84, 82, 97, 79, 77, 99, 95, 75], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[124, 104, 106, 116, 117, 107, 121, 122, 118, 108, 101, 103, 114, 115, 105, 112], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[28, 78], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[65, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts976_defended : PartsProofs parts976 :=
  ⟨defense703, defense705, defense319, defense1136, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response976 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (119 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (119 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125)) parts976 parts976_defended (by decide +kernel)

def parts977 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 29, 39, 44, 47, 26, 27, 36, 37, 41, 42], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[111, 106, 102, 107, 112, 108, 113, 116, 118, 123, 124, 105, 110], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts977_defended : PartsProofs parts977 :=
  ⟨defense724, defense720, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response977 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (121 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (121 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts977 parts977_defended (by decide +kernel)

def parts978 : List (Part 125) :=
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
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts978_defended : PartsProofs parts978 :=
  ⟨defense724, defense720, defense1068, defense1153, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response978 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (122 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (122 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts978 parts978_defended (by decide +kernel)

def parts979 : List (Part 125) :=
  [⟨[3, 8, 13, 6, 7, 11, 12, 5, 10, 16, 17], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[36, 37, 39, 41, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[69, 74, 57, 55, 56, 65, 66, 70, 71, 54, 58, 68, 52], [0xa8, 0x150, 0x182, 0x203, 0x41c, 0x861, 0xc00, 0x1200]⟩,
   ⟨[77, 79, 99, 97, 96, 87, 89, 82, 84, 75, 78, 85, 83], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[116, 107, 117, 106, 108, 111, 113, 118, 112, 105, 121, 115, 122], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[53, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[98, 124], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts979_defended : PartsProofs parts979 :=
  ⟨defense703, defense705, defense1152, defense1143, defense1153, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response979 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (123 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (123 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts979 parts979_defended (by decide +kernel)

def parts980 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[111, 108, 113, 106, 107, 116, 117, 112, 118, 105, 121, 110, 123], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts980_defended : PartsProofs parts980 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1153, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response980 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (124 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_124988 (34 : Fin 125)) (124 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts980 parts980_defended (by decide +kernel)

def parts981 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[84, 9, 59, 109, 81, 6, 7, 56, 57, 107, 108], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 41, 68, 69, 17, 18, 19, 42, 44, 15, 119, 65, 118], [0x91, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1024, 0x1400]⟩,
   ⟨[48, 98, 47, 97, 96, 46, 122, 124, 121, 73, 45, 95, 72], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[12, 22], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts981_defended : PartsProofs parts981 :=
  ⟨defense703, defense720, defense1068, defense1150, defense1155, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response981 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (2 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (2 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts981 parts981_defended (by decide +kernel)

def parts982 : List (Part 125) :=
  [⟨[26, 27, 54, 76, 77, 51, 52, 28, 25, 78, 50], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[57, 58, 59, 81, 106, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[119, 67, 41, 15, 93, 19, 17, 117, 69, 44, 42, 65, 118], [0x1f, 0x68, 0x321, 0x4c2, 0x604, 0x808, 0x902, 0x1010, 0x1081]⟩,
   ⟨[96, 47, 97, 46, 48, 71, 73, 98, 72, 45, 121, 95, 122], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[18, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[53, 68], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 88], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 124], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩]

theorem parts982_defended : PartsProofs parts982 :=
  ⟨defense766, defense705, defense1109, defense1146, defense1153, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response982 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (3 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (3 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts982 parts982_defended (by decide +kernel)

def parts983 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[81, 82, 84, 7, 106, 55, 56, 57, 9, 109, 59], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[35, 110, 114, 111, 113, 39, 36, 38, 10, 86, 88, 14], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 19, 44, 69, 117, 18, 43, 68, 42, 67], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[72, 47, 97, 22, 122, 73, 48, 98, 46, 96, 21, 121, 45, 95, 24, 124], [0x1f, 0x21, 0xe0, 0xf00, 0x1142, 0x2284, 0x3000, 0x4241, 0x4408, 0x8181, 0x8810, 0xc000]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[8, 13], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[65, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩]

theorem parts983_defended : PartsProofs parts983 :=
  ⟨defense703, defense705, defense1068, defense486, defense1262, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response983 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (5 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (5 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts983 parts983_defended (by decide +kernel)

def parts984 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 28, 25, 53, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[84, 9, 59, 109, 82, 7, 8, 56, 57, 105, 107], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[71, 46, 22, 47, 72, 48, 73, 96, 98, 123, 124, 45, 70], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts984_defended : PartsProofs parts984 :=
  ⟨defense766, defense720, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response984 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (6 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (6 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts984 parts984_defended (by decide +kernel)

def parts985 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 28, 25, 53, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[84, 9, 59, 109, 82, 6, 8, 56, 57, 105, 107], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[71, 46, 22, 47, 72, 48, 73, 96, 98, 123, 124, 45, 70], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts985_defended : PartsProofs parts985 :=
  ⟨defense766, defense720, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response985 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (7 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (7 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts985 parts985_defended (by decide +kernel)

def parts986 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[84, 9, 59, 109, 81, 6, 7, 56, 57, 106, 108], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[89, 114, 37, 35, 36, 85, 86, 110, 111, 14, 38, 88, 12], [0xa8, 0x150, 0x182, 0x203, 0x41c, 0x861, 0xc00, 0x1200]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[48, 98, 21, 96, 46, 97, 47, 73, 72, 122, 124, 95, 45], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[13, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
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

theorem parts986_defended : PartsProofs parts986 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response986 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (8 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (8 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts986 parts986_defended (by decide +kernel)

def parts987 : List (Part 125) :=
  [⟨[3, 8, 13, 6, 7, 11, 12, 5, 10, 16, 17], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[44, 29, 39, 49, 41, 26, 27, 36, 37, 46, 48], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[69, 74, 57, 55, 56, 65, 66, 70, 71, 54, 58, 68, 52], [0xa8, 0x150, 0x182, 0x203, 0x41c, 0x861, 0xc00, 0x1200]⟩,
   ⟨[77, 79, 99, 97, 96, 87, 89, 82, 84, 75, 78, 85, 83], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[108, 118, 101, 116, 106, 117, 107, 113, 112, 122, 124, 115, 105], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[59, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts987_defended : PartsProofs parts987 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response987 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (9 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (9 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts987 parts987_defended (by decide +kernel)

def parts988 : List (Part 125) :=
  [⟨[25, 28, 26, 27, 50, 78, 76, 77, 51, 52, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[5, 6, 9, 81, 106, 55, 56, 57, 84, 109, 59], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[37, 114, 113, 110, 111, 38, 35, 36, 64, 14, 85, 86, 13], [0x1e, 0xe1, 0x302, 0x448, 0x890, 0xc00, 0x1024, 0x1200]⟩,
   ⟨[17, 19, 42, 67, 44, 69, 117, 119, 43, 68], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[72, 47, 97, 22, 122, 73, 48, 98, 46, 96, 21, 121, 45, 95, 24, 124], [0x1f, 0x21, 0xe0, 0xf00, 0x1142, 0x2284, 0x3000, 0x4241, 0x4408, 0x8181, 0x8810, 0xc000]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[65, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[53, 58], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩]

theorem parts988_defended : PartsProofs parts988 :=
  ⟨defense724, defense705, defense1145, defense625, defense1262, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response988 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (10 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (10 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts988 parts988_defended (by decide +kernel)

def parts989 : List (Part 125) :=
  [⟨[25, 27, 54, 75, 77, 50, 52, 26, 28, 76, 53], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[81, 82, 84, 7, 107, 56, 57, 58, 9, 109, 59], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[10, 38, 114, 36, 111, 88, 89, 86, 35, 13, 14, 110], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[69, 19, 44, 119, 67, 18, 43, 118, 42, 117], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[24, 124, 72, 48, 96, 23, 22, 123, 70, 95, 97, 121, 45, 71, 47, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[51, 66], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[93, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[78, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩]

theorem parts989_defended : PartsProofs parts989 :=
  ⟨defense766, defense705, defense1109, defense486, defense1260, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response989 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (11 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (11 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts989 parts989_defended (by decide +kernel)

def parts990 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[84, 9, 59, 109, 81, 6, 7, 56, 57, 107, 108], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 41, 68, 69, 17, 18, 19, 42, 44, 15, 119, 65, 118], [0x91, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1024, 0x1400]⟩,
   ⟨[48, 98, 47, 97, 96, 46, 122, 124, 121, 73, 45, 95, 72], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts990_defended : PartsProofs parts990 :=
  ⟨defense703, defense720, defense1068, defense1150, defense1155, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response990 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (12 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (12 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts990 parts990_defended (by decide +kernel)

def parts991 : List (Part 125) :=
  [⟨[3, 28, 53, 26, 27, 51, 52, 25, 50, 76, 77], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[84, 9, 59, 109, 81, 6, 7, 56, 57, 106, 108], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[89, 114, 37, 35, 36, 85, 86, 110, 111, 14, 38, 88, 12], [0xa8, 0x150, 0x182, 0x203, 0x41c, 0x861, 0xc00, 0x1200]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[48, 98, 21, 96, 46, 97, 47, 73, 72, 122, 124, 95, 45], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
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

theorem parts991_defended : PartsProofs parts991 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response991 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (13 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (13 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts991 parts991_defended (by decide +kernel)


end FiveCube.AdaptiveTenH7
