import FiveCube.H20Guard.Leaves3
import FiveCube.H20Guard.Positions

namespace FiveCube.H20Guard

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts64 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 99, 83, 78, 88, 82, 80, 79, 89, 75, 87, 77, 85], [0x3, 0x1d, 0x64, 0x182, 0x602, 0xa88, 0xc20, 0x1240, 0x1510]⟩,
   ⟨[117, 102, 100, 115, 105, 118, 108, 116, 101, 104, 112, 122, 113, 121], [0x1c, 0xa9, 0x306, 0x424, 0x6c0, 0xc03, 0x1060, 0x1400, 0x2180, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[39, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts64_defended : PartsProofs parts64 :=
  ⟨defense341, defense869, defense748, defense794, defense890, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response64 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (72 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (72 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts64 parts64_defended (by decide +kernel)

def parts65 : List (Part 125) :=
  [⟨[9, 14, 6, 7, 11, 12, 8, 13, 16, 17], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 68, 66, 69, 58, 56, 59, 50, 71, 74, 53], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[43, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts65_defended : PartsProofs parts65 :=
  ⟨defense406, defense838, defense748, defense869, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response65 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (73 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (73 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts65 parts65_defended (by decide +kernel)

def parts66 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[116, 111, 112, 108, 117, 118, 115, 107, 113, 110, 121, 101, 122, 100], [0xd, 0x71, 0x128, 0x306, 0xc03, 0x1094, 0x1400, 0x2024, 0x2240, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts66_defended : PartsProofs parts66 :=
  ⟨defense341, defense838, defense748, defense869, defense879, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response66 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (74 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (74 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts66 parts66_defended (by decide +kernel)

def parts67 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[88, 78, 83, 98, 87, 99, 85, 80, 90, 77, 79, 97, 84], [0xf, 0x30, 0x51, 0x1c0, 0x602, 0x828, 0xa10, 0x1084, 0x1420]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[89, 114], [0x3]⟩,
   ⟨[15, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts67_defended : PartsProofs parts67 :=
  ⟨defense341, defense838, defense748, defense825, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response67 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (75 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (75 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts67 parts67_defended (by decide +kernel)

def parts68 : List (Part 125) :=
  [⟨[12, 14, 11, 13, 2, 16, 18, 9, 6, 8], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[108, 106, 107, 105, 109, 123, 122, 118, 103, 110, 111, 100, 117, 115, 116, 114], [0x1f, 0x60, 0x1a1, 0x882, 0x1044, 0x2a08, 0x4001, 0x7080, 0x8010, 0x8600]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 96], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[56, 81], [0x3]⟩,
   ⟨[7, 32], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[39, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 121], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts68_defended : PartsProofs parts68 :=
  ⟨defense341, defense869, defense748, defense869, defense919, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response68 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (76 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (76 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts68 parts68_defended (by decide +kernel)

def parts69 : List (Part 125) :=
  [⟨[5, 14, 6, 7, 11, 12, 8, 13, 16, 17], [0x4d, 0xb2, 0xc0, 0x114, 0x228, 0x300]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 97, 75, 87, 93, 79, 89, 82, 80, 78, 85, 83, 88], [0x3, 0x1d, 0x61, 0x8a, 0x224, 0x504, 0x980, 0x1448, 0x1a10]⟩,
   ⟨[121, 122, 111, 107, 110, 101, 102, 113, 112, 116, 108, 115, 100, 118], [0x3, 0x14a, 0x194, 0x225, 0x700, 0x1060, 0x1810, 0x2480, 0x2a00, 0x3100]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[84, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[98, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts69_defended : PartsProofs parts69 :=
  ⟨defense406, defense838, defense748, defense785, defense875, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response69 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (77 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (77 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts69 parts69_defended (by decide +kernel)

def parts70 : List (Part 125) :=
  [⟨[17, 2, 7, 12, 16, 3, 8, 13, 6, 11], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[93, 83, 88, 87, 82, 80, 84, 85, 89, 99, 75, 97, 79], [0x7, 0x72, 0x18c, 0x4a0, 0x609, 0x818, 0xa00, 0x1340, 0x1400]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[23, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[52, 77], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[98, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts70_defended : PartsProofs parts70 :=
  ⟨defense352, defense838, defense748, defense813, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response70 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (78 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (78 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts70 parts70_defended (by decide +kernel)

def parts71 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 99, 78, 83, 88, 75, 77, 87, 82, 80, 84, 85, 89], [0x3, 0x1d, 0x64, 0xa2, 0x1c0, 0x708, 0xa20, 0x1402, 0x1890]⟩,
   ⟨[117, 102, 100, 115, 105, 118, 108, 116, 101, 104, 112, 122, 113, 121], [0x1c, 0xa9, 0x306, 0x424, 0x6c0, 0xc03, 0x1060, 0x1400, 0x2180, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[39, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts71_defended : PartsProofs parts71 :=
  ⟨defense341, defense869, defense748, defense793, defense890, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response71 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (79 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (79 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts71 parts71_defended (by decide +kernel)

def parts72 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 16, 17, 13, 11, 12, 3], [0xf, 0x30, 0x94, 0x128, 0x1c0, 0x241]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[87, 93, 82, 77, 84, 89, 79, 83, 78, 99, 75, 97, 85], [0x94, 0x182, 0x270, 0x548, 0x603, 0x80d, 0xa00, 0x1021, 0x1400]⟩,
   ⟨[111, 106, 107, 102, 113, 118, 110, 103, 115, 100, 116, 121, 112, 123], [0x288, 0x340, 0x520, 0xc03, 0x100c, 0x1051, 0x1222, 0x1400, 0x20b0, 0x2800]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 81], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[48, 98], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts72_defended : PartsProofs parts72 :=
  ⟨defense363, defense838, defense748, defense859, defense898, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response72 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (80 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (80 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts72 parts72_defended (by decide +kernel)

def parts73 : List (Part 125) :=
  [⟨[16, 18, 3, 11, 6, 2, 13, 9, 12, 7], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[49, 46, 39, 29, 36, 28, 41, 37, 25, 35, 27, 40, 42], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[112, 106, 104, 116, 108, 114, 119, 110, 122, 123, 121, 115, 117, 105], [0x3, 0x1d, 0x64, 0xa1, 0x40a, 0x700, 0x1101, 0x1848, 0x2012, 0x2880]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 56], [0x3]⟩,
   ⟨[32, 107], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[17, 92], [0x3]⟩,
   ⟨[43, 118], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 47], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩,
   ⟨[57, 109], [0x3]⟩,
   ⟨[67, 93], [0x3]⟩]

theorem parts73_defended : PartsProofs parts73 :=
  ⟨defense286, defense776, defense748, defense869, defense872, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response73 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (81 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (103 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (81 : Fin 125)) (TicTacToe.Bitboard.put o6 (103 : Fin 125)) parts73 parts73_defended (by decide +kernel)

def parts74 : List (Part 125) :=
  [⟨[6, 12, 17, 13, 18, 7, 8, 11, 16], [0x26, 0x58, 0x61, 0x8a, 0x114, 0x181]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[50, 65, 69, 66, 68, 54, 51, 53, 55, 71, 73, 59], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 97, 75, 85, 80, 87, 77, 79, 78, 89, 88], [0x3, 0x1c, 0x25, 0x62, 0x1c4, 0x281, 0x628]⟩,
   ⟨[102, 122, 103, 100, 117, 105, 110, 109, 114, 123, 118, 112, 121, 106, 104, 116], [0x68, 0x604, 0x813, 0x940, 0x1202, 0x20a0, 0x2c08, 0x400d, 0x4180, 0x8410, 0xb000, 0xc800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[64, 84], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[76, 101], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 28], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 56], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 34], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[43, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 98], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[15, 119], [0x3]⟩]

theorem parts74_defended : PartsProofs parts74 :=
  ⟨defense242, defense869, defense748, defense444, defense920, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response74 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (82 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (83 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (82 : Fin 125)) (TicTacToe.Bitboard.put o6 (83 : Fin 125)) parts74 parts74_defended (by decide +kernel)

def parts75 : List (Part 125) :=
  [⟨[13, 10, 11, 12, 8, 15, 16, 17, 6, 7], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[29, 25, 28, 27, 49, 47, 35, 36, 37, 34, 30], [0xf, 0x30, 0x112, 0x128, 0x1c0, 0x211, 0x442]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 93, 78, 87, 82, 81, 79, 89, 84, 97, 75, 98, 85], [0x130, 0x1c0, 0x219, 0x42a, 0x445, 0x806, 0xa00, 0x1088, 0x1400]⟩,
   ⟨[116, 115, 119, 118, 117, 121, 123, 111, 101, 114, 112, 105, 108, 107, 100, 104, 102], [0x1f, 0x60, 0x1a1, 0x680, 0x1048, 0x3800, 0x4408, 0x4802, 0x8204, 0x9401, 0x12410, 0x1c100]⟩,
   ⟨[23, 63], [0x3]⟩,
   ⟨[44, 64], [0x3]⟩,
   ⟨[72, 96], [0x3]⟩,
   ⟨[26, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[3, 103], [0x3]⟩,
   ⟨[5, 80], [0x3]⟩,
   ⟨[56, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[9, 59], [0x3]⟩,
   ⟨[60, 110], [0x3]⟩,
   ⟨[61, 86], [0x3]⟩,
   ⟨[38, 88], [0x3]⟩,
   ⟨[14, 39], [0x3]⟩,
   ⟨[40, 90], [0x3]⟩,
   ⟨[42, 67], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 46], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[48, 73], [0x3]⟩,
   ⟨[24, 99], [0x3]⟩,
   ⟨[31, 109], [0x3]⟩]

theorem parts75_defended : PartsProofs parts75 :=
  ⟨defense352, defense558, defense748, defense866, defense923, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response75 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (83 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (41 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (83 : Fin 125)) (TicTacToe.Bitboard.put o6 (41 : Fin 125)) parts75 parts75_defended (by decide +kernel)

def parts76 : List (Part 125) :=
  [⟨[8, 9, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[98, 99, 83, 78, 88, 82, 80, 79, 89, 75, 87, 77, 85], [0x3, 0x1d, 0x64, 0x182, 0x602, 0xa88, 0xc20, 0x1240, 0x1510]⟩,
   ⟨[117, 102, 100, 115, 105, 118, 108, 116, 101, 104, 112, 122, 113, 121], [0x1c, 0xa9, 0x306, 0x424, 0x6c0, 0xc03, 0x1060, 0x1400, 0x2180, 0x2800]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[63, 103], [0x3]⟩,
   ⟨[24, 64], [0x3]⟩,
   ⟨[48, 72], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[86, 111], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[39, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 97], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts76_defended : PartsProofs parts76 :=
  ⟨defense341, defense869, defense748, defense794, defense890, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response76 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (84 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (84 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts76 parts76_defended (by decide +kernel)

def parts77 : List (Part 125) :=
  [⟨[6, 16, 15, 7, 8, 14, 17, 3, 12, 13], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[27, 42, 26, 41, 40, 36, 35, 29, 47, 44, 46, 25, 37], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 80, 78, 77, 79, 87, 99, 98, 88, 82, 84, 97, 89], [0x3, 0x1d, 0x61, 0x184, 0x602, 0x8c0, 0xa28, 0x1120, 0x1450]⟩,
   ⟨[122, 121, 111, 117, 102, 110, 105, 113, 101, 112, 116, 108, 118, 100], [0x3, 0x219, 0x2a4, 0x506, 0xe00, 0x1408, 0x1880, 0x2060, 0x2110, 0x3200]⟩,
   ⟨[61, 81], [0x3]⟩,
   ⟨[83, 103], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[31, 106], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[11, 86], [0x3]⟩,
   ⟨[38, 63], [0x3]⟩,
   ⟨[39, 114], [0x3]⟩,
   ⟨[90, 115], [0x3]⟩,
   ⟨[67, 92], [0x3]⟩,
   ⟨[18, 43], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 123], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[93, 119], [0x3]⟩]

theorem parts77_defended : PartsProofs parts77 :=
  ⟨defense286, defense869, defense748, defense786, defense876, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response77 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (85 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (85 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts77 parts77_defended (by decide +kernel)

def parts78 : List (Part 125) :=
  [⟨[16, 17, 2, 11, 6, 3, 12, 9, 13, 8], [0x3, 0x19, 0x46, 0x148, 0x290, 0x320]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[50, 65, 68, 66, 69, 53, 51, 54, 55, 71, 74, 58], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[77, 82, 78, 83, 80, 88, 85, 79, 97, 84, 98, 75, 87], [0x21a, 0x280, 0x42c, 0x500, 0x850, 0x885, 0x1060, 0x1103, 0x1800]⟩,
   ⟨[109, 108, 106, 107, 105, 114, 112, 110, 111, 118, 123, 116, 115, 122, 121], [0x1f, 0x21, 0x1e0, 0x244, 0x602, 0x842, 0x1090, 0x1a00, 0x2048, 0x6400]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[64, 104], [0x3]⟩,
   ⟨[24, 48], [0x3]⟩,
   ⟨[52, 102], [0x3]⟩,
   ⟨[28, 103], [0x3]⟩,
   ⟨[5, 30], [0x3]⟩,
   ⟨[56, 81], [0x3]⟩,
   ⟨[7, 32], [0x3]⟩,
   ⟨[34, 59], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 61], [0x3]⟩,
   ⟨[38, 113], [0x3]⟩,
   ⟨[14, 89], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 72], [0x3]⟩,
   ⟨[23, 73], [0x3]⟩,
   ⟨[49, 99], [0x3]⟩,
   ⟨[31, 57], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts78_defended : PartsProofs parts78 :=
  ⟨defense286, defense838, defense748, defense869, defense907, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response78 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (86 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (101 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (86 : Fin 125)) (TicTacToe.Bitboard.put o6 (101 : Fin 125)) parts78 parts78_defended (by decide +kernel)

def parts79 : List (Part 125) :=
  [⟨[8, 5, 6, 7, 3, 16, 17, 14, 11, 12], [0xf, 0x11, 0x60, 0x124, 0x248, 0x380]⟩,
   ⟨[42, 27, 39, 44, 29, 35, 40, 41, 26, 37, 47, 25, 46], [0x1c, 0xc9, 0x224, 0x603, 0x860, 0x912, 0xa00, 0x1180, 0x1400]⟩,
   ⟨[55, 65, 69, 66, 68, 59, 56, 58, 50, 71, 73, 54], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[75, 99, 78, 79, 77, 80, 85, 83, 88, 98, 89, 82, 97], [0x3, 0x1d, 0x61, 0x384, 0x40a, 0x540, 0x8a0, 0x1202, 0x1810]⟩,
   ⟨[111, 106, 107, 102, 113, 118, 110, 103, 115, 100, 116, 121, 112, 123], [0x288, 0x340, 0x520, 0xc03, 0x100c, 0x1051, 0x1222, 0x1400, 0x20b0, 0x2800]⟩,
   ⟨[61, 101], [0x3]⟩,
   ⟨[43, 63], [0x3]⟩,
   ⟨[84, 104], [0x3]⟩,
   ⟨[24, 72], [0x3]⟩,
   ⟨[51, 76], [0x3]⟩,
   ⟨[2, 52], [0x3]⟩,
   ⟨[28, 53], [0x3]⟩,
   ⟨[30, 105], [0x3]⟩,
   ⟨[31, 81], [0x3]⟩,
   ⟨[32, 57], [0x3]⟩,
   ⟨[10, 60], [0x3]⟩,
   ⟨[36, 86], [0x3]⟩,
   ⟨[13, 38], [0x3]⟩,
   ⟨[64, 114], [0x3]⟩,
   ⟨[15, 90], [0x3]⟩,
   ⟨[92, 117], [0x3]⟩,
   ⟨[18, 93], [0x3]⟩,
   ⟨[19, 94], [0x3]⟩,
   ⟨[21, 96], [0x3]⟩,
   ⟨[22, 122], [0x3]⟩,
   ⟨[23, 48], [0x3]⟩,
   ⟨[49, 74], [0x3]⟩,
   ⟨[67, 119], [0x3]⟩]

theorem parts79_defended : PartsProofs parts79 :=
  ⟨defense341, defense838, defense748, defense788, defense898, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, defense0, True.intro⟩

theorem response79 : SixCube.LocalBook (@Win 125 BitboardDefense.targets)
    (marked (TicTacToe.Bitboard.put x6 (87 : Fin 125))) (marked (TicTacToe.Bitboard.put o6 (109 : Fin 125))) :=
  compose BitboardDefense.targets (TicTacToe.Bitboard.put x6 (87 : Fin 125)) (TicTacToe.Bitboard.put o6 (109 : Fin 125)) parts79 parts79_defended (by decide +kernel)


end FiveCube.H20Guard
