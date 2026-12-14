import FiveCube.AdaptiveFiveH7.Leaves0
import FiveCube.AdaptiveFiveH7.Positions

namespace FiveCube.AdaptiveFiveH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts32 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 41, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 79, 99, 97, 96, 87, 89, 82, 84, 75, 78, 85, 83], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[111, 106, 102, 107, 112, 108, 113, 116, 118, 123, 124, 105, 110], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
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
   ⟨[93, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts32_defended : PartsProofs parts32 :=
  ⟨defense760, defense695, defense1028, defense1104, defense1103, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response32 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (42 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (42 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts32 parts32_defended (by decide +kernel)

def parts33 : List (Part 125) :=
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
   ⟨[15, 119], [0x3]⟩,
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

theorem parts33_defended : PartsProofs parts33 :=
  ⟨defense693, defense695, defense319, defense1099, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response33 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (43 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (43 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125)) parts33 parts33_defended (by decide +kernel)

def parts34 : List (Part 125) :=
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
   ⟨[92, 117], [0x3]⟩,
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

theorem parts34_defended : PartsProofs parts34 :=
  ⟨defense715, defense651, defense1028, defense1111, defense1112, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response34 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (44 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (44 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts34 parts34_defended (by decide +kernel)

def parts35 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[108, 106, 113, 124, 123, 107, 102, 112, 121, 118, 105, 110, 116], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts35_defended : PartsProofs parts35 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1112, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response35 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (45 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (45 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts35 parts35_defended (by decide +kernel)

def parts36 : List (Part 125) :=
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
   ⟨[93, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 124], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts36_defended : PartsProofs parts36 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response36 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (46 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (46 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts36 parts36_defended (by decide +kernel)

def parts37 : List (Part 125) :=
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
   ⟨[93, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts37_defended : PartsProofs parts37 :=
  ⟨defense760, defense395, defense1028, defense1104, defense1103, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response37 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (47 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (47 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts37 parts37_defended (by decide +kernel)

def parts38 : List (Part 125) :=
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
   ⟨[41, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 124], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩]

theorem parts38_defended : PartsProofs parts38 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response38 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (48 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (48 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts38 parts38_defended (by decide +kernel)

def parts39 : List (Part 125) :=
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
   ⟨[93, 119], [0x3]⟩,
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

theorem parts39_defended : PartsProofs parts39 :=
  ⟨defense760, defense73, defense1028, defense1097, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response39 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (49 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (49 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125)) parts39 parts39_defended (by decide +kernel)

def parts40 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[26, 27, 29, 42, 47, 35, 36, 37, 44, 49, 39], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[83, 88, 98, 82, 94, 97, 89, 77, 79, 87, 99], [0x7, 0x180, 0x242, 0x2a8, 0x424, 0x550, 0x600]⟩,
   ⟨[106, 108, 116, 118, 117, 107, 103, 101, 123, 121, 115, 105, 110, 104, 124, 112], [0x14a, 0x285, 0x41c, 0x823, 0x1c00, 0x20c0, 0x4300, 0x6000, 0x8030, 0x9000, 0xa006, 0xc009]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts40_defended : PartsProofs parts40 :=
  ⟨defense760, defense695, defense1028, defense696, defense1187, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response40 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (50 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (50 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125)) parts40 parts40_defended (by decide +kernel)

def parts41 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[111, 108, 113, 106, 107, 116, 117, 112, 118, 105, 121, 110, 123], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 124], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts41_defended : PartsProofs parts41 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response41 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (51 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (51 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts41 parts41_defended (by decide +kernel)

def parts42 : List (Part 125) :=
  [⟨[3, 8, 13, 6, 7, 11, 12, 5, 10, 16, 17], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[44, 29, 39, 49, 41, 26, 27, 36, 37, 47, 48], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 77, 78, 79, 82, 84, 75, 99, 85, 98], [0x91, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1024, 0x1400]⟩,
   ⟨[108, 118, 107, 117, 116, 106, 122, 124, 121, 113, 105, 115, 112], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts42_defended : PartsProofs parts42 :=
  ⟨defense693, defense709, defense1028, defense1108, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response42 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (52 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (52 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts42 parts42_defended (by decide +kernel)

def parts43 : List (Part 125) :=
  [⟨[6, 7, 14, 16, 17, 11, 12, 8, 5, 18, 10], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 41, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[56, 55, 58, 57, 51, 54, 66, 74, 70, 73, 69, 65, 63], [0xf, 0x30, 0x51, 0x380, 0x4a0, 0x902, 0xc40, 0x1204]⟩,
   ⟨[87, 81, 88, 89, 77, 78, 79, 82, 84, 75, 99, 85, 98], [0x91, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1024, 0x1400]⟩,
   ⟨[108, 118, 107, 117, 116, 106, 122, 124, 121, 113, 105, 115, 112], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts43_defended : PartsProofs parts43 :=
  ⟨defense760, defense695, defense1102, defense1108, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response43 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (53 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (53 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts43 parts43_defended (by decide +kernel)

def parts44 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 46, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 70, 51, 53, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 79, 99, 97, 96, 87, 89, 82, 84, 75, 78, 85, 83], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[111, 106, 113, 108, 107, 112, 123, 124, 122, 116, 110, 105, 118], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[71, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts44_defended : PartsProofs parts44 :=
  ⟨defense760, defense695, defense1028, defense1104, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response44 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (54 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (54 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts44 parts44_defended (by decide +kernel)

def parts45 : List (Part 125) :=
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
   ⟨[93, 119], [0x3]⟩,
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

theorem parts45_defended : PartsProofs parts45 :=
  ⟨defense760, defense695, defense1107, defense1104, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response45 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (55 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (55 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts45 parts45_defended (by decide +kernel)

def parts46 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 5, 8, 10, 18], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[37, 38, 39, 41, 46, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[57, 70, 55, 71, 74, 59, 52, 51, 54, 73, 58, 65, 66], [0x130, 0x1c0, 0x21a, 0x425, 0x600, 0x806, 0x1088, 0x1800]⟩,
   ⟨[77, 79, 99, 97, 96, 87, 89, 82, 84, 75, 78, 85, 83], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[116, 106, 103, 108, 118, 107, 117, 111, 112, 122, 124, 105, 115], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts46_defended : PartsProofs parts46 :=
  ⟨defense760, defense695, defense1114, defense1104, defense1103, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response46 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (56 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (56 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts46 parts46_defended (by decide +kernel)

def parts47 : List (Part 125) :=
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
   ⟨[93, 119], [0x3]⟩,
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

theorem parts47_defended : PartsProofs parts47 :=
  ⟨defense760, defense73, defense1028, defense1097, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response47 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (57 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (57 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125)) parts47 parts47_defended (by decide +kernel)

def parts48 : List (Part 125) :=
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
   ⟨[92, 117], [0x3]⟩,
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

theorem parts48_defended : PartsProofs parts48 :=
  ⟨defense715, defense651, defense1028, defense1111, defense1112, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response48 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (58 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (58 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts48 parts48_defended (by decide +kernel)

def parts49 : List (Part 125) :=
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
   ⟨[9, 84], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[11, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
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

theorem parts49_defended : PartsProofs parts49 :=
  ⟨defense760, defense73, defense1028, defense1097, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response49 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (59 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (59 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125)) parts49 parts49_defended (by decide +kernel)

def parts50 : List (Part 125) :=
  [⟨[7, 8, 14, 17, 18, 12, 13, 6, 5, 16, 10], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 39, 44, 49, 25, 27, 36, 37, 42, 45], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 98, 97, 83, 82, 99, 79, 87, 78], [0x98, 0x183, 0x205, 0x250, 0x280, 0x42c, 0x500]⟩,
   ⟨[124, 104, 106, 102, 121, 122, 107, 112, 111, 103, 108, 116, 105, 118, 110, 115], [0x3, 0x31, 0xe8, 0x20a, 0x914, 0xc82, 0x1444, 0x2085, 0x2600, 0x4180, 0xa800, 0xd000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[11, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts50_defended : PartsProofs parts50 :=
  ⟨defense760, defense533, defense1028, defense776, defense1184, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response50 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (61 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (61 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125)) parts50 parts50_defended (by decide +kernel)

def parts51 : List (Part 125) :=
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
   ⟨[15, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts51_defended : PartsProofs parts51 :=
  ⟨defense693, defense695, defense319, defense1099, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response51 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (63 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (63 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125)) parts51 parts51_defended (by decide +kernel)

def parts52 : List (Part 125) :=
  [⟨[3, 8, 13, 6, 7, 11, 12, 5, 10, 16, 17], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[44, 29, 39, 49, 41, 26, 27, 36, 37, 47, 48], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 77, 78, 79, 82, 84, 75, 99, 85, 98], [0x91, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1024, 0x1400]⟩,
   ⟨[108, 118, 107, 117, 116, 106, 122, 124, 121, 113, 105, 115, 112], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts52_defended : PartsProofs parts52 :=
  ⟨defense693, defense709, defense1028, defense1108, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response52 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (64 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (64 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts52 parts52_defended (by decide +kernel)

def parts53 : List (Part 125) :=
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
   ⟨[15, 90], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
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

theorem parts53_defended : PartsProofs parts53 :=
  ⟨defense693, defense695, defense319, defense1099, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response53 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (65 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (65 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125)) parts53 parts53_defended (by decide +kernel)

def parts54 : List (Part 125) :=
  [⟨[3, 8, 18, 6, 7, 16, 17, 5, 15, 11, 12], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[44, 29, 39, 49, 42, 26, 27, 37, 38, 46, 47], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[56, 55, 58, 57, 51, 54, 71, 69, 65, 68, 74, 70, 63], [0xf, 0x30, 0x51, 0x380, 0x4a0, 0x902, 0xc40, 0x1204]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[111, 106, 102, 107, 112, 108, 113, 116, 118, 123, 124, 105, 110], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts54_defended : PartsProofs parts54 :=
  ⟨defense693, defense709, defense1102, defense1100, defense1103, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response54 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (66 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (66 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts54 parts54_defended (by decide +kernel)

def parts55 : List (Part 125) :=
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
   ⟨[41, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 124], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts55_defended : PartsProofs parts55 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response55 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (68 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (68 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts55 parts55_defended (by decide +kernel)

def parts56 : List (Part 125) :=
  [⟨[7, 8, 14, 17, 18, 12, 13, 6, 5, 16, 10], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 39, 44, 49, 25, 27, 36, 37, 42, 45], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 98, 97, 83, 82, 99, 79, 87, 78], [0x98, 0x183, 0x205, 0x250, 0x280, 0x42c, 0x500]⟩,
   ⟨[124, 104, 106, 102, 121, 122, 107, 112, 111, 103, 108, 116, 105, 118, 110, 115], [0x3, 0x31, 0xe8, 0x20a, 0x914, 0xc82, 0x1444, 0x2085, 0x2600, 0x4180, 0xa800, 0xd000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[11, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts56_defended : PartsProofs parts56 :=
  ⟨defense760, defense533, defense1028, defense776, defense1184, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response56 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (69 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (69 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125)) parts56 parts56_defended (by decide +kernel)

def parts57 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[108, 106, 113, 124, 123, 107, 102, 112, 121, 118, 105, 110, 116], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts57_defended : PartsProofs parts57 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1112, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response57 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (70 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (70 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts57 parts57_defended (by decide +kernel)

def parts58 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 26, 27, 28, 49, 39, 47, 42, 43, 36, 37], [0xf, 0x31, 0x50, 0x180, 0x620]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[108, 106, 113, 124, 123, 107, 102, 112, 121, 118, 105, 110, 116], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts58_defended : PartsProofs parts58 :=
  ⟨defense760, defense740, defense1075, defense1100, defense1112, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response58 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (71 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (71 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts58 parts58_defended (by decide +kernel)

def parts59 : List (Part 125) :=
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
   ⟨[93, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 124], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts59_defended : PartsProofs parts59 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response59 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (72 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (72 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts59 parts59_defended (by decide +kernel)

def parts60 : List (Part 125) :=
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
   ⟨[15, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts60_defended : PartsProofs parts60 :=
  ⟨defense693, defense695, defense319, defense1099, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response60 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (73 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (73 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125)) parts60 parts60_defended (by decide +kernel)

def parts61 : List (Part 125) :=
  [⟨[3, 8, 13, 6, 7, 11, 12, 5, 10, 16, 17], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[44, 29, 39, 49, 41, 26, 27, 36, 37, 47, 48], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 77, 78, 79, 82, 84, 75, 99, 85, 98], [0x91, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1024, 0x1400]⟩,
   ⟨[108, 118, 107, 117, 116, 106, 122, 124, 121, 113, 105, 115, 112], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts61_defended : PartsProofs parts61 :=
  ⟨defense693, defense709, defense1028, defense1108, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response61 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (74 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (74 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts61 parts61_defended (by decide +kernel)

def parts62 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[26, 27, 29, 42, 47, 35, 36, 37, 44, 49, 39], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[83, 88, 98, 82, 94, 97, 89, 77, 79, 87, 99], [0x7, 0x180, 0x242, 0x2a8, 0x424, 0x550, 0x600]⟩,
   ⟨[106, 108, 116, 118, 117, 107, 103, 101, 123, 121, 115, 105, 110, 104, 124, 112], [0x14a, 0x285, 0x41c, 0x823, 0x1c00, 0x20c0, 0x4300, 0x6000, 0x8030, 0x9000, 0xa006, 0xc009]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts62_defended : PartsProofs parts62 :=
  ⟨defense760, defense695, defense1028, defense696, defense1187, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response62 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (75 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (75 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125)) parts62 parts62_defended (by decide +kernel)

def parts63 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[111, 108, 113, 106, 107, 116, 117, 112, 118, 105, 121, 110, 123], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 124], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts63_defended : PartsProofs parts63 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response63 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (76 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (76 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts63 parts63_defended (by decide +kernel)


end FiveCube.AdaptiveFiveH7
