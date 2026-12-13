import FiveCube.Hard131268Early24.Leaves6
import FiveCube.Hard131268Early24.Positions

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts112 : List (Part 125) :=
  [⟨[6, 8, 19, 11, 13, 16, 18, 7, 5, 12, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[37, 42, 27, 47, 36, 39, 29, 49], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 97, 79, 84, 89, 75, 87, 78, 83, 82, 80, 88, 85], [0x3, 0x1d, 0x61, 0xa4, 0x242, 0x708, 0x980, 0x1420, 0x1850]⟩,
   ⟨[108, 116, 118, 114, 124, 119, 110, 111, 105, 115, 106, 121, 104, 112, 103, 122], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[77, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts112_defended : PartsProofs parts112 :=
  ⟨defense1427, defense128, defense2145, defense2381, defense2944, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response112 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (2 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (2 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts112 parts112_defended (by decide +kernel)

def parts113 : List (Part 125) :=
  [⟨[15, 65, 40, 115, 10, 5, 35, 75, 95, 50, 70, 25, 45, 80, 110], [0xf, 0x31, 0x602, 0xa80, 0x1500, 0x2004, 0x2180, 0x4008, 0x4050]⟩,
   ⟨[51, 71, 61, 56, 101, 111, 21, 11, 6, 26, 46], [0xf, 0x30, 0x54, 0xa4, 0x1c0, 0x211, 0x442]⟩,
   ⟨[2, 47, 107, 42, 117, 97, 82, 92, 27, 22, 7, 102], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[23, 123, 63, 103, 43, 13, 18, 88, 38, 78, 93, 53, 58, 108], [0x3, 0x1d, 0x61, 0x1a4, 0x450, 0x680, 0xa08, 0x1804, 0x200a]⟩,
   ⟨[94, 79, 69, 19, 64, 59, 39, 114], [0x3, 0xd, 0x34, 0xd0]⟩,
   ⟨[8, 9], [0x3]⟩,
   ⟨[12, 14], [0x3]⟩,
   ⟨[16, 17], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[28, 29], [0x3]⟩,
   ⟨[36, 37], [0x3]⟩,
   ⟨[41, 44], [0x3]⟩,
   ⟨[48, 49], [0x3]⟩,
   ⟨[52, 54], [0x3]⟩,
   ⟨[55, 57], [0x3]⟩,
   ⟨[66, 68], [0x3]⟩,
   ⟨[73, 74], [0x3]⟩,
   ⟨[76, 77], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[83, 84], [0x3]⟩,
   ⟨[85, 86], [0x3]⟩,
   ⟨[96, 99], [0x3]⟩,
   ⟨[106, 124], [0x3]⟩,
   ⟨[105, 109], [0x3]⟩,
   ⟨[112, 113], [0x3]⟩,
   ⟨[116, 118], [0x3]⟩,
   ⟨[121, 122], [0x3]⟩]

theorem parts113_defended : PartsProofs parts113 :=
  ⟨defense2885, defense1313, defense2275, defense2645, defense50, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response113 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (3 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (3 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (104 : Fin 125)) parts113 parts113_defended (by decide +kernel)

def parts114 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 15, 18, 10, 8], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[47, 49, 27, 37, 28, 29, 36, 39], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 59, 69, 74, 56, 66, 71, 53, 65, 70, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[118, 112, 113, 114, 108, 119, 106, 124, 122, 123, 111, 116, 105, 102, 115, 104], [0xc3, 0x215, 0x380, 0x40e, 0xc40, 0x1050, 0x2102, 0x4821, 0x5000, 0x80a8, 0x8812, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts114_defended : PartsProofs parts114 :=
  ⟨defense1427, defense49, defense2145, defense2571, defense2940, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response114 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (5 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (5 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts114 parts114_defended (by decide +kernel)

def parts115 : List (Part 125) :=
  [⟨[53, 28, 103, 29, 51, 52, 26, 2, 50, 25, 76, 77], [0x7, 0x131, 0x24a, 0x300, 0x450, 0x8a0, 0xc00]⟩,
   ⟨[57, 82, 7, 107, 58, 59, 83, 84, 9, 109], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[11, 14, 89, 39, 114, 86, 36, 111, 13, 35, 110, 88], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[19, 17, 41, 44, 42, 67, 119, 69, 117, 15, 18, 65, 118], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[47, 48, 122, 121, 96, 71, 123, 73, 99, 74, 46, 45, 72, 95], [0x4c, 0xc2, 0x438, 0xc03, 0x1005, 0x12a0, 0x1400, 0x2110, 0x2800]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[12, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[27, 37], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[56, 66], [0x3]⟩,
   ⟨[63, 68], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 85], [0x3]⟩,
   ⟨[87, 93], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[78, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[106, 124], [0x3]⟩,
   ⟨[101, 116], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩]

theorem parts115_defended : PartsProofs parts115 :=
  ⟨defense1799, defense833, defense2145, defense2547, defense2780, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response115 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (6 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (6 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (104 : Fin 125)) parts115 parts115_defended (by decide +kernel)

def parts116 : List (Part 125) :=
  [⟨[13, 8, 23, 9, 11, 12, 6, 2, 10, 5, 16, 17], [0x7, 0x131, 0x24a, 0x300, 0x450, 0x8a0, 0xc00]⟩,
   ⟨[37, 47, 36, 39, 46, 49, 42, 28, 29, 44], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 53, 55, 70, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 87, 81, 75, 93, 79, 77, 97, 89, 84, 82, 85, 98], [0x1f, 0x68, 0x321, 0x4c2, 0x604, 0x808, 0x902, 0x1010, 0x1081]⟩,
   ⟨[111, 116, 106, 112, 113, 114, 108, 122, 118, 123, 109, 104, 115, 105, 102], [0x7, 0x39, 0x350, 0x84a, 0x1102, 0x2444, 0x3000, 0x4088, 0x4800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[27, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 65], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts116_defended : PartsProofs parts116 :=
  ⟨defense1799, defense573, defense2145, defense2558, defense2869, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response116 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (7 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (7 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (124 : Fin 125)) parts116 parts116_defended (by decide +kernel)

def parts117 : List (Part 125) :=
  [⟨[16, 17, 9, 11, 12, 6, 7, 18, 15, 13, 5], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[47, 49, 27, 37, 28, 29, 36, 39], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[50, 56, 69, 58, 68, 71, 74, 73, 55, 51, 54, 65], [0x98, 0xe0, 0x10a, 0x222, 0x444, 0x601, 0x814, 0x901]⟩,
   ⟨[87, 99, 88, 89, 85, 82, 77, 83, 78, 98, 79, 80, 95], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[108, 116, 118, 109, 114, 124, 105, 106, 115, 121, 110, 111, 104, 112, 103, 122], [0xc9, 0x106, 0x540, 0xa82, 0x1038, 0x20a4, 0x2c10, 0x3003, 0x4005, 0x5000, 0x8220, 0xa000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts117_defended : PartsProofs parts117 :=
  ⟨defense1427, defense49, defense2275, defense2385, defense2941, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response117 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (8 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (8 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts117 parts117_defended (by decide +kernel)

def parts118 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[47, 49, 27, 37, 28, 29, 36, 39], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts118_defended : PartsProofs parts118 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response118 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (9 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (9 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts118 parts118_defended (by decide +kernel)

def parts119 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[27, 47, 37, 42, 25, 29, 48, 49, 39, 44], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 53, 55, 70, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 98, 97, 83, 82, 99, 79, 87, 78], [0x98, 0x183, 0x205, 0x250, 0x280, 0x42c, 0x500]⟩,
   ⟨[104, 103, 124, 121, 123, 114, 109, 111, 106, 108, 102, 112, 116, 110, 105, 118], [0x1c, 0x65, 0x403, 0xc00, 0x1188, 0x1a01, 0x28a0, 0x4340, 0x6000, 0x8212, 0x8904, 0x9000]⟩,
   ⟨[50, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 65], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[94, 119], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts119_defended : PartsProofs parts119 :=
  ⟨defense1427, defense833, defense2145, defense1469, defense2935, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response119 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (10 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (10 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (80 : Fin 125)) parts119 parts119_defended (by decide +kernel)

def parts120 : List (Part 125) :=
  [⟨[52, 2, 29, 54, 26, 28, 78, 76, 53, 51, 102, 25, 75, 104], [0x160, 0x290, 0x309, 0x403, 0x834, 0x10c0, 0x1800, 0x2051, 0x2400]⟩,
   ⟨[7, 57, 6, 9, 56, 59, 82, 106, 109, 84], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[36, 111, 38, 113, 13, 39, 114, 12, 14, 86, 35, 110, 88], [0x160, 0x190, 0x203, 0x425, 0x84a, 0xc00, 0x101c, 0x1200]⟩,
   ⟨[67, 41, 68, 69, 18, 43, 19, 42, 44, 15, 119, 65, 117], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[45, 48, 46, 47, 70, 98, 96, 97, 71, 72, 123], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[17, 22], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[81, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[27, 37], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[64, 74], [0x3]⟩,
   ⟨[85, 95], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[77, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 89], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[116, 121], [0x3]⟩,
   ⟨[107, 122], [0x3]⟩,
   ⟨[103, 118], [0x3]⟩,
   ⟨[108, 112], [0x3]⟩]

theorem parts120_defended : PartsProofs parts120 :=
  ⟨defense2834, defense573, defense2610, defense2571, defense1266, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response120 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (11 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (11 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (124 : Fin 125)) parts120 parts120_defended (by decide +kernel)

def parts121 : List (Part 125) :=
  [⟨[25, 28, 26, 27, 50, 78, 76, 77, 51, 52, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[7, 57, 6, 9, 56, 59, 82, 106, 109, 84], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[13, 14, 89, 39, 114, 88, 38, 113, 11, 35, 110, 86], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[67, 41, 68, 69, 18, 43, 19, 42, 44, 15, 119, 65, 117], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[45, 95, 97, 122, 22, 124, 74, 48, 96, 121, 123, 72, 46, 73], [0x3, 0x106, 0x628, 0x81c, 0x1081, 0x1300, 0x1820, 0x2480, 0x2840]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[16, 21], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[8, 23], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[37, 47], [0x3]⟩,
   ⟨[55, 70], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[53, 58], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 85], [0x3]⟩,
   ⟨[81, 99], [0x3]⟩,
   ⟨[87, 92], [0x3]⟩,
   ⟨[93, 98], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[105, 115], [0x3]⟩,
   ⟨[112, 118], [0x3]⟩,
   ⟨[111, 116], [0x3]⟩,
   ⟨[102, 107], [0x3]⟩,
   ⟨[103, 108], [0x3]⟩]

theorem parts121_defended : PartsProofs parts121 :=
  ⟨defense1266, defense573, defense2145, defense2571, defense2683, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response121 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (12 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (104 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (12 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (104 : Fin 125)) parts121 parts121_defended (by decide +kernel)

def parts122 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 10, 18, 16, 17, 11, 12, 23], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[37, 47, 36, 39, 46, 49, 42, 28, 29, 44], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[51, 54, 69, 59, 74, 66, 56, 71, 53, 55, 70, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 77, 81, 84, 82, 87, 99, 89, 97, 75, 78, 85, 98], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[111, 116, 106, 112, 113, 114, 108, 122, 118, 123, 109, 104, 115, 105, 102], [0x7, 0x39, 0x350, 0x84a, 0x1102, 0x2444, 0x3000, 0x4088, 0x4800]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[35, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 65], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[40, 80], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[63, 83], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts122_defended : PartsProofs parts122 :=
  ⟨defense1266, defense573, defense2145, defense2547, defense2869, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response122 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (13 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (124 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (13 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (124 : Fin 125)) parts122 parts122_defended (by decide +kernel)

def parts123 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[37, 39, 27, 47, 28, 29, 48, 49], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[93, 87, 99, 88, 98, 85, 95, 89, 97, 81, 79, 77, 80], [0x19, 0xaa, 0x154, 0x207, 0x484, 0x902, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[124, 121, 107, 109, 117, 116, 112, 102, 104, 101, 118, 105, 108, 115, 110, 113], [0x3, 0xd4, 0x109, 0x222, 0x380, 0x441, 0x1160, 0x180c, 0x2430, 0x6800, 0x9400, 0xc040]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[57, 82], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts123_defended : PartsProofs parts123 :=
  ⟨defense1427, defense49, defense2145, defense2531, defense2933, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response123 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (14 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (14 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts123 parts123_defended (by decide +kernel)

def parts124 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 10, 18, 16, 17, 11, 12, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[37, 42, 27, 47, 38, 39, 43, 44, 29, 49], [0xf, 0x31, 0xc2, 0x104, 0x208]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 50, 58, 68, 70], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 98, 97, 83, 82, 99, 79, 87, 78], [0x98, 0x183, 0x205, 0x250, 0x280, 0x42c, 0x500]⟩,
   ⟨[112, 102, 111, 114, 104, 110, 106, 124, 103, 116, 121, 119, 115, 105, 123, 108], [0x3, 0x2d, 0xc1, 0x112, 0x644, 0x898, 0x1a00, 0x3020, 0x4480, 0x8211, 0xa040, 0xc100]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[40, 65], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[93, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts124_defended : PartsProofs parts124 :=
  ⟨defense1266, defense833, defense2145, defense1469, defense2931, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response124 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (15 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (80 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (15 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (80 : Fin 125)) parts124 parts124_defended (by decide +kernel)

def parts125 : List (Part 125) :=
  [⟨[5, 7, 6, 8, 15, 12, 11, 13, 19, 17, 21, 23], [0xf, 0x11, 0xe0, 0x222, 0x310, 0x444, 0x888]⟩,
   ⟨[47, 49, 27, 37, 28, 29, 36, 39], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 89, 85, 88, 99, 95, 98, 79, 82, 80, 83, 77, 76], [0xf, 0x11, 0x70, 0x92, 0x224, 0x448, 0x700, 0x901, 0x1880]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 115, 105, 111, 114, 106, 118, 123, 124, 109], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0xa10, 0x1090, 0x3020, 0x5804, 0x6008, 0x8920, 0xc402]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts125_defended : PartsProofs parts125 :=
  ⟨defense1925, defense49, defense2145, defense2455, defense2929, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response125 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (16 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (16 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts125 parts125_defended (by decide +kernel)

def parts126 : List (Part 125) :=
  [⟨[6, 8, 19, 11, 13, 16, 18, 7, 5, 12, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[37, 42, 27, 47, 36, 39, 29, 49], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 97, 79, 84, 89, 75, 87, 78, 83, 82, 80, 88, 85], [0x3, 0x1d, 0x61, 0xa4, 0x242, 0x708, 0x980, 0x1420, 0x1850]⟩,
   ⟨[108, 116, 118, 114, 124, 119, 110, 111, 105, 115, 106, 121, 104, 112, 103, 122], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 68], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts126_defended : PartsProofs parts126 :=
  ⟨defense1427, defense128, defense2145, defense2381, defense2944, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response126 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (17 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (17 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts126 parts126_defended (by decide +kernel)

def parts127 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[47, 49, 27, 37, 28, 29, 36, 39], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[57, 107], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[68, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts127_defended : PartsProofs parts127 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response127 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x1 (18 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o1 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x1 (18 : Fin 125)) (TicTacToe.Bitboard.put base_o1 (40 : Fin 125)) parts127 parts127_defended (by decide +kernel)


end FiveCube.Hard131268Early24
