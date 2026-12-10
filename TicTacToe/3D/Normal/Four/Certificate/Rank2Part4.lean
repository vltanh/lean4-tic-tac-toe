module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21_20000200000000 : Winning 31 0x21 0x20000200000000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0xffdffffdffff4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20001000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20001000001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_40000040000210),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20001000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20001000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20001000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20001000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20001000008000,
     True.intro⟩

public theorem win_21_20000400000000 : Winning 31 0x21 0x20000400000000 :=
  nodePacked 12 1 false
    [(0xffdffffbffff0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 3, 4, 6, 8, 9, 10, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20010000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20010000001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_40000020000210),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20010000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20010000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20010000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20010000000400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_40000020000204),
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_20010000008004),
     True.intro⟩

public theorem win_21_20000800000000 : Winning 31 0x21 0x20000800000000 :=
  nodePacked 3 1 false
    [(0xffdffff7ffff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_40000000010210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000800000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000800000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000800000040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_40000000010204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000800000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000800000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20000800001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20000800008004),
     True.intro⟩

public theorem win_21_20002000000000 : Winning 31 0x21 0x20002000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0xffddffdffdff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2000002002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20002000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20002000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20002000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20002000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20002000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20002000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20002000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20002000008000,
     True.intro⟩

public theorem win_21_20004000000000 : Winning 31 0x21 0x20004000000000 :=
  nodePacked 3 1 false
    [(0xffd7ffbffdff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x8000002002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_40000004000210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20004000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20004000000010,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2d_20004000000042),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_40000004000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20004000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20004000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20004000008000,
     True.intro⟩

public theorem win_21_20008000000000 : Winning 31 0x21 0x20008000000000 :=
  nodePacked 12 1 false
    [(0x8000008000804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xffd7ff7ff7ff4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13)))))]
    [1, 3, 4, 6, 8, 9, 10, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20200000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20200000001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_40000000800210),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20200000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20200000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20200000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20200000000400,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_40000000800204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20200000008000,
     True.intro⟩

public theorem win_21_20040000000000 : Winning 31 0x21 0x20040000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11))))),
    (0xffdffbffffff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20040000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20040000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20040000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20040000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20040000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20040000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20040000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20040000008000,
     True.intro⟩

public theorem win_21_20080000000000 : Winning 31 0x21 0x20080000000000 :=
  nodePacked 3 1 false
    [(0xffdff7ffffff4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_40000000020210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20080000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20080000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20080000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20080000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20080000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20080000001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_20080000008004),
     True.intro⟩

public theorem win_21_20800000000000 : Winning 31 0x21 0x20800000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0xffdf7fffffff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_40000000080210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20800000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20800000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20800000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20800000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20800000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20800000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_20800000008000,
     True.intro⟩

public theorem win_21_21000000000000 : Winning 31 0x21 0x21000000000000 :=
  nodePacked 3 1 false
    [(0x7bdeffffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 58, 63] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_48000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_21000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_421000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_8021000000000000,
     True.intro⟩

public theorem win_21_22000000000000 : Winning 31 0x21 0x22000000000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xddddffffffff2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15, 57, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_30000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_30000000001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_c0000000000204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_30000000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_30000000000004,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2d_30000000000042),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_30000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_30000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_70000000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_b0000000000000,
     True.intro⟩

public theorem win_21_24000000000000 : Winning 31 0x21 0x24000000000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xffdbffffffff2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_120000000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_120000000001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1049_840000000000204),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_120000000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_120000000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_120000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_120000000000400,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_120000000008004),
     True.intro⟩

public theorem win_21_28000000000000 : Winning 31 0x21 0x28000000000000 :=
  nodePacked 3 1 false
    [(0xffd7ffbffdff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x4002002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_41000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_28000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_28000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_28000000000040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_41000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_28000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_28000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_28000000001000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2b_28000000008004),
     True.intro⟩

public theorem win_21_40000000000002 : Winning 31 0x21 0x40000000000002 :=
  nodePacked 21 2 false
    [(0x7f0e7bdefbde7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_124000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_24008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_424000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1008000000900),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000024000,
     True.intro⟩

public theorem win_21_40000000000004 : Winning 31 0x21 0x40000000000004 :=
  nodePacked 21 1 false
    [(0x7b0e7bde7bde7bda, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000020004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020004000,
     True.intro⟩

public theorem win_21_40000000000008 : Winning 31 0x21 0x40000000000008 :=
  nodePacked 21 1 false
    [(0x7b9e7bde7bde7bd6, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000002004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000002004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002004000,
     True.intro⟩

public theorem win_21_40000000000010 : Winning 31 0x21 0x40000000000010 :=
  nodePacked 21 1 false
    [(0x7f0e7bdefbde7bce, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_104020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000004020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000004020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000004020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_404020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000004020,
     True.intro⟩

public theorem win_21_40000000000040 : Winning 31 0x21 0x40000000000040 :=
  nodePacked 21 1 false
    [(0x7f0e7b9efb9e3b9a, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x4004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 22, 26, 37, 38, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000006000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000006000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_106000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_7000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000006000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_e000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000006000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000006000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_406000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000006000,
     True.intro⟩

public theorem win_21_40000000000080 : Winning 31 0x21 0x40000000000080 :=
  nodePacked 21 1 false
    [(0x7f0e7bdf7bde7b5e, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_104200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000004200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4208,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000004200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000004200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_404200,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1000000000940),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000004200,
     True.intro⟩

public theorem win_21_40000000000100 : Winning 31 0x21 0x40000000000100 :=
  nodePacked 21 1 false
    [(0x7f0e7bdefbde70de, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0xa00, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4020020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1004000020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000020000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8004000020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4080020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000020400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000020000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4040020000000,
     True.intro⟩

public theorem win_21_40000000000200 : Winning 31 0x21 0x40000000000200 :=
  nodePacked 21 1 false
    [(0x7f0e7bdefbde70de, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x900, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1002000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8002000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2040000004000,
     True.intro⟩

public theorem win_21_40000000000400 : Winning 31 0x21 0x40000000000400 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000006000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002000000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004200000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000200004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000005000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2001000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_3000000000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004100000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000100004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000084000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000000000c000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a000000000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004800000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000008000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000800004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000044000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2004000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004400000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000004000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000400004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040000004000,
     True.intro⟩

public theorem win_21_40000000000800 : Winning 31 0x21 0x40000000000800 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xffbfffffffff2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 7, 8, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000005000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000004002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000004200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000006000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000004004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000004040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000004400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000004800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_20000000000c000,
     True.intro⟩

public theorem win_21_40000000001000 : Winning 31 0x21 0x40000000001000 :=
  nodePacked 21 1 false
    [(0x7b9e7bde7bde6bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000002000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000002000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000404000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200900),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42000004000,
     True.intro⟩

public theorem win_21_40000000002000 : Winning 31 0x21 0x40000000002000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdefbde5bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000200004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20200004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000200004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000200004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80200004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40200004000,
     True.intro⟩

public theorem win_21_40000000004000 : Winning 31 0x21 0x40000000004000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffbfffffffff0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [1, 2, 4, 6, 9, 10, 11, 12, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000004002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000004004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000004040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000004400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000004800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000005000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40000000006000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_4000000000c000,
     True.intro⟩

public theorem win_21_40000000008000 : Winning 31 0x21 0x40000000008000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000006000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4020020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4220000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20200004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000005000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4020010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000020000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4120000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000084000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000c000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4020080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4020000008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000020000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4820000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20800004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000044000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4020000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020000004000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4420000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_24000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20400004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60000004000,
     True.intro⟩

public theorem win_21_40000000010000 : Winning 31 0x21 0x40000000010000 :=
  nodePacked 12 1 false
    [(0xffbffffffffe0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000010010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000011000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000010002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000010200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000010004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000010040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000010400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000018000,
     True.intro⟩

public theorem win_21_40000000020000 : Winning 31 0x21 0x40000000020000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdefbdc7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_114000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_14008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_414000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_14004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000014000,
     True.intro⟩

public theorem win_21_40000000040000 : Winning 31 0x21 0x40000000040000 :=
  nodePacked 21 1 false
    [(0x7b0e7bdf7bda7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010004000,
     True.intro⟩

public theorem win_21_40000000080000 : Winning 31 0x21 0x40000000080000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdf7bd67bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000001004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000001004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80001004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40001004000,
     True.intro⟩

public theorem win_21_40000000100000 : Winning 31 0x21 0x40000000100000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdefbce7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_104010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000004010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000004010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000004010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_404010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000004010,
     True.intro⟩

public theorem win_21_40000000200000 : Winning 31 0x21 0x40000000200000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0xffbfffffffdf2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000201000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000200002,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_104b_20004000000224)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000200004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000200040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000200400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000000208000,
     True.intro⟩

public theorem win_21_40000000400000 : Winning 31 0x21 0x40000000400000 :=
  nodePacked 12 1 false
    [(0x4, .force 15 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14))))),
    (0xffbfffbfffbf4000, .force 8 4 (.force 10 15 (.force 9 11 (.force 1 13 (.fork 3 2 6)))))]
    [1, 3, 4, 6, 7, 8, 9, 10, 15, 38] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_20002000004200),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000002001000,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1049_20002000000210),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000002000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000002002000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000002000004,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_249_20002000001400),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000002000400,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_200000002008004),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200020002000000,
     True.intro⟩

public theorem win_21_40000000800000 : Winning 31 0x21 0x40000000800000 :=
  nodePacked 21 1 false
    [(0x7b9e7bde7b5e7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_104100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000004100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4108,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000004100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000004100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_404100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4104,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000004100,
     True.intro⟩

public theorem win_21_40000001000000 : Winning 31 0x21 0x40000001000000 :=
  nodePacked 21 1 false
    [(0x7b0e7bdf7ade7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4020010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000010100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1004000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000010000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8004000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4080010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000010400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000010000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4040010000000,
     True.intro⟩

public theorem win_21_40000002000000 : Winning 31 0x21 0x40000002000000 :=
  nodePacked 21 1 false
    [(0x7b0e7bdf79de7bde, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2001000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1001000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8001000000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1080000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1040000004000,
     True.intro⟩

public theorem win_21_40000004000000 : Winning 31 0x21 0x40000004000000 :=
  nodePacked 12 1 false
    [(0xffbffffffbff0004, .force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.fork 15 10 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000004001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000004000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000004000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000004000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000004000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000004000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200000004008000,
     True.intro⟩

public theorem win_21_40000008000000 : Winning 31 0x21 0x40000008000000 :=
  nodePacked 21 1 false
    [(0x7b9e7bde73de7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4120000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4100000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1004100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4100000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8004100000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4180000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4100000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4100000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4140000000000,
     True.intro⟩

public theorem win_21_40000010000000 : Winning 31 0x21 0x40000010000000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdeebde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000001000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000001000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_81000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_41000004000,
     True.intro⟩

public theorem win_21_40000020000000 : Winning 31 0x21 0x40000020000000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdf5bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000100004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000100004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000100004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80100004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40100004000,
     True.intro⟩

public theorem win_21_40000040000000 : Winning 31 0x21 0x40000040000000 :=
  nodePacked 21 1 false
    [(0x7b9e7bde3bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000100000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000100000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_180000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_140000004000,
     True.intro⟩

public theorem win_21_40000080000000 : Winning 31 0x21 0x40000080000000 :=
  nodePacked 21 1 false
    [(0x7f0e7bde7bde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 32, 37, 42, 47, 48, 52, 53, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000010000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000010000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_90000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000004040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000004400,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_50000004000,
     True.intro⟩

public theorem win_21_40000100000000 : Winning 31 0x21 0x40000100000000 :=
  nodePacked 21 1 false
    [(0x7f0e7bde7bde7bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 31, 37, 42, 47, 48, 52, 53, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_904000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_804008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000804000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c04000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_804040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_804004,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_804404),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000804000,
     True.intro⟩

public theorem win_21_40000200000000 : Winning 31 0x21 0x40000200000000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdcfbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000084000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000084000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_184000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000084000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_84008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000084000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000084000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_484000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_84004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000084000,
     True.intro⟩

public theorem win_21_40000400000000 : Winning 31 0x21 0x40000400000000 :=
  nodePacked 21 1 false
    [(0x7f0e7bdafbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000080004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000080004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80080004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40080004000,
     True.intro⟩

public theorem win_21_40000800000000 : Winning 31 0x21 0x40000800000000 :=
  nodePacked 21 1 false
    [(0x7f0e7bd6fbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000008004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000008004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80008004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40008004000,
     True.intro⟩

public theorem win_21_40001000000000 : Winning 31 0x21 0x40001000000000 :=
  nodePacked 21 1 false
    [(0x7f0e7bcefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_104080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000004080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4088,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000004080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000004080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_404080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4084,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000004080,
     True.intro⟩

public theorem win_21_40002000000000 : Winning 31 0x21 0x40002000000000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))),
    (0xffbdffdffdff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2000002002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40002000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40002000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40002000000010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104b_20004000000224)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40002000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40002000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40002000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_40002000008000,
     True.intro⟩

public theorem win_21_40004000000000 : Winning 31 0x21 0x40004000000000 :=
  nodePacked 21 1 false
    [(0x7b0e7b9efb9e7b9e, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [6, 10, 15, 16, 22, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_e000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000000000c000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000c000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10c000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_d000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000000000c000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000000000c000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000c000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40c000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_c004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000c000,
     True.intro⟩

public theorem win_21_40008000000000 : Winning 31 0x21 0x40008000000000 :=
  nodePacked 21 1 false
    [(0x7f0e7b5efbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000004800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000004800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_104800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000004800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4808,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000004800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000004800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_404800,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4804,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000004800,
     True.intro⟩

public theorem win_21_40010000000000 : Winning 31 0x21 0x40010000000000 :=
  nodePacked 21 1 false
    [(0x7f0e7adefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4020080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1004000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8004000080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4080080000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000080000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4040080000000,
     True.intro⟩

public theorem win_21_40020000000000 : Winning 31 0x21 0x40020000000000 :=
  nodePacked 21 1 false
    [(0x7b0e79defbde7bde, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4020000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000108000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1004000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000008008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8004000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4080000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000408000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000008004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4040000008000,
     True.intro⟩

public theorem win_21_40040000000000 : Winning 31 0x21 0x40040000000000 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.fork 15 10 14))))),
    (0xffbffbbfffbf4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x4000402800, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200040000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200040000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200040000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200040000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200040000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200040000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200040000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200040000008000,
     True.intro⟩

public theorem win_21_40080000000000 : Winning 31 0x21 0x40080000000000 :=
  nodePacked 21 1 false
    [(0x7b0e73defbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2004800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4820000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4800000100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1004800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4800000000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8004800000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4880000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4800000400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4800000000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4840000000000,
     True.intro⟩

public theorem win_21_40100000000000 : Winning 31 0x21 0x40100000000000 :=
  nodePacked 21 1 false
    [(0x7f0e6bdefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000008000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000008000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000008000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_88000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_48000004000,
     True.intro⟩

public theorem win_21_40200000000000 : Winning 31 0x21 0x40200000000000 :=
  nodePacked 21 1 false
    [(0x7f0e5bdefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000800004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20800004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000800004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000800004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80800004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40800004000,
     True.intro⟩

public theorem win_21_40400000000000 : Winning 31 0x21 0x40400000000000 :=
  nodePacked 21 1 false
    [(0x7b0e3bdefbde7bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000800000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000800000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_880000004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_840000004000,
     True.intro⟩

public theorem win_21_40800000000000 : Winning 31 0x21 0x40800000000000 :=
  nodePacked 12 1 false
    [(0xffbf7fffffff0804, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0x4080, .force 8 4 (.force 10 15 (.force 9 11 (.force 3 6 (.fork 1 2 13))))),
    (0x2000, .force 4 8 (.force 6 7 (.force 3 9 (.force 2 1 (.fork 10 14 15)))))]
    [1, 3, 4, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200800000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200800000001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200800000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200800000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200800000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200800000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_200800000000400,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2b_200800000008004),
     True.intro⟩

public theorem win_21_41000000000000 : Winning 31 0x21 0x41000000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xffbeffffffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_41000000008000,
     True.intro⟩

public theorem win_21_42000000000000 : Winning 31 0x21 0x42000000000000 :=
  nodePacked 21 1 false
    [(0x7b9c7bde7bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000044000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000044000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_144000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000044000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_44008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000044000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000044000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_444000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_44004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000044000,
     True.intro⟩

public theorem win_21_44000000000000 : Winning 31 0x21 0x44000000000000 :=
  nodePacked 21 1 false
    [(0x3b9a7bde7bde7bde, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 58, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40104000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40004008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40404000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40004004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000000040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400040004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40040004000,
     True.intro⟩

public theorem win_21_48000000000000 : Winning 31 0x21 0x48000000000000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xedb7ffffffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_48000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_48000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_48000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_48000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_48000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_48000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_48000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_48000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_248000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1048000000000000,
     True.intro⟩

public theorem win_21_50000000000000 : Winning 31 0x21 0x50000000000000 :=
  nodePacked 3 1 false
    [(0xff0fffffffff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 7, 9, 10, 12, 15, 53, 55] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_a0000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50000000000040,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_a0000000000210),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_70000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_d0000000000000,
     True.intro⟩

end TicTacToe.Qubic
