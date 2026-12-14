import FiveCube.RegularTwoH7.Leaves1
import FiveCube.RegularTwoH7.Positions

namespace FiveCube.RegularTwoH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts64 : List (Part 125) :=
  [⟨[52, 26, 25, 51, 103, 75, 77, 28, 53, 76], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[5, 7, 105, 107, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts64_defended : PartsProofs parts64 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response64 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (78 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (78 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts64 parts64_defended (by decide +kernel)

def parts65 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 105, 107, 55, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 110, 114, 111, 113, 39, 36, 38, 10, 86, 88, 14], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 18, 43, 68, 119, 67, 115, 40, 90, 19, 17, 69, 42], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[85, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts65_defended : PartsProofs parts65 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response65 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (79 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (79 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts65 parts65_defended (by decide +kernel)

def parts66 : List (Part 125) :=
  [⟨[75, 79, 76, 78, 25, 52, 51, 53, 26, 28], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 81, 82, 7, 107], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 69, 19, 67, 65, 117, 115, 15, 119, 68, 42, 18, 44], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[47, 73, 98, 46, 72, 48, 97, 123, 49, 74, 121, 124, 96, 23, 45, 22, 70], [0x81c, 0xb00, 0xc80, 0x1030, 0x1044, 0x1408, 0x20a6, 0x4129, 0x8051, 0xa000, 0x10212, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 100], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 110], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts66_defended : PartsProofs parts66 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response66 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (80 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (80 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125)) parts66 parts66_defended (by decide +kernel)

def parts67 : List (Part 125) :=
  [⟨[52, 26, 25, 51, 103, 75, 77, 28, 53, 76], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[5, 7, 105, 107, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 83], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts67_defended : PartsProofs parts67 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response67 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (81 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (81 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts67 parts67_defended (by decide +kernel)

def parts68 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 84, 105, 106, 80], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts68_defended : PartsProofs parts68 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response68 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (82 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (82 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts68 parts68_defended (by decide +kernel)

def parts69 : List (Part 125) :=
  [⟨[52, 26, 25, 51, 103, 75, 77, 28, 53, 76], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[5, 7, 105, 107, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts69_defended : PartsProofs parts69 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response69 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (83 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (83 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts69 parts69_defended (by decide +kernel)

def parts70 : List (Part 125) :=
  [⟨[52, 26, 25, 51, 103, 75, 77, 28, 53, 76], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[5, 7, 105, 107, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 83], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts70_defended : PartsProofs parts70 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response70 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (84 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (84 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts70 parts70_defended (by decide +kernel)

def parts71 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 81, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[10, 38, 114, 36, 111, 88, 89, 86, 35, 13, 14, 110], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[46, 48, 47, 45, 49, 72, 123, 23, 73, 121, 122, 96, 22, 95, 99, 70, 74], [0x1f, 0x21, 0x1c2, 0x640, 0x822, 0xa01, 0x1080, 0x1424, 0x6800, 0xa008, 0x14010, 0x18120]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts71_defended : PartsProofs parts71 :=
  ⟨defense288, defense387, defense1296, defense1365, defense1917, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response71 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (85 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (85 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts71 parts71_defended (by decide +kernel)

def parts72 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 109, 7, 8, 105, 106, 84, 56, 57, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[36, 35, 38, 37, 11, 14, 111, 89, 85, 88, 114, 110, 63], [0xf, 0x30, 0x51, 0x380, 0x4a0, 0x902, 0xc40, 0x1204]⟩,
   ⟨[18, 43, 17, 15, 19, 42, 40, 65, 117, 115, 67, 69, 119], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[46, 48, 47, 45, 49, 72, 123, 23, 73, 121, 122, 96, 22, 95, 99, 70, 74], [0x1f, 0x21, 0x1c2, 0x640, 0x822, 0xa01, 0x1080, 0x1424, 0x6800, 0xa008, 0x14010, 0x18120]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts72_defended : PartsProofs parts72 :=
  ⟨defense288, defense387, defense1567, defense1372, defense1917, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response72 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (86 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (86 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts72 parts72_defended (by decide +kernel)

def parts73 : List (Part 125) :=
  [⟨[52, 26, 25, 51, 103, 75, 77, 28, 53, 76], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[5, 7, 105, 107, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[81, 93], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 83], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts73_defended : PartsProofs parts73 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response73 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (87 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (87 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts73 parts73_defended (by decide +kernel)

def parts74 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 80, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[94, 19, 69, 17, 65, 40, 115, 42, 117, 15, 67, 43, 118], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[70, 71, 72, 74, 73, 45, 96, 99, 21, 46, 48, 22, 122, 47, 23, 124, 123], [0x1f, 0x21, 0xc0, 0x342, 0x444, 0x2620, 0x3804, 0x4900, 0x8088, 0x8204, 0x14410, 0x19000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[106, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 119], [0x3]⟩]

theorem parts74_defended : PartsProofs parts74 :=
  ⟨defense288, defense387, defense1267, defense1446, defense1913, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response74 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (88 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (88 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts74 parts74_defended (by decide +kernel)

def parts75 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 105, 107, 55, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 110, 114, 111, 113, 39, 36, 38, 10, 86, 88, 14], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 18, 43, 68, 119, 67, 115, 40, 90, 19, 17, 69, 42], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[85, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts75_defended : PartsProofs parts75 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response75 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (89 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (89 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts75 parts75_defended (by decide +kernel)

def parts76 : List (Part 125) :=
  [⟨[75, 79, 76, 78, 25, 52, 51, 53, 26, 28], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 81, 82, 7, 107], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 69, 19, 67, 65, 117, 115, 15, 119, 68, 42, 18, 44], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[47, 73, 98, 46, 72, 48, 97, 123, 49, 74, 121, 124, 96, 23, 45, 22, 70], [0x81c, 0xb00, 0xc80, 0x1030, 0x1044, 0x1408, 0x20a6, 0x4129, 0x8051, 0xa000, 0x10212, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 100], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[80, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 110], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts76_defended : PartsProofs parts76 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response76 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (90 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (90 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125)) parts76 parts76_defended (by decide +kernel)

def parts77 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 105, 107, 55, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 110, 114, 111, 113, 39, 36, 38, 10, 86, 88, 14], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 18, 43, 68, 119, 67, 115, 40, 90, 19, 17, 69, 42], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[85, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts77_defended : PartsProofs parts77 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response77 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (92 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (92 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts77 parts77_defended (by decide +kernel)

def parts78 : List (Part 125) :=
  [⟨[52, 26, 25, 51, 103, 75, 77, 28, 53, 76], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[5, 7, 105, 107, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 83], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts78_defended : PartsProofs parts78 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response78 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (93 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (93 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts78 parts78_defended (by decide +kernel)

def parts79 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 105, 107, 55, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 110, 114, 111, 113, 39, 36, 38, 10, 86, 88, 14], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 18, 43, 68, 119, 67, 115, 40, 90, 19, 17, 69, 42], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[85, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts79_defended : PartsProofs parts79 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response79 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (94 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (94 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts79 parts79_defended (by decide +kernel)

def parts80 : List (Part 125) :=
  [⟨[75, 79, 76, 78, 25, 52, 51, 53, 26, 28], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 81, 82, 7, 107], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 69, 19, 67, 65, 117, 115, 15, 119, 68, 42, 18, 44], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[47, 73, 98, 46, 72, 48, 97, 123, 49, 74, 121, 124, 96, 23, 45, 22, 70], [0x81c, 0xb00, 0xc80, 0x1030, 0x1044, 0x1408, 0x20a6, 0x4129, 0x8051, 0xa000, 0x10212, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 100], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 110], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts80_defended : PartsProofs parts80 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response80 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (95 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (95 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125)) parts80 parts80_defended (by decide +kernel)

def parts81 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 81, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 43, 65, 67, 69, 40, 42, 17, 115, 117, 15, 19, 119], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[97, 72, 47, 122, 22, 98, 95, 124, 46, 74, 71, 121, 45, 70, 123, 48, 23], [0x1f, 0x61, 0x1a2, 0x280, 0xd00, 0x2602, 0x3040, 0x4888, 0x8002, 0x9104, 0x10010, 0x1c020]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts81_defended : PartsProofs parts81 :=
  ⟨defense288, defense387, defense1267, defense1372, defense1921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response81 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (96 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (96 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts81 parts81_defended (by decide +kernel)

def parts82 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 105, 107, 55, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 110, 114, 111, 113, 39, 36, 38, 10, 86, 88, 14], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 18, 43, 68, 119, 67, 115, 40, 90, 19, 17, 69, 42], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[85, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts82_defended : PartsProofs parts82 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response82 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (97 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (97 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts82 parts82_defended (by decide +kernel)

def parts83 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 80, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[94, 19, 69, 17, 65, 40, 115, 42, 117, 15, 67, 43, 118], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[70, 71, 72, 74, 73, 45, 96, 99, 21, 46, 48, 22, 122, 47, 23, 124, 123], [0x1f, 0x21, 0xc0, 0x342, 0x444, 0x2620, 0x3804, 0x4900, 0x8088, 0x8204, 0x14410, 0x19000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[106, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 119], [0x3]⟩]

theorem parts83_defended : PartsProofs parts83 :=
  ⟨defense288, defense387, defense1267, defense1446, defense1913, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response83 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (98 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (98 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts83 parts83_defended (by decide +kernel)

def parts84 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 84, 105, 106, 80], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts84_defended : PartsProofs parts84 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response84 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (99 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (99 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts84 parts84_defended (by decide +kernel)

def parts85 : List (Part 125) :=
  [⟨[75, 79, 76, 78, 25, 52, 51, 53, 26, 28], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 81, 82, 7, 107], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 69, 19, 67, 65, 117, 115, 15, 119, 68, 42, 18, 44], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[47, 73, 98, 46, 72, 48, 97, 123, 49, 74, 121, 124, 96, 23, 45, 22, 70], [0x81c, 0xb00, 0xc80, 0x1030, 0x1044, 0x1408, 0x20a6, 0x4129, 0x8051, 0xa000, 0x10212, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[105, 110], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts85_defended : PartsProofs parts85 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response85 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (100 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (100 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125)) parts85 parts85_defended (by decide +kernel)

def parts86 : List (Part 125) :=
  [⟨[52, 26, 25, 51, 103, 75, 77, 28, 53, 76], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[5, 7, 105, 107, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 83], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts86_defended : PartsProofs parts86 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response86 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (101 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (101 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts86 parts86_defended (by decide +kernel)

def parts87 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 84, 59, 109, 6, 7, 81, 82, 57, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[23, 22, 98, 48, 123, 96, 72, 47, 46, 121, 71, 99, 95, 45, 124, 74, 70], [0x3, 0x1d, 0x68, 0xc2, 0x720, 0x1824, 0x2188, 0x4144, 0x4210, 0xc800, 0x13000, 0x18440]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[107, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts87_defended : PartsProofs parts87 :=
  ⟨defense288, defense474, defense1267, defense1695, defense1909, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response87 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (102 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (102 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts87 parts87_defended (by decide +kernel)

def parts88 : List (Part 125) :=
  [⟨[78, 3, 28, 53, 76, 51, 26, 25, 52], [0xf, 0x11, 0x70, 0xc4, 0x128, 0x141]⟩,
   ⟨[84, 109, 81, 82, 105, 106, 9, 56, 57, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 15, 67, 40, 42, 115, 117, 65, 17, 93, 69, 19, 118], [0x19, 0xaa, 0x154, 0x207, 0x484, 0x902, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[46, 49, 45, 48, 47, 124, 122, 72, 99, 74, 95, 96, 23, 21, 22, 70, 73], [0x1f, 0x60, 0xa1, 0x322, 0x888, 0xd00, 0x2801, 0x40d0, 0x7000, 0x8404, 0x11008, 0x18280]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[8, 18], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[114, 119], [0x3]⟩]

theorem parts88_defended : PartsProofs parts88 :=
  ⟨defense230, defense387, defense1267, defense1630, defense1918, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response88 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (103 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (103 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts88 parts88_defended (by decide +kernel)

def parts89 : List (Part 125) :=
  [⟨[52, 26, 25, 51, 103, 75, 77, 28, 53, 76], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[5, 7, 105, 107, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 83], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts89_defended : PartsProofs parts89 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response89 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (104 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (104 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts89 parts89_defended (by decide +kernel)

def parts90 : List (Part 125) :=
  [⟨[75, 79, 76, 78, 25, 52, 51, 53, 26, 28], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 81, 82, 7, 107], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 69, 19, 67, 65, 117, 115, 15, 119, 68, 42, 18, 44], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[47, 73, 98, 46, 72, 48, 97, 123, 49, 74, 121, 124, 96, 23, 45, 22, 70], [0x81c, 0xb00, 0xc80, 0x1030, 0x1044, 0x1408, 0x20a6, 0x4129, 0x8051, 0xa000, 0x10212, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[100, 110], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts90_defended : PartsProofs parts90 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response90 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (105 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (105 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125)) parts90 parts90_defended (by decide +kernel)

def parts91 : List (Part 125) :=
  [⟨[52, 26, 25, 51, 103, 75, 77, 28, 53, 76], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[5, 7, 105, 107, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 83], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts91_defended : PartsProofs parts91 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response91 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (106 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (106 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts91 parts91_defended (by decide +kernel)

def parts92 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 84, 59, 109, 6, 7, 81, 82, 57, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[23, 22, 98, 48, 123, 96, 72, 47, 46, 121, 71, 99, 95, 45, 124, 74, 70], [0x3, 0x1d, 0x68, 0xc2, 0x720, 0x1824, 0x2188, 0x4144, 0x4210, 0xc800, 0x13000, 0x18440]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts92_defended : PartsProofs parts92 :=
  ⟨defense288, defense474, defense1267, defense1695, defense1909, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response92 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (107 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (107 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts92 parts92_defended (by decide +kernel)

def parts93 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 81, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 43, 65, 67, 69, 40, 42, 17, 115, 117, 15, 19, 119], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[97, 72, 47, 122, 22, 98, 95, 124, 46, 74, 71, 121, 45, 70, 123, 48, 23], [0x1f, 0x61, 0x1a2, 0x280, 0xd00, 0x2602, 0x3040, 0x4888, 0x8002, 0x9104, 0x10010, 0x1c020]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts93_defended : PartsProofs parts93 :=
  ⟨defense288, defense387, defense1267, defense1372, defense1921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response93 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (108 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (108 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts93 parts93_defended (by decide +kernel)

def parts94 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 84, 105, 106, 80], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts94_defended : PartsProofs parts94 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response94 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (109 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (109 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts94 parts94_defended (by decide +kernel)

def parts95 : List (Part 125) :=
  [⟨[75, 79, 76, 78, 25, 52, 51, 53, 26, 28], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 81, 82, 7, 107], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 69, 19, 67, 65, 117, 115, 15, 119, 68, 42, 18, 44], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[47, 73, 98, 46, 72, 48, 97, 123, 49, 74, 121, 124, 96, 23, 45, 22, 70], [0x81c, 0xb00, 0xc80, 0x1030, 0x1044, 0x1408, 0x20a6, 0x4129, 0x8051, 0xa000, 0x10212, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[89, 94], [0x3]⟩,
   ⟨[100, 105], [0x3]⟩,
   ⟨[106, 112], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 122], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩]

theorem parts95_defended : PartsProofs parts95 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response95 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (110 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (110 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125)) parts95 parts95_defended (by decide +kernel)


end FiveCube.RegularTwoH7
