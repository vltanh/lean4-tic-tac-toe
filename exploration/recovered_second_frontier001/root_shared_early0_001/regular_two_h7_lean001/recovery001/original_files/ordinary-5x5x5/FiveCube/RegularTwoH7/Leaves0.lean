import FiveCube.RegularTwoH7.Local17
import FiveCube.RegularTwoH7.Positions

namespace FiveCube.RegularTwoH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts0 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 84, 59, 109, 6, 7, 81, 82, 57, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[23, 22, 98, 48, 123, 96, 72, 47, 46, 121, 71, 99, 95, 45, 124, 74, 70], [0x3, 0x1d, 0x68, 0xc2, 0x720, 0x1824, 0x2188, 0x4144, 0x4210, 0xc800, 0x13000, 0x18440]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[8, 13], [0x3]⟩,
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

theorem parts0_defended : PartsProofs parts0 :=
  ⟨defense288, defense474, defense1267, defense1695, defense1909, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response0 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (3 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (3 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts0 parts0_defended (by decide +kernel)

def parts1 : List (Part 125) :=
  [⟨[78, 103, 28, 53, 76, 51, 26, 25, 52], [0xf, 0x11, 0x70, 0xc4, 0x128, 0x141]⟩,
   ⟨[84, 109, 80, 82, 105, 107, 9, 56, 57, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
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
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts1_defended : PartsProofs parts1 :=
  ⟨defense230, defense387, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response1 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (5 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (5 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts1 parts1_defended (by decide +kernel)

def parts2 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 80, 82, 7, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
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
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts2_defended : PartsProofs parts2 :=
  ⟨defense288, defense474, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response2 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (6 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (6 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts2 parts2_defended (by decide +kernel)

def parts3 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 80, 82, 6, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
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
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts3_defended : PartsProofs parts3 :=
  ⟨defense288, defense474, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response3 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (7 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (7 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts3 parts3_defended (by decide +kernel)

def parts4 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 84, 59, 109, 6, 7, 81, 82, 57, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[23, 22, 98, 48, 123, 96, 72, 47, 46, 121, 71, 99, 95, 45, 124, 74, 70], [0x3, 0x1d, 0x68, 0xc2, 0x720, 0x1824, 0x2188, 0x4144, 0x4210, 0xc800, 0x13000, 0x18440]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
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

theorem parts4_defended : PartsProofs parts4 :=
  ⟨defense288, defense474, defense1267, defense1695, defense1909, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response4 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (8 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (8 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts4 parts4_defended (by decide +kernel)

def parts5 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[56, 57, 80, 82, 7, 105, 107, 8, 59, 84], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 18], [0x3]⟩,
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
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[104, 116], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts5_defended : PartsProofs parts5 :=
  ⟨defense288, defense519, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response5 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (9 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (9 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts5 parts5_defended (by decide +kernel)

def parts6 : List (Part 125) :=
  [⟨[78, 103, 28, 53, 76, 51, 26, 25, 52], [0xf, 0x11, 0x70, 0xc4, 0x128, 0x141]⟩,
   ⟨[84, 109, 80, 82, 105, 107, 9, 56, 57, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 15], [0x3]⟩,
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
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts6_defended : PartsProofs parts6 :=
  ⟨defense230, defense387, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response6 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (10 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (10 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts6 parts6_defended (by decide +kernel)

def parts7 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 81, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 43, 65, 67, 69, 40, 42, 17, 115, 117, 15, 19, 119], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[97, 72, 47, 122, 22, 98, 95, 124, 46, 74, 71, 121, 45, 70, 123, 48, 23], [0x1f, 0x61, 0x1a2, 0x280, 0xd00, 0x2602, 0x3040, 0x4888, 0x8002, 0x9104, 0x10010, 0x1c020]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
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
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts7_defended : PartsProofs parts7 :=
  ⟨defense288, defense387, defense1267, defense1372, defense1921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response7 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (11 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (11 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts7 parts7_defended (by decide +kernel)

def parts8 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 80, 82, 7, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 18], [0x3]⟩,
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
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts8_defended : PartsProofs parts8 :=
  ⟨defense288, defense474, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response8 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (12 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (12 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts8 parts8_defended (by decide +kernel)

def parts9 : List (Part 125) :=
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

theorem parts9_defended : PartsProofs parts9 :=
  ⟨defense288, defense474, defense1267, defense1695, defense1909, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response9 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (13 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (13 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts9 parts9_defended (by decide +kernel)

def parts10 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[6, 7, 105, 107, 56, 81, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 89, 86, 88, 39, 36, 38, 110, 11, 13, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[43, 118, 42, 41, 40, 67, 17, 119, 15, 69, 65, 115, 19], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts10_defended : PartsProofs parts10 :=
  ⟨defense288, defense519, defense1267, defense1374, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response10 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (14 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (14 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts10 parts10_defended (by decide +kernel)

def parts11 : List (Part 125) :=
  [⟨[78, 103, 28, 53, 76, 51, 26, 25, 52], [0xf, 0x11, 0x70, 0xc4, 0x128, 0x141]⟩,
   ⟨[84, 109, 80, 82, 105, 107, 9, 56, 57, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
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
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts11_defended : PartsProofs parts11 :=
  ⟨defense230, defense387, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response11 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (15 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (15 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts11 parts11_defended (by decide +kernel)

def parts12 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 81, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 43, 65, 67, 69, 40, 42, 17, 115, 117, 15, 19, 119], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[97, 72, 47, 122, 22, 98, 95, 124, 46, 74, 71, 121, 45, 70, 123, 48, 23], [0x1f, 0x61, 0x1a2, 0x280, 0xd00, 0x2602, 0x3040, 0x4888, 0x8002, 0x9104, 0x10010, 0x1c020]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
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
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts12_defended : PartsProofs parts12 :=
  ⟨defense288, defense387, defense1267, defense1372, defense1921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response12 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (16 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (16 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts12 parts12_defended (by decide +kernel)

def parts13 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 84, 109, 7, 8, 55, 57, 82, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 67, 43, 118, 18, 42, 92, 40, 44, 15, 119, 115, 19], [0x3, 0x1d, 0x62, 0x1a4, 0x602, 0xa80, 0xc08, 0x1210, 0x1500]⟩,
   ⟨[21, 71, 121, 46, 96, 22, 74, 99, 72, 47, 122, 70, 123, 48, 98, 45, 95], [0x1f, 0x21, 0xc0, 0x720, 0x942, 0x1404, 0x2110, 0x4108, 0x7000, 0xa208, 0x14090, 0x18800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts13_defended : PartsProofs parts13 :=
  ⟨defense288, defense474, defense1267, defense1371, defense1915, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response13 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (17 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (17 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts13 parts13_defended (by decide +kernel)

def parts14 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 80, 82, 7, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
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
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts14_defended : PartsProofs parts14 :=
  ⟨defense288, defense474, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response14 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (18 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (18 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts14 parts14_defended (by decide +kernel)

def parts15 : List (Part 125) :=
  [⟨[78, 3, 28, 53, 76, 51, 26, 25, 52], [0xf, 0x11, 0x70, 0xc4, 0x128, 0x141]⟩,
   ⟨[6, 7, 105, 107, 56, 81, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[65, 67, 115, 41, 40, 69, 94, 119, 42, 15, 68, 118, 17], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[46, 48, 47, 45, 49, 72, 123, 23, 73, 121, 122, 96, 22, 95, 99, 70, 74], [0x1f, 0x21, 0x1c2, 0x640, 0x822, 0xa01, 0x1080, 0x1424, 0x6800, 0xa008, 0x14010, 0x18120]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[8, 13], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 84], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts15_defended : PartsProofs parts15 :=
  ⟨defense230, defense519, defense1267, defense1723, defense1917, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response15 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (19 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (19 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts15 parts15_defended (by decide +kernel)

def parts16 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 81, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 43, 65, 67, 69, 40, 42, 17, 115, 117, 15, 19, 119], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[97, 72, 47, 122, 22, 98, 95, 124, 46, 74, 71, 121, 45, 70, 123, 48, 23], [0x1f, 0x61, 0x1a2, 0x280, 0xd00, 0x2602, 0x3040, 0x4888, 0x8002, 0x9104, 0x10010, 0x1c020]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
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
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts16_defended : PartsProofs parts16 :=
  ⟨defense288, defense387, defense1267, defense1372, defense1921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response16 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (21 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (21 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts16 parts16_defended (by decide +kernel)

def parts17 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 109, 7, 8, 105, 106, 84, 55, 57, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 118, 69, 67, 65, 119, 115, 19, 42, 41, 40, 17, 15], [0x3, 0x1d, 0x62, 0xa4, 0x700, 0x908, 0x1228, 0x1450, 0x1880]⟩,
   ⟨[95, 96, 99, 98, 97, 45, 23, 21, 48, 46, 47, 72, 124, 123, 122, 74, 71], [0x1f, 0x21, 0xc0, 0x720, 0x902, 0x1a08, 0x2148, 0x4c10, 0x7000, 0x9004, 0x10282, 0x18800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[111, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts17_defended : PartsProofs parts17 :=
  ⟨defense288, defense387, defense1267, defense1370, defense1914, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response17 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (22 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (22 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts17 parts17_defended (by decide +kernel)

def parts18 : List (Part 125) :=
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
   ⟨[63, 83], [0x3]⟩,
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

theorem parts18_defended : PartsProofs parts18 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response18 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (23 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (23 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts18 parts18_defended (by decide +kernel)

def parts19 : List (Part 125) :=
  [⟨[29, 79, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 81, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[39, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[94, 99], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts19_defended : PartsProofs parts19 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response19 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (25 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (25 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts19 parts19_defended (by decide +kernel)

def parts20 : List (Part 125) :=
  [⟨[52, 78, 77, 53, 101, 25, 29, 76, 51, 28], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 80, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[39, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts20_defended : PartsProofs parts20 :=
  ⟨defense368, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response20 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (26 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (26 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts20 parts20_defended (by decide +kernel)

def parts21 : List (Part 125) :=
  [⟨[78, 77, 79, 76, 53, 25, 29, 26, 51, 52], [0xf, 0x11, 0xe0, 0x188, 0x281, 0x310]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 109, 81, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[39, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[94, 99], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts21_defended : PartsProofs parts21 :=
  ⟨defense437, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response21 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (28 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (28 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts21 parts21_defended (by decide +kernel)

def parts22 : List (Part 125) :=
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
   ⟨[64, 104], [0x3]⟩,
   ⟨[39, 44], [0x3]⟩,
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
   ⟨[109, 124], [0x3]⟩]

theorem parts22_defended : PartsProofs parts22 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response22 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (29 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (29 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts22 parts22_defended (by decide +kernel)

def parts23 : List (Part 125) :=
  [⟨[25, 79, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 105, 107, 56, 81, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[11, 14, 39, 89, 114, 36, 86, 111, 13, 85, 110, 38], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 118, 69, 67, 65, 119, 115, 19, 42, 41, 40, 17, 15], [0x3, 0x1d, 0x62, 0xa4, 0x700, 0x908, 0x1228, 0x1450, 0x1880]⟩,
   ⟨[47, 73, 96, 46, 98, 48, 95, 121, 70, 122, 45, 123, 72, 21, 99, 22, 74], [0x429, 0x540, 0x832, 0xa80, 0x1018, 0x1024, 0x208c, 0x4054, 0x9201, 0xa000, 0x11102, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[84, 94], [0x3]⟩,
   ⟨[106, 116], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 113], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts23_defended : PartsProofs parts23 :=
  ⟨defense288, defense519, defense1267, defense1370, defense1926, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response23 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (35 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (35 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts23 parts23_defended (by decide +kernel)

def parts24 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 84, 109, 6, 7, 56, 57, 82, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[110, 111, 114, 35, 85, 37, 87, 86, 89, 113, 11, 14, 38], [0x19, 0x1d0, 0x207, 0x482, 0x904, 0xc00, 0x1028, 0x1200]⟩,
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
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts24_defended : PartsProofs parts24 :=
  ⟨defense288, defense474, defense1631, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response24 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (36 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (36 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts24 parts24_defended (by decide +kernel)

def parts25 : List (Part 125) :=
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

theorem parts25_defended : PartsProofs parts25 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response25 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (37 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (37 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts25 parts25_defended (by decide +kernel)

def parts26 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 109, 7, 8, 105, 107, 84, 55, 57, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[10, 11, 36, 86, 111, 35, 85, 110, 14, 88, 113, 39], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 18, 43, 68, 119, 67, 115, 40, 90, 19, 17, 69, 42], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[22, 47, 97, 72, 122, 23, 99, 74, 124, 45, 70, 98, 46, 71, 48, 96, 121], [0x1f, 0x21, 0x1c0, 0x600, 0x1908, 0x2488, 0x4820, 0x5202, 0x8844, 0xc008, 0x10110, 0x1b000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 95], [0x3]⟩,
   ⟨[75, 81], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts26_defended : PartsProofs parts26 :=
  ⟨defense288, defense387, defense1267, defense1561, defense1916, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response26 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (38 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (38 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts26 parts26_defended (by decide +kernel)

def parts27 : List (Part 125) :=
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
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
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
   ⟨[109, 124], [0x3]⟩]

theorem parts27_defended : PartsProofs parts27 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response27 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (39 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (39 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts27 parts27_defended (by decide +kernel)

def parts28 : List (Part 125) :=
  [⟨[75, 79, 76, 78, 25, 52, 51, 53, 26, 28], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 81, 82, 7, 107], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 13, 113, 38, 88, 111, 36, 86, 14, 35, 85, 114], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 69, 19, 67, 65, 117, 115, 15, 119, 68, 42, 18, 44], [0xd0, 0x160, 0x188, 0x21a, 0x429, 0x885, 0xa00, 0x1106, 0x1400]⟩,
   ⟨[47, 73, 98, 46, 72, 48, 97, 123, 49, 74, 121, 124, 96, 23, 45, 22, 70], [0x81c, 0xb00, 0xc80, 0x1030, 0x1044, 0x1408, 0x20a6, 0x4129, 0x8051, 0xa000, 0x10212, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[80, 100], [0x3]⟩,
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

theorem parts28_defended : PartsProofs parts28 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response28 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (40 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (40 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (104 : Fin 125)) parts28 parts28_defended (by decide +kernel)

def parts29 : List (Part 125) :=
  [⟨[52, 26, 25, 51, 103, 75, 77, 28, 53, 76], [0x3, 0x86, 0x109, 0x190, 0x20a, 0x260]⟩,
   ⟨[5, 7, 105, 107, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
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

theorem parts29_defended : PartsProofs parts29 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response29 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (41 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (41 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts29 parts29_defended (by decide +kernel)

def parts30 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[59, 84, 9, 109, 56, 57, 80, 82, 7, 105], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[10, 35, 38, 36, 39, 13, 11, 14, 110, 86, 89, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 67, 118, 117, 115, 44, 19, 43, 18, 68, 17, 40, 65], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[47, 71, 98, 48, 96, 46, 95, 123, 70, 122, 45, 121, 72, 23, 99, 22, 74], [0x429, 0x540, 0x832, 0xa80, 0x1018, 0x1024, 0x208c, 0x4054, 0x9201, 0xa000, 0x11102, 0x14000]⟩,
   ⟨[5, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts30_defended : PartsProofs parts30 :=
  ⟨defense288, defense474, defense1267, defense1365, defense1926, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response30 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (42 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (42 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts30 parts30_defended (by decide +kernel)

def parts31 : List (Part 125) :=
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
   ⟨[63, 103], [0x3]⟩,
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

theorem parts31_defended : PartsProofs parts31 :=
  ⟨defense230, defense387, defense1267, defense1630, defense1918, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response31 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (43 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (43 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts31 parts31_defended (by decide +kernel)


end FiveCube.RegularTwoH7
