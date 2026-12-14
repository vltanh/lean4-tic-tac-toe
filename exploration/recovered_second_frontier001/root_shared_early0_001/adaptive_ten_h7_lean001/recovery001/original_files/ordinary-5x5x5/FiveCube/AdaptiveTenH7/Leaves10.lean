import FiveCube.AdaptiveTenH7.Leaves9
import FiveCube.AdaptiveTenH7.Positions

namespace FiveCube.AdaptiveTenH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts320 : List (Part 125) :=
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
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts320_defended : PartsProofs parts320 :=
  ⟨defense724, defense720, defense1068, defense1153, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response320 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (117 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (117 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts320 parts320_defended (by decide +kernel)

def parts321 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 5, 8, 10, 18], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 39, 44, 49, 26, 37, 38, 41, 42, 46, 47], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[86, 87, 89, 77, 97, 79, 99, 82, 84, 75, 95], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[124, 123, 117, 119, 107, 108, 112, 102, 104, 103, 106, 115, 116, 105, 110, 111], [0x3, 0xd4, 0x109, 0x222, 0x380, 0x441, 0x1160, 0x180c, 0x2430, 0x6800, 0x9400, 0xc040]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[13, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts321_defended : PartsProofs parts321 :=
  ⟨defense766, defense720, defense1068, defense703, defense1261, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response321 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (118 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (93 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (118 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (93 : Fin 125)) parts321 parts321_defended (by decide +kernel)

def parts322 : List (Part 125) :=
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
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts322_defended : PartsProofs parts322 :=
  ⟨defense703, defense705, defense319, defense1136, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response322 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (119 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (119 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125)) parts322 parts322_defended (by decide +kernel)

def parts323 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[45, 47, 49, 37, 42, 26, 27, 28, 39, 44, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[111, 106, 102, 107, 112, 108, 113, 116, 118, 123, 124, 105, 110], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts323_defended : PartsProofs parts323 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response323 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (121 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (121 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts323 parts323_defended (by decide +kernel)

def parts324 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[39, 44, 36, 37, 41, 42, 49, 26, 27, 46], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 79, 99, 97, 96, 87, 89, 82, 84, 75, 78, 85, 83], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[111, 106, 102, 107, 112, 108, 113, 116, 118, 123, 124, 105, 110], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts324_defended : PartsProofs parts324 :=
  ⟨defense766, defense402, defense1068, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response324 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (122 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (122 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts324 parts324_defended (by decide +kernel)

def parts325 : List (Part 125) :=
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
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[98, 124], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts325_defended : PartsProofs parts325 :=
  ⟨defense703, defense705, defense1152, defense1143, defense1153, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response325 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (123 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (123 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts325 parts325_defended (by decide +kernel)

def parts326 : List (Part 125) :=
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
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts326_defended : PartsProofs parts326 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1153, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response326 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (124 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122168 (34 : Fin 125)) (124 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts326 parts326_defended (by decide +kernel)

def parts327 : List (Part 125) :=
  [⟨[26, 28, 54, 76, 78, 51, 53, 25, 27, 75, 52], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[109, 9, 59, 84, 106, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[37, 88, 38, 89, 85, 35, 112, 114, 110, 86, 36, 13, 14], [0x130, 0x1c0, 0x21a, 0x425, 0x600, 0x806, 0x1088, 0x1800]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[45, 70, 46, 47, 48, 72, 73, 98, 122, 97, 121, 123, 96], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[12, 22], [0x3]⟩,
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
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩]

theorem parts327_defended : PartsProofs parts327 :=
  ⟨defense766, defense720, defense1156, defense1138, defense1135, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response327 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (2 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (2 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts327 parts327_defended (by decide +kernel)

def parts328 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 28, 25, 53, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[84, 9, 59, 109, 82, 6, 7, 56, 57, 105, 107], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[71, 46, 22, 47, 72, 48, 73, 96, 98, 123, 124, 45, 70], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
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

theorem parts328_defended : PartsProofs parts328 :=
  ⟨defense766, defense720, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response328 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (3 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (3 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts328 parts328_defended (by decide +kernel)

def parts329 : List (Part 125) :=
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

theorem parts329_defended : PartsProofs parts329 :=
  ⟨defense682, defense720, defense1068, defense486, defense1264, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response329 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (5 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (5 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts329 parts329_defended (by decide +kernel)

def parts330 : List (Part 125) :=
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
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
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

theorem parts330_defended : PartsProofs parts330 :=
  ⟨defense766, defense720, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response330 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (6 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (6 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts330 parts330_defended (by decide +kernel)

def parts331 : List (Part 125) :=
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
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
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

theorem parts331_defended : PartsProofs parts331 :=
  ⟨defense766, defense720, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response331 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (7 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (7 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts331 parts331_defended (by decide +kernel)

def parts332 : List (Part 125) :=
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
   ⟨[83, 103], [0x3]⟩,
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

theorem parts332_defended : PartsProofs parts332 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response332 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (8 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (8 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts332 parts332_defended (by decide +kernel)

def parts333 : List (Part 125) :=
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
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts333_defended : PartsProofs parts333 :=
  ⟨defense766, defense402, defense1068, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response333 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (9 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (9 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts333 parts333_defended (by decide +kernel)

def parts334 : List (Part 125) :=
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
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[65, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[53, 63], [0x3]⟩,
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

theorem parts334_defended : PartsProofs parts334 :=
  ⟨defense724, defense705, defense1145, defense625, defense1262, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response334 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (10 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (10 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts334 parts334_defended (by decide +kernel)

def parts335 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 25, 28, 50, 78], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[9, 59, 5, 7, 56, 57, 84, 106, 107, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 42, 67, 44, 69, 117, 119, 43, 68], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[24, 124, 72, 48, 96, 23, 22, 123, 70, 95, 97, 121, 45, 71, 47, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[6, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[53, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[93, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts335_defended : PartsProofs parts335 :=
  ⟨defense766, defense402, defense1068, defense625, defense1260, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response335 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (11 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (11 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts335 parts335_defended (by decide +kernel)

def parts336 : List (Part 125) :=
  [⟨[26, 28, 54, 76, 78, 51, 53, 25, 27, 75, 52], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[109, 9, 59, 84, 106, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[37, 88, 38, 89, 85, 35, 112, 114, 110, 86, 36, 13, 14], [0x130, 0x1c0, 0x21a, 0x425, 0x600, 0x806, 0x1088, 0x1800]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[45, 70, 46, 47, 48, 72, 73, 98, 122, 97, 121, 123, 96], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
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
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩]

theorem parts336_defended : PartsProofs parts336 :=
  ⟨defense766, defense720, defense1156, defense1138, defense1135, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response336 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (12 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (12 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts336 parts336_defended (by decide +kernel)

def parts337 : List (Part 125) :=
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
   ⟨[83, 103], [0x3]⟩,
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

theorem parts337_defended : PartsProofs parts337 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response337 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (13 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (13 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts337 parts337_defended (by decide +kernel)

def parts338 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 47, 29, 39, 41, 42, 43, 26, 27, 36, 37], [0x3, 0xd, 0x70, 0x184, 0x608]⟩,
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
   ⟨[64, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts338_defended : PartsProofs parts338 :=
  ⟨defense724, defense656, defense1068, defense1153, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response338 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (14 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (14 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts338 parts338_defended (by decide +kernel)

def parts339 : List (Part 125) :=
  [⟨[26, 27, 54, 76, 77, 51, 52, 28, 25, 78, 50], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[109, 9, 59, 84, 108, 6, 7, 56, 57, 80, 81], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[17, 19, 42, 44, 117, 69, 93, 68, 118, 67, 119], [0x3, 0x1c0, 0x215, 0x2a0, 0x42a, 0x510, 0x640]⟩,
   ⟨[48, 73, 47, 71, 99, 96, 97, 72, 46, 121, 122, 124, 23, 45, 70, 24], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[53, 63], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 123], [0x3]⟩]

theorem parts339_defended : PartsProofs parts339 :=
  ⟨defense766, defense720, defense1109, defense689, defense1263, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response339 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (15 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (15 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125)) parts339 parts339_defended (by decide +kernel)

def parts340 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 25, 28, 50, 78], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[9, 59, 5, 7, 56, 57, 84, 106, 107, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 42, 67, 44, 69, 117, 119, 43, 68], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[24, 124, 72, 48, 96, 23, 22, 123, 70, 95, 97, 121, 45, 71, 47, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[6, 18], [0x3]⟩,
   ⟨[11, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[53, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[93, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts340_defended : PartsProofs parts340 :=
  ⟨defense766, defense402, defense1068, defense625, defense1260, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response340 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (16 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (16 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts340 parts340_defended (by decide +kernel)

def parts341 : List (Part 125) :=
  [⟨[26, 27, 54, 76, 77, 51, 52, 28, 25, 78, 50], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 81, 106, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[36, 39, 37, 86, 111, 14, 12, 89, 114, 38, 85, 110, 13], [0x19, 0x1a2, 0x207, 0x488, 0x910, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[67, 41, 68, 69, 18, 43, 19, 42, 44, 15, 119, 65, 117], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[48, 98, 47, 97, 96, 46, 122, 124, 121, 73, 45, 95, 72], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[53, 63], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩]

theorem parts341_defended : PartsProofs parts341 :=
  ⟨defense766, defense705, defense1141, defense1148, defense1155, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response341 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (17 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (17 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts341 parts341_defended (by decide +kernel)

def parts342 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 47, 29, 39, 41, 42, 43, 26, 27, 36, 37], [0x3, 0xd, 0x70, 0x184, 0x608]⟩,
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
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts342_defended : PartsProofs parts342 :=
  ⟨defense724, defense656, defense1068, defense1153, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response342 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (18 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (18 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts342 parts342_defended (by decide +kernel)

def parts343 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 47, 29, 39, 41, 42, 43, 26, 27, 36, 37], [0x3, 0xd, 0x70, 0x184, 0x608]⟩,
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
   ⟨[44, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts343_defended : PartsProofs parts343 :=
  ⟨defense724, defense656, defense1068, defense1153, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response343 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (19 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (19 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts343 parts343_defended (by decide +kernel)

def parts344 : List (Part 125) :=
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
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[53, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[93, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts344_defended : PartsProofs parts344 :=
  ⟨defense766, defense402, defense1068, defense625, defense1260, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response344 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (21 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (21 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts344 parts344_defended (by decide +kernel)

def parts345 : List (Part 125) :=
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
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩]

theorem parts345_defended : PartsProofs parts345 :=
  ⟨defense766, defense720, defense1156, defense1138, defense1135, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response345 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (22 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (22 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts345 parts345_defended (by decide +kernel)

def parts346 : List (Part 125) :=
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
   ⟨[83, 103], [0x3]⟩,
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

theorem parts346_defended : PartsProofs parts346 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response346 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (23 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (23 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts346 parts346_defended (by decide +kernel)

def parts347 : List (Part 125) :=
  [⟨[5, 10, 6, 7, 8, 12, 13, 18, 22, 17, 21, 23, 16], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[41, 42, 44, 27, 46, 35, 36, 37, 29, 49, 39], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 95, 78, 77, 79, 87, 99, 88, 83, 89, 82, 97, 84], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[106, 108, 114, 116, 118, 111, 113, 105, 107, 115, 112], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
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
   ⟨[47, 122], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[98, 123], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩]

theorem parts347_defended : PartsProofs parts347 :=
  ⟨defense1135, defense705, defense1068, defense1131, defense766, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response347 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (24 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (24 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (124 : Fin 125)) parts347 parts347_defended (by decide +kernel)

def parts348 : List (Part 125) :=
  [⟨[51, 52, 79, 26, 27, 76, 77, 53, 50, 28, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 82, 107, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[115, 117, 119, 69, 43, 18, 44, 19, 15, 41, 42, 67, 17], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[48, 46, 73, 124, 123, 47, 22, 72, 121, 98, 45, 70, 96], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 110], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts348_defended : PartsProofs parts348 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1154, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response348 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (25 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (25 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts348 parts348_defended (by decide +kernel)

def parts349 : List (Part 125) :=
  [⟨[52, 53, 79, 27, 28, 77, 78, 50, 51, 25, 76], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 81, 106, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[48, 97, 47, 98, 96, 73, 71, 46, 72, 95, 123, 45, 122], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 124], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts349_defended : PartsProofs parts349 :=
  ⟨defense766, defense705, defense1068, defense1143, defense1153, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response349 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (26 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (26 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts349 parts349_defended (by decide +kernel)

def parts350 : List (Part 125) :=
  [⟨[75, 77, 76, 78, 25, 52, 51, 53, 26, 28, 2], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[109, 9, 59, 84, 107, 6, 8, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[71, 46, 22, 47, 72, 48, 73, 96, 98, 123, 124, 45, 70], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[7, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts350_defended : PartsProofs parts350 :=
  ⟨defense724, defense720, defense1068, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response350 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (27 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (27 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts350 parts350_defended (by decide +kernel)

def parts351 : List (Part 125) :=
  [⟨[76, 77, 29, 51, 52, 26, 27, 78, 75, 53, 25], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 81, 106, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[45, 70, 46, 47, 48, 72, 73, 98, 122, 97, 121, 123, 96], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[39, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 124], [0x3]⟩,
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts351_defended : PartsProofs parts351 :=
  ⟨defense766, defense705, defense1109, defense1143, defense1135, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response351 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (28 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_122828 (34 : Fin 125)) (28 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts351 parts351_defended (by decide +kernel)


end FiveCube.AdaptiveTenH7
