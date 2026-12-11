module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21_28000000000 : Winning 31 0x21 0x28000000000 :=
  nodePacked 12 1 false
    [(0xff7ffd7fff7f0004, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x80000000804080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204000000004,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2d_204000000042),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_204000008000,
     True.intro⟩

public theorem win_21_40000010000 : Winning 31 0x21 0x40000010000 :=
  nodePacked 1 2 false
    [(0x4080, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0xfffffbfffffe0000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [2, 3, 4, 6, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_40000010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_40000010008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_40000010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_40000010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_40000010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_40000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_40000010800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_40000011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_40000012000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_23_40000018000,
     True.intro⟩

public theorem win_21_40100000000 : Winning 31 0x21 0x40100000000 :=
  nodePacked 37 1 false
    []
    [1, 4, 2, 8, 3, 12, 6, 9, 7, 13, 10, 11, 14, 15, 16, 17, 20, 18, 24, 19, 28, 21, 22, 25, 23, 29, 26, 27, 30, 31, 33, 36, 34, 40, 35, 44, 38, 41, 39, 45, 43, 46, 47, 48, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000000800020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000800020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000020800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000020800000,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000002800004),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000000002800004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000802000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000000802000,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800204),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800204),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_a000000000800004),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000200000800004),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000200000800004),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000020000800004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000900000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000000800010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000800010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000010800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000001800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000001800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000800001,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000801000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000000801000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000800100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000000800100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_9000000000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000100000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000100000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000010000800000,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800084),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800084),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000008800004),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000000008800004),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000000808004),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000000000808004),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800804),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800804),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000800000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000800000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000080000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000c00000,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800044),
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800044),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000040800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000040800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000004800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000004800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000800004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000804000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000000000800400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000000000800400,
     moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_c000000000800004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000a_8000400000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000400000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000a_8000040000800000,
     True.intro⟩

public theorem win_21_40400000000 : Winning 31 0x21 0x40400000000 :=
  nodePacked 38 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 35, 36, 37, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c00800,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c00080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c08000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c00002,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c00020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c02000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c00004,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200248_c01400),
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c00040,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c04000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c00001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c00100,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c00010,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c01000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_800c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_80000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_8000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_800000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_200c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_20000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_2000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_200000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_400c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_40000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_4000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_400000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_100c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_10000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_1000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_100000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c80000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_8c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_80c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c20000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_2c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_20c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c40000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_4c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_40c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_c10000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_1c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_d00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_10c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_8000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_800000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_80000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_8000000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_2000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_200000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_20000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_2000000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_4000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_400000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_40000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_4000000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_1000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_100000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_10000000c00000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200208_1000000000c00000,
     True.intro⟩

public theorem win_21_40800000000 : Winning 31 0x21 0x40800000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0xfffffbf7ffff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40800000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40800000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40800000010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104b_20100000224)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40800000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40800000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40800001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40800008000,
     True.intro⟩

public theorem win_21_44000000000 : Winning 31 0x21 0x44000000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.fork 15 10 14))))),
    (0x800000002004080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xf7ffbbbbfdff2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_60000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_60000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_60000000002,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_104b_2200224)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_60000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_60000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_60000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_60000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_70000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_e0000000000,
     True.intro⟩

public theorem win_21_80000010000 : Winning 31 0x21 0x80000010000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xfffff7fffffe2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000011000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000010002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000010200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000010004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000010040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000010400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400000018000,
     True.intro⟩

public theorem win_21_80100000000 : Winning 31 0x21 0x80100000000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xfffff7feffff2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400100000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400100001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400100000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400100000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400100000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400100000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400100000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_400100008000,
     True.intro⟩

public theorem win_21_80400000000 : Winning 31 0x21 0x80400000000 :=
  nodePacked 21 1 false
    [(0x7bde73dafbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2080800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80820000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80800000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1080800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80800000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8080800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80880000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80800000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80800000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80840000000000,
     True.intro⟩

public theorem win_21_80800000000 : Winning 31 0x21 0x80800000000 :=
  nodePacked 21 1 false
    [(0x7bde73577bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 39, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000808000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_828000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_808000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000808000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_808000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_808800000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000808000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_888000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_808000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_808000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_848000000000,
     True.intro⟩

public theorem win_21_84000000000 : Winning 31 0x21 0x84000000000 :=
  nodePacked 21 1 false
    [(0x7bde739f7bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2008800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8820000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8800000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1008800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8800000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8008800000000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8880000000004),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8800000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8800000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8840000000000,
     True.intro⟩

public theorem win_21_90000000000 : Winning 31 0x21 0x90000000000 :=
  nodePacked 21 1 false
    [(0x7fde72defb5e7bd6, .force 42 63 (.force 15 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x100800008, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800080100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000800080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800080000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000800080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800080400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800080000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_840080000000,
     True.intro⟩

public theorem win_21_a0000000000 : Winning 31 0x21 0xa0000000000 :=
  nodePacked 42 1 false
    [(0x7ede71defb5e73d6, .force 15 10 (.force 21 63 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x100000000000800, .force 15 10 (.force 21 63 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))]
    [3, 10, 15, 16, 21, 23, 26, 32, 37, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_c00008,
     moveForcesPacked 21 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1000000440400),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_c08000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_100c00000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_40000c00000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_80000c00000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_2000c00000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_c10000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_4c00000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_80c00000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_1000000c00000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_400000000c00000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200401_8000000000c00000,
     True.intro⟩

public theorem win_21_100800000000 : Winning 31 0x21 0x100800000000 :=
  nodePacked 21 1 false
    [(0x7fde6996fbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 38, 41, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000008008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000008008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8008000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8008008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8008008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000008008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8008400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8008000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_48008000000,
     True.intro⟩

public theorem win_21_108000000000 : Winning 31 0x21 0x108000000000 :=
  nodePacked 21 1 false
    [(0x7fde6b5efbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000808000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20808000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_808100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000808000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_808000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000808000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80808000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_808400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_808000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40808000000,
     True.intro⟩

public theorem win_21_180000000000 : Winning 31 0x21 0x180000000000 :=
  nodePacked 21 1 false
    [(0x7bde63df7bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800008100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000800008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800008000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000800008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_880008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800008400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800008000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_840008000000,
     True.intro⟩

public theorem win_21_800400000000 : Winning 31 0x21 0x800400000000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800a0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80082000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80280000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80280000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80081000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000080080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80180000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80180000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90080000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000080,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008021_1000008210400)),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008021_100000a010400)),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000080080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80880000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80880000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_880080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800c0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80084000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80480000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_84080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80480000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_480080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c0080000000,
     True.intro⟩

public theorem win_21_800800000000 : Winning 31 0x21 0x800800000000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80028000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000a000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88000002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_288000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80208000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80018000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_80009000004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88000001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000080008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_188000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80108000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80088000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000008,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_80008008004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88080000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_88000008004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000080008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_888000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80808000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_880008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80048000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000c000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_88000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_488000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_84008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80408000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_480008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c0008000000,
     True.intro⟩

public theorem win_21_804000000000 : Winning 31 0x21 0x804000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffff7fbfffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_804000001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_804000008004),
     True.intro⟩

public theorem win_21_1000000010000 : Winning 31 0x21 0x1000000010000 :=
  nodePacked 3 1 false
    [(0xfffefffffffe0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000000018000,
     True.intro⟩

public theorem win_21_1000100000000 : Winning 31 0x21 0x1000100000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffefffeffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000100008000,
     True.intro⟩

public theorem win_21_1000400000000 : Winning 31 0x21 0x1000400000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2004004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffeffdbfbff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000400008000,
     True.intro⟩

public theorem win_21_1000800000000 : Winning 31 0x21 0x1000800000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffefff7ffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1000800008000,
     True.intro⟩

public theorem win_21_1004000000000 : Winning 31 0x21 0x1004000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffeffbfffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1004000008000,
     True.intro⟩

public theorem win_21_2000000010000 : Winning 31 0x21 0x2000000010000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffdffdffdfe4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2002002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000018000,
     True.intro⟩

public theorem win_21_2000100000000 : Winning 31 0x21 0x2000100000000 :=
  nodePacked 21 1 false
    [(0x59dc7bde7bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 57, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_900040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000800040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000800040,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_81000080200000),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_8000000000800044),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000800040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c00040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800044,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_804040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800440,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000800040,
     True.intro⟩

public theorem win_21_2000400000000 : Winning 31 0x21 0x2000400000000 :=
  nodePacked 21 1 false
    [(0x5ddc7bdafbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x2200000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80140000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80440000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080040000,
     True.intro⟩

public theorem win_21_2000800000000 : Winning 31 0x21 0x2000800000000 :=
  nodePacked 21 1 false
    [(0x5ddc7bd6fbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x2200000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8140000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8040008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8440000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8040004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008040000,
     True.intro⟩

public theorem win_21_2004000000000 : Winning 31 0x21 0x2004000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))),
    (0xfff5ff9ffdff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x8002002002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2004000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2004000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2004000000010,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_249_2000004001400),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2004000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2004000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2004000008000,
     True.intro⟩

public theorem win_21_2010000000000 : Winning 31 0x21 0x2010000000000 :=
  nodePacked 21 1 false
    [(0x5ddc7adefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x2200000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000080000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20080000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80100040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000080000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000048,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000080000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80080000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80400040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000044,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40080000040,
     True.intro⟩

public theorem win_21_2020000000000 : Winning 31 0x21 0x2020000000000 :=
  nodePacked 21 1 false
    [(0x59dc79defbde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x2200000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000008040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000008040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_108040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000008040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8048,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000008040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000008040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_408040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8044,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000008040,
     True.intro⟩

public theorem win_21_2100000000000 : Winning 31 0x21 0x2100000000000 :=
  nodePacked 21 1 false
    [(0x5ddc6bdefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x2200000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000008000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20008000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8100040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000008000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000048,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000008000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80008000040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8400040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000044,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40008000040,
     True.intro⟩

public theorem win_21_8000000010000 : Winning 31 0x21 0x8000000010000 :=
  nodePacked 3 1 false
    [(0xfff7fffffffe0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000010040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000018000,
     True.intro⟩

public theorem win_21_8000100000000 : Winning 31 0x21 0x8000100000000 :=
  nodePacked 3 1 false
    [(0xfff7fffeffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000100000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000100000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000100000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000100000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000100001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000100008000,
     True.intro⟩

public theorem win_21_8000400000000 : Winning 31 0x21 0x8000400000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x8008004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfff7ff7bf7ff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000400000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000400000004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_1000001004200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000400000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000400000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000400000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000400001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000400008000,
     True.intro⟩

public theorem win_21_8000800000000 : Winning 31 0x21 0x8000800000000 :=
  nodePacked 3 1 false
    [(0xfff7fff7ffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000800000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000800000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000800000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000800000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000800000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000800000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000800001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000800008000,
     True.intro⟩

public theorem win_21_8004000000000 : Winning 31 0x21 0x8004000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfff7ffbffdff0100, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8004000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8004000000004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_1000004004200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8004000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8004000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8004000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8004002000000,
     True.intro⟩

public theorem win_21_8010000000000 : Winning 31 0x21 0x8010000000000 :=
  nodePacked 21 1 false
    [(0x7bd67adefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000004080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_24080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4080100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000004080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4080000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000004080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_84080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4080400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4080000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_44080000000,
     True.intro⟩

public theorem win_21_8020000000000 : Winning 31 0x21 0x8020000000000 :=
  nodePacked 21 1 false
    [(0x735679defbde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0xc80000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000004000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_24000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000108000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000004000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000008008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000004000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_84000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000408000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000008004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_44000008000,
     True.intro⟩

public theorem win_21_8100000000000 : Winning 31 0x21 0x8100000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfff7efffffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8100000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8100000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8100000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8100000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8100000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8100000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8100000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8100000008000,
     True.intro⟩

public theorem win_21_400000000000004 : Winning 31 0x21 0x400000000000004 :=
  nodePacked 21 1 false
    [(0x7bde7bdefbde3b9a, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [6, 10, 14, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000020002000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_6000000020000004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000200020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000020000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000020400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040020000000,
     True.intro⟩

public theorem win_21_400000000000008 : Winning 31 0x21 0x400000000000008 :=
  nodePacked 21 1 false
    [(0x7bde7bdd7bda7bd6, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x280040000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000002000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020002000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000002000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000002000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000002000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080002000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000002400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000002000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040002000000,
     True.intro⟩

public theorem win_21_400000000000040 : Winning 31 0x21 0x400000000000040 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bde3b9a, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [2, 10, 14, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000020002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000200000002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000000002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000002008,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200421_400040000008040),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000402000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040000002000,
     True.intro⟩

public theorem win_21_400000000000080 : Winning 31 0x21 0x400000000000080 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bde7b5e, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000000000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000000208,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000000000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000400200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000000204,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040000000200,
     True.intro⟩

public theorem win_21_400000000000400 : Winning 31 0x21 0x400000000000400 :=
  nodePacked 21 1 false
    []
    [1, 4, 2, 8, 3, 12, 6, 9, 7, 13, 11, 14, 15, 16, 17, 20, 18, 24, 19, 28, 22, 25, 23, 29, 26, 27, 30, 31, 32, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 47, 48, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000020,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_6000000020000004),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_6000000020000004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000002000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000002000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000200000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000200000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000020000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000001000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000001000000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_6000000000001004),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_6000000000001004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000100,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_401040000000400),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000100000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000100000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000010000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_e000000000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000800000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000800000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000080000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000004000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000004000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000400000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000400000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000040000000000,
     True.intro⟩

public theorem win_21_400000000000800 : Winning 31 0x21 0x400000000000800 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bde70de, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [8, 9, 10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000200020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000200000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000200000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000220000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000200000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_5000200000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000200000000008,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200421_400040000008800),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000280000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000200000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000200000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000240000000000,
     True.intro⟩

public theorem win_21_400000000008000 : Winning 31 0x21 0x400000000008000 :=
  nodePacked 3 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000009000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000000c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000028000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000088000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000108000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_400000000208004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000000808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000001008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000002008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_400000004008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000010008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000020008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000040008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000100008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000200008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000400008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000800008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400001000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400004000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400010000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_400020000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400040000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400080000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400100000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400200000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400400000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400800000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_401000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_402000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_404000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_408000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_410000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_440000000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_480000000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_500000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_600000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c00000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1400000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2400000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4400000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8400000000008000,
     True.intro⟩

public theorem win_21_400000000010000 : Winning 31 0x21 0x400000000010000 :=
  nodePacked 21 1 false
    []
    [1, 4, 2, 8, 3, 12, 6, 9, 7, 13, 10, 11, 14, 15, 17, 20, 18, 24, 19, 28, 22, 25, 23, 29, 26, 27, 30, 31, 32, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 47, 48, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000020100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000002100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000002100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000102000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000200000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000200000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000001100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000001100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000101000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000101000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000100000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000100000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000010000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000900000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000080100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000008100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000108000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000800000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000800000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000500000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100040,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000004100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000004100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000104000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100400,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040000100000,
     True.intro⟩

public theorem win_21_400000000080000 : Winning 31 0x21 0x400000000080000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bd67bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000001000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020001000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000001100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000001000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000001000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000001000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080001000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000001400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000001000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040001000000,
     True.intro⟩

public theorem win_21_400000000400000 : Winning 31 0x21 0x400000000400000 :=
  nodePacked 21 1 false
    [(0x3bde7bdf7b9e7bda, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x4000000080000004, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_6000000000001004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000101000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000000001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000001008,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200421_400040000408000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000401000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000001004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040000001000,
     True.intro⟩

public theorem win_21_400000000800000 : Winning 31 0x21 0x400000000800000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7b5e7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000000000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000000108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000000000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000400100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040000000100,
     True.intro⟩

public theorem win_21_400000004000000 : Winning 31 0x21 0x400000004000000 :=
  nodePacked 3 1 false
    [(0xfbfeffdffbff4080, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x1002000000100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x2800, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000004000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000004000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000004000010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_200000002000220),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000004000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400000004000400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_200000002008200),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_400000004008004),
     True.intro⟩

public theorem win_21_400000008000000 : Winning 31 0x21 0x400000008000000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf73de7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000120000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000100000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_5000100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000100000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c000100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000180000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000100000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000100000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000140000000000,
     True.intro⟩

public theorem win_21_400000080000000 : Winning 31 0x21 0x400000080000000 :=
  nodePacked 21 1 false
    [(0x7bde7bde7bde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000010000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000030000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000010000100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000010000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000010000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000010000000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000010000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000090000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000010000400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000010000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000050000000000,
     True.intro⟩

public theorem win_21_400000100000000 : Winning 31 0x21 0x400000100000000 :=
  nodePacked 21 1 false
    [(0x7bde7bde7bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000900000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000010000800000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2004008020_401000080200000),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_c000000000800004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000c00000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000800004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040000800000,
     True.intro⟩

public theorem win_21_400000200000000 : Winning 31 0x21 0x400000200000000 :=
  nodePacked 21 1 false
    [(0x7bde7bdcfbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000020000000080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_5000000000000080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000000088,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c000000000000080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000400080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000000084,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000040000000080,
     True.intro⟩

public theorem win_21_400000400000000 : Winning 31 0x21 0x400000400000000 :=
  nodePacked 21 1 false
    [(0x7bde7bdafbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000080100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000080000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000080400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040080000000,
     True.intro⟩

public theorem win_21_400000800000000 : Winning 31 0x21 0x400000800000000 :=
  nodePacked 21 1 false
    [(0x7bde7bd77bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000008100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000008000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000008400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000008000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040008000000,
     True.intro⟩

public theorem win_21_400002000000000 : Winning 31 0x21 0x400002000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x1000004000100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0xfbfeffdffbff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400002000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400002000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400002000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400002000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400002000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400002000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400002000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400002000008000,
     True.intro⟩

public theorem win_21_400004000000000 : Winning 31 0x21 0x400004000000000 :=
  nodePacked 21 1 false
    [(0x7bda7b9efbde3bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x4000100004000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000008008,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200421_400044000008000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040000008000,
     True.intro⟩

public theorem win_21_400008000000000 : Winning 31 0x21 0x400008000000000 :=
  nodePacked 21 1 false
    [(0x7bde7b5f7bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000100800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000000000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000000808,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000000000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000400800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000000804,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040000000800,
     True.intro⟩

public theorem win_21_400040000000000 : Winning 31 0x21 0x400040000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0xfbfffbffffff2800, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400040000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400040000000004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_200000002004200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400040000000040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_200000002000220),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400040000000400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_200000002008200),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_400040000008000,
     True.intro⟩

public theorem win_21_400080000000000 : Winning 31 0x21 0x400080000000000 :=
  nodePacked 21 1 false
    [(0x7bde70df7bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x30080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000820000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000800000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_5000800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000800000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c000800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000880000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000800000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000800000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000840000000000,
     True.intro⟩

public theorem win_21_400800000000000 : Winning 31 0x21 0x400800000000000 :=
  nodePacked 21 1 false
    []
    [1, 4, 2, 8, 3, 12, 6, 9, 7, 13, 10, 11, 14, 15, 16, 17, 20, 18, 24, 19, 28, 22, 25, 23, 29, 26, 27, 30, 31, 32, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 48, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080002000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080002000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000080000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000280000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000280000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000a0000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080001000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080001000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000080000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000180000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000180000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000090000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080008000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080008000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000080000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000880000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000880000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000040,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080004000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080004000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080000000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000400,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000c0000000000,
     True.intro⟩

end TicTacToe.Qubic
