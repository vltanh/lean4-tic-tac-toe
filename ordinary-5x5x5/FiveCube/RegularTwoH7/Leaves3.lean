import FiveCube.RegularTwoH7.Leaves2
import FiveCube.RegularTwoH7.Positions

namespace FiveCube.RegularTwoH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts96 : List (Part 125) :=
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
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts96_defended : PartsProofs parts96 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response96 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (111 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (111 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts96 parts96_defended (by decide +kernel)

def parts97 : List (Part 125) :=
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
   ⟨[104, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts97_defended : PartsProofs parts97 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response97 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (112 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (112 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts97 parts97_defended (by decide +kernel)

def parts98 : List (Part 125) :=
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
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts98_defended : PartsProofs parts98 :=
  ⟨defense288, defense387, defense1267, defense1372, defense1921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response98 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (113 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (113 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts98 parts98_defended (by decide +kernel)

def parts99 : List (Part 125) :=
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
   ⟨[104, 124], [0x3]⟩]

theorem parts99_defended : PartsProofs parts99 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response99 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (114 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (114 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts99 parts99_defended (by decide +kernel)

def parts100 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 84, 7, 8, 81, 82, 109, 56, 57, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 118, 69, 19, 68, 16, 43, 67, 15, 65, 17, 40, 42], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[46, 47, 45, 49, 48, 21, 22, 96, 95, 99, 98, 121, 70, 74, 72, 122, 123], [0x1f, 0x60, 0x780, 0x8a1, 0x1104, 0x2208, 0x4090, 0x4401, 0x7000, 0xc042, 0x10410, 0x18800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 11], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts100_defended : PartsProofs parts100 :=
  ⟨defense288, defense387, defense1267, defense1320, defense1920, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response100 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (115 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (115 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts100 parts100_defended (by decide +kernel)

def parts101 : List (Part 125) :=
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
   ⟨[104, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts101_defended : PartsProofs parts101 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response101 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (116 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (116 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts101 parts101_defended (by decide +kernel)

def parts102 : List (Part 125) :=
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
   ⟨[102, 112], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts102_defended : PartsProofs parts102 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response102 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (117 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (117 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts102 parts102_defended (by decide +kernel)

def parts103 : List (Part 125) :=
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
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts103_defended : PartsProofs parts103 :=
  ⟨defense288, defense387, defense1267, defense1372, defense1921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response103 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (118 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (118 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts103 parts103_defended (by decide +kernel)

def parts104 : List (Part 125) :=
  [⟨[78, 3, 28, 53, 76, 51, 26, 25, 52], [0xf, 0x11, 0x70, 0xc4, 0x128, 0x141]⟩,
   ⟨[59, 109, 56, 57, 105, 106, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 15, 67, 40, 42, 115, 117, 65, 17, 93, 69, 19, 118], [0x19, 0xaa, 0x154, 0x207, 0x484, 0x902, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[8, 18], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 88], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts104_defended : PartsProofs parts104 :=
  ⟨defense230, defense387, defense1296, defense1630, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response104 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (119 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (119 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts104 parts104_defended (by decide +kernel)

def parts105 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 80, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 110, 111, 113, 114, 36, 38, 39, 85, 13, 14, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[94, 19, 69, 17, 65, 40, 115, 42, 117, 15, 67, 43, 118], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[70, 71, 72, 74, 73, 45, 96, 99, 21, 46, 48, 22, 122, 47, 23, 124, 123], [0x1f, 0x21, 0xc0, 0x342, 0x444, 0x2620, 0x3804, 0x4900, 0x8088, 0x8204, 0x14410, 0x19000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 98], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 119], [0x3]⟩]

theorem parts105_defended : PartsProofs parts105 :=
  ⟨defense288, defense387, defense1267, defense1446, defense1913, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response105 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (121 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (121 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts105 parts105_defended (by decide +kernel)

def parts106 : List (Part 125) :=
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
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts106_defended : PartsProofs parts106 :=
  ⟨defense288, defense474, defense1267, defense1695, defense1909, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response106 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (122 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (122 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts106 parts106_defended (by decide +kernel)

def parts107 : List (Part 125) :=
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
   ⟨[103, 113], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[114, 119], [0x3]⟩]

theorem parts107_defended : PartsProofs parts107 :=
  ⟨defense230, defense387, defense1267, defense1630, defense1918, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response107 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (123 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (123 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts107 parts107_defended (by decide +kernel)

def parts108 : List (Part 125) :=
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
   ⟨[104, 114], [0x3]⟩]

theorem parts108_defended : PartsProofs parts108 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response108 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (124 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (124 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts108 parts108_defended (by decide +kernel)

def parts109 : List (Part 125) :=
  [⟨[5, 17, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 44, 39, 49, 26, 27, 41, 42, 37, 45], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[103, 102, 118, 108, 123, 116, 112, 107, 106, 121, 111, 119, 115, 105, 124, 114, 110], [0x3, 0x1d, 0x68, 0xc2, 0x720, 0x1824, 0x2188, 0x4144, 0x4210, 0xc800, 0x13000, 0x18440]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts109_defended : PartsProofs parts109 :=
  ⟨defense288, defense474, defense1267, defense1695, defense1909, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response109 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (3 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (3 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts109 parts109_defended (by decide +kernel)

def parts110 : List (Part 125) :=
  [⟨[9, 19, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 49, 41, 42, 45], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[59, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts110_defended : PartsProofs parts110 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response110 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (5 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (5 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts110 parts110_defended (by decide +kernel)

def parts111 : List (Part 125) :=
  [⟨[12, 18, 17, 13, 21, 5, 9, 16, 11, 8], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 49, 40, 42, 45], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[59, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts111_defended : PartsProofs parts111 :=
  ⟨defense368, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response111 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (6 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (6 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts111 parts111_defended (by decide +kernel)

def parts112 : List (Part 125) :=
  [⟨[18, 17, 19, 16, 13, 5, 9, 6, 11, 12], [0xf, 0x11, 0xe0, 0x188, 0x281, 0x310]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 49, 41, 42, 45], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[59, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts112_defended : PartsProofs parts112 :=
  ⟨defense437, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response112 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (8 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (8 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts112 parts112_defended (by decide +kernel)

def parts113 : List (Part 125) :=
  [⟨[5, 17, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 44, 45, 46, 40], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[59, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩]

theorem parts113_defended : PartsProofs parts113 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response113 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (9 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (9 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts113 parts113_defended (by decide +kernel)

def parts114 : List (Part 125) :=
  [⟨[5, 19, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[27, 28, 45, 46, 36, 40, 42, 37, 29, 49], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 97, 79, 88, 80, 83, 89, 95, 87, 75, 99], [0xa4, 0xc2, 0x40b, 0x520, 0x815, 0xa40, 0x1110, 0x1208, 0x1c00]⟩,
   ⟨[107, 111, 106, 109, 121, 114, 122, 108, 116, 119, 123, 112, 118, 105, 101, 110, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 98], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts114_defended : PartsProofs parts114 :=
  ⟨defense288, defense519, defense1267, defense1705, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response114 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (10 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (10 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts114 parts114_defended (by decide +kernel)

def parts115 : List (Part 125) :=
  [⟨[16, 18, 15, 17, 13, 12, 6, 8, 5, 21], [0xf, 0x30, 0x62, 0x92, 0x1c0, 0x241]⟩,
   ⟨[29, 49, 27, 28, 45, 46, 44, 36, 37, 42], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 83, 85, 87, 89, 80, 82, 77, 95, 97, 75, 79, 99], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[106, 107, 105, 109, 108, 101, 102, 116, 115, 119, 118, 121, 110, 114, 112, 122, 123], [0x1f, 0x60, 0x780, 0x8a1, 0x1104, 0x2208, 0x4090, 0x4401, 0x7000, 0xc042, 0x10410, 0x18800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts115_defended : PartsProofs parts115 :=
  ⟨defense450, defense387, defense1267, defense1372, defense1920, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response115 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (11 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (11 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts115 parts115_defended (by decide +kernel)

def parts116 : List (Part 125) :=
  [⟨[6, 18, 10, 13, 11, 5, 15, 8, 16], [0x3, 0x1c, 0x8a, 0xa1, 0x111, 0x142]⟩,
   ⟨[29, 49, 25, 27, 45, 46, 44, 36, 37, 42], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 78, 83, 88, 99, 87, 95, 80, 90, 79, 77, 89, 82], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[102, 107, 117, 112, 122, 103, 119, 114, 124, 105, 110, 118, 106, 111, 108, 116, 121], [0x1f, 0x21, 0x1c0, 0x600, 0x1908, 0x2488, 0x4820, 0x5202, 0x8844, 0xc008, 0x10110, 0x1b000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[40, 115], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts116_defended : PartsProofs parts116 :=
  ⟨defense150, defense387, defense1267, defense1561, defense1916, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response116 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (12 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (12 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts116 parts116_defended (by decide +kernel)

def parts117 : List (Part 125) :=
  [⟨[18, 17, 19, 16, 8, 14, 11, 12, 5, 6], [0xf, 0x11, 0xe0, 0x248, 0x281, 0x310]⟩,
   ⟨[27, 28, 45, 46, 37, 40, 42, 38, 29, 49], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 111, 106, 109, 121, 114, 122, 108, 116, 119, 123, 112, 118, 105, 101, 110, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[63, 113], [0x3]⟩,
   ⟨[39, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts117_defended : PartsProofs parts117 :=
  ⟨defense438, defense519, defense1267, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response117 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (13 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (13 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts117 parts117_defended (by decide +kernel)

def parts118 : List (Part 125) :=
  [⟨[5, 19, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[39, 49, 36, 37, 45, 46, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 53, 68, 58, 73, 66, 56, 71, 54, 55, 70, 69], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[106, 109, 108, 105, 107, 112, 110, 118, 116, 119, 115, 124, 101, 103, 102, 123, 122], [0x1f, 0x60, 0x124, 0x448, 0x780, 0x8a1, 0xa02, 0x1101, 0x7000, 0xa084, 0x14030, 0x18800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[65, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts118_defended : PartsProofs parts118 :=
  ⟨defense288, defense387, defense1267, defense1695, defense1919, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response118 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (14 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (14 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts118 parts118_defended (by decide +kernel)

def parts119 : List (Part 125) :=
  [⟨[18, 17, 19, 16, 8, 14, 11, 12, 5, 6], [0xf, 0x11, 0xe0, 0x248, 0x281, 0x310]⟩,
   ⟨[27, 28, 45, 46, 37, 40, 42, 38, 29, 49], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 111, 106, 109, 121, 114, 122, 108, 116, 119, 123, 112, 118, 105, 101, 110, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 113], [0x3]⟩,
   ⟨[39, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts119_defended : PartsProofs parts119 :=
  ⟨defense438, defense519, defense1267, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response119 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (15 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (15 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts119 parts119_defended (by decide +kernel)

def parts120 : List (Part 125) :=
  [⟨[6, 5, 9, 8, 11, 17, 19, 18, 13, 12], [0xf, 0x11, 0xe0, 0x188, 0x281, 0x310]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 49, 41, 42, 45], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[59, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts120_defended : PartsProofs parts120 :=
  ⟨defense437, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response120 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (16 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (16 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts120 parts120_defended (by decide +kernel)

def parts121 : List (Part 125) :=
  [⟨[5, 15, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[27, 28, 45, 47, 35, 40, 42, 37, 29, 49], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 70, 74, 71, 73, 59, 56, 58, 50, 66, 68, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 78, 83, 88, 99, 87, 95, 80, 90, 79, 77, 89, 82], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[107, 111, 106, 109, 121, 114, 122, 108, 116, 119, 123, 112, 118, 105, 101, 110, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[65, 115], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts121_defended : PartsProofs parts121 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response121 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (17 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (17 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts121 parts121_defended (by decide +kernel)

def parts122 : List (Part 125) :=
  [⟨[12, 6, 5, 11, 23, 15, 17, 8, 13, 16], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[25, 27, 45, 47, 36, 40, 42, 37, 29, 49], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 99, 88, 89, 85, 82, 77, 83, 78, 98, 79, 80, 95], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[107, 111, 106, 109, 121, 114, 122, 108, 116, 119, 123, 112, 118, 105, 101, 110, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts122_defended : PartsProofs parts122 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response122 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (18 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (18 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts122 parts122_defended (by decide +kernel)

def parts123 : List (Part 125) :=
  [⟨[5, 15, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[27, 28, 45, 47, 35, 40, 42, 37, 29, 49], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 70, 74, 71, 73, 59, 56, 58, 50, 66, 68, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 78, 83, 88, 99, 87, 95, 80, 90, 79, 77, 89, 82], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[107, 111, 106, 109, 121, 114, 122, 108, 116, 119, 123, 112, 118, 105, 101, 110, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[65, 115], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts123_defended : PartsProofs parts123 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response123 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (19 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (19 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts123 parts123_defended (by decide +kernel)

def parts124 : List (Part 125) :=
  [⟨[15, 19, 16, 18, 5, 12, 11, 13, 6, 8], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 41, 42, 27, 47], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 89, 79, 87, 85, 97, 95, 75, 99, 88, 82, 78, 84], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[107, 113, 118, 106, 112, 108, 117, 123, 109, 114, 121, 124, 116, 103, 105, 102, 110], [0x81c, 0xb00, 0xc80, 0x1030, 0x1044, 0x1408, 0x20a6, 0x4129, 0x8051, 0xa000, 0x10212, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts124_defended : PartsProofs parts124 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response124 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (20 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (20 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (24 : Fin 125)) parts124 parts124_defended (by decide +kernel)

def parts125 : List (Part 125) :=
  [⟨[12, 6, 5, 11, 23, 15, 17, 8, 13, 16], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[25, 27, 45, 47, 36, 40, 42, 37, 29, 49], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 99, 88, 89, 85, 82, 77, 83, 78, 98, 79, 80, 95], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[107, 111, 106, 109, 121, 114, 122, 108, 116, 119, 123, 112, 118, 105, 101, 110, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts125_defended : PartsProofs parts125 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response125 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (21 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (21 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts125 parts125_defended (by decide +kernel)

def parts126 : List (Part 125) :=
  [⟨[5, 17, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 44, 39, 49, 26, 27, 41, 42, 37, 45], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[103, 102, 118, 108, 123, 116, 112, 107, 106, 121, 111, 119, 115, 105, 124, 114, 110], [0x3, 0x1d, 0x68, 0xc2, 0x720, 0x1824, 0x2188, 0x4144, 0x4210, 0xc800, 0x13000, 0x18440]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[47, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts126_defended : PartsProofs parts126 :=
  ⟨defense288, defense474, defense1267, defense1695, defense1909, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response126 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (22 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (22 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts126 parts126_defended (by decide +kernel)

def parts127 : List (Part 125) :=
  [⟨[18, 3, 8, 13, 16, 11, 6, 5, 12], [0xf, 0x11, 0x70, 0xc4, 0x128, 0x141]⟩,
   ⟨[44, 49, 41, 42, 45, 46, 29, 36, 37, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[81, 75, 87, 80, 82, 95, 97, 85, 77, 93, 89, 79, 98], [0x19, 0xaa, 0x154, 0x207, 0x484, 0x902, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[106, 109, 105, 108, 107, 124, 122, 112, 119, 114, 115, 116, 103, 101, 102, 110, 113], [0x1f, 0x60, 0xa1, 0x322, 0x888, 0xd00, 0x2801, 0x40d0, 0x7000, 0x8404, 0x11008, 0x18280]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[28, 78], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[74, 99], [0x3]⟩]

theorem parts127_defended : PartsProofs parts127 :=
  ⟨defense230, defense387, defense1267, defense1630, defense1918, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response127 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (23 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (23 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts127 parts127_defended (by decide +kernel)


end FiveCube.RegularTwoH7
