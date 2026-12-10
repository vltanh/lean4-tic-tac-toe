module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_28_11000000000000 : Winning 31 0x28 0x11000000000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xeeeeffffffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 56, 60] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_88000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_11000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_11000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_11000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_11000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_11000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_11000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_11000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_111000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1011000000000000,
     True.intro⟩

public theorem win_28_21000000000000 : Winning 31 0x28 0x21000000000000 :=
  nodePacked 15 0 false
    [(0x7bdefffefffe0014, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x100014100, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 1, 6, 7, 9, 10, 11, 12, 13, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8020000000008000,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_48000000000204),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8020000000000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8020000000000002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8020000000000040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8020000000000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8020000000000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8020000000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8020000000000010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8420000000000000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8021000000000000,
     True.intro⟩

public theorem win_28_41000000000000 : Winning 31 0x28 0x41000000000000 :=
  nodePacked 0 1 false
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

public theorem win_28_81000000000000 : Winning 31 0x28 0x81000000000000 :=
  nodePacked 0 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xff7effffffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_18000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_81000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_81000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_81000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_81000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_81000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_81000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_81000000008000,
     True.intro⟩

public theorem win_28_101000000000000 : Winning 31 0x28 0x101000000000000 :=
  nodePacked 0 1 false
    [(0xeeeeffffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 52, 60] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_808000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_101000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_101000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_101000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_101000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_101000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_101000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_101000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_111000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1101000000000000,
     True.intro⟩

public theorem win_28_201000000000000 : Winning 31 0x28 0x201000000000000 :=
  nodePacked 15 0 false
    [(0x102, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13))))),
    (0x14, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0xfdfeffffffff4000, .force 0 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2b_8040000000008004),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8040000000000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8040000000000002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8040000000000040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8040000000000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8040000000000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8040000000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8040000000000010,
     True.intro⟩

public theorem win_28_401000000000000 : Winning 31 0x28 0x401000000000000 :=
  nodePacked 15 0 false
    [(0x7bdefffefffe0014, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x100014100, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 1, 6, 7, 9, 10, 11, 12, 13, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8400000000008000,
     moveForcesPacked 0 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_208000000000204),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8400000000000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8400000000000002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8400000000000040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8400000000000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8400000000000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8400000000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8400000000000010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8420000000000000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8401000000000000,
     True.intro⟩

public theorem win_28_801000000000000 : Winning 31 0x28 0x801000000000000 :=
  nodePacked 0 1 false
    [(0xf7feffffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_801000000008000,
     True.intro⟩

public theorem win_28_1001000000000000 : Winning 31 0x28 0x1001000000000000 :=
  nodePacked 0 1 false
    [(0xeeeeffffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 52, 56] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8008000000000204),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000000010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_104b_8008000000000224)),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_104b_9000000000000224)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1001000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1011000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_1101000000000000,
     True.intro⟩

public theorem win_28_2001000000000000 : Winning 31 0x28 0x2001000000000000 :=
  nodePacked 0 1 false
    [(0xdffedfffdfff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x200020002800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_2001000000008000,
     True.intro⟩

public theorem win_28_4001000000000000 : Winning 31 0x28 0x4001000000000000 :=
  nodePacked 15 0 false
    [(0xbffeffffffff0002, .force 7 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 0 2))))),
    (0x14, .force 11 7 (.force 10 0 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x4100, .force 7 11 (.force 6 4 (.force 9 12 (.force 0 10 (.fork 1 2 13)))))]
    [0, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8100000000008000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8100000000000200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8100000000000002,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8100000000000040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8100000000000400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8100000000000004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8100000000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29_8100000000000010,
     True.intro⟩

public theorem win_28_8001000000000000 : Winning 31 0x28 0x8001000000000000 :=
  nodePacked 12 0 false
    [(0x4e00008cef0002, .force 6 9 (.force 7 4 (.force 15 11 (.force 14 13 (.fork 10 0 2))))),
    (0x310000073100010, .force 9 6 (.force 13 1 (.force 15 14 (.force 11 7 (.fork 10 0 8))))),
    (0x8800a8e00000080, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.fork 10 15 11))))),
    (0x7000f57100002000, .force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.fork 10 15 14))))),
    (0x4, .force 9 6 (.force 13 1 (.force 15 14 (.force 10 0 (.fork 11 7 8))))),
    (0x100, .force 6 9 (.force 7 4 (.force 15 11 (.force 10 0 (.fork 14 13 2))))),
    (0x800, .force 6 9 (.force 4 7 (.force 0 8 (.force 10 15 (.fork 2 1 14))))),
    (0x4000, .force 9 6 (.force 1 13 (.force 0 2 (.force 10 15 (.fork 8 4 11)))))]
    [0, 15, 6, 9, 10, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_8001000000000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1028_8001000000000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_8001000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1028_8001000000000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_8001000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_8021000000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1028_8401000000000000,
     True.intro⟩

end TicTacToe.Qubic
