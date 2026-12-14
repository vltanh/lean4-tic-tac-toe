import FiveCube.Primary006H7.Leaves8
import FiveCube.Primary006H7.Positions

namespace FiveCube.Primary006H7

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts144 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 84, 56, 57, 80, 81, 9, 105, 107, 8], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[119, 19, 118, 117, 115, 67, 15, 68, 43, 65, 42, 17, 40], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[47, 72, 97, 22, 122, 48, 45, 24, 96, 74, 71, 21, 95, 70, 23, 98, 123], [0x1f, 0x61, 0x1a2, 0x280, 0xd00, 0x2602, 0x3040, 0x4888, 0x8002, 0x9104, 0x10010, 0x1c020]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 7], [0x3]⟩,
   ⟨[3, 18], [0x3]⟩,
   ⟨[41, 101], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[61, 66], [0x3]⟩,
   ⟨[58, 73], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[87, 99], [0x3]⟩,
   ⟨[82, 92], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[106, 121], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts144_defended : PartsProofs parts144 :=
  ⟨defense784, defense548, defense2352, defense2585, defense3584, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response144 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_241261 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_241261 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts144 parts144_defended (by decide +kernel)

def parts145 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[59, 109, 56, 57, 105, 107, 9, 80, 82, 7], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[19, 119, 15, 18, 41, 67, 118, 115, 68, 65, 40, 117, 42], [0x3, 0xd, 0x36, 0x148, 0x320, 0x684, 0x8c2, 0x1410, 0x1820]⟩,
   ⟨[70, 45, 74, 49, 47, 99, 73, 46, 122, 121, 22, 21, 123, 72, 96, 24, 98], [0x3, 0x9a, 0x1300, 0x2045, 0x2510, 0x4a80, 0x802c, 0x8c00, 0xe000, 0x11040, 0x12080, 0x14020]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[6, 12], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 43], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[29, 44], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 69], [0x3]⟩,
   ⟨[90, 95], [0x3]⟩,
   ⟨[75, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[103, 113], [0x3]⟩,
   ⟨[108, 116], [0x3]⟩,
   ⟨[104, 114], [0x3]⟩]

theorem parts145_defended : PartsProofs parts145 :=
  ⟨defense784, defense548, defense2352, defense2506, defense3572, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response145 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_241342 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_241342 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts145 parts145_defended (by decide +kernel)

def parts146 : List (Part 125) :=
  [⟨[25, 27, 28, 26, 51, 76, 53, 77, 52, 78], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[6, 7, 56, 57, 80, 105, 107, 82, 9, 59], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[35, 85, 86, 88, 89, 36, 38, 39, 110, 13, 14, 111], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[15, 19, 40, 65, 115, 67, 119, 42, 43, 117, 68, 69, 118], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[98, 46, 45, 123, 73, 47, 95, 121, 99, 21, 48, 96, 70, 122, 74, 22, 24], [0x3, 0x419, 0x426, 0x941, 0xa82, 0x1044, 0x2088, 0x5010, 0xa020, 0x10c00, 0x14100, 0x18200]⟩,
   ⟨[5, 10], [0x3]⟩,
   ⟨[12, 18], [0x3]⟩,
   ⟨[11, 16], [0x3]⟩,
   ⟨[2, 17], [0x3]⟩,
   ⟨[3, 8], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[29, 49], [0x3]⟩,
   ⟨[50, 55], [0x3]⟩,
   ⟨[66, 71], [0x3]⟩,
   ⟨[58, 63], [0x3]⟩,
   ⟨[54, 64], [0x3]⟩,
   ⟨[75, 90], [0x3]⟩,
   ⟨[81, 87], [0x3]⟩,
   ⟨[92, 97], [0x3]⟩,
   ⟨[83, 93], [0x3]⟩,
   ⟨[79, 94], [0x3]⟩,
   ⟨[101, 106], [0x3]⟩,
   ⟨[102, 112], [0x3]⟩,
   ⟨[108, 113], [0x3]⟩,
   ⟨[104, 116], [0x3]⟩,
   ⟨[109, 114], [0x3]⟩]

theorem parts146_defended : PartsProofs parts146 :=
  ⟨defense784, defense877, defense2352, defense2585, defense3575, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response146 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_242497 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (100 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_242497 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (100 : Fin 125)) parts146 parts146_defended (by decide +kernel)

def parts147 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 44, 36, 37, 40, 41, 29, 45, 47, 28], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 79, 98, 97, 95, 87, 75, 88, 83, 85, 82, 77, 80], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[107, 112, 117, 102, 122, 108, 105, 104, 116, 114, 111, 101, 115, 110, 103, 118, 123], [0x1f, 0x61, 0x1a2, 0x280, 0xd00, 0x2602, 0x3040, 0x4888, 0x8002, 0x9104, 0x10010, 0x1c020]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 27], [0x3]⟩,
   ⟨[3, 78], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 81], [0x3]⟩,
   ⟨[46, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts147_defended : PartsProofs parts147 :=
  ⟨defense784, defense548, defense2352, defense2585, defense3584, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response147 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_245211 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_245211 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts147 parts147_defended (by decide +kernel)

def parts148 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[39, 49, 36, 37, 45, 47, 29, 40, 42, 27], [0xd, 0x32, 0x43, 0x180, 0x240]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 99, 75, 78, 81, 87, 98, 95, 88, 85, 80, 97, 82], [0x3, 0xd, 0x36, 0x148, 0x320, 0x684, 0x8c2, 0x1410, 0x1820]⟩,
   ⟨[110, 105, 114, 109, 107, 119, 113, 106, 122, 121, 102, 101, 123, 112, 116, 104, 118], [0x3, 0x9a, 0x1300, 0x2045, 0x2510, 0x4a80, 0x802c, 0x8c00, 0xe000, 0x11040, 0x12080, 0x14020]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[26, 52], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 84], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[15, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[41, 61], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[48, 96], [0x3]⟩,
   ⟨[24, 74], [0x3]⟩]

theorem parts148_defended : PartsProofs parts148 :=
  ⟨defense784, defense548, defense2352, defense2506, defense3572, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response148 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_245406 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_245406 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts148 parts148_defended (by decide +kernel)

def parts149 : List (Part 125) :=
  [⟨[5, 7, 8, 6, 11, 16, 13, 17, 12, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[26, 27, 36, 37, 40, 45, 47, 42, 29, 39], [0x60, 0x90, 0x103, 0x20c, 0x300]⟩,
   ⟨[55, 65, 66, 68, 69, 56, 58, 59, 70, 53, 54, 71], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 79, 80, 85, 95, 87, 99, 82, 83, 97, 88, 89, 98], [0x3, 0x1d, 0x61, 0x184, 0x2a0, 0x842, 0xc28, 0x1250, 0x1500]⟩,
   ⟨[118, 106, 105, 123, 113, 107, 115, 121, 119, 101, 108, 116, 110, 122, 114, 102, 104], [0x3, 0x419, 0x426, 0x941, 0xa82, 0x1044, 0x2088, 0x5010, 0xa020, 0x10c00, 0x14100, 0x18200]⟩,
   ⟨[25, 50], [0x3]⟩,
   ⟨[52, 78], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 77], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[9, 109], [0x3]⟩,
   ⟨[10, 35], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 64], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[41, 67], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[44, 84], [0x3]⟩,
   ⟨[24, 96], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩]

theorem parts149_defended : PartsProofs parts149 :=
  ⟨defense784, defense877, defense2352, defense2585, defense3575, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response149 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x7_245808 (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 (20 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x7_245808 (34 : Fin 125)) (TicTacToe.Bitboard.put o7 (20 : Fin 125)) parts149 parts149_defended (by decide +kernel)


end FiveCube.Primary006H7
