import FiveCube.AdaptiveFiveH7.Leaves1
import FiveCube.AdaptiveFiveH7.Positions

namespace FiveCube.AdaptiveFiveH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts64 : List (Part 125) :=
  [⟨[6, 7, 14, 16, 17, 11, 12, 8, 5, 18, 10], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[46, 47, 49, 37, 41, 26, 27, 28, 39, 44, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[116, 107, 117, 106, 108, 111, 113, 118, 112, 105, 121, 115, 122], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[98, 124], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts64_defended : PartsProofs parts64 :=
  ⟨defense760, defense695, defense1075, defense1106, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response64 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (77 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (77 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts64 parts64_defended (by decide +kernel)

def parts65 : List (Part 125) :=
  [⟨[6, 8, 19, 11, 13, 16, 18, 7, 5, 12, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 87, 81, 75, 93, 79, 77, 97, 89, 84, 82, 85, 98], [0x1f, 0x68, 0x321, 0x4c2, 0x604, 0x808, 0x902, 0x1010, 0x1081]⟩,
   ⟨[108, 106, 113, 124, 123, 107, 102, 112, 121, 118, 105, 110, 116], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts65_defended : PartsProofs parts65 :=
  ⟨defense760, defense695, defense1028, defense1105, defense1112, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response65 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (78 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (78 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts65 parts65_defended (by decide +kernel)

def parts66 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 85, 81, 87, 99, 77, 78, 82, 83, 84, 98, 96, 89], [0x3, 0x1d, 0x61, 0xa8, 0x384, 0x540, 0xc10, 0x100a, 0x1210]⟩,
   ⟨[111, 106, 102, 107, 112, 108, 113, 116, 118, 123, 124, 105, 110], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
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
   ⟨[93, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts66_defended : PartsProofs parts66 :=
  ⟨defense760, defense695, defense1028, defense1095, defense1103, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response66 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (79 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (79 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts66 parts66_defended (by decide +kernel)

def parts67 : List (Part 125) :=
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

theorem parts67_defended : PartsProofs parts67 :=
  ⟨defense760, defense73, defense1028, defense1097, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response67 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (80 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (80 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125)) parts67 parts67_defended (by decide +kernel)

def parts68 : List (Part 125) :=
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
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts68_defended : PartsProofs parts68 :=
  ⟨defense760, defense533, defense1028, defense776, defense1184, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response68 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (81 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (81 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (80 : Fin 125)) parts68 parts68_defended (by decide +kernel)

def parts69 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 29, 39, 44, 46, 26, 27, 36, 37, 41, 42], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 77, 79, 83, 84, 75, 99, 85, 97], [0x94, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1021, 0x1400]⟩,
   ⟨[111, 106, 113, 108, 107, 112, 123, 124, 122, 116, 110, 105, 118], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts69_defended : PartsProofs parts69 :=
  ⟨defense760, defense709, defense1028, defense1109, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response69 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (82 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (82 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts69 parts69_defended (by decide +kernel)

def parts70 : List (Part 125) :=
  [⟨[6, 7, 14, 16, 17, 11, 12, 8, 5, 18, 10], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 41, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[56, 55, 58, 57, 51, 54, 66, 74, 70, 73, 69, 65, 63], [0xf, 0x30, 0x51, 0x380, 0x4a0, 0x902, 0xc40, 0x1204]⟩,
   ⟨[87, 81, 88, 89, 77, 78, 79, 82, 84, 75, 99, 85, 98], [0x91, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1024, 0x1400]⟩,
   ⟨[108, 118, 107, 117, 116, 106, 122, 124, 121, 113, 105, 115, 112], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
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
   ⟨[23, 103], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts70_defended : PartsProofs parts70 :=
  ⟨defense760, defense695, defense1102, defense1108, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response70 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (83 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (83 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts70 parts70_defended (by decide +kernel)

def parts71 : List (Part 125) :=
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

theorem parts71_defended : PartsProofs parts71 :=
  ⟨defense760, defense73, defense1028, defense1097, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response71 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (84 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (84 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125)) parts71 parts71_defended (by decide +kernel)

def parts72 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 47, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[95, 97, 99, 89, 83, 78, 84, 79, 75, 81, 82, 87, 77], [0x7, 0x30, 0xcc, 0x101, 0x650, 0x808, 0xb04, 0x11a0, 0x1c02]⟩,
   ⟨[111, 106, 102, 107, 112, 108, 113, 116, 118, 123, 124, 105, 110], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts72_defended : PartsProofs parts72 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1103, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response72 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (85 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (85 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts72 parts72_defended (by decide +kernel)

def parts73 : List (Part 125) :=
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
   ⟨[11, 111], [0x3]⟩,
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

theorem parts73_defended : PartsProofs parts73 :=
  ⟨defense760, defense73, defense1028, defense1097, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response73 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (86 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (86 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125)) parts73 parts73_defended (by decide +kernel)

def parts74 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 42, 46, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[81, 93, 79, 77, 89, 84, 78, 82, 88, 99, 75, 97, 85], [0xa1, 0x142, 0x234, 0x44c, 0x603, 0x888, 0xa00, 0x1110, 0x1400]⟩,
   ⟨[111, 106, 113, 108, 107, 112, 123, 124, 122, 116, 110, 105, 118], [0x130, 0x1c0, 0x203, 0x425, 0x81a, 0xc00, 0x104c, 0x10a2, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts74_defended : PartsProofs parts74 :=
  ⟨defense760, defense695, defense1028, defense1110, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response74 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (87 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (87 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts74 parts74_defended (by decide +kernel)

def parts75 : List (Part 125) :=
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
   ⟨[38, 63], [0x3]⟩,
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
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts75_defended : PartsProofs parts75 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response75 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (88 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (88 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts75 parts75_defended (by decide +kernel)

def parts76 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[44, 29, 39, 49, 42, 26, 27, 36, 37, 45, 47], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 93, 82, 77, 84, 83, 79, 88, 78, 99, 75, 97, 85], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[108, 106, 113, 124, 123, 107, 102, 112, 121, 118, 105, 110, 116], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts76_defended : PartsProofs parts76 :=
  ⟨defense760, defense709, defense1028, defense1106, defense1112, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response76 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (89 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (89 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts76 parts76_defended (by decide +kernel)

def parts77 : List (Part 125) :=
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
   ⟨[15, 65], [0x3]⟩,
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

theorem parts77_defended : PartsProofs parts77 :=
  ⟨defense693, defense695, defense319, defense1099, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response77 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (90 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (90 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125)) parts77 parts77_defended (by decide +kernel)

def parts78 : List (Part 125) :=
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
   ⟨[17, 117], [0x3]⟩,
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

theorem parts78_defended : PartsProofs parts78 :=
  ⟨defense760, defense695, defense1028, defense1104, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response78 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (92 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (92 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts78 parts78_defended (by decide +kernel)

def parts79 : List (Part 125) :=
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
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts79_defended : PartsProofs parts79 :=
  ⟨defense693, defense695, defense319, defense1099, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response79 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (93 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (93 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125)) parts79 parts79_defended (by decide +kernel)

def parts80 : List (Part 125) :=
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
   ⟨[15, 93], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 119], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩]

theorem parts80_defended : PartsProofs parts80 :=
  ⟨defense693, defense695, defense319, defense1099, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response80 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (94 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (94 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (70 : Fin 125)) parts80 parts80_defended (by decide +kernel)

def parts81 : List (Part 125) :=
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
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts81_defended : PartsProofs parts81 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1112, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response81 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (95 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (95 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts81 parts81_defended (by decide +kernel)

def parts82 : List (Part 125) :=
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
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts82_defended : PartsProofs parts82 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response82 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (96 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (96 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts82 parts82_defended (by decide +kernel)

def parts83 : List (Part 125) :=
  [⟨[6, 7, 14, 16, 17, 11, 12, 8, 5, 18, 10], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 29, 39, 44, 47, 26, 27, 37, 38, 41, 42], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 95, 79, 77, 78, 99, 87, 84, 89, 82, 83, 86, 98], [0x3, 0x1d, 0x61, 0x1a4, 0x248, 0x680, 0x940, 0x1022, 0x1410]⟩,
   ⟨[111, 106, 102, 107, 112, 108, 113, 116, 118, 123, 124, 105, 110], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[13, 88], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts83_defended : PartsProofs parts83 :=
  ⟨defense760, defense709, defense1028, defense1096, defense1103, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response83 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (97 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (97 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts83 parts83_defended (by decide +kernel)

def parts84 : List (Part 125) :=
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
   ⟨[23, 48], [0x3]⟩]

theorem parts84_defended : PartsProofs parts84 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response84 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (98 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (98 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts84 parts84_defended (by decide +kernel)

def parts85 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[36, 37, 39, 43, 46, 26, 27, 28, 44, 49, 29], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 89, 84, 93, 83, 87, 81, 77, 82, 98, 75, 85, 97], [0x7, 0x154, 0x218, 0x468, 0x481, 0x822, 0xc00, 0x11a0, 0x1200]⟩,
   ⟨[105, 110, 106, 107, 108, 112, 113, 118, 122, 117, 121, 123, 116], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 78], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 124], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts85_defended : PartsProofs parts85 :=
  ⟨defense760, defense695, defense1028, defense1101, defense1098, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response85 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (99 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (99 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts85 parts85_defended (by decide +kernel)

def parts86 : List (Part 125) :=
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
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts86_defended : PartsProofs parts86 :=
  ⟨defense760, defense695, defense1028, defense1100, defense1111, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response86 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (101 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (101 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts86 parts86_defended (by decide +kernel)

def parts87 : List (Part 125) :=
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

theorem parts87_defended : PartsProofs parts87 :=
  ⟨defense693, defense709, defense1028, defense1108, defense1113, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response87 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (102 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (102 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts87 parts87_defended (by decide +kernel)

def parts88 : List (Part 125) :=
  [⟨[6, 8, 14, 16, 18, 11, 13, 5, 7, 15, 12], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[26, 27, 29, 42, 47, 36, 37, 38, 44, 49, 39], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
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
   ⟨[63, 88], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts88_defended : PartsProofs parts88 :=
  ⟨defense760, defense695, defense1028, defense1104, defense1103, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response88 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (103 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (103 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (104 : Fin 125)) parts88 parts88_defended (by decide +kernel)

def parts89 : List (Part 125) :=
  [⟨[25, 50, 26, 27, 28, 52, 53, 78, 102, 77, 101, 103, 76], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[109, 9, 59, 84, 106, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 93, 19, 17, 69, 44, 18, 42, 68, 119, 15, 117, 65], [0xa1, 0x142, 0x234, 0x44c, 0x603, 0x888, 0xa00, 0x1110, 0x1400]⟩,
   ⟨[46, 48, 74, 96, 98, 71, 73, 45, 47, 95, 72], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[51, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 88], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[107, 122], [0x3]⟩,
   ⟨[118, 123], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩]

theorem parts89_defended : PartsProofs parts89 :=
  ⟨defense1098, defense709, defense1028, defense1110, defense760, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response89 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (104 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (104 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (124 : Fin 125)) parts89 parts89_defended (by decide +kernel)

def parts90 : List (Part 125) :=
  [⟨[13, 8, 5, 10, 11, 12, 6, 7, 15, 16, 17], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[41, 42, 44, 26, 47, 36, 37, 38, 29, 49, 39], [0x7, 0x108, 0x210, 0x4e0, 0x704]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 98, 87, 75, 81, 89, 79, 85, 88, 90, 77, 83, 82], [0x3, 0x1d, 0x61, 0x1a4, 0x288, 0x448, 0x902, 0x1404, 0x1810]⟩,
   ⟨[107, 102, 106, 116, 101, 118, 108, 103, 109, 104, 122, 112, 121, 114], [0xe0, 0x145, 0x292, 0x824, 0xa48, 0xc03, 0x101c, 0x1400, 0x2300, 0x2800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[63, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[72, 124], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts90_defended : PartsProofs parts90 :=
  ⟨defense672, defense695, defense1028, defense1097, defense1173, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response90 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (105 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (115 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (105 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (115 : Fin 125)) parts90 parts90_defended (by decide +kernel)

def parts91 : List (Part 125) :=
  [⟨[28, 26, 53, 104, 103, 27, 2, 52, 101, 78, 25, 50, 76], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[109, 9, 59, 84, 107, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 93, 19, 17, 69, 44, 18, 42, 68, 119, 15, 117, 65], [0xa1, 0x142, 0x234, 0x44c, 0x603, 0x888, 0xa00, 0x1110, 0x1400]⟩,
   ⟨[45, 48, 46, 47, 95, 73, 71, 72, 96, 97, 23], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[12, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[51, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[118, 123], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩]

theorem parts91_defended : PartsProofs parts91 :=
  ⟨defense1112, defense709, defense1028, defense1110, defense715, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response91 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (106 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (106 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (124 : Fin 125)) parts91 parts91_defended (by decide +kernel)

def parts92 : List (Part 125) :=
  [⟨[25, 50, 26, 27, 28, 52, 53, 78, 102, 77, 101, 103, 76], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[109, 9, 59, 84, 106, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 93, 19, 17, 69, 44, 18, 42, 68, 119, 15, 117, 65], [0xa1, 0x142, 0x234, 0x44c, 0x603, 0x888, 0xa00, 0x1110, 0x1400]⟩,
   ⟨[46, 48, 74, 96, 98, 71, 73, 45, 47, 95, 72], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[51, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 88], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[112, 122], [0x3]⟩,
   ⟨[118, 123], [0x3]⟩,
   ⟨[104, 108], [0x3]⟩]

theorem parts92_defended : PartsProofs parts92 :=
  ⟨defense1098, defense709, defense1028, defense1110, defense760, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response92 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (107 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (107 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (124 : Fin 125)) parts92 parts92_defended (by decide +kernel)

def parts93 : List (Part 125) :=
  [⟨[25, 50, 26, 27, 28, 52, 53, 78, 102, 77, 101, 103, 76], [0x3, 0x1d, 0x62, 0xa4, 0x328, 0x8d0, 0xd00, 0x1280, 0x1404]⟩,
   ⟨[109, 9, 59, 84, 106, 6, 7, 56, 57, 81, 82], [0xf, 0x11, 0x62, 0x184, 0x608]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 93, 19, 17, 69, 44, 18, 42, 68, 119, 15, 117, 65], [0xa1, 0x142, 0x234, 0x44c, 0x603, 0x888, 0xa00, 0x1110, 0x1400]⟩,
   ⟨[46, 48, 74, 96, 98, 71, 73, 45, 47, 95, 72], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 12], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[51, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 88], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[107, 122], [0x3]⟩,
   ⟨[118, 123], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩]

theorem parts93_defended : PartsProofs parts93 :=
  ⟨defense1098, defense709, defense1028, defense1110, defense760, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response93 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (108 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (108 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (124 : Fin 125)) parts93 parts93_defended (by decide +kernel)

def parts94 : List (Part 125) :=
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

theorem parts94_defended : PartsProofs parts94 :=
  ⟨defense760, defense73, defense1028, defense1097, defense1186, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response94 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (109 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (109 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (40 : Fin 125)) parts94 parts94_defended (by decide +kernel)

def parts95 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 44, 27, 28, 41, 42, 39, 45, 47, 37], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 98, 87, 75, 81, 89, 79, 85, 88, 90, 77, 83, 82], [0x3, 0x1d, 0x61, 0x1a4, 0x288, 0x448, 0x902, 0x1404, 0x1810]⟩,
   ⟨[109, 106, 107, 108, 105, 114, 111, 116, 112, 113, 124, 104, 122, 103], [0x1f, 0xc2, 0x360, 0x502, 0x988, 0xc21, 0x1104, 0x1400, 0x2208, 0x2800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 78], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 118], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts95_defended : PartsProofs parts95 :=
  ⟨defense760, defense395, defense1028, defense1097, defense1160, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response95 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (110 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (115 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_123213 (34 : Fin 125)) (110 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (24 : Fin 125)) (115 : Fin 125)) parts95 parts95_defended (by decide +kernel)


end FiveCube.AdaptiveFiveH7
