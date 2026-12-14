import FiveCube.RegularTwoH7.Leaves0
import FiveCube.RegularTwoH7.Positions

namespace FiveCube.RegularTwoH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts32 : List (Part 125) :=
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
   ⟨[109, 124], [0x3]⟩]

theorem parts32_defended : PartsProofs parts32 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response32 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (44 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (44 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts32 parts32_defended (by decide +kernel)

def parts33 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 105, 106, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 118, 69, 67, 65, 119, 115, 19, 42, 41, 40, 17, 15], [0x3, 0x1d, 0x62, 0xa4, 0x700, 0x908, 0x1228, 0x1450, 0x1880]⟩,
   ⟨[70, 71, 73, 72, 74, 95, 123, 122, 124, 21, 22, 98, 46, 47, 96, 48, 49], [0x1f, 0x21, 0x1c0, 0x600, 0x1908, 0x2488, 0x4820, 0x5202, 0x8844, 0xc008, 0x10110, 0x1b000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[111, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts33_defended : PartsProofs parts33 :=
  ⟨defense288, defense519, defense1267, defense1370, defense1916, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response33 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (45 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (45 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts33 parts33_defended (by decide +kernel)

def parts34 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 7, 8, 55, 57, 109, 81, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 48, 73, 71, 123, 122, 121, 96, 74, 98, 99, 72, 124, 45, 22, 21, 95], [0x216, 0x882, 0x90c, 0x1070, 0x1500, 0x1a00, 0x2003, 0x4821, 0x80c8, 0xc000, 0x10680, 0x12000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 84], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts34_defended : PartsProofs parts34 :=
  ⟨defense288, defense387, defense1267, defense1695, defense1923, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response34 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (46 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (46 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts34 parts34_defended (by decide +kernel)

def parts35 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[5, 7, 105, 106, 56, 81, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 119, 68, 69, 65, 42, 17, 43, 18, 118, 19, 40, 115], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[22, 23, 72, 97, 122, 71, 96, 48, 46, 123, 121, 74, 70, 95, 124, 49, 45], [0x3, 0x1d, 0xc4, 0x282, 0x560, 0x1824, 0x2048, 0x4104, 0x4610, 0xc800, 0x13000, 0x18180]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 113], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts35_defended : PartsProofs parts35 :=
  ⟨defense288, defense519, defense1267, defense1365, defense1910, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response35 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (47 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (47 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts35 parts35_defended (by decide +kernel)

def parts36 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 109, 7, 8, 105, 106, 59, 81, 82, 57], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[96, 72, 71, 46, 47, 21, 22, 70, 73, 95, 45, 122, 99, 49, 23, 123, 124], [0x3, 0x2d, 0x186, 0x680, 0x852, 0x1201, 0x2418, 0x4060, 0xc100, 0x1000a, 0x13000, 0x18800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[111, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts36_defended : PartsProofs parts36 :=
  ⟨defense288, defense387, defense1267, defense1695, defense1911, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response36 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (48 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (48 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts36 parts36_defended (by decide +kernel)

def parts37 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 7, 8, 55, 57, 109, 81, 82, 105], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 48, 73, 71, 123, 122, 121, 96, 74, 98, 99, 72, 124, 45, 22, 21, 95], [0x216, 0x882, 0x90c, 0x1070, 0x1500, 0x1a00, 0x2003, 0x4821, 0x80c8, 0xc000, 0x10680, 0x12000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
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

theorem parts37_defended : PartsProofs parts37 :=
  ⟨defense288, defense387, defense1267, defense1695, defense1923, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response37 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (49 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (49 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts37 parts37_defended (by decide +kernel)

def parts38 : List (Part 125) :=
  [⟨[25, 79, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 105, 106, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 42, 18, 117, 19, 68, 40, 43, 69, 115, 67, 15, 119], [0xa4, 0xc2, 0x40b, 0x520, 0x815, 0xa40, 0x1110, 0x1208, 0x1c00]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[84, 94], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts38_defended : PartsProofs parts38 :=
  ⟨defense288, defense519, defense1267, defense1705, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response38 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (50 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (50 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts38 parts38_defended (by decide +kernel)

def parts39 : List (Part 125) :=
  [⟨[76, 78, 75, 77, 53, 52, 26, 28, 25, 101], [0xf, 0x30, 0x62, 0x92, 0x1c0, 0x241]⟩,
   ⟨[9, 109, 7, 8, 105, 106, 84, 56, 57, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[68, 43, 65, 67, 69, 40, 42, 17, 115, 117, 15, 19, 119], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[46, 47, 45, 49, 48, 21, 22, 96, 95, 99, 98, 121, 70, 74, 72, 122, 123], [0x1f, 0x60, 0x780, 0x8a1, 0x1104, 0x2208, 0x4090, 0x4401, 0x7000, 0xc042, 0x10410, 0x18800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts39_defended : PartsProofs parts39 :=
  ⟨defense450, defense387, defense1267, defense1372, defense1920, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response39 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (51 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (51 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts39 parts39_defended (by decide +kernel)

def parts40 : List (Part 125) :=
  [⟨[26, 78, 50, 53, 51, 25, 75, 28, 76], [0x3, 0x1c, 0x8a, 0xa1, 0x111, 0x142]⟩,
   ⟨[9, 109, 5, 7, 105, 106, 84, 56, 57, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[118, 18, 43, 68, 119, 67, 115, 40, 90, 19, 17, 69, 42], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[22, 47, 97, 72, 122, 23, 99, 74, 124, 45, 70, 98, 46, 71, 48, 96, 121], [0x1f, 0x21, 0x1c0, 0x600, 0x1908, 0x2488, 0x4820, 0x5202, 0x8844, 0xc008, 0x10110, 0x1b000]⟩,
   ⟨[10, 15], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[55, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 123], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts40_defended : PartsProofs parts40 :=
  ⟨defense150, defense387, defense1267, defense1561, defense1916, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response40 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (52 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (52 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts40 parts40_defended (by decide +kernel)

def parts41 : List (Part 125) :=
  [⟨[78, 77, 79, 76, 28, 54, 51, 52, 25, 26], [0xf, 0x11, 0xe0, 0x248, 0x281, 0x310]⟩,
   ⟨[7, 8, 105, 106, 57, 80, 82, 58, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[63, 73], [0x3]⟩,
   ⟨[59, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[84, 94], [0x3]⟩,
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts41_defended : PartsProofs parts41 :=
  ⟨defense438, defense519, defense1267, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response41 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (53 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (53 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts41 parts41_defended (by decide +kernel)

def parts42 : List (Part 125) :=
  [⟨[25, 79, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[59, 109, 56, 57, 105, 106, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 13, 88, 38, 113, 86, 36, 111, 14, 35, 110, 89], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[46, 49, 48, 45, 47, 72, 70, 98, 96, 99, 95, 124, 21, 23, 22, 123, 122], [0x1f, 0x60, 0x124, 0x448, 0x780, 0x8a1, 0xa02, 0x1101, 0x7000, 0xa084, 0x14030, 0x18800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[69, 74], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[84, 94], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts42_defended : PartsProofs parts42 :=
  ⟨defense288, defense387, defense1267, defense1695, defense1919, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response42 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (54 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (54 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts42 parts42_defended (by decide +kernel)

def parts43 : List (Part 125) :=
  [⟨[25, 79, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 105, 106, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 42, 18, 117, 19, 68, 40, 43, 69, 115, 67, 15, 119], [0xa4, 0xc2, 0x40b, 0x520, 0x815, 0xa40, 0x1110, 0x1208, 0x1c00]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[84, 94], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts43_defended : PartsProofs parts43 :=
  ⟨defense288, defense519, defense1267, defense1705, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response43 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (55 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (55 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts43 parts43_defended (by decide +kernel)

def parts44 : List (Part 125) :=
  [⟨[78, 77, 79, 76, 28, 54, 51, 52, 25, 26], [0xf, 0x11, 0xe0, 0x248, 0x281, 0x310]⟩,
   ⟨[7, 8, 105, 106, 57, 80, 82, 58, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[53, 73], [0x3]⟩,
   ⟨[59, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[84, 94], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts44_defended : PartsProofs parts44 :=
  ⟨defense438, defense519, defense1267, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response44 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (56 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (56 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts44 parts44_defended (by decide +kernel)

def parts45 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 55, 56, 80, 105, 107, 81, 9, 59], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[94, 19, 69, 17, 65, 40, 115, 42, 117, 15, 67, 43, 118], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[47, 72, 122, 46, 49, 48, 71, 74, 73, 96, 98, 121, 124, 22, 45, 95, 21], [0x1c2, 0x222, 0x520, 0x1090, 0x140a, 0x1804, 0x2007, 0x4039, 0x8600, 0xc000, 0x10a48, 0x12000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 70], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 88], [0x3]⟩,
   ⟨[79, 99], [0x3]⟩,
   ⟨[106, 111], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[108, 123], [0x3]⟩,
   ⟨[104, 116], [0x3]⟩,
   ⟨[109, 119], [0x3]⟩]

theorem parts45_defended : PartsProofs parts45 :=
  ⟨defense288, defense519, defense1296, defense1446, defense1922, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response45 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (57 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (57 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts45 parts45_defended (by decide +kernel)

def parts46 : List (Part 125) :=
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
   ⟨[23, 83], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[63, 73], [0x3]⟩,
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

theorem parts46_defended : PartsProofs parts46 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response46 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (58 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (58 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts46 parts46_defended (by decide +kernel)

def parts47 : List (Part 125) :=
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
   ⟨[84, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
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

theorem parts47_defended : PartsProofs parts47 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response47 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (59 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (59 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts47 parts47_defended (by decide +kernel)

def parts48 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 84, 105, 106, 80], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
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
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts48_defended : PartsProofs parts48 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response48 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (61 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (61 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts48 parts48_defended (by decide +kernel)

def parts49 : List (Part 125) :=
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
   ⟨[23, 83], [0x3]⟩,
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

theorem parts49_defended : PartsProofs parts49 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response49 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (63 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (63 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts49 parts49_defended (by decide +kernel)

def parts50 : List (Part 125) :=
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
   ⟨[84, 104], [0x3]⟩,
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

theorem parts50_defended : PartsProofs parts50 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response50 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (64 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (64 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts50 parts50_defended (by decide +kernel)

def parts51 : List (Part 125) :=
  [⟨[25, 79, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[7, 8, 105, 106, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[17, 42, 18, 117, 19, 68, 40, 43, 69, 115, 67, 15, 119], [0xa4, 0xc2, 0x40b, 0x520, 0x815, 0xa40, 0x1110, 0x1208, 0x1c00]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 23], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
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
   ⟨[84, 94], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[113, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts51_defended : PartsProofs parts51 :=
  ⟨defense288, defense519, defense1267, defense1705, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response51 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (65 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (65 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts51 parts51_defended (by decide +kernel)

def parts52 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 84, 105, 106, 80], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts52_defended : PartsProofs parts52 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response52 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (66 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (66 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts52 parts52_defended (by decide +kernel)

def parts53 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[6, 7, 105, 106, 56, 80, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[42, 17, 117, 40, 44, 65, 69, 115, 19, 43, 15, 119, 68], [0x7, 0x219, 0x4a8, 0x502, 0x884, 0x950, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[46, 48, 47, 45, 49, 72, 123, 23, 73, 121, 122, 96, 22, 95, 99, 70, 74], [0x1f, 0x21, 0x1c2, 0x640, 0x822, 0xa01, 0x1080, 0x1424, 0x6800, 0xa008, 0x14010, 0x18120]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 111], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts53_defended : PartsProofs parts53 :=
  ⟨defense288, defense519, defense1296, defense1450, defense1917, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response53 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (67 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (67 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts53 parts53_defended (by decide +kernel)

def parts54 : List (Part 125) :=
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
   ⟨[43, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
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

theorem parts54_defended : PartsProofs parts54 :=
  ⟨defense230, defense387, defense1267, defense1630, defense1918, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response54 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (68 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (68 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts54 parts54_defended (by decide +kernel)

def parts55 : List (Part 125) :=
  [⟨[25, 79, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[59, 109, 56, 57, 105, 106, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 13, 88, 38, 113, 86, 36, 111, 14, 35, 110, 89], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[46, 49, 48, 45, 47, 72, 70, 98, 96, 99, 95, 124, 21, 23, 22, 123, 122], [0x1f, 0x60, 0x124, 0x448, 0x780, 0x8a1, 0xa02, 0x1101, 0x7000, 0xa084, 0x14030, 0x18800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 74], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[84, 94], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts55_defended : PartsProofs parts55 :=
  ⟨defense288, defense387, defense1267, defense1695, defense1919, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response55 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (69 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (69 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts55 parts55_defended (by decide +kernel)

def parts56 : List (Part 125) :=
  [⟨[78, 3, 28, 53, 76, 51, 26, 25, 52], [0xf, 0x11, 0x70, 0xc4, 0x128, 0x141]⟩,
   ⟨[6, 7, 105, 107, 55, 81, 82, 57, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[40, 44, 43, 42, 15, 67, 115, 118, 116, 19, 69, 17, 68], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[46, 47, 97, 98, 71, 96, 121, 99, 72, 124, 48, 123, 74, 21, 45, 95, 22], [0x309, 0x520, 0xa40, 0xc08, 0x1110, 0x1280, 0x2071, 0x4403, 0x80ac, 0xc000, 0x10106, 0x12000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 65], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[114, 119], [0x3]⟩]

theorem parts56_defended : PartsProofs parts56 :=
  ⟨defense230, defense519, defense1267, defense1561, defense1925, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response56 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (70 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (70 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts56 parts56_defended (by decide +kernel)

def parts57 : List (Part 125) :=
  [⟨[25, 77, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 59, 6, 7, 56, 57, 84, 105, 106, 80], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 38, 89, 35, 85, 113, 114, 110, 36, 13, 14, 86], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 73, 48, 45, 123, 70, 122, 46, 98, 95, 121, 72, 96, 49, 23, 74, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[88, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[104, 112], [0x3]⟩,
   ⟨[109, 124], [0x3]⟩]

theorem parts57_defended : PartsProofs parts57 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response57 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (71 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (71 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts57 parts57_defended (by decide +kernel)

def parts58 : List (Part 125) :=
  [⟨[25, 75, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[9, 109, 6, 7, 105, 107, 84, 57, 58, 82], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[43, 118, 42, 41, 40, 67, 17, 119, 15, 69, 65, 115, 19], [0x3, 0x1d, 0x64, 0x1a8, 0x620, 0x882, 0xd10, 0x1140, 0x1280]⟩,
   ⟨[48, 96, 21, 45, 47, 71, 23, 95, 123, 99, 46, 98, 22, 70, 122, 74, 124], [0x3, 0x419, 0x426, 0x941, 0xa82, 0x1044, 0x2088, 0x5010, 0xa020, 0x10c00, 0x14100, 0x18200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[68, 73], [0x3]⟩,
   ⟨[54, 59], [0x3]⟩,
   ⟨[80, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 121], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts58_defended : PartsProofs parts58 :=
  ⟨defense288, defense387, defense1267, defense1374, defense1912, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response58 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (72 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (72 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts58 parts58_defended (by decide +kernel)

def parts59 : List (Part 125) :=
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
   ⟨[23, 83], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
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

theorem parts59_defended : PartsProofs parts59 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response59 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (73 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (73 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts59 parts59_defended (by decide +kernel)

def parts60 : List (Part 125) :=
  [⟨[25, 79, 52, 51, 53, 76, 28, 26, 78], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[59, 109, 56, 57, 105, 106, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[11, 13, 88, 38, 113, 86, 36, 111, 14, 35, 110, 89], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[46, 49, 48, 45, 47, 72, 70, 98, 96, 99, 95, 124, 21, 23, 22, 123, 122], [0x1f, 0x60, 0x124, 0x448, 0x780, 0x8a1, 0xa02, 0x1101, 0x7000, 0xa084, 0x14030, 0x18800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 39], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[85, 90], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[84, 94], [0x3]⟩,
   ⟨[101, 121], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[108, 118], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts60_defended : PartsProofs parts60 :=
  ⟨defense288, defense387, defense1267, defense1695, defense1919, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response60 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (74 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (74 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts60 parts60_defended (by decide +kernel)

def parts61 : List (Part 125) :=
  [⟨[78, 77, 79, 76, 28, 54, 51, 52, 25, 26], [0xf, 0x11, 0xe0, 0x248, 0x281, 0x310]⟩,
   ⟨[7, 8, 105, 106, 57, 80, 82, 58, 9, 109], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 88, 86, 89, 38, 36, 39, 110, 11, 14, 113], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[41, 40, 42, 67, 65, 15, 115, 117, 17, 43, 119, 19, 68], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[47, 71, 46, 49, 121, 74, 122, 48, 96, 99, 123, 72, 98, 45, 21, 70, 22], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[6, 16], [0x3]⟩,
   ⟨[3, 13], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[53, 73], [0x3]⟩,
   ⟨[59, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[84, 94], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩,
   ⟨[114, 124], [0x3]⟩]

theorem parts61_defended : PartsProofs parts61 :=
  ⟨defense438, defense519, defense1267, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response61 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (75 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (75 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts61 parts61_defended (by decide +kernel)

def parts62 : List (Part 125) :=
  [⟨[26, 25, 29, 28, 51, 77, 79, 78, 53, 52], [0xf, 0x11, 0xe0, 0x188, 0x281, 0x310]⟩,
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

theorem parts62_defended : PartsProofs parts62 :=
  ⟨defense437, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response62 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (76 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (76 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts62 parts62_defended (by decide +kernel)

def parts63 : List (Part 125) :=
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
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 117], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩,
   ⟨[112, 116], [0x3]⟩,
   ⟨[104, 124], [0x3]⟩]

theorem parts63_defended : PartsProofs parts63 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response63 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (77 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_2251 (34 : Fin 125)) (77 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (100 : Fin 125)) parts63 parts63_defended (by decide +kernel)


end FiveCube.RegularTwoH7
