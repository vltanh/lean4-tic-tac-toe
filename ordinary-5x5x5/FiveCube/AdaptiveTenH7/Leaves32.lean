import FiveCube.AdaptiveTenH7.Leaves31
import FiveCube.AdaptiveTenH7.Positions

namespace FiveCube.AdaptiveTenH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts1024 : List (Part 125) :=
  [⟨[2, 27, 77, 26, 28, 76, 78, 25, 75, 51, 53], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[56, 57, 59, 81, 106, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[45, 70, 46, 47, 48, 72, 73, 98, 122, 97, 121, 123, 96], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[12, 22], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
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

theorem parts1024_defended : PartsProofs parts1024 :=
  ⟨defense703, defense705, defense1109, defense1143, defense1135, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1024 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (52 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (52 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1024 parts1024_defended (by decide +kernel)

def parts1025 : List (Part 125) :=
  [⟨[26, 27, 54, 76, 77, 51, 52, 28, 25, 78, 50], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[57, 58, 59, 81, 106, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[119, 67, 41, 15, 93, 19, 17, 117, 69, 44, 42, 65, 118], [0x1f, 0x68, 0x321, 0x4c2, 0x604, 0x808, 0x902, 0x1010, 0x1081]⟩,
   ⟨[96, 47, 97, 46, 48, 71, 73, 98, 72, 45, 121, 95, 122], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 18], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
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

theorem parts1025_defended : PartsProofs parts1025 :=
  ⟨defense766, defense705, defense1109, defense1146, defense1153, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1025 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (53 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (53 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1025 parts1025_defended (by decide +kernel)

def parts1026 : List (Part 125) :=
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
   ⟨[64, 74], [0x3]⟩,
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

theorem parts1026_defended : PartsProofs parts1026 :=
  ⟨defense703, defense705, defense1068, defense486, defense1262, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1026 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (54 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (54 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts1026 parts1026_defended (by decide +kernel)

def parts1027 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 28, 25, 53, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 82, 107, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[115, 117, 119, 69, 43, 18, 44, 19, 15, 41, 42, 67, 17], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[71, 46, 22, 47, 72, 48, 73, 96, 98, 123, 124, 45, 70], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 110], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts1027_defended : PartsProofs parts1027 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1027 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (55 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (55 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1027 parts1027_defended (by decide +kernel)

def parts1028 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 28, 25, 53, 75], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[105, 107, 109, 57, 82, 6, 7, 8, 59, 84, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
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

theorem parts1028_defended : PartsProofs parts1028 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1028 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (56 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (56 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1028 parts1028_defended (by decide +kernel)

def parts1029 : List (Part 125) :=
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
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts1029_defended : PartsProofs parts1029 :=
  ⟨defense766, defense402, defense1068, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1029 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (57 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (57 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1029 parts1029_defended (by decide +kernel)

def parts1030 : List (Part 125) :=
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
   ⟨[23, 83], [0x3]⟩,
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

theorem parts1030_defended : PartsProofs parts1030 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1030 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (58 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (58 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1030 parts1030_defended (by decide +kernel)

def parts1031 : List (Part 125) :=
  [⟨[26, 28, 54, 76, 78, 51, 53, 25, 27, 75, 52], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[9, 6, 7, 8, 109, 84, 107, 56, 57, 81, 82], [0xf, 0x31, 0x50, 0x180, 0x620]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[71, 46, 22, 47, 72, 48, 73, 96, 98, 123, 124, 45, 70], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts1031_defended : PartsProofs parts1031 :=
  ⟨defense766, defense748, defense1068, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1031 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (59 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (59 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1031 parts1031_defended (by decide +kernel)

def parts1032 : List (Part 125) :=
  [⟨[25, 27, 54, 75, 77, 50, 52, 26, 28, 76, 53], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[81, 82, 84, 7, 107, 56, 57, 58, 9, 109, 59], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[10, 38, 114, 36, 111, 88, 89, 86, 35, 13, 14, 110], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[69, 19, 44, 119, 67, 18, 43, 118, 42, 117], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[24, 124, 72, 48, 96, 23, 22, 123, 70, 95, 97, 121, 45, 71, 47, 46], [0x3, 0x1d, 0x61, 0xa8, 0x610, 0x882, 0x1300, 0x2104, 0x4444, 0x8006, 0xa810, 0xd008]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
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

theorem parts1032_defended : PartsProofs parts1032 :=
  ⟨defense766, defense705, defense1109, defense486, defense1260, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1032 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (61 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (61 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts1032 parts1032_defended (by decide +kernel)

def parts1033 : List (Part 125) :=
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
   ⟨[23, 83], [0x3]⟩,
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

theorem parts1033_defended : PartsProofs parts1033 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1033 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (63 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (63 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1033 parts1033_defended (by decide +kernel)

def parts1034 : List (Part 125) :=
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
   ⟨[54, 74], [0x3]⟩,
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

theorem parts1034_defended : PartsProofs parts1034 :=
  ⟨defense703, defense705, defense1068, defense486, defense1262, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1034 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (64 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (64 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts1034 parts1034_defended (by decide +kernel)

def parts1035 : List (Part 125) :=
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
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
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

theorem parts1035_defended : PartsProofs parts1035 :=
  ⟨defense766, defense705, defense1109, defense786, defense1266, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1035 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (65 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (65 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125)) parts1035 parts1035_defended (by decide +kernel)

def parts1036 : List (Part 125) :=
  [⟨[25, 27, 79, 50, 52, 75, 77, 28, 26, 53, 76], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 118, 67, 15, 41, 69, 19, 65, 68, 90, 17, 43, 42], [0x3, 0x1d, 0x61, 0x1a4, 0x288, 0x448, 0x902, 0x1404, 0x1810]⟩,
   ⟨[124, 24, 46, 96, 97, 47, 121, 122, 98, 48, 21, 23, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[51, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩]

theorem parts1036_defended : PartsProofs parts1036 :=
  ⟨defense766, defense77, defense1068, defense1132, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1036 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (66 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (66 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts1036 parts1036_defended (by decide +kernel)

def parts1037 : List (Part 125) :=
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
   ⟨[93, 119], [0x3]⟩,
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

theorem parts1037_defended : PartsProofs parts1037 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1037 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (67 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (67 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1037 parts1037_defended (by decide +kernel)

def parts1038 : List (Part 125) :=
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
   ⟨[23, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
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
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts1038_defended : PartsProofs parts1038 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1038 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (68 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (68 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1038 parts1038_defended (by decide +kernel)

def parts1039 : List (Part 125) :=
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
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts1039_defended : PartsProofs parts1039 :=
  ⟨defense766, defense402, defense1068, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1039 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (69 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (69 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1039 parts1039_defended (by decide +kernel)

def parts1040 : List (Part 125) :=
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
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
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

theorem parts1040_defended : PartsProofs parts1040 :=
  ⟨defense766, defense705, defense1109, defense786, defense1266, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1040 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (70 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (70 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125)) parts1040 parts1040_defended (by decide +kernel)

def parts1041 : List (Part 125) :=
  [⟨[25, 27, 79, 50, 52, 75, 77, 28, 26, 53, 76], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[59, 84, 56, 57, 9, 105, 107, 7], [0xd, 0x13, 0x60, 0x90]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 118, 67, 15, 41, 69, 19, 65, 68, 90, 17, 43, 42], [0x3, 0x1d, 0x61, 0x1a4, 0x288, 0x448, 0x902, 0x1404, 0x1810]⟩,
   ⟨[124, 24, 46, 96, 97, 47, 121, 122, 98, 48, 21, 23, 74, 95, 45, 72], [0xc1, 0x44c, 0xb00, 0xc02, 0x1003, 0x2118, 0x4224, 0x6000, 0x80b0, 0x8105, 0x820a, 0x9000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[51, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[110, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩]

theorem parts1041_defended : PartsProofs parts1041 :=
  ⟨defense766, defense77, defense1068, defense1132, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1041 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (71 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (71 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (80 : Fin 125)) parts1041 parts1041_defended (by decide +kernel)

def parts1042 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[44, 29, 39, 49, 42, 26, 27, 36, 37, 45, 47], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[111, 106, 102, 107, 112, 108, 113, 116, 118, 123, 124, 105, 110], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts1042_defended : PartsProofs parts1042 :=
  ⟨defense766, defense720, defense1068, defense1138, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1042 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (72 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (72 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1042 parts1042_defended (by decide +kernel)

def parts1043 : List (Part 125) :=
  [⟨[26, 27, 79, 51, 52, 76, 77, 25, 28, 50, 78], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[57, 58, 59, 81, 106, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[37, 110, 35, 111, 114, 39, 12, 11, 14, 113, 38, 85, 86], [0x130, 0x1c0, 0x21a, 0x425, 0x600, 0x806, 0x1088, 0x1800]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[96, 46, 23, 48, 98, 47, 97, 71, 72, 122, 124, 45, 95], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 22], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[53, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩]

theorem parts1043_defended : PartsProofs parts1043 :=
  ⟨defense766, defense705, defense1156, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1043 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (73 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (73 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1043 parts1043_defended (by decide +kernel)

def parts1044 : List (Part 125) :=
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

theorem parts1044_defended : PartsProofs parts1044 :=
  ⟨defense703, defense705, defense1068, defense486, defense1262, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1044 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (74 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (74 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (15 : Fin 125)) parts1044 parts1044_defended (by decide +kernel)

def parts1045 : List (Part 125) :=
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
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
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

theorem parts1045_defended : PartsProofs parts1045 :=
  ⟨defense703, defense705, defense319, defense1136, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1045 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (75 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (75 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125)) parts1045 parts1045_defended (by decide +kernel)

def parts1046 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 29, 39, 44, 46, 26, 27, 36, 37, 41, 42], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[57, 68, 58, 69, 65, 55, 72, 74, 70, 66, 56, 53, 54], [0x130, 0x1c0, 0x21a, 0x425, 0x600, 0x806, 0x1088, 0x1800]⟩,
   ⟨[85, 89, 87, 97, 83, 78, 82, 77, 75, 81, 84, 99, 79], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[105, 110, 106, 107, 108, 112, 113, 118, 122, 117, 121, 123, 116], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[98, 124], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts1046_defended : PartsProofs parts1046 :=
  ⟨defense766, defense720, defense1156, defense1138, defense1135, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1046 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (76 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (76 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1046 parts1046_defended (by decide +kernel)

def parts1047 : List (Part 125) :=
  [⟨[26, 28, 54, 76, 78, 51, 53, 25, 27, 75, 52], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 82, 106, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[37, 36, 39, 86, 111, 89, 114, 38, 63, 11, 14, 85, 110], [0x87, 0x180, 0x21a, 0x464, 0x600, 0x828, 0x1050, 0x1800]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[71, 46, 73, 48, 47, 72, 123, 124, 122, 96, 70, 45, 98], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩]

theorem parts1047_defended : PartsProofs parts1047 :=
  ⟨defense766, defense705, defense1149, defense1143, defense1155, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1047 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (77 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (77 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1047 parts1047_defended (by decide +kernel)

def parts1048 : List (Part 125) :=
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
   ⟨[23, 63], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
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

theorem parts1048_defended : PartsProofs parts1048 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1048 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (78 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (78 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1048 parts1048_defended (by decide +kernel)

def parts1049 : List (Part 125) :=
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
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[94, 99], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts1049_defended : PartsProofs parts1049 :=
  ⟨defense703, defense705, defense319, defense1136, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1049 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (79 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (79 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125)) parts1049 parts1049_defended (by decide +kernel)

def parts1050 : List (Part 125) :=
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
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[65, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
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

theorem parts1050_defended : PartsProofs parts1050 :=
  ⟨defense682, defense705, defense1109, defense786, defense1266, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1050 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (80 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (80 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (40 : Fin 125)) parts1050 parts1050_defended (by decide +kernel)

def parts1051 : List (Part 125) :=
  [⟨[26, 28, 54, 76, 78, 51, 53, 25, 27, 75, 52], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[56, 57, 59, 82, 107, 6, 7, 8, 84, 109, 9], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[65, 69, 67, 117, 43, 18, 42, 17, 15, 41, 44, 119, 19], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[71, 48, 73, 46, 47, 96, 97, 72, 98, 45, 121, 70, 123], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 124], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts1051_defended : PartsProofs parts1051 :=
  ⟨defense766, defense705, defense1068, defense1138, defense1153, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1051 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (81 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (81 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1051 parts1051_defended (by decide +kernel)

def parts1052 : List (Part 125) :=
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
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩]

theorem parts1052_defended : PartsProofs parts1052 :=
  ⟨defense703, defense705, defense319, defense1136, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1052 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (82 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (82 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125)) parts1052 parts1052_defended (by decide +kernel)

def parts1053 : List (Part 125) :=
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
   ⟨[23, 63], [0x3]⟩,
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

theorem parts1053_defended : PartsProofs parts1053 :=
  ⟨defense703, defense720, defense1152, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1053 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (83 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (83 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1053 parts1053_defended (by decide +kernel)

def parts1054 : List (Part 125) :=
  [⟨[26, 28, 54, 76, 78, 51, 53, 25, 27, 75, 52], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[9, 6, 7, 8, 109, 59, 107, 81, 82, 56, 57], [0xf, 0x31, 0x50, 0x180, 0x620]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 19, 119, 117, 116, 67, 69, 42, 44, 15, 18, 65, 43], [0x1c, 0xa9, 0x146, 0x224, 0x603, 0x860, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[71, 46, 22, 47, 72, 48, 73, 96, 98, 123, 124, 45, 70], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts1054_defended : PartsProofs parts1054 :=
  ⟨defense766, defense748, defense1068, defense1143, defense1142, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1054 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (84 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (84 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (24 : Fin 125)) parts1054 parts1054_defended (by decide +kernel)

def parts1055 : List (Part 125) :=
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
   ⟨[63, 83], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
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

theorem parts1055_defended : PartsProofs parts1055 :=
  ⟨defense703, defense705, defense319, defense1136, defense1265, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1055 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (85 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_138156 (34 : Fin 125)) (85 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (104 : Fin 125)) (110 : Fin 125)) parts1055 parts1055_defended (by decide +kernel)


end FiveCube.AdaptiveTenH7
