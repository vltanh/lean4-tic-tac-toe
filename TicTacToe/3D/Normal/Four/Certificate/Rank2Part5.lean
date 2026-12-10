module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21_60000000000000 : Winning 31 0x21 0x60000000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))),
    (0xff0fffffffff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 52, 55] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_60000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_60000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_60000000000010,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_60000000000042),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_60000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_60000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_60000000001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_60000000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_70000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_e0000000000000,
     True.intro⟩

public theorem win_21_80000000000002 : Winning 31 0x21 0x80000000000002 :=
  nodePacked 21 2 false
    [(0x7b5e7bde7bde7bdc, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000020400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020400,
     True.intro⟩

public theorem win_21_80000000000004 : Winning 31 0x21 0x80000000000004 :=
  nodePacked 21 1 false
    [(0x7b0e7bdf7bde3b9a, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4040, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000020000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20400400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020000400,
     True.intro⟩

public theorem win_21_80000000000008 : Winning 31 0x21 0x80000000000008 :=
  nodePacked 21 1 false
    [(0x7b5e7bde7bde7bd6, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000002000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000002000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2400400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002000400,
     True.intro⟩

public theorem win_21_80000000000010 : Winning 31 0x21 0x80000000000010 :=
  nodePacked 21 1 false
    [(0x7f0e7bdf7bde7bce, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_428,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_424,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000420,
     True.intro⟩

public theorem win_21_80000000000040 : Winning 31 0x21 0x80000000000040 :=
  nodePacked 21 1 false
    [(0x7b5e7bde7bde3b9a, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x4004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000002400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000002400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000002400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000002400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000002400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_402400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000002400,
     True.intro⟩

public theorem win_21_80000000000080 : Winning 31 0x21 0x80000000000080 :=
  nodePacked 21 1 false
    [(0x7b5e7b5e7b5e7b5e, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 23, 26, 37, 39, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000600,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000600,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100600,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_700,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000600,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_608,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_e00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000600,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000600,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400600,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_604,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000600,
     True.intro⟩

public theorem win_21_80000000000100 : Winning 31 0x21 0x80000000000100 :=
  nodePacked 21 1 false
    [(0x7b0e7bdefbde70de, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xa00, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000420000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20420000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000420000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000420000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80420000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40420000000,
     True.intro⟩

public theorem win_21_80000000000200 : Winning 31 0x21 0x80000000000200 :=
  nodePacked 21 1 false
    [(0x7b5e7bde7bde70de, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x900, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000400002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20400002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400102000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000400002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400002008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000400002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80400002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400402000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400002004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40400002000,
     True.intro⟩

public theorem win_21_80000000000400 : Winning 31 0x21 0x80000000000400 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000002400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000600,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000420000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000400002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000200400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000402000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000200000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000001400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000500,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000410000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000400001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_3000000000000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000100400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000401000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000100000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000800400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000080400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000480,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000c00,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000480000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000400008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a000000000000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000408000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000400000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000400400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000040400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000440,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000440000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000400004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000404000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000400000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040000000400,
     True.intro⟩

public theorem win_21_80000000000800 : Winning 31 0x21 0x80000000000800 :=
  nodePacked 21 1 false
    [(0x7f0e7bdf7bde70de, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x300, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000200400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_220400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200400100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000200400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200400000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000200400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_280400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200400400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200400000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_240400000000,
     True.intro⟩

public theorem win_21_80000000001000 : Winning 31 0x21 0x80000000001000 :=
  nodePacked 21 1 false
    [(0x7b5e7bde7bde6bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000402000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20402000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_402100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000402000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_402000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000402000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80402000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_402400000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200c00),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40402000000,
     True.intro⟩

public theorem win_21_80000000002000 : Winning 31 0x21 0x80000000002000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdf7bde5bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000200000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20200000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000200000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000200000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80200000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200400400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40200000400,
     True.intro⟩

public theorem win_21_80000000004000 : Winning 31 0x21 0x80000000004000 :=
  nodePacked 3 1 false
    [(0xff7fffffffff0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [1, 2, 4, 6, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000004002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000004040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000004400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000004800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000005000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000000c000,
     True.intro⟩

public theorem win_21_80000000008000 : Winning 31 0x21 0x80000000008000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000002400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000600,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20420000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20400002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020000000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_220400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20402000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20200000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000001400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000500,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20410000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20400001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000020000000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20401000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000800400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000080400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000480,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000008400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000c00,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20480000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20400008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000020000000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20408000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20400000800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820000000400,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1000000440400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000400400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000040400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000400,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_100000a400000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000440,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20440000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20400004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000000400,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000009400000),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20404000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20400000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60000000400,
     True.intro⟩

public theorem win_21_80000000010000 : Winning 31 0x21 0x80000000010000 :=
  nodePacked 12 1 false
    [(0xff7fff7fff7e0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x8000804080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000011000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000010002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000010200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000010004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000010040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000010400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000018000,
     True.intro⟩

public theorem win_21_80000000020000 : Winning 31 0x21 0x80000000020000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdf7bdc7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_110400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000010400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_410400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000010400,
     True.intro⟩

public theorem win_21_80000000040000 : Winning 31 0x21 0x80000000040000 :=
  nodePacked 21 1 false
    [(0x7b0e7bdf7bda7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10400400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010000400,
     True.intro⟩

public theorem win_21_80000000080000 : Winning 31 0x21 0x80000000080000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xff7ffffffff72800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000080002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000080004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000080010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000080040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000080200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000080400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000081000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000088000,
     True.intro⟩

public theorem win_21_80000000100000 : Winning 31 0x21 0x80000000100000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdf7bce7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_418,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_414,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000410,
     True.intro⟩

public theorem win_21_80000000200000 : Winning 31 0x21 0x80000000200000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xff7fffbfffdf4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80004000200000,
     True.intro⟩

public theorem win_21_80000000400000 : Winning 31 0x21 0x80000000400000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0xff3fffbfff9f4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x40004000202800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000002000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000002001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000002000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000002000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000002000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000002000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000002000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000002008000,
     True.intro⟩

public theorem win_21_80000000800000 : Winning 31 0x21 0x80000000800000 :=
  nodePacked 21 1 false
    [(0x7f0e7b5f7b5e7b5e, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [7, 10, 15, 16, 26, 37, 39, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_700,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000500,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000500,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100500,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000500,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_508,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_d00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000500,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000500,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400500,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_504,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000500,
     True.intro⟩

public theorem win_21_80000001000000 : Winning 31 0x21 0x80000001000000 :=
  nodePacked 21 1 false
    [(0x7b0e7bdf7ade7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000410000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20410000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_410100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000410000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_410000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000410000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80410000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_410400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_410000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40410000000,
     True.intro⟩

public theorem win_21_80000002000000 : Winning 31 0x21 0x80000002000000 :=
  nodePacked 3 1 false
    [(0x200020000004080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0xfd7ffdfffdff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000002000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000002000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000002000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000002000040,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_80000002000202),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000002000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000002008000,
     True.intro⟩

public theorem win_21_80000004000000 : Winning 31 0x21 0x80000004000000 :=
  nodePacked 12 1 false
    [(0xff7fff7ffb7f0004, .force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.fork 15 10 14))))),
    (0x8000804080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000004001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000004000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000004000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000004000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000004000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000004000400,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_2000000004008004),
     True.intro⟩

public theorem win_21_80000008000000 : Winning 31 0x21 0x80000008000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xff7ffffff7ff0800, .force 15 10 (.force 13 14 (.force 4 8 (.force 9 1 (.fork 6 3 7))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000040000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000040001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000040000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000040000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000040000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000040000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000040000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000040008000,
     True.intro⟩

public theorem win_21_80000010000000 : Winning 31 0x21 0x80000010000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xff7fffbfefdf4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x4000202800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000080010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000081000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000080002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000080200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000080004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000080040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000080400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000088000,
     True.intro⟩

public theorem win_21_80000020000000 : Winning 31 0x21 0x80000020000000 :=
  nodePacked 21 1 false
    [(0x7b5e7bde5bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000100000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000100000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000100000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80100000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100400400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100000400,
     True.intro⟩

public theorem win_21_80000040000000 : Winning 31 0x21 0x80000040000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xff7fffffbfff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000040000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000040000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000040000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000040000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000040000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000040000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000040001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000040008000,
     True.intro⟩

public theorem win_21_80000080000000 : Winning 31 0x21 0x80000080000000 :=
  nodePacked 21 1 false
    [(0x7b0e7bde7bde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 37, 42, 47, 48, 52, 53, 54, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000010000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000800400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000000408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000010000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90000000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000400400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000000440,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000000404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000004400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50000000400,
     True.intro⟩

public theorem win_21_80000100000000 : Winning 31 0x21 0x80000100000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xff7fffbeffdf4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x4000202800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000100000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000100001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000100000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000100000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000100000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000100000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000100000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000100008000,
     True.intro⟩

public theorem win_21_80000200000000 : Winning 31 0x21 0x80000200000000 :=
  nodePacked 21 1 false
    [(0x7b5e7bdc7bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000080400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000080400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000080400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000080400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000080400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_480400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000080400,
     True.intro⟩

public theorem win_21_80000400000000 : Winning 31 0x21 0x80000400000000 :=
  nodePacked 4 1 false
    [(0x4, .force 12 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xff7fff7bff7f2800, .force 12 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14))))),
    (0x8000800000, .force 12 8 (.force 15 10 (.force 13 14 (.force 9 1 (.fork 6 3 7)))))]
    [1, 3, 6, 7, 8, 9, 10, 12, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23_2000010000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23_2000010000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23_2000010000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23_2000010000002000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23_2000010000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23_2000010000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23_2000010000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23_2000010000000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23_2000010000000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_23_2000010000008000,
     True.intro⟩

public theorem win_21_80000800000000 : Winning 31 0x21 0x80000800000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xff7ffff7ffff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000800000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000800000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000800000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000800000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000800000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000800000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000800001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80000800008000,
     True.intro⟩

public theorem win_21_80001000000000 : Winning 31 0x21 0x80001000000000 :=
  nodePacked 21 1 false
    [(0x7b5e7bce7bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000480,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000480,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100480,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000480,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_488,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000480,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000480,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400480,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_484,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000480,
     True.intro⟩

public theorem win_21_80002000000000 : Winning 31 0x21 0x80002000000000 :=
  nodePacked 12 1 false
    [(0x1004004200804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xff7eff9ffbdf4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 3, 4, 6, 8, 9, 10, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000002000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000002000001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_80000000400210),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000002000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000002000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000002000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000002000000400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_80000000400204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000002000008000,
     True.intro⟩

public theorem win_21_80004000000000 : Winning 31 0x21 0x80004000000000 :=
  nodePacked 21 1 false
    [(0x7b0e7b9f7bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000008400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000008400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_108400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000008400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000008400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000008400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_408400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000008400,
     True.intro⟩

public theorem win_21_80008000000000 : Winning 31 0x21 0x80008000000000 :=
  nodePacked 21 1 false
    [(0x7f0e7b5f7b5e7b5e, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x50000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [7, 10, 15, 16, 23, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_e00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000c00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000c00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100c00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_d00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000c00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c08,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000c00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000c00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400c00,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c04,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000c00,
     True.intro⟩

public theorem win_21_80010000000000 : Winning 31 0x21 0x80010000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xff7ffeffffff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80010000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80010000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80010000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80010000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80010000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80010000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80010000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80010000008000,
     True.intro⟩

public theorem win_21_80020000000000 : Winning 31 0x21 0x80020000000000 :=
  nodePacked 12 1 false
    [(0x804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x8000804080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xff7ffd7fff7f2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 2 14 (.fork 3 1 9)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000004000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000004000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000004000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000004000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000004000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000004000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000004000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000004000008000,
     True.intro⟩

public theorem win_21_80040000000000 : Winning 31 0x21 0x80040000000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.fork 15 10 14))))),
    (0xff7ffbbfffdf4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x4000202800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000040000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000040000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000040000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000040000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000040000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000040000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000040000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000040000008000,
     True.intro⟩

public theorem win_21_80080000000000 : Winning 31 0x21 0x80080000000000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0xf77ff7bff7df4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x800004008202800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000400000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000400000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000400000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000400000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000400000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000400000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000400000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000400000008000,
     True.intro⟩

public theorem win_21_80100000000000 : Winning 31 0x21 0x80100000000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xff7fefbfffdf4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x4000202800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000800000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000800001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000800000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000800000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000800000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000800000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000800000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000800008000,
     True.intro⟩

public theorem win_21_80200000000000 : Winning 31 0x21 0x80200000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x1000000040004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xef7fdfffbfff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80200000001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_80200000008004),
     True.intro⟩

public theorem win_21_80400000000000 : Winning 31 0x21 0x80400000000000 :=
  nodePacked 3 1 false
    [(0xff7fbfffffff4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80400000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80400000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80400000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80400000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80400000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80400000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80400000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_80400000008000,
     True.intro⟩

public theorem win_21_80800000000000 : Winning 31 0x21 0x80800000000000 :=
  nodePacked 12 1 false
    [(0xff7f7f7fff7f0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x8000804080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000800000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000800000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000800000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000800000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000800000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000800000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000800000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000800000008000,
     True.intro⟩

public theorem win_21_81000000000000 : Winning 31 0x21 0x81000000000000 :=
  nodePacked 12 1 false
    [(0x804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x8000804080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xff7eff7fff7f2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2001000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2001000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2001000000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2001000000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2001000000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2001000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2001000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2001000000008000,
     True.intro⟩

public theorem win_21_82000000000000 : Winning 31 0x21 0x82000000000000 :=
  nodePacked 21 1 false
    [(0x7b5c7bde7bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000040400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000040400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000040400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000040400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000040400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_440400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000040400,
     True.intro⟩

public theorem win_21_84000000000000 : Winning 31 0x21 0x84000000000000 :=
  nodePacked 21 1 false
    [(0x7b5a7bde7bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000408,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40400400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040000400,
     True.intro⟩

public theorem win_21_88000000000000 : Winning 31 0x21 0x88000000000000 :=
  nodePacked 63 1 false
    [(0x7f567bde7bde7bde, .force 15 10 (.force 31 47 (.force 21 42 (.force 26 16 (.fork 37 48 53))))),
    (0x100000000, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 21, 26, 31, 37, 42, 47, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000080_1000000a000000,
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_100000a400000),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000080_20000a000000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_2004210000_1005080000000),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000080_100000000a000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000080_4a000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000080_a000008,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_2004210000_5080008000),
     moveForcesPacked 21 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_100000a040000),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000080_2000a000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004000080_a000800,
     True.intro⟩

public theorem win_21_90000000000000 : Winning 31 0x21 0x90000000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xff0fffffffff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 53, 54] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_90000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_90000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_b0000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_d0000000000000,
     True.intro⟩

public theorem win_21_a0000000000000 : Winning 31 0x21 0xa0000000000000 :=
  nodePacked 3 1 false
    [(0xff0fffffffff4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 52, 54] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_44000000000210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a0000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a0000000000010,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_a0000000000042),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a0000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a0000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a0000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a0000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_b0000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_e0000000000000,
     True.intro⟩

public theorem win_21_c0000000000000 : Winning 31 0x21 0xc0000000000000 :=
  nodePacked 12 1 false
    [(0x4000600804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xff0fffbfff9f4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 3, 4, 6, 8, 9, 10, 13, 15, 52, 53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2200000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2200000000001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_a0000000000210),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2200000000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2200000000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2200000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2200000000000400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_a0000000000204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2200000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2202000000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2220000000000000,
     True.intro⟩

public theorem win_21_104000000000000 : Winning 31 0x21 0x104000000000000 :=
  nodePacked 21 1 false
    [(0x7ada7bdefbde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2040000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1040000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8040000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040040000000,
     True.intro⟩

public theorem win_21_108000000000000 : Winning 31 0x21 0x108000000000000 :=
  nodePacked 3 1 false
    [(0xfef7ffffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_108000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_108000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_108000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_108000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_108000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_108000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_108000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_108000000008000,
     True.intro⟩

public theorem win_21_140000000000000 : Winning 31 0x21 0x140000000000000 :=
  nodePacked 21 1 false
    [(0x7a9e7bde7bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4020040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000040100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1004000040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000040000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8004000040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4080040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000040400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000040000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4040040000000,
     True.intro⟩

public theorem win_21_180000000000000 : Winning 31 0x21 0x180000000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfe7fffffffff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_180000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_180000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_180000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_180000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_180000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_180000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_180000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_180000000008000,
     True.intro⟩

public theorem win_21_208000000000000 : Winning 31 0x21 0x208000000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xedb7ffffffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 54, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_208000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_248000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1208000000000000,
     True.intro⟩

public theorem win_21_240000000000000 : Winning 31 0x21 0x240000000000000 :=
  nodePacked 21 1 false
    [(0x69967bde7bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 51, 60, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2004000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4020000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1004000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8004000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4080000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000004004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000004004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4040000004000,
     True.intro⟩

public theorem win_21_280000000000000 : Winning 31 0x21 0x280000000000000 :=
  nodePacked 12 1 false
    [(0xfd7fff7fff7f0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x8000804080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 2 14 (.fork 3 1 9)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2040000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2040000000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2040000000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2040000000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2040000000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2040000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2040000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2040000000008000,
     True.intro⟩

public theorem win_21_400000000000002 : Winning 31 0x21 0x400000000000002 :=
  nodePacked 21 2 false
    [(0x7bde7bdf7bde7bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000020000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_5000000000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c000000000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000040000000020,
     True.intro⟩

public theorem win_21_400000000020000 : Winning 31 0x21 0x400000000020000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bdc7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000020000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_5000000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_c000000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000000014,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000040000000010,
     True.intro⟩

public theorem win_21_400000000040000 : Winning 31 0x21 0x400000000040000 :=
  nodePacked 21 1 false
    [(0x7bde7bdd7bda7bd6, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x280000008, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_5000000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c000000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000080010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000010400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000010000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000040010000000,
     True.intro⟩

end TicTacToe.Qubic
