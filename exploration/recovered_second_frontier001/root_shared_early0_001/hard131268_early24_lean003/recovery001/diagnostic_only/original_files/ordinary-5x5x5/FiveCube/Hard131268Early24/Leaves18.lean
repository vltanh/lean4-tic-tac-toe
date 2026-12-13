import FiveCube.Hard131268Early24.Leaves17
import FiveCube.Hard131268Early24.Positions

namespace FiveCube.Hard131268Early24

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts288 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 39, 49, 35, 37, 47, 48], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[85, 88, 89, 87, 96, 95, 83, 78, 82, 84, 77, 99, 75], [0xf, 0xc2, 0x340, 0x508, 0x830, 0xa04, 0x1021, 0x1480, 0x1808]⟩,
   ⟨[105, 106, 107, 108, 109, 115, 111, 113, 114, 112, 116, 102, 122, 103, 119, 118, 124], [0x1f, 0x21, 0x3c0, 0x442, 0x608, 0x1a04, 0x2800, 0xa088, 0xc420, 0x11000, 0x14110, 0x18202]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 110], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[98, 123], [0x3]⟩]

theorem parts288_defended : PartsProofs parts288 :=
  ⟨defense1427, defense49, defense2145, defense2522, defense2950, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response288 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (79 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (79 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts288 parts288_defended (by decide +kernel)

def parts289 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[65, 70, 71, 73, 74, 66, 68, 69, 55, 53, 54, 56], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 81, 88, 89, 78, 83, 79, 82, 84, 75, 99, 85, 97], [0x34, 0x1a2, 0x250, 0x548, 0x603, 0x80d, 0xa00, 0x1081, 0x1400]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 115, 105, 111, 114, 106, 118, 123, 124, 109], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0xa10, 0x1090, 0x3020, 0x5804, 0x6008, 0x8920, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 98], [0x3]⟩,
   ⟨[21, 101], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts289_defended : PartsProofs parts289 :=
  ⟨defense1427, defense49, defense2145, defense2571, defense2929, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response289 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (80 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (80 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts289 parts289_defended (by decide +kernel)

def parts290 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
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

theorem parts290_defended : PartsProofs parts290 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response290 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (81 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (81 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts290 parts290_defended (by decide +kernel)

def parts291 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[39, 37, 29, 49, 27, 28, 47, 48], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[93, 87, 99, 88, 98, 85, 95, 89, 97, 81, 79, 77, 80], [0x19, 0xaa, 0x154, 0x207, 0x484, 0x902, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[124, 121, 107, 109, 117, 116, 112, 102, 104, 101, 118, 105, 108, 115, 110, 113], [0x3, 0xd4, 0x109, 0x222, 0x380, 0x441, 0x1160, 0x180c, 0x2430, 0x6800, 0x9400, 0xc040]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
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

theorem parts291_defended : PartsProofs parts291 :=
  ⟨defense1427, defense49, defense2145, defense2531, defense2933, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response291 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (82 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (82 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts291 parts291_defended (by decide +kernel)

def parts292 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 39, 49, 36, 37, 47, 48], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 87, 97, 77, 98, 82, 95, 79, 88, 84, 85, 78, 80], [0x3, 0x2e, 0x55, 0x281, 0x502, 0x888, 0x910, 0x1220, 0x1440]⟩,
   ⟨[105, 110, 108, 107, 106, 112, 116, 118, 117, 103, 102, 101, 114, 123, 121, 119, 124], [0x3, 0x1d, 0x64, 0x528, 0xe00, 0x1022, 0x2284, 0x4850, 0x81c0, 0x100b0, 0x16000, 0x19000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts292_defended : PartsProofs parts292 :=
  ⟨defense1427, defense49, defense2145, defense2411, defense2947, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response292 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (83 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (83 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts292 parts292_defended (by decide +kernel)

def parts293 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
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

theorem parts293_defended : PartsProofs parts293 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response293 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (84 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (84 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts293 parts293_defended (by decide +kernel)

def parts294 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 26, 27, 37, 38], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 97, 79, 78, 77, 89, 88, 83, 82, 99, 95, 87, 80], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[121, 106, 101, 116, 111, 124, 123, 118, 112, 109, 114, 103, 107, 105, 117, 115, 110], [0x1f, 0x61, 0x108, 0x1a2, 0x620, 0x804, 0x8c0, 0x3202, 0x5100, 0xc088, 0x10510, 0x1a000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[63, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts294_defended : PartsProofs parts294 :=
  ⟨defense1427, defense49, defense2145, defense2548, defense2954, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response294 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (85 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (85 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts294 parts294_defended (by decide +kernel)

def parts295 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[29, 27, 39, 49, 36, 37, 45, 48], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[112, 107, 117, 102, 122, 113, 108, 118, 106, 116, 101, 121, 105, 115, 104, 124], [0x1f, 0x21, 0xe0, 0xf00, 0x1142, 0x2284, 0x3000, 0x4241, 0x4408, 0x8181, 0x8810, 0xc000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts295_defended : PartsProofs parts295 :=
  ⟨defense1427, defense49, defense2145, defense2612, defense2936, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response295 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (86 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (86 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts295 parts295_defended (by decide +kernel)

def parts296 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 48, 29, 39, 26, 27, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 53, 73, 58, 68, 71, 56, 66, 54, 55, 65, 74], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[82, 77, 97, 80, 84, 85, 89, 95, 79, 83, 75, 99, 88], [0x7, 0x219, 0x4a8, 0x502, 0x884, 0x950, 0xc00, 0x1060, 0x1200]⟩,
   ⟨[108, 116, 118, 109, 114, 124, 105, 106, 115, 121, 110, 111, 104, 112, 103, 122], [0xc9, 0x106, 0x540, 0xa82, 0x1038, 0x20a4, 0x2c10, 0x3003, 0x4005, 0x5000, 0x8220, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 69], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩]

theorem parts296_defended : PartsProofs parts296 :=
  ⟨defense1427, defense49, defense2145, defense2434, defense2941, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response296 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (87 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (87 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts296 parts296_defended (by decide +kernel)

def parts297 : List (Part 125) :=
  [⟨[13, 8, 5, 10, 11, 12, 6, 7, 15, 16, 17], [0x3, 0x39, 0xc6, 0x10c, 0x250, 0x4a0, 0x700]⟩,
   ⟨[29, 27, 39, 49, 36, 37, 47, 48], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 80, 79, 78, 99, 87, 81, 89, 98, 97, 83, 86, 82, 92], [0x3, 0xd, 0x71, 0x94, 0x310, 0x508, 0x8a0, 0x1442, 0x3220]⟩,
   ⟨[118, 106, 113, 108, 104, 114, 109, 115, 116, 101, 110, 105, 124, 112, 123, 102], [0x181, 0x302, 0x84a, 0xc80, 0x1070, 0x2118, 0x2424, 0x3003, 0x400d, 0x5000, 0x8210, 0xa000]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[35, 85], [0x3]⟩,
   ⟨[61, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 41], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩]

theorem parts297_defended : PartsProofs parts297 :=
  ⟨defense1125, defense49, defense2145, defense2627, defense2943, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response297 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (88 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (88 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts297 parts297_defended (by decide +kernel)

def parts298 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[84, 80, 83, 82, 99, 87, 79, 78, 76, 95, 85, 97, 88], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[106, 111, 107, 113, 119, 118, 117, 112, 108, 103, 102, 104, 121, 105, 110, 124], [0x70, 0x328, 0x4c4, 0x980, 0xe00, 0x1003, 0x2105, 0x408a, 0x6000, 0x80a1, 0x8810, 0x9000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 53], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[72, 98], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 123], [0x3]⟩]

theorem parts298_defended : PartsProofs parts298 :=
  ⟨defense1427, defense49, defense2145, defense2491, defense2938, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response298 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (89 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (89 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts298 parts298_defended (by decide +kernel)

def parts299 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 27, 45], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[51, 53, 68, 58, 73, 66, 56, 71, 50, 59, 74, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts299_defended : PartsProofs parts299 :=
  ⟨defense1266, defense128, defense2145, defense2612, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response299 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (92 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (92 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts299 parts299_defended (by decide +kernel)

def parts300 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 117], [0x3]⟩,
   ⟨[18, 68], [0x3]⟩,
   ⟨[19, 44], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts300_defended : PartsProofs parts300 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response300 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (93 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (93 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts300 parts300_defended (by decide +kernel)

def parts301 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[39, 44, 29, 49, 36, 37, 27, 45], [0xf, 0x31, 0x44, 0x88]⟩,
   ⟨[51, 53, 68, 58, 73, 66, 56, 71, 50, 59, 74, 65], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 69], [0x3]⟩,
   ⟨[70, 95], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[96, 121], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts301_defended : PartsProofs parts301 :=
  ⟨defense1266, defense128, defense2145, defense2612, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response301 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (94 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (94 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts301 parts301_defended (by decide +kernel)

def parts302 : List (Part 125) :=
  [⟨[6, 7, 19, 11, 12, 16, 17, 8, 5, 13, 15], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[49, 47, 29, 39, 26, 27, 37, 38], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[89, 84, 88, 83, 82, 98, 97, 85, 79, 80, 78, 87, 99], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[105, 110, 108, 107, 106, 112, 116, 118, 117, 103, 102, 101, 114, 123, 121, 119, 124], [0x3, 0x1d, 0x64, 0x528, 0xe00, 0x1022, 0x2284, 0x4850, 0x81c0, 0x100b0, 0x16000, 0x19000]⟩,
   ⟨[25, 75], [0x3]⟩,
   ⟨[52, 104], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[63, 113], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[44, 94], [0x3]⟩,
   ⟨[45, 70], [0x3]⟩,
   ⟨[46, 72], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩]

theorem parts302_defended : PartsProofs parts302 :=
  ⟨defense1427, defense49, defense2145, defense2612, defense2947, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response302 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (95 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (95 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts302 parts302_defended (by decide +kernel)

def parts303 : List (Part 125) :=
  [⟨[5, 8, 6, 7, 15, 13, 11, 12, 16, 17, 3], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310, 0x422]⟩,
   ⟨[49, 47, 29, 39, 27, 28, 36, 37], [0x3, 0xd, 0x34, 0xc8]⟩,
   ⟨[51, 54, 74, 59, 69, 71, 56, 66, 53, 55, 65, 73], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 85, 95, 80, 87, 99, 88, 89, 98, 83, 82, 92], [0x3, 0x1d, 0x61, 0x142, 0x1a4, 0x248, 0x680, 0xc10, 0x1820]⟩,
   ⟨[102, 104, 112, 122, 116, 108, 110, 105, 115, 111, 114, 106, 123, 118, 124, 119], [0x3, 0xd, 0x36, 0x1c0, 0x644, 0x8a0, 0xa10, 0x3020, 0x5008, 0x6804, 0xa110, 0xc402]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[78, 103], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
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
   ⟨[41, 81], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩]

theorem parts303_defended : PartsProofs parts303 :=
  ⟨defense1266, defense49, defense2145, defense2382, defense2928, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response303 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put base_x2 (96 : Fin 125))) (marked (TicTacToe.Bitboard.put base_o2 (40 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put base_x2 (96 : Fin 125)) (TicTacToe.Bitboard.put base_o2 (40 : Fin 125)) parts303 parts303_defended (by decide +kernel)


end FiveCube.Hard131268Early24
