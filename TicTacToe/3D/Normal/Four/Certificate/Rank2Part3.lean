module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21_4000000004000 : Winning 31 0x21 0x4000000004000 :=
  nodePacked 21 1 false
    [(0x7bda7b9e7bde3bde, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 38, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000200040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200040008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000200040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_240040000000,
     True.intro⟩

public theorem win_21_4000000008000 : Winning 31 0x21 0x4000000008000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20060000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20042000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40220000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20240000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20050000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20041000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000020040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40120000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20140000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120040000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1010040400000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200c0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20048000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000020040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40820000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20840000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20044000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020040000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40420000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_24040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20440000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60040000000,
     True.intro⟩

public theorem win_21_4000000010000 : Winning 31 0x21 0x4000000010000 :=
  nodePacked 12 1 false
    [(0xfffbfffffffe0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000011000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000010002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000010200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000010004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000010040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000010400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000018000,
     True.intro⟩

public theorem win_21_4000000020000 : Winning 31 0x21 0x4000000020000 :=
  nodePacked 21 1 false
    [(0x7bda7bdf7bdc7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40110000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040010000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1830000000000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040010000,
     True.intro⟩

public theorem win_21_4000000040000 : Winning 31 0x21 0x4000000040000 :=
  nodePacked 21 1 false
    [(0x7bda7bdb7bda7bda, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [2, 10, 15, 16, 26, 34, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_70000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000050000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20050000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000050000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_d0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000050000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80050000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40050000000,
     True.intro⟩

public theorem win_21_4000000080000 : Winning 31 0x21 0x4000000080000 :=
  nodePacked 21 1 false
    [(0x7bda7bdefbd67bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000041000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20041000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_41100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000041000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_41000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000041000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80041000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_41400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_41000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40041000000,
     True.intro⟩

public theorem win_21_4000000100000 : Winning 31 0x21 0x4000000100000 :=
  nodePacked 21 1 false
    [(0x7bda7bdf7bce7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40400010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040000010,
     True.intro⟩

public theorem win_21_4000000200000 : Winning 31 0x21 0x4000000200000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xfffbffffffdf2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000200200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000000208000,
     True.intro⟩

public theorem win_21_4000000400000 : Winning 31 0x21 0x4000000400000 :=
  nodePacked 21 1 false
    [(0x7bda7bdefb9e7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40101000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40001008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40401000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40001004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040001000,
     True.intro⟩

public theorem win_21_4000000800000 : Winning 31 0x21 0x4000000800000 :=
  nodePacked 21 1 false
    [(0x7bda7bdf7b5e7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40400100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040000100,
     True.intro⟩

public theorem win_21_4000001000000 : Winning 31 0x21 0x4000001000000 :=
  nodePacked 21 1 false
    [(0x7bda7bdf7ade7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1010000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8010000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10080040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040040000000,
     True.intro⟩

public theorem win_21_4000002000000 : Winning 31 0x21 0x4000002000000 :=
  nodePacked 21 1 false
    [(0x7bda7bdef9de7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2001000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1001000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8001000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1080040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1040040000000,
     True.intro⟩

public theorem win_21_4000004000000 : Winning 31 0x21 0x4000004000000 :=
  nodePacked 3 1 false
    [(0xfffbffbbfbfb0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0x400040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [1, 2, 4, 6, 9, 10, 11, 12, 13, 14, 15, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4004004000000,
     True.intro⟩

public theorem win_21_4000008000000 : Winning 31 0x21 0x4000008000000 :=
  nodePacked 21 1 false
    [(0x7bda7bdef3de7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40120000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40100000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1040100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40100000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8040100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40180000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40100000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40100000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40140000000000,
     True.intro⟩

public theorem win_21_4000010000000 : Winning 31 0x21 0x4000010000000 :=
  nodePacked 21 1 false
    [(0x7bda7bdeebde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000001040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000001040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_41040000000,
     True.intro⟩

public theorem win_21_4000020000000 : Winning 31 0x21 0x4000020000000 :=
  nodePacked 21 1 false
    [(0x7bda7bdf5bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000140000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20140000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000140000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000140000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80140000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40140000000,
     True.intro⟩

public theorem win_21_4000040000000 : Winning 31 0x21 0x4000040000000 :=
  nodePacked 21 1 false
    [(0x7bda7bdebbde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000100040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000100040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140040000000,
     True.intro⟩

public theorem win_21_4000080000000 : Winning 31 0x21 0x4000080000000 :=
  nodePacked 21 1 false
    [(0x7bda7bde7bde7bde, .force 37 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400000000000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010040000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1010040400000),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000010040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000010040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10040000004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_8004000080000400),
     True.intro⟩

public theorem win_21_4000100000000 : Winning 31 0x21 0x4000100000000 :=
  nodePacked 12 1 false
    [(0xfffbfffeffff0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000100000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000100001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000100000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000100000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000100000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000100000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000100000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100000100008000,
     True.intro⟩

public theorem win_21_4000200000000 : Winning 31 0x21 0x4000200000000 :=
  nodePacked 21 1 false
    [(0x7bda7bdcfbde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40180000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40480000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040080000,
     True.intro⟩

public theorem win_21_4000400000000 : Winning 31 0x21 0x4000400000000 :=
  nodePacked 21 1 false
    [(0x7bda7bdafbda7bda, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [2, 10, 15, 16, 18, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_e0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000c0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200c0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c0100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_d0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000000c0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c0000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000c0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800c0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c0400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c0000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400c0000000,
     True.intro⟩

public theorem win_21_4000800000000 : Winning 31 0x21 0x4000800000000 :=
  nodePacked 21 1 false
    [(0x7fd07bd77bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0xa000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000048000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20048000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_48100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000048000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_48000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000048000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80048000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_48400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_48000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40048000000,
     True.intro⟩

public theorem win_21_4001000000000 : Winning 31 0x21 0x4001000000000 :=
  nodePacked 21 1 false
    [(0x7bda7bcefbde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000088,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40400080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000084,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040000080,
     True.intro⟩

public theorem win_21_4002000000000 : Winning 31 0x21 0x4002000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x1004004004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffaff9ffbff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4002000008000,
     True.intro⟩

public theorem win_21_4004000000000 : Winning 31 0x21 0x4004000000000 :=
  nodePacked 21 1 false
    [(0x7bda7b9efbde3bde, .force 37 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 14, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_801000002000400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200040008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40108000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40408000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040008000,
     True.intro⟩

public theorem win_21_4008000000000 : Winning 31 0x21 0x4008000000000 :=
  nodePacked 12 1 false
    [(0x8000008000804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xfff3ff7ff7ff4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100200000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100200000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100200000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100200000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100200000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100200000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100200000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100200000008000,
     True.intro⟩

public theorem win_21_4010000000000 : Winning 31 0x21 0x4010000000000 :=
  nodePacked 21 1 false
    [(0x7bda7adefbde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40020080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000080100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1040000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000080000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8040000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40080080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000080400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000080000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40040080000000,
     True.intro⟩

public theorem win_21_4020000000000 : Winning 31 0x21 0x4020000000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x200000002004080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xfdfbfdfffdff2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100004000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100004000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100004000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100004000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100004000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100004000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100004000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100004000008000,
     True.intro⟩

public theorem win_21_4040000000000 : Winning 31 0x21 0x4040000000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.fork 15 10 14))))),
    (0xfffbfbffffff4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100040000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100040000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100040000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100040000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100040000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100040000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100040000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100040000008000,
     True.intro⟩

public theorem win_21_4080000000000 : Winning 31 0x21 0x4080000000000 :=
  nodePacked 21 1 false
    [(0x7bd073df7bde7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x40a000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2040800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40820000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40800000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1040800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40800000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8040800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40880000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40800000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40800000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40840000000000,
     True.intro⟩

public theorem win_21_4100000000000 : Winning 31 0x21 0x4100000000000 :=
  nodePacked 21 1 false
    [(0x7fda6b9efbde3bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x4100004000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000008040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8040100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000008040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8040000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000008040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8040400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_48040000000,
     True.intro⟩

public theorem win_21_4200000000000 : Winning 31 0x21 0x4200000000000 :=
  nodePacked 12 1 false
    [(0xfffbdfffffff0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100008000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100008000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100008000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100008000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100008000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100008000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100008000000400,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_100008000008004),
     True.intro⟩

public theorem win_21_4400000000000 : Winning 31 0x21 0x4400000000000 :=
  nodePacked 12 1 false
    [(0xfffbbfffffff0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100080000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100080000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100080000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100080000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100080000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100080000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100080000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100080000008000,
     True.intro⟩

public theorem win_21_4800000000000 : Winning 31 0x21 0x4800000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0xfffb7ffbfffb4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400042800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4800000008000,
     True.intro⟩

public theorem win_21_5000000000000 : Winning 31 0x21 0x5000000000000 :=
  nodePacked 3 1 false
    [(0xfff0fffbfffb0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400042800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_5000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_7000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_d000000000000,
     True.intro⟩

public theorem win_21_6000000000000 : Winning 31 0x21 0x6000000000000 :=
  nodePacked 21 1 false
    [(0x7bd07bde7bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 51, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40140000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040040000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_6002000000400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40440000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_44040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040040000,
     True.intro⟩

public theorem win_21_8000000000002 : Winning 31 0x21 0x8000000000002 :=
  nodePacked 21 2 false
    [(0x7bd67bdefbde7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000004020000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_8002000000402),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000004020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80004020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4420000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4020004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_8008000000000402),
     True.intro⟩

public theorem win_21_8000000000010 : Winning 31 0x21 0x8000000000010 :=
  nodePacked 21 1 false
    [(0x7bd67bdefbde7bce, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000004000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000004000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80004000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4400020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40004000020,
     True.intro⟩

public theorem win_21_8000000020000 : Winning 31 0x21 0x8000000020000 :=
  nodePacked 3 1 false
    [(0xfff7fffffffd0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000020004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_1000000040280),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000020040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000020200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000020400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000028000,
     True.intro⟩

public theorem win_21_8000000040000 : Winning 31 0x21 0x8000000040000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x8008004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfff7ff7ff7fb2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000040002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000040004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000040010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000040040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000040200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000040400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000041000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000048000,
     True.intro⟩

public theorem win_21_8000000100000 : Winning 31 0x21 0x8000000100000 :=
  nodePacked 21 1 false
    [(0x7bd67bdf7bce7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000004000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000004000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80004000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4400010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40004000010,
     True.intro⟩

public theorem win_21_8000000200000 : Winning 31 0x21 0x8000000200000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfff7ffffffdf0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8000000208000,
     True.intro⟩

public theorem win_21_8000001000000 : Winning 31 0x21 0x8000001000000 :=
  nodePacked 21 1 false
    [(0x7bd67bdf7ade7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000004010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_24010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000004010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000004010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_84010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4010400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4010000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_44010000000,
     True.intro⟩

public theorem win_21_c000000000000 : Winning 31 0x21 0xc000000000000 :=
  nodePacked 3 1 false
    [(0xfff0fffbfffb0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400042800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_c000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_d000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_e000000000000,
     True.intro⟩

public theorem win_21_14000000000000 : Winning 31 0x21 0x14000000000000 :=
  nodePacked 21 1 false
    [(0x7bca7bde7bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000048,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40400040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000044,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040000040,
     True.intro⟩

public theorem win_21_20000000000002 : Winning 31 0x21 0x20000000000002 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200820),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20204,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_224,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000020004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_34,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20104,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_124,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000020004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a4,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20084,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2c,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_20004000000402),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20804,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_824,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000020004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_64,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20044,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1008000000900),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20404,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_424,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400000020004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_8020000000000402),
     True.intro⟩

public theorem win_21_20000000000004 : Winning 31 0x21 0x20000000000004 :=
  nodePacked 21 1 false
    []
    [1, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000204,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20200000000004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1001000200800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000020000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20100000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20800004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000084,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000c,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000804,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000080000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20800000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20400004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_24000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000044,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000404,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000040000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000020000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20400000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020000004,
     True.intro⟩

public theorem win_21_20000000000008 : Winning 31 0x21 0x20000000000008 :=
  nodePacked 21 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200820),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_20000000000488),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1001000200800),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_202000000004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_20000000001408),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200840),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200002000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000202800),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1104000000800),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000020200800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000014,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_20000000400408),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000001004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000002000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_102000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1002000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100002000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10002000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2800004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_20000200000408),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1004100000800),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000220800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000084,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000c,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_20004000000408),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000804,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2080000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000002000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_802000000004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000400200800),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200804),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1004000010800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002000004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1020000200800),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200a00),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000044,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000404,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1010000200800),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200900),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000002000004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000001200800),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200c00),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400002000004,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_8020000000000408),
     True.intro⟩

public theorem win_21_20000000000040 : Winning 31 0x21 0x20000000000040 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2204,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000020000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000002004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2200000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200002004,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200421_20000000008a00),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1000000400810),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_3004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2104,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000010000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000002004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2100000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_802004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2084,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200c,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2804,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000080000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000002004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2800000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_402004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2044,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2404,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000040000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000002004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2400000000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400000002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000002004,
     True.intro⟩

public theorem win_21_20000000000080 : Winning 31 0x21 0x20000000000080 :=
  nodePacked 12 1 false
    [(0xffdfffffffff4000, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 2, 3, 4, 6, 8, 9, 10, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000002010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000002100,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_40000000008280),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000002002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000002200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000002004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000002040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000002400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000006000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_40000000000284),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000a000,
     True.intro⟩

public theorem win_21_20000000000400 : Winning 31 0x21 0x20000000000400 :=
  nodePacked 3 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000000404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000000410,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_20000000000442),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000000480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000000500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000000600,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26b_20000000003c04))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000002400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000004400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000020400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000040400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000080400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000100400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000400400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000800400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000001000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000002000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000008000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000010000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000020000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000040000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000200000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000400000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000800000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20001000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20002000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20004000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20008000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20010000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20020000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20040000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20080000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20100000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20200000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20400000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20800000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_22000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_28000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_30000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_60000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a0000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_120000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_220000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_820000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1020000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2020000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4020000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8020000000000400,
     True.intro⟩

public theorem win_21_20000000000800 : Winning 31 0x21 0x20000000000800 :=
  nodePacked 12 1 false
    [(0xffdfffffffff0004, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 7, 8, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000004010,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104b_4000000000a204)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000004002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000004200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000006000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000004004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000004040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000004400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000004800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_2000000000c000,
     True.intro⟩

public theorem win_21_20000000008000 : Winning 31 0x21 0x20000000008000 :=
  nodePacked 3 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000008800,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10b1_20000000008148)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2000000000c000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000018000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000000028004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000048000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000000088004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000000108004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000408000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000000808004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000001008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000002008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000004008004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000008008004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000010008004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000020008004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000040008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000080008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000100008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000200008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000400008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000800008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20001000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20004000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20008000008004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20010000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20020000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20040000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20080000008004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20100000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20200000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20400000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20800000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_22000000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_24000000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_28000000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_30000000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_60000000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_a0000000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_120000000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_220000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_420000000008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_820000000008004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_1020000000008004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_2020000000008004),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_4020000000008004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8020000000008000,
     True.intro⟩

public theorem win_21_20000000010000 : Winning 31 0x21 0x20000000010000 :=
  nodePacked 3 1 false
    [(0xffdffffffffe4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000010002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000010010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000010040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_40000000080210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000018000,
     True.intro⟩

public theorem win_21_20000000020000 : Winning 31 0x21 0x20000000020000 :=
  nodePacked 12 1 false
    [(0xffdffffffffd0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 3, 4, 6, 8, 9, 10, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000100010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000101000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_40000000800204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000100200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000100004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000100040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000100400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_40000000800210),
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_20000000108004),
     True.intro⟩

public theorem win_21_20000000040000 : Winning 31 0x21 0x20000000040000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0xffdffffffffb4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000001000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000001001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_40000008000204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000001000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000001000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000001000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000001000400,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_20000001008004),
     True.intro⟩

public theorem win_21_20000000080000 : Winning 31 0x21 0x20000000080000 :=
  nodePacked 3 1 false
    [(0xffdffffffff74100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_40000000010204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000080004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000080010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000080040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_40000000010210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000080200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000080400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000081000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000000088004),
     True.intro⟩

public theorem win_21_20000000200000 : Winning 31 0x21 0x20000000200000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffdfffffffdf4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000000208000,
     True.intro⟩

public theorem win_21_20000000400000 : Winning 31 0x21 0x20000000400000 :=
  nodePacked 12 1 false
    [(0x40004000000804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xff9fffbfffbf4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 3, 4, 6, 8, 9, 10, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000002000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000002001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_40000004000204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000002000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000002000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000002000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000002000400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_40000004000210),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000002008000,
     True.intro⟩

public theorem win_21_20000000800000 : Winning 31 0x21 0x20000000800000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000104,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 31 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_124,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2104,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208021_20000000800480),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000104,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200100000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_102000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000204,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_114,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1104,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_110000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100001004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000104,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100100000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_101000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_184,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10c,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_904,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_180000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100008004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000104,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800100000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_108000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000804,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_144,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_504,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_140000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000000000104,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400100000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_104000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000404,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400000000104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000104,
     True.intro⟩

public theorem win_21_20000004000000 : Winning 31 0x21 0x20000004000000 :=
  nodePacked 3 1 false
    [(0xffdffffffbff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000004000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000004000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000004000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000004000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000004001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000004008004),
     True.intro⟩

public theorem win_21_20000008000000 : Winning 31 0x21 0x20000008000000 :=
  nodePacked 12 1 false
    [(0xffdffffff7ff0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 3, 4, 6, 8, 9, 10, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000040000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000040001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_40000020000204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000040000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000040000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000040000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000040000400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_40000020000210),
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_20000040008004),
     True.intro⟩

public theorem win_21_20000080000000 : Winning 31 0x21 0x20000080000000 :=
  nodePacked 3 1 false
    [(0xffdfffff7fff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_40000010000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000080000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000080000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000080000040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_40000010000210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000080000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000080001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000080008000,
     True.intro⟩

public theorem win_21_20000100000000 : Winning 31 0x21 0x20000100000000 :=
  nodePacked 3 1 false
    [(0xffdffffeffff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_40000010000210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000100000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000100000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000100000040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_40000010000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000100000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000100000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000100001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000100008004),
     True.intro⟩

end TicTacToe.Qubic
