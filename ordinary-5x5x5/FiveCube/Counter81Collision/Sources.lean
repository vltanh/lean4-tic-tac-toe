import FiveCube.Counter81Collision.Local3
import FiveCube.Counter81Collision.Positions

namespace FiveCube.Counter81Collision

open TicTacToe.LocalFamilies

set_option maxRecDepth 12000
set_option maxHeartbeats 0

def parts0_24 : List (Part 125) :=
  [⟨[14, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 39, 28, 45, 49, 25, 29, 36, 37, 46, 27], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[50, 54, 69, 59, 74, 65, 55, 70, 53, 56, 71, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 94, 75, 77, 90, 82, 93, 95, 87, 85, 97, 88, 98], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[118, 108, 101, 106, 116, 107, 117, 113, 112, 122, 120, 109, 119], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[84, 64], [0x3]⟩,
   ⟨[72, 48], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[102, 2], [0x3]⟩,
   ⟨[103, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[57, 32], [0x3]⟩,
   ⟨[34, 9], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[114, 89], [0x3]⟩,
   ⟨[115, 40], [0x3]⟩,
   ⟨[66, 41], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[44, 19], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[47, 22], [0x3]⟩,
   ⟨[73, 23], [0x3]⟩,
   ⟨[124, 99], [0x3]⟩,
   ⟨[52, 26], [0x3]⟩,
   ⟨[83, 5], [0x3]⟩,
   ⟨[67, 15], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩,
   ⟨[121, 61], [0x3]⟩]

theorem parts0_24_defended : PartsProofs parts0_24 :=
  ⟨defense261, defense319, defense377, defense393, defense394, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint0_24 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX0_24) (BitboardDefense.marks sourceO0_24) :=
  BitboardDefense.parts_book sourceX0_24 sourceO0_24
    parts0_24 parts0_24_defended (by decide +kernel)

def parts0_100 : List (Part 125) :=
  [⟨[6, 9, 7, 8, 11, 19, 17, 18, 12, 13], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[42, 37, 47, 35, 39, 45, 49, 36, 46, 25, 29], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 89, 83, 98, 88, 87, 95, 97, 85, 79, 94, 77, 90], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[116, 108, 118, 122, 124, 123, 102, 107, 101, 103, 106, 109, 120, 112, 115, 114], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[75, 50], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[27, 2], [0x3]⟩,
   ⟨[28, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[82, 32], [0x3]⟩,
   ⟨[84, 34], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[64, 14], [0x3]⟩,
   ⟨[40, 15], [0x3]⟩,
   ⟨[41, 16], [0x3]⟩,
   ⟨[117, 92], [0x3]⟩,
   ⟨[69, 44], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[72, 22], [0x3]⟩,
   ⟨[48, 23], [0x3]⟩,
   ⟨[52, 26], [0x3]⟩,
   ⟨[57, 5], [0x3]⟩,
   ⟨[93, 67], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩,
   ⟨[121, 61], [0x3]⟩]

theorem parts0_100_defended : PartsProofs parts0_100 :=
  ⟨defense240, defense304, defense377, defense395, defense412, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint0_100 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX0_100) (BitboardDefense.marks sourceO0_100) :=
  BitboardDefense.parts_book sourceX0_100 sourceO0_100
    parts0_100 parts0_100_defended (by decide +kernel)

def parts1_24 : List (Part 125) :=
  [⟨[14, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 39, 28, 45, 49, 25, 29, 36, 37, 46, 27], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[50, 54, 69, 59, 74, 65, 55, 70, 53, 56, 71, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 94, 75, 77, 90, 82, 93, 95, 87, 85, 97, 88, 98], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[118, 108, 101, 106, 116, 107, 117, 113, 112, 122, 120, 109, 119], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[84, 64], [0x3]⟩,
   ⟨[72, 48], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[102, 2], [0x3]⟩,
   ⟨[103, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[57, 32], [0x3]⟩,
   ⟨[34, 9], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[114, 89], [0x3]⟩,
   ⟨[115, 40], [0x3]⟩,
   ⟨[66, 41], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[44, 19], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[47, 22], [0x3]⟩,
   ⟨[73, 23], [0x3]⟩,
   ⟨[124, 99], [0x3]⟩,
   ⟨[83, 5], [0x3]⟩,
   ⟨[67, 15], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩,
   ⟨[121, 61], [0x3]⟩]

theorem parts1_24_defended : PartsProofs parts1_24 :=
  ⟨defense261, defense319, defense377, defense393, defense394, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint1_24 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX1_24) (BitboardDefense.marks sourceO1_24) :=
  BitboardDefense.parts_book sourceX1_24 sourceO1_24
    parts1_24 parts1_24_defended (by decide +kernel)

def parts1_100 : List (Part 125) :=
  [⟨[6, 9, 7, 8, 11, 19, 17, 18, 12, 13], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[42, 37, 47, 35, 39, 45, 49, 36, 46, 25, 29], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 89, 83, 98, 88, 87, 95, 97, 85, 79, 94, 77, 90], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[116, 108, 118, 122, 124, 123, 102, 107, 101, 103, 106, 109, 120, 112, 115, 114], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[75, 50], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[27, 2], [0x3]⟩,
   ⟨[28, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[82, 32], [0x3]⟩,
   ⟨[84, 34], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[64, 14], [0x3]⟩,
   ⟨[40, 15], [0x3]⟩,
   ⟨[41, 16], [0x3]⟩,
   ⟨[117, 92], [0x3]⟩,
   ⟨[69, 44], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[72, 22], [0x3]⟩,
   ⟨[48, 23], [0x3]⟩,
   ⟨[57, 5], [0x3]⟩,
   ⟨[93, 67], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩,
   ⟨[121, 61], [0x3]⟩]

theorem parts1_100_defended : PartsProofs parts1_100 :=
  ⟨defense240, defense304, defense377, defense395, defense412, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint1_100 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX1_100) (BitboardDefense.marks sourceO1_100) :=
  BitboardDefense.parts_book sourceX1_100 sourceO1_100
    parts1_100 parts1_100_defended (by decide +kernel)

def parts2_24 : List (Part 125) :=
  [⟨[14, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 39, 28, 45, 49, 25, 29, 36, 37, 46, 27], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[50, 54, 69, 59, 74, 65, 55, 70, 53, 56, 71, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 94, 75, 77, 90, 82, 93, 95, 87, 85, 97, 88, 98], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[118, 108, 101, 106, 116, 107, 117, 113, 112, 122, 120, 109, 119], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[84, 64], [0x3]⟩,
   ⟨[72, 48], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[102, 2], [0x3]⟩,
   ⟨[103, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[57, 32], [0x3]⟩,
   ⟨[34, 9], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[114, 89], [0x3]⟩,
   ⟨[115, 40], [0x3]⟩,
   ⟨[66, 41], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[44, 19], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[47, 22], [0x3]⟩,
   ⟨[73, 23], [0x3]⟩,
   ⟨[124, 99], [0x3]⟩,
   ⟨[83, 5], [0x3]⟩,
   ⟨[67, 15], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩,
   ⟨[121, 61], [0x3]⟩]

theorem parts2_24_defended : PartsProofs parts2_24 :=
  ⟨defense261, defense319, defense377, defense393, defense394, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint2_24 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX2_24) (BitboardDefense.marks sourceO2_24) :=
  BitboardDefense.parts_book sourceX2_24 sourceO2_24
    parts2_24 parts2_24_defended (by decide +kernel)

def parts2_100 : List (Part 125) :=
  [⟨[6, 9, 7, 8, 11, 19, 17, 18, 12, 13], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[42, 37, 47, 35, 39, 45, 49, 36, 46, 25, 29], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 89, 83, 98, 88, 87, 95, 97, 85, 79, 94, 77, 90], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[116, 108, 118, 122, 124, 123, 102, 107, 101, 103, 106, 109, 120, 112, 115, 114], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[75, 50], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[27, 2], [0x3]⟩,
   ⟨[28, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[82, 32], [0x3]⟩,
   ⟨[84, 34], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[64, 14], [0x3]⟩,
   ⟨[40, 15], [0x3]⟩,
   ⟨[41, 16], [0x3]⟩,
   ⟨[117, 92], [0x3]⟩,
   ⟨[69, 44], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[72, 22], [0x3]⟩,
   ⟨[48, 23], [0x3]⟩,
   ⟨[57, 5], [0x3]⟩,
   ⟨[93, 67], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩,
   ⟨[121, 61], [0x3]⟩]

theorem parts2_100_defended : PartsProofs parts2_100 :=
  ⟨defense240, defense304, defense377, defense395, defense412, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint2_100 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX2_100) (BitboardDefense.marks sourceO2_100) :=
  BitboardDefense.parts_book sourceX2_100 sourceO2_100
    parts2_100 parts2_100_defended (by decide +kernel)

def parts3_24 : List (Part 125) :=
  [⟨[14, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 39, 28, 45, 49, 25, 29, 36, 37, 46, 27], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[50, 54, 69, 59, 74, 65, 55, 70, 53, 56, 71, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 94, 75, 77, 90, 82, 93, 95, 87, 85, 97, 88, 98], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[118, 108, 101, 106, 116, 107, 117, 113, 112, 122, 120, 109, 119], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[84, 64], [0x3]⟩,
   ⟨[72, 48], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[102, 2], [0x3]⟩,
   ⟨[103, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[57, 32], [0x3]⟩,
   ⟨[34, 9], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[114, 89], [0x3]⟩,
   ⟨[115, 40], [0x3]⟩,
   ⟨[66, 41], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[44, 19], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[47, 22], [0x3]⟩,
   ⟨[73, 23], [0x3]⟩,
   ⟨[124, 99], [0x3]⟩,
   ⟨[52, 26], [0x3]⟩,
   ⟨[83, 5], [0x3]⟩,
   ⟨[67, 15], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts3_24_defended : PartsProofs parts3_24 :=
  ⟨defense261, defense319, defense377, defense393, defense394, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint3_24 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX3_24) (BitboardDefense.marks sourceO3_24) :=
  BitboardDefense.parts_book sourceX3_24 sourceO3_24
    parts3_24 parts3_24_defended (by decide +kernel)

def parts3_100 : List (Part 125) :=
  [⟨[6, 9, 7, 8, 11, 19, 17, 18, 12, 13], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[42, 37, 47, 35, 39, 45, 49, 36, 46, 25, 29], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 89, 83, 98, 88, 87, 95, 97, 85, 79, 94, 77, 90], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[116, 108, 118, 122, 124, 123, 102, 107, 101, 103, 106, 109, 120, 112, 115, 114], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[75, 50], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[27, 2], [0x3]⟩,
   ⟨[28, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[82, 32], [0x3]⟩,
   ⟨[84, 34], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[64, 14], [0x3]⟩,
   ⟨[40, 15], [0x3]⟩,
   ⟨[41, 16], [0x3]⟩,
   ⟨[117, 92], [0x3]⟩,
   ⟨[69, 44], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[72, 22], [0x3]⟩,
   ⟨[48, 23], [0x3]⟩,
   ⟨[52, 26], [0x3]⟩,
   ⟨[57, 5], [0x3]⟩,
   ⟨[93, 67], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts3_100_defended : PartsProofs parts3_100 :=
  ⟨defense240, defense304, defense377, defense395, defense412, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint3_100 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX3_100) (BitboardDefense.marks sourceO3_100) :=
  BitboardDefense.parts_book sourceX3_100 sourceO3_100
    parts3_100 parts3_100_defended (by decide +kernel)

def parts4_24 : List (Part 125) :=
  [⟨[14, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 39, 28, 45, 49, 25, 29, 36, 37, 46, 27], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[50, 54, 69, 59, 74, 65, 55, 70, 53, 56, 71, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 94, 75, 77, 90, 82, 93, 95, 87, 85, 97, 88, 98], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[118, 108, 101, 106, 116, 107, 117, 113, 112, 122, 120, 109, 119], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[84, 64], [0x3]⟩,
   ⟨[72, 48], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[102, 2], [0x3]⟩,
   ⟨[103, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[57, 32], [0x3]⟩,
   ⟨[34, 9], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[114, 89], [0x3]⟩,
   ⟨[115, 40], [0x3]⟩,
   ⟨[66, 41], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[44, 19], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[47, 22], [0x3]⟩,
   ⟨[73, 23], [0x3]⟩,
   ⟨[124, 99], [0x3]⟩,
   ⟨[52, 26], [0x3]⟩,
   ⟨[83, 5], [0x3]⟩,
   ⟨[67, 15], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts4_24_defended : PartsProofs parts4_24 :=
  ⟨defense261, defense319, defense377, defense393, defense394, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint4_24 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX4_24) (BitboardDefense.marks sourceO4_24) :=
  BitboardDefense.parts_book sourceX4_24 sourceO4_24
    parts4_24 parts4_24_defended (by decide +kernel)

def parts4_100 : List (Part 125) :=
  [⟨[6, 9, 7, 8, 11, 19, 17, 18, 12, 13], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[42, 37, 47, 35, 39, 45, 49, 36, 46, 25, 29], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 89, 83, 98, 88, 87, 95, 97, 85, 79, 94, 77, 90], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[116, 108, 118, 122, 124, 123, 102, 107, 101, 103, 106, 109, 120, 112, 115, 114], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[75, 50], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[27, 2], [0x3]⟩,
   ⟨[28, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[82, 32], [0x3]⟩,
   ⟨[84, 34], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[64, 14], [0x3]⟩,
   ⟨[40, 15], [0x3]⟩,
   ⟨[41, 16], [0x3]⟩,
   ⟨[117, 92], [0x3]⟩,
   ⟨[69, 44], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[72, 22], [0x3]⟩,
   ⟨[48, 23], [0x3]⟩,
   ⟨[52, 26], [0x3]⟩,
   ⟨[57, 5], [0x3]⟩,
   ⟨[93, 67], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts4_100_defended : PartsProofs parts4_100 :=
  ⟨defense240, defense304, defense377, defense395, defense412, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint4_100 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX4_100) (BitboardDefense.marks sourceO4_100) :=
  BitboardDefense.parts_book sourceX4_100 sourceO4_100
    parts4_100 parts4_100_defended (by decide +kernel)

def parts5_24 : List (Part 125) :=
  [⟨[14, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 39, 28, 45, 49, 25, 29, 36, 37, 46, 27], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[50, 54, 69, 59, 74, 65, 55, 70, 53, 56, 71, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 94, 75, 77, 90, 82, 93, 95, 87, 85, 97, 88, 98], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[118, 108, 101, 106, 116, 107, 117, 113, 112, 122, 120, 109, 119], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[84, 64], [0x3]⟩,
   ⟨[72, 48], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[102, 2], [0x3]⟩,
   ⟨[103, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[57, 32], [0x3]⟩,
   ⟨[34, 9], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[114, 89], [0x3]⟩,
   ⟨[115, 40], [0x3]⟩,
   ⟨[66, 41], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[44, 19], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[47, 22], [0x3]⟩,
   ⟨[73, 23], [0x3]⟩,
   ⟨[124, 99], [0x3]⟩,
   ⟨[83, 5], [0x3]⟩,
   ⟨[67, 15], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts5_24_defended : PartsProofs parts5_24 :=
  ⟨defense261, defense319, defense377, defense393, defense394, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint5_24 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX5_24) (BitboardDefense.marks sourceO5_24) :=
  BitboardDefense.parts_book sourceX5_24 sourceO5_24
    parts5_24 parts5_24_defended (by decide +kernel)

def parts5_100 : List (Part 125) :=
  [⟨[6, 9, 7, 8, 11, 19, 17, 18, 12, 13], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[42, 37, 47, 35, 39, 45, 49, 36, 46, 25, 29], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 89, 83, 98, 88, 87, 95, 97, 85, 79, 94, 77, 90], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[116, 108, 118, 122, 124, 123, 102, 107, 101, 103, 106, 109, 120, 112, 115, 114], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[75, 50], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[27, 2], [0x3]⟩,
   ⟨[28, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[82, 32], [0x3]⟩,
   ⟨[84, 34], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[64, 14], [0x3]⟩,
   ⟨[40, 15], [0x3]⟩,
   ⟨[41, 16], [0x3]⟩,
   ⟨[117, 92], [0x3]⟩,
   ⟨[69, 44], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[72, 22], [0x3]⟩,
   ⟨[48, 23], [0x3]⟩,
   ⟨[57, 5], [0x3]⟩,
   ⟨[93, 67], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts5_100_defended : PartsProofs parts5_100 :=
  ⟨defense240, defense304, defense377, defense395, defense412, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint5_100 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX5_100) (BitboardDefense.marks sourceO5_100) :=
  BitboardDefense.parts_book sourceX5_100 sourceO5_100
    parts5_100 parts5_100_defended (by decide +kernel)

def parts6_24 : List (Part 125) :=
  [⟨[14, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 39, 28, 45, 49, 25, 29, 36, 37, 46, 27], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[50, 54, 69, 59, 74, 65, 55, 70, 53, 56, 71, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 94, 75, 77, 90, 82, 93, 95, 87, 85, 97, 88, 98], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[118, 108, 101, 106, 116, 107, 117, 113, 112, 122, 120, 109, 119], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[84, 64], [0x3]⟩,
   ⟨[72, 48], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[102, 2], [0x3]⟩,
   ⟨[103, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[57, 32], [0x3]⟩,
   ⟨[34, 9], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[114, 89], [0x3]⟩,
   ⟨[115, 40], [0x3]⟩,
   ⟨[66, 41], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[44, 19], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[47, 22], [0x3]⟩,
   ⟨[73, 23], [0x3]⟩,
   ⟨[124, 99], [0x3]⟩,
   ⟨[83, 5], [0x3]⟩,
   ⟨[67, 15], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts6_24_defended : PartsProofs parts6_24 :=
  ⟨defense261, defense319, defense377, defense393, defense394, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint6_24 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX6_24) (BitboardDefense.marks sourceO6_24) :=
  BitboardDefense.parts_book sourceX6_24 sourceO6_24
    parts6_24 parts6_24_defended (by decide +kernel)

def parts6_100 : List (Part 125) :=
  [⟨[6, 9, 7, 8, 11, 19, 17, 18, 12, 13], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[42, 37, 47, 35, 39, 45, 49, 36, 46, 25, 29], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 89, 83, 98, 88, 87, 95, 97, 85, 79, 94, 77, 90], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[116, 108, 118, 122, 124, 123, 102, 107, 101, 103, 106, 109, 120, 112, 115, 114], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[75, 50], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[27, 2], [0x3]⟩,
   ⟨[28, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[82, 32], [0x3]⟩,
   ⟨[84, 34], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[64, 14], [0x3]⟩,
   ⟨[40, 15], [0x3]⟩,
   ⟨[41, 16], [0x3]⟩,
   ⟨[117, 92], [0x3]⟩,
   ⟨[69, 44], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[72, 22], [0x3]⟩,
   ⟨[48, 23], [0x3]⟩,
   ⟨[57, 5], [0x3]⟩,
   ⟨[93, 67], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts6_100_defended : PartsProofs parts6_100 :=
  ⟨defense240, defense304, defense377, defense395, defense412, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint6_100 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX6_100) (BitboardDefense.marks sourceO6_100) :=
  BitboardDefense.parts_book sourceX6_100 sourceO6_100
    parts6_100 parts6_100_defended (by decide +kernel)

def parts7_24 : List (Part 125) :=
  [⟨[14, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 39, 28, 45, 49, 25, 29, 36, 37, 46, 27], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[50, 54, 69, 59, 74, 65, 55, 70, 53, 56, 71, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 94, 75, 77, 90, 82, 93, 95, 87, 85, 97, 88, 98], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[118, 108, 101, 106, 116, 107, 117, 113, 112, 122, 120, 109, 119], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[84, 64], [0x3]⟩,
   ⟨[72, 48], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[102, 2], [0x3]⟩,
   ⟨[103, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[57, 32], [0x3]⟩,
   ⟨[34, 9], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[114, 89], [0x3]⟩,
   ⟨[115, 40], [0x3]⟩,
   ⟨[66, 41], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[44, 19], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[47, 22], [0x3]⟩,
   ⟨[73, 23], [0x3]⟩,
   ⟨[124, 99], [0x3]⟩,
   ⟨[83, 5], [0x3]⟩,
   ⟨[67, 15], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts7_24_defended : PartsProofs parts7_24 :=
  ⟨defense261, defense319, defense377, defense393, defense394, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint7_24 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX7_24) (BitboardDefense.marks sourceO7_24) :=
  BitboardDefense.parts_book sourceX7_24 sourceO7_24
    parts7_24 parts7_24_defended (by decide +kernel)

def parts7_100 : List (Part 125) :=
  [⟨[6, 9, 7, 8, 11, 19, 17, 18, 12, 13], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[42, 37, 47, 35, 39, 45, 49, 36, 46, 25, 29], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 89, 83, 98, 88, 87, 95, 97, 85, 79, 94, 77, 90], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[116, 108, 118, 122, 124, 123, 102, 107, 101, 103, 106, 109, 120, 112, 115, 114], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[75, 50], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[27, 2], [0x3]⟩,
   ⟨[28, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[82, 32], [0x3]⟩,
   ⟨[84, 34], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[64, 14], [0x3]⟩,
   ⟨[40, 15], [0x3]⟩,
   ⟨[41, 16], [0x3]⟩,
   ⟨[117, 92], [0x3]⟩,
   ⟨[69, 44], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[72, 22], [0x3]⟩,
   ⟨[48, 23], [0x3]⟩,
   ⟨[57, 5], [0x3]⟩,
   ⟨[93, 67], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts7_100_defended : PartsProofs parts7_100 :=
  ⟨defense240, defense304, defense377, defense395, defense412, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint7_100 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX7_100) (BitboardDefense.marks sourceO7_100) :=
  BitboardDefense.parts_book sourceX7_100 sourceO7_100
    parts7_100 parts7_100_defended (by decide +kernel)

def parts8_24 : List (Part 125) :=
  [⟨[14, 11, 13, 12, 7, 17, 8, 16, 6, 18], [0xf, 0x38, 0x150, 0x182, 0x244, 0x2a0, 0x308]⟩,
   ⟨[35, 39, 28, 45, 49, 25, 29, 36, 37, 46, 27], [0x29, 0x52, 0x183, 0x218, 0x280, 0x464, 0x500]⟩,
   ⟨[50, 54, 69, 59, 74, 65, 55, 70, 53, 56, 71, 68], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[79, 94, 75, 77, 90, 82, 93, 95, 87, 85, 97, 88, 98], [0x3, 0xd, 0x52, 0x181, 0x294, 0x528, 0xb00, 0x1480, 0x1840]⟩,
   ⟨[118, 108, 101, 106, 116, 107, 117, 113, 112, 122, 120, 109, 119], [0x1c, 0x83, 0x180, 0x360, 0x512, 0x600, 0x82a, 0x1051, 0x1800]⟩,
   ⟨[84, 64], [0x3]⟩,
   ⟨[72, 48], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[102, 2], [0x3]⟩,
   ⟨[103, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[57, 32], [0x3]⟩,
   ⟨[34, 9], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[114, 89], [0x3]⟩,
   ⟨[115, 40], [0x3]⟩,
   ⟨[66, 41], [0x3]⟩,
   ⟨[42, 92], [0x3]⟩,
   ⟨[44, 19], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[47, 22], [0x3]⟩,
   ⟨[73, 23], [0x3]⟩,
   ⟨[124, 99], [0x3]⟩,
   ⟨[83, 5], [0x3]⟩,
   ⟨[67, 15], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts8_24_defended : PartsProofs parts8_24 :=
  ⟨defense261, defense319, defense377, defense393, defense394, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint8_24 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX8_24) (BitboardDefense.marks sourceO8_24) :=
  BitboardDefense.parts_book sourceX8_24 sourceO8_24
    parts8_24 parts8_24_defended (by decide +kernel)

def parts8_100 : List (Part 125) :=
  [⟨[6, 9, 7, 8, 11, 19, 17, 18, 12, 13], [0xf, 0x11, 0xe0, 0x144, 0x288, 0x310]⟩,
   ⟨[42, 37, 47, 35, 39, 45, 49, 36, 46, 25, 29], [0x7, 0x9a, 0x164, 0x180, 0x228, 0x450, 0x600]⟩,
   ⟨[55, 70, 71, 73, 74, 56, 58, 59, 65, 53, 54, 66], [0x1e, 0xe1, 0x103, 0x248, 0x490, 0x600, 0x824, 0x900]⟩,
   ⟨[99, 89, 83, 98, 88, 87, 95, 97, 85, 79, 94, 77, 90], [0x1c, 0xc9, 0x132, 0x264, 0x603, 0x8a0, 0xa00, 0x1140, 0x1400]⟩,
   ⟨[116, 108, 118, 122, 124, 123, 102, 107, 101, 103, 106, 109, 120, 112, 115, 114], [0x226, 0x340, 0x501, 0xc82, 0x1038, 0x20c8, 0x2414, 0x3003, 0x4005, 0x5000, 0x8810, 0xa000]⟩,
   ⟨[75, 50], [0x3]⟩,
   ⟨[76, 51], [0x3]⟩,
   ⟨[27, 2], [0x3]⟩,
   ⟨[28, 3], [0x3]⟩,
   ⟨[105, 80], [0x3]⟩,
   ⟨[82, 32], [0x3]⟩,
   ⟨[84, 34], [0x3]⟩,
   ⟨[110, 10], [0x3]⟩,
   ⟨[111, 86], [0x3]⟩,
   ⟨[63, 38], [0x3]⟩,
   ⟨[64, 14], [0x3]⟩,
   ⟨[40, 15], [0x3]⟩,
   ⟨[41, 16], [0x3]⟩,
   ⟨[117, 92], [0x3]⟩,
   ⟨[69, 44], [0x3]⟩,
   ⟨[96, 21], [0x3]⟩,
   ⟨[72, 22], [0x3]⟩,
   ⟨[48, 23], [0x3]⟩,
   ⟨[57, 5], [0x3]⟩,
   ⟨[93, 67], [0x3]⟩,
   ⟨[60, 30], [0x3]⟩]

theorem parts8_100_defended : PartsProofs parts8_100 :=
  ⟨defense240, defense304, defense377, defense395, defense412, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, split_pair, True.intro⟩

theorem endpoint8_100 : SixCube.LocalBook HasLine
    (BitboardDefense.marks sourceX8_100) (BitboardDefense.marks sourceO8_100) :=
  BitboardDefense.parts_book sourceX8_100 sourceO8_100
    parts8_100 parts8_100_defended (by decide +kernel)


end FiveCube.Counter81Collision
