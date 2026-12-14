import FiveCube.RegularTwoH7.Leaves4
import FiveCube.RegularTwoH7.Positions

namespace FiveCube.RegularTwoH7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts160 : List (Part 125) :=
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
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts160_defended : PartsProofs parts160 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response160 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (63 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (63 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts160 parts160_defended (by decide +kernel)

def parts161 : List (Part 125) :=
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
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[24, 44], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts161_defended : PartsProofs parts161 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response161 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (64 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (64 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts161 parts161_defended (by decide +kernel)

def parts162 : List (Part 125) :=
  [⟨[5, 17, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 41, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[50, 58, 74, 56, 71, 68, 69, 66, 55, 53, 54, 70], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[87, 99, 88, 89, 85, 82, 77, 83, 78, 98, 79, 80, 95], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[106, 108, 107, 105, 109, 112, 123, 103, 113, 121, 122, 116, 102, 115, 119, 110, 114], [0x1f, 0x21, 0x1c2, 0x640, 0x822, 0xa01, 0x1080, 0x1424, 0x6800, 0xa008, 0x14010, 0x18120]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts162_defended : PartsProofs parts162 :=
  ⟨defense288, defense387, defense1296, defense1365, defense1917, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response162 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (65 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (65 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts162 parts162_defended (by decide +kernel)

def parts163 : List (Part 125) :=
  [⟨[5, 15, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 49, 27, 28, 45, 46, 44, 36, 37, 42], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[56, 55, 58, 57, 51, 54, 71, 69, 65, 68, 74, 70, 63], [0xf, 0x30, 0x51, 0x380, 0x4a0, 0x902, 0xc40, 0x1204]⟩,
   ⟨[78, 83, 77, 75, 79, 82, 80, 85, 97, 95, 87, 89, 99], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[106, 108, 107, 105, 109, 112, 123, 103, 113, 121, 122, 116, 102, 115, 119, 110, 114], [0x1f, 0x21, 0x1c2, 0x640, 0x822, 0xa01, 0x1080, 0x1424, 0x6800, 0xa008, 0x14010, 0x18120]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[73, 98], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts163_defended : PartsProofs parts163 :=
  ⟨defense288, defense387, defense1567, defense1372, defense1917, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response163 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (66 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (66 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts163 parts163_defended (by decide +kernel)

def parts164 : List (Part 125) :=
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
   ⟨[41, 93], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts164_defended : PartsProofs parts164 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response164 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (67 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (67 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts164 parts164_defended (by decide +kernel)

def parts165 : List (Part 125) :=
  [⟨[5, 15, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 49, 40, 42, 45], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[94, 79, 89, 77, 85, 80, 95, 82, 97, 75, 87, 83, 98], [0x7, 0x20a, 0x270, 0x414, 0x588, 0x600, 0x8a0, 0x1140, 0x1800]⟩,
   ⟨[110, 111, 112, 114, 113, 105, 116, 119, 101, 106, 108, 102, 122, 107, 103, 124, 123], [0x1f, 0x21, 0xc0, 0x342, 0x444, 0x2620, 0x3804, 0x4900, 0x8088, 0x8204, 0x14410, 0x19000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩]

theorem parts165_defended : PartsProofs parts165 :=
  ⟨defense288, defense387, defense1267, defense1446, defense1913, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response165 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (68 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (68 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts165 parts165_defended (by decide +kernel)

def parts166 : List (Part 125) :=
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
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts166_defended : PartsProofs parts166 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response166 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (69 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (69 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts166 parts166_defended (by decide +kernel)

def parts167 : List (Part 125) :=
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
   ⟨[20, 45], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts167_defended : PartsProofs parts167 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response167 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (70 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (70 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (24 : Fin 125)) parts167 parts167_defended (by decide +kernel)

def parts168 : List (Part 125) :=
  [⟨[5, 17, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 44, 45, 46, 40], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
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
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩]

theorem parts168_defended : PartsProofs parts168 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response168 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (71 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (71 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts168 parts168_defended (by decide +kernel)

def parts169 : List (Part 125) :=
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
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts169_defended : PartsProofs parts169 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response169 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (72 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (72 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts169 parts169_defended (by decide +kernel)

def parts170 : List (Part 125) :=
  [⟨[5, 15, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 49, 41, 42, 45], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 83, 85, 87, 89, 80, 82, 77, 95, 97, 75, 79, 99], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[117, 112, 107, 122, 102, 118, 115, 124, 106, 114, 111, 121, 105, 110, 123, 108, 103], [0x1f, 0x61, 0x1a2, 0x280, 0xd00, 0x2602, 0x3040, 0x4888, 0x8002, 0x9104, 0x10010, 0x1c020]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts170_defended : PartsProofs parts170 :=
  ⟨defense288, defense387, defense1267, defense1372, defense1921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response170 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (73 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (73 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts170 parts170_defended (by decide +kernel)

def parts171 : List (Part 125) :=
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
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts171_defended : PartsProofs parts171 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response171 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (74 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (74 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts171 parts171_defended (by decide +kernel)

def parts172 : List (Part 125) :=
  [⟨[18, 23, 8, 13, 16, 11, 6, 5, 12], [0xf, 0x11, 0x70, 0xc4, 0x128, 0x141]⟩,
   ⟨[44, 49, 40, 42, 45, 47, 29, 36, 37, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 99, 88, 89, 85, 82, 77, 83, 78, 98, 79, 80, 95], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[107, 111, 106, 109, 121, 114, 122, 108, 116, 119, 123, 112, 118, 105, 101, 110, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts172_defended : PartsProofs parts172 :=
  ⟨defense230, defense387, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response172 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (75 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (75 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts172 parts172_defended (by decide +kernel)

def parts173 : List (Part 125) :=
  [⟨[5, 15, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 49, 41, 42, 45], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 83, 85, 87, 89, 80, 82, 77, 95, 97, 75, 79, 99], [0x3, 0x1d, 0x62, 0x2c8, 0x524, 0xc80, 0x1300, 0x1408, 0x1810]⟩,
   ⟨[117, 112, 107, 122, 102, 118, 115, 124, 106, 114, 111, 121, 105, 110, 123, 108, 103], [0x1f, 0x61, 0x1a2, 0x280, 0xd00, 0x2602, 0x3040, 0x4888, 0x8002, 0x9104, 0x10010, 0x1c020]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 98], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts173_defended : PartsProofs parts173 :=
  ⟨defense288, defense387, defense1267, defense1372, defense1921, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response173 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (76 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (76 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts173 parts173_defended (by decide +kernel)

def parts174 : List (Part 125) :=
  [⟨[5, 15, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 39, 44, 49, 27, 28, 35, 37, 42, 45], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 87, 83, 98, 78, 82, 92, 80, 84, 75, 99, 95, 79], [0x3, 0x1d, 0x62, 0x1a4, 0x602, 0xa80, 0xc08, 0x1210, 0x1500]⟩,
   ⟨[101, 111, 121, 106, 116, 102, 114, 119, 112, 107, 122, 110, 123, 108, 118, 105, 115], [0x1f, 0x21, 0xc0, 0x720, 0x942, 0x1404, 0x2110, 0x4108, 0x7000, 0xa208, 0x14090, 0x18800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[17, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts174_defended : PartsProofs parts174 :=
  ⟨defense288, defense474, defense1267, defense1371, defense1915, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response174 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (77 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (77 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts174 parts174_defended (by decide +kernel)

def parts175 : List (Part 125) :=
  [⟨[5, 17, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 40, 42, 27, 45], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts175_defended : PartsProofs parts175 :=
  ⟨defense288, defense474, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response175 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (78 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (78 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts175 parts175_defended (by decide +kernel)

def parts176 : List (Part 125) :=
  [⟨[18, 3, 8, 13, 16, 11, 6, 5, 12], [0xf, 0x11, 0x70, 0xc4, 0x128, 0x141]⟩,
   ⟨[26, 27, 45, 47, 36, 41, 42, 37, 29, 49], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 70, 51, 54, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 87, 95, 81, 80, 89, 94, 99, 82, 75, 88, 98, 77], [0xe0, 0x118, 0x215, 0x28a, 0x423, 0x884, 0xc00, 0x1102, 0x1200]⟩,
   ⟨[106, 108, 107, 105, 109, 112, 123, 103, 113, 121, 122, 116, 102, 115, 119, 110, 114], [0x1f, 0x21, 0x1c2, 0x640, 0x822, 0xa01, 0x1080, 0x1424, 0x6800, 0xa008, 0x14010, 0x18120]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 83], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts176_defended : PartsProofs parts176 :=
  ⟨defense230, defense519, defense1267, defense1723, defense1917, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response176 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (79 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (79 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts176 parts176_defended (by decide +kernel)

def parts177 : List (Part 125) :=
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
   ⟨[20, 40], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts177_defended : PartsProofs parts177 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response177 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (80 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (80 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (24 : Fin 125)) parts177 parts177_defended (by decide +kernel)

def parts178 : List (Part 125) :=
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
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts178_defended : PartsProofs parts178 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response178 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (81 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (81 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts178 parts178_defended (by decide +kernel)

def parts179 : List (Part 125) :=
  [⟨[5, 15, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 40, 42, 27, 45], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[50, 55, 58, 56, 59, 53, 51, 54, 70, 66, 69, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 87, 98, 97, 95, 84, 79, 83, 78, 88, 77, 80, 85], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[107, 111, 118, 108, 116, 106, 115, 123, 110, 122, 105, 121, 112, 103, 119, 102, 114], [0x429, 0x540, 0x832, 0xa80, 0x1018, 0x1024, 0x208c, 0x4054, 0x9201, 0xa000, 0x11102, 0x14000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[65, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts179_defended : PartsProofs parts179 :=
  ⟨defense288, defense474, defense1267, defense1365, defense1926, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response179 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (82 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (82 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts179 parts179_defended (by decide +kernel)

def parts180 : List (Part 125) :=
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
   ⟨[23, 63], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[74, 99], [0x3]⟩]

theorem parts180_defended : PartsProofs parts180 :=
  ⟨defense230, defense387, defense1267, defense1630, defense1918, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response180 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (83 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (83 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts180 parts180_defended (by decide +kernel)

def parts181 : List (Part 125) :=
  [⟨[5, 17, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 44, 45, 46, 40], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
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

theorem parts181_defended : PartsProofs parts181 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response181 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (84 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (84 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts181 parts181_defended (by decide +kernel)

def parts182 : List (Part 125) :=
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
   ⟨[10, 35], [0x3]⟩,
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

theorem parts182_defended : PartsProofs parts182 :=
  ⟨defense288, defense519, defense1267, defense1705, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response182 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (85 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (85 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts182 parts182_defended (by decide +kernel)

def parts183 : List (Part 125) :=
  [⟨[5, 17, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 39, 26, 27, 36, 37, 44, 45, 46, 40], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[81, 80, 82, 87, 85, 75, 95, 97, 77, 83, 99, 79, 88], [0x72, 0x18c, 0x207, 0x429, 0x4c0, 0x920, 0xc00, 0x1018, 0x1200]⟩,
   ⟨[107, 113, 108, 105, 123, 110, 122, 106, 118, 115, 121, 112, 116, 109, 103, 114, 102], [0x228, 0x450, 0x980, 0x1300, 0x1480, 0x1804, 0x208d, 0x4116, 0x8822, 0xa000, 0x10841, 0x14000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[71, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[49, 124], [0x3]⟩]

theorem parts183_defended : PartsProofs parts183 :=
  ⟨defense288, defense387, defense1296, defense1695, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response183 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (86 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (86 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts183 parts183_defended (by decide +kernel)

def parts184 : List (Part 125) :=
  [⟨[5, 17, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[26, 27, 45, 46, 36, 40, 42, 37, 29, 49], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[51, 58, 69, 55, 65, 73, 74, 70, 56, 53, 54, 66], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[82, 77, 97, 80, 84, 85, 89, 95, 79, 83, 75, 99, 88], [0x7, 0x219, 0x4a8, 0x502, 0x884, 0x950, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[106, 108, 107, 105, 109, 112, 123, 103, 113, 121, 122, 116, 102, 115, 119, 110, 114], [0x1f, 0x21, 0x1c2, 0x640, 0x822, 0xa01, 0x1080, 0x1424, 0x6800, 0xa008, 0x14010, 0x18120]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[68, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 71], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts184_defended : PartsProofs parts184 :=
  ⟨defense288, defense519, defense1296, defense1450, defense1917, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response184 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (87 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (87 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts184 parts184_defended (by decide +kernel)

def parts185 : List (Part 125) :=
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
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 61], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[73, 123], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[74, 99], [0x3]⟩]

theorem parts185_defended : PartsProofs parts185 :=
  ⟨defense230, defense387, defense1267, defense1630, defense1918, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response185 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (88 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (88 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts185 parts185_defended (by decide +kernel)

def parts186 : List (Part 125) :=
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
   ⟨[14, 114], [0x3]⟩,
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

theorem parts186_defended : PartsProofs parts186 :=
  ⟨defense288, defense387, defense1267, defense1695, defense1919, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response186 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (89 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (89 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts186 parts186_defended (by decide +kernel)

def parts187 : List (Part 125) :=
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
   ⟨[40, 115], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[69, 94], [0x3]⟩,
   ⟨[20, 80], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 83], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩]

theorem parts187_defended : PartsProofs parts187 :=
  ⟨defense433, defense474, defense1267, defense1721, defense1927, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response187 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (90 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (24 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (90 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (24 : Fin 125)) parts187 parts187_defended (by decide +kernel)

def parts188 : List (Part 125) :=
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
   ⟨[17, 117], [0x3]⟩,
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

theorem parts188_defended : PartsProofs parts188 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response188 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (92 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (92 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts188 parts188_defended (by decide +kernel)

def parts189 : List (Part 125) :=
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
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts189_defended : PartsProofs parts189 :=
  ⟨defense368, defense519, defense1267, defense1365, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response189 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (93 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (93 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts189 parts189_defended (by decide +kernel)

def parts190 : List (Part 125) :=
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
   ⟨[19, 69], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[24, 124], [0x3]⟩]

theorem parts190_defended : PartsProofs parts190 :=
  ⟨defense288, defense519, defense1267, defense1561, defense1924, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response190 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (94 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (94 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts190 parts190_defended (by decide +kernel)

def parts191 : List (Part 125) :=
  [⟨[5, 17, 12, 11, 13, 16, 8, 6, 18], [0x1c, 0xa8, 0xc1, 0x122, 0x150, 0x184]⟩,
   ⟨[29, 44, 27, 28, 41, 42, 49, 36, 37, 45], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 98, 89, 79, 88, 76, 83, 87, 75, 85, 77, 80, 82], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[106, 107, 105, 109, 108, 101, 102, 116, 115, 119, 118, 121, 110, 114, 112, 122, 123], [0x1f, 0x60, 0x780, 0x8a1, 0x1104, 0x2208, 0x4090, 0x4401, 0x7000, 0xc042, 0x10410, 0x18800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[26, 51], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[74, 124], [0x3]⟩]

theorem parts191_defended : PartsProofs parts191 :=
  ⟨defense288, defense387, defense1267, defense1320, defense1920, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response191 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (95 : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_142514 (34 : Fin 125)) (95 : Fin 125)) (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 (2 : Fin 125)) (20 : Fin 125)) parts191 parts191_defended (by decide +kernel)


end FiveCube.RegularTwoH7
