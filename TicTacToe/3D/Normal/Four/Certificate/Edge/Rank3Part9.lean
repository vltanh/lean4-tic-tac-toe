module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_19_400002000004000 : Winning 30 0x19 0x400002000004000 :=
  nodePacked 21 1 false
    [(0x7377bb9fddddaee6, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888404022021100, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400002000008000 : Winning 30 0x19 0x400002000008000 :=
  nodePacked 48 1 false
    [(0xebeeeeceeeee6ee6, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x1010111011101100, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [32] (by decide +kernel)
    ⟨moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600020_820004020001000),
     True.intro⟩

public theorem win_19_480000000001000 : Winning 30 0x19 0x480000000001000 :=
  nodePacked 60 1 false
    [(0xa000000000a00006, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x4b7ff0ffff0fefe0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0xe0000400000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x10000000000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 48 56 (.force 32 16 (.fork 37 7 47)))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_4000000402010000,
     True.intro⟩

public theorem win_19_800000000200002 : Winning 30 0x19 0x800000000200002 :=
  nodePacked 41 2 false
    [(0xe5b7e9b7ed07eca4, .force 12 8 (.force 9 6 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))),
    (0x248044812880040, .force 60 22 (.force 20 40 (.force 52 36 (.force 56 48 (.force 11 26 (.force 15 7 (.force 10 5 (.fork 8 9 12)))))))),
    (0x1200, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 38 44 (.force 47 42 (.force 43 39 (.force 63 23 (.fork 15 26 31))))))))))))),
    (0x1000100000100000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26))))))))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24)))))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_10020000000082,
     True.intro⟩

public theorem win_19_800000000200004 : Winning 30 0x19 0x800000000200004 :=
  nodePacked 22 1 false
    [(0xe5b7e9b7fd97e0a2, .force 41 60 (.force 12 8 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))),
    (0x248004800080e40, .force 60 41 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x2001100, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x1000120000000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 37 52 (.force 36 39 (.force 48 24 (.fork 15 11 26))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_100020000400002,
     True.intro⟩

public theorem win_19_800000000200020 : Winning 30 0x19 0x800000000200020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60)))))),
    (0xf7d0ffd1ffd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 34 17 (.force 18 50 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_800002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_800020220000,
     True.intro⟩

public theorem win_19_800000000200040 : Winning 30 0x19 0x800000000200040 :=
  nodePacked 20 1 false
    [(0xe7eeeaeefcceeea6, .force 12 8 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x40001000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x2011000, .force 60 40 (.force 22 41 (.force 52 36 (.force 37 7 (.force 48 56 (.force 26 15 (.fork 18 30 33))))))),
    (0x1000100000000, .force 12 8 (.force 1 2 (.force 36 52 (.force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 5 (.fork 37 39 49))))))))))),
    (0x10001000000000, .force 12 8 (.force 1 2 (.force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 5 (.force 37 49 (.force 33 45 (.force 48 18 (.fork 15 14 26))))))))))))),
    (0x10000000000, .force 12 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.force 38 51 (.force 39 37 (.force 50 14 (.fork 2 1 34))))))))))))),
    (0x1000100000000000, .force 12 8 (.force 1 2 (.force 36 52 (.force 48 24 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_800000000200080 : Winning 30 0x19 0x800000000200080 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60)))))),
    (0xf7f0fff1ffd0ff60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_800000000200100 : Winning 30 0x19 0x800000000200100 :=
  nodePacked 48 1 false
    [(0x8080c8c8ecc0fee0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x7774333011100000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 16, 2, 32, 17, 18, 33, 25, 34, 42, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800100200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800100200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800100200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_802100200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_840100200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800100208000,
     True.intro⟩

public theorem win_19_800000000200200 : Winning 30 0x19 0x800000000200200 :=
  nodePacked 60 1 false
    [(0xe7eeeaefeccee0e6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x1000011011100, .force 1 2 (.force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0x40002000c00, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x10010000100000, .force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 5 7 (.force 10 15 (.fork 2 1 14))))))))),
    (0x101000000000, .force 1 2 (.force 8 12 (.force 40 20 (.force 56 24 (.force 48 52 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_800000000200400 : Winning 30 0x19 0x800000000200400 :=
  nodePacked 51 1 false
    [(0x3000784070006, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xf7f4fff07bd0fbe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 12 8 (.force 25 38 (.force 13 37 (.fork 9 5 6))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 41 60 (.fork 9 6 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_800000000201000 : Winning 30 0x19 0x800000000201000 :=
  nodePacked 15 1 false
    [(0xf7ffffffffdf6306, .force 5 10 (.fork 7 6 11))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000000408100,
     True.intro⟩

public theorem win_19_800000000204000 : Winning 30 0x19 0x800000000204000 :=
  nodePacked 48 1 false
    [(0x200c020e000e0006, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xd7f2fdf0ffd0bfe0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 18 33 (.force 12 8 (.force 6 9 (.force 7 5 (.force 36 24 (.force 52 20 (.force 11 15 (.force 56 60 (.force 26 41 (.fork 22 30 37)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_800000000208000 : Winning 30 0x19 0x800000000208000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60)))))),
    (0xf7f0fff1ffd07fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_800000002200000 : Winning 30 0x19 0x800000002200000 :=
  nodePacked 15 1 false
    [(0xf7fffbffdddd7206, .force 5 10 (.fork 7 6 11)),
    (0x40000000040, .force 8 12 (.force 11 7 (.fork 10 5 9))),
    (0x880, .force 1 2 (.force 5 10 (.force 9 13 (.fork 12 6 8)))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [5, 8, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000004400040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000004400800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000004440000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000044400000,
     True.intro⟩

public theorem win_19_800000002400000 : Winning 30 0x19 0x800000002400000 :=
  nodePacked 6 1 false
    [(0xf7fffbffedb7eca6, .fork 12 8 9),
    (0x1200, .force 2 1 (.force 10 14 (.fork 5 7 15))),
    (0x40000000000, .force 8 12 (.force 2 1 (.force 10 14 (.fork 5 7 15))))]
    [8, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_59_800000002400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_59_800000002480000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_59_800000012400000,
     True.intro⟩

public theorem win_19_800002000001000 : Winning 30 0x19 0x800002000001000 :=
  nodePacked 60 1 false
    [(0x10000000000006, .force 22 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 34 17 (.fork 42 46 63)))))))),
    (0x7eff0dfff8fef60, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0xe0000e0000600080, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 1 2 (.fork 17 49 51)))))))),
    (0x10000100000, .force 41 22 (.force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 42 63 (.force 51 19 (.fork 34 17 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_810040000000000 : Winning 30 0x19 0x810040000000000 :=
  nodePacked 5 1 false
    [(0xf7effbfffdff7206, .force 7 6 (.fork 15 10 11)),
    (0x20000c0, .force 8 12 (.force 1 2 (.force 9 13 (.fork 10 11 15)))),
    (0x8c00, .force 6 7 (.fork 12 8 9))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_810040000000100,
     True.intro⟩

public theorem win_19_880000000001000 : Winning 30 0x19 0x880000000001000 :=
  nodePacked 60 1 false
    [(0x6000000000a00006, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x777f8ffff0fefe0, .force 2 1 (.force 20 40 (.force 22 41 (.force 42 62 (.fork 21 23 63))))),
    (0x60000400000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))]
    [20, 40, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_400402010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_400482000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_404402000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_440402000000,
     True.intro⟩

public theorem win_19_880000002000000 : Winning 30 0x19 0x880000002000000 :=
  nodePacked 42 1 false
    [(0x6, .force 12 8 (.force 6 9 (.force 63 21 (.force 43 23 (.force 41 40 (.force 22 60 (.force 38 54 (.fork 46 29 34)))))))),
    (0x77ff0ffdd1dffe0, .force 63 21 (.force 2 1 (.force 22 62 (.force 41 60 (.fork 43 23 40))))),
    (0x7000090020e20000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x20000000000, .force 2 1 (.force 12 8 (.force 62 22 (.force 63 21 (.force 61 60 (.force 23 43 (.force 29 46 (.force 13 45 (.force 15 14 (.force 5 10 (.fork 6 7 9)))))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_8880004000000000,
     True.intro⟩

public theorem win_19_1000002000001000 : Winning 30 0x19 0x1000002000001000 :=
  nodePacked 15 1 false
    [(0xefffefdfefff6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 28, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000004000008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000004000008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000004000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000004000008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000004000008100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000004080008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000804000008000,
     True.intro⟩

public theorem win_19_1080000000001000 : Winning 30 0x19 0x1080000000001000 :=
  nodePacked 48 1 false
    [(0xef72eff0eff0efe0, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x80000, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 28, 32, 33, 34, 44, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_9000080000010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_9000080000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_9000080000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_9000080000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_9000080000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_b000080000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_9000080000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_9000080000040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_9000080000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_d000080000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_9000080008000,
     True.intro⟩

public theorem win_19_2000000000200002 : Winning 30 0x19 0x2000000000200002 :=
  nodePacked 41 2 false
    [(0xcfeeeccfee8eee64, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x11113001110080, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))),
    (0x1000, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 38 44 (.force 47 42 (.force 43 39 (.force 63 23 (.fork 15 26 31))))))))))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x10000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 22 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x1000000000000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.force 17 34 (.force 18 16 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_2000020000000082,
     True.intro⟩

public theorem win_19_2000000000200004 : Winning 30 0x19 0x2000000000200004 :=
  nodePacked 41 1 false
    [(0x8feee8cfee8eee62, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x4011153001110080, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x1000000010000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 49 1 (.fork 37 13 45))))))))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_2000020000000084,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_2000020000008004,
     True.intro⟩

public theorem win_19_2000000000200040 : Winning 30 0x19 0x2000000000200040 :=
  nodePacked 48 1 false
    [(0xc000e000e0004, .force 12 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xdff2fdf0ffd0ffa0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))),
    (0x20000000000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 35)))))))))]
    [1, 32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000001200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000001200004,
     True.intro⟩

public theorem win_19_2000000000200080 : Winning 30 0x19 0x2000000000200080 :=
  nodePacked 48 1 false
    [(0xc000e000e0004, .force 12 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xdff2fdf0ffd0ff60, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 12 8 (.force 36 24 (.force 9 6 (.force 13 5 (.force 14 15 (.force 38 26 (.fork 37 25 39))))))))))),
    (0x20000000000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 35)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000010200010,
     True.intro⟩

public theorem win_19_2000000000200100 : Winning 30 0x19 0x2000000000200100 :=
  nodePacked 48 1 false
    [(0xdff2fdf0ffd0fee0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x20000080000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100208000,
     True.intro⟩

public theorem win_19_2000000000200200 : Winning 30 0x19 0x2000000000200200 :=
  nodePacked 60 1 false
    [(0x2, .force 41 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0xcfeeecefeecee0e4, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x1000011011100, .force 1 2 (.force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0x121000000c00, .force 1 2 (.force 8 12 (.force 40 20 (.force 56 24 (.force 48 52 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))),
    (0x10000100000, .force 1 2 (.force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 7 5 (.force 37 52 (.force 13 49 (.fork 15 11 14))))))))))),
    (0x10000000000000, .force 1 2 (.force 20 40 (.force 12 8 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 38 51 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000000000200400 : Winning 30 0x19 0x2000000000200400 :=
  nodePacked 51 1 false
    [(0x3000784070004, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xdff4fdf07bd0fbe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x20000080000, .force 1 2 (.force 17 34 (.force 49 33 (.force 50 48 (.force 12 8 (.force 38 25 (.force 9 6 (.force 14 26 (.fork 13 5 15))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 41 60 (.fork 9 6 57)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_2000000400200002,
     True.intro⟩

public theorem win_19_2000000000200800 : Winning 30 0x19 0x2000000000200800 :=
  nodePacked 51 1 false
    [(0x27000600070004, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xddd0fff1ffd0f7e0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x200000800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_2000000800200002,
     True.intro⟩

public theorem win_19_2000000000201000 : Winning 30 0x19 0x2000000000201000 :=
  nodePacked 48 1 false
    [(0xdff4fff07bd0efe0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x2000084000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 35, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_81000000200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_81000000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_81000000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_81000000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_81000000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_81000000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_81000000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_81000000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_81000000204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_81000000208000,
     True.intro⟩

public theorem win_19_2000000000204000 : Winning 30 0x19 0x2000000000204000 :=
  nodePacked 60 1 false
    [(0x446, .force 41 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0xcfeeeeefeeceaaa0, .force 1 2 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x10001100, .force 1 2 (.force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 15 11 (.fork 5 6 10))))))),
    (0x11011001110000, .force 1 2 (.force 22 41 (.force 12 8 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))))),
    (0x100000000000, .force 1 2 (.force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000000000208000 : Winning 30 0x19 0x2000000000208000 :=
  nodePacked 48 1 false
    [(0xa000e840e0004, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xdff4fff07bd07fe0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [1, 32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1080000000200010,
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600020_20014020000001),
     True.intro⟩

public theorem win_19_2000002000001000 : Winning 30 0x19 0x2000002000001000 :=
  nodePacked 60 1 false
    [(0x200000006, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))),
    (0xfffd0ddff0fefe0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0xc0002e0000e00000, .force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_2010408,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_82000408,
     True.intro⟩

public theorem win_19_2080000000001000 : Winning 30 0x19 0x2080000000001000 :=
  nodePacked 60 1 false
    [(0xc000000000000006, .force 20 40 (.force 52 36 (.force 22 41 (.force 21 23 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0xf7ff07fff0fef60, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0xe8000e00080, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_402010400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_482000400,
     True.intro⟩

public theorem win_19_4000000000200002 : Winning 30 0x19 0x4000000000200002 :=
  nodePacked 41 2 false
    [(0xadb7edb7ed9feca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))),
    (0x248004802000240, .force 12 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x1000100010000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_4000020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_4000020000008002,
     True.intro⟩

public theorem win_19_4000000000200004 : Winning 30 0x19 0x4000000000200004 :=
  nodePacked 22 1 false
    [(0xdf7fdb7ed97a8a2, .force 41 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 19 28 35)))))),
    (0x8208004802084640, .force 60 41 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x10001100, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x2000020000000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 25 51 (.force 37 52 (.force 13 49 (.fork 15 11 14)))))))),
    (0x1000000000000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 37 52 (.force 39 36 (.force 51 25 (.fork 15 11 27))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_4000000000200020 : Winning 30 0x19 0x4000000000200020 :=
  nodePacked 51 1 false
    [(0x3000784070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xbfd4ffd07bd0ffc0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4000000002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4000000020220000,
     True.intro⟩

public theorem win_19_4000000000200040 : Winning 30 0x19 0x4000000000200040 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xbff2fff0ffd0ffa0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000001200004,
     True.intro⟩

public theorem win_19_4000000000200080 : Winning 30 0x19 0x4000000000200080 :=
  nodePacked 51 1 false
    [(0x3000784070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xbff4fff07bd0ff60, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_4000000000200100 : Winning 30 0x19 0x4000000000200100 :=
  nodePacked 48 1 false
    [(0xbff2fff0ffd0fee0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100208000,
     True.intro⟩

public theorem win_19_4000000000200200 : Winning 30 0x19 0x4000000000200200 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xbff2fff0ffd0fde0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800001000200004,
     True.intro⟩

public theorem win_19_4000000000200400 : Winning 30 0x19 0x4000000000200400 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xbff2fff0ffd0fbe0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800010000200004,
     True.intro⟩

public theorem win_19_4000000000201000 : Winning 30 0x19 0x4000000000201000 :=
  nodePacked 15 1 false
    [(0xbfffffffffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000000408100,
     True.intro⟩

public theorem win_19_4000000000204000 : Winning 30 0x19 0x4000000000204000 :=
  nodePacked 60 1 false
    [(0xafeeaeefaeceaee6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001100, .force 1 2 (.force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 15 11 (.fork 5 6 10))))))),
    (0x11011001110000, .force 22 41 (.force 12 8 (.force 6 9 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))),
    (0x100000000000, .force 1 2 (.force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37)))))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_700000000000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_e00000000000001,
     True.intro⟩

public theorem win_19_4000000000208000 : Winning 30 0x19 0x4000000000208000 :=
  nodePacked 48 1 false
    [(0xc008e080e0006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xbff2ff70f7d07fe0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1800000000200004,
     True.intro⟩

public theorem win_19_4000002000001000 : Winning 30 0x19 0x4000002000001000 :=
  nodePacked 60 1 false
    [(0x10000000000006, .force 20 40 (.force 22 41 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 34 17 (.fork 42 46 63)))))))),
    (0xfeff0dfff0fef60, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0xa0000e0000e00080, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_400000002010008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_400000082000008,
     True.intro⟩

public theorem win_19_4080000000000002 : Winning 30 0x19 0x4080000000000002 :=
  nodePacked 60 2 false
    [(0xaf6eeeeeeeeeeee4, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x10001100, .force 22 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x11011101110000, .force 41 22 (.force 12 8 (.force 9 6 (.force 25 57 (.force 44 28 (.fork 38 35 51)))))),
    (0x100000000000, .force 41 22 (.force 8 12 (.force 40 20 (.force 56 24 (.force 11 26 (.force 15 7 (.fork 10 5 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_4080000000000004 : Winning 30 0x19 0x4080000000000004 :=
  nodePacked 22 1 false
    [(0xaf0ee0efeeaeeee2, .force 60 41 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x10001100, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x711d1001110000, .force 41 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 19 28 35)))))),
    (0x1000020000000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 11 15 (.force 38 54 (.force 52 37 (.force 20 36 (.force 21 23 (.force 63 42 (.force 29 46 (.fork 25 17 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_4080000000000020 : Winning 30 0x19 0x4080000000000020 :=
  nodePacked 60 1 false
    [(0xaf6eeeeeeeeeeec6, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x11101111011100, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 41 22 (.force 12 8 (.force 9 6 (.force 25 57 (.force 44 28 (.fork 38 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_4080000000000040 : Winning 30 0x19 0x4080000000000040 :=
  nodePacked 51 1 false
    [(0x5000000050006, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 17 34 (.force 21 29 (.force 20 23 (.fork 60 40 41)))))))),
    (0xbf72fff0fff0ffa0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x400020000, .force 1 2 (.force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.force 21 61 (.force 63 42 (.force 46 29 (.fork 23 20 43)))))))))),
    (0xb00080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 25 38 (.force 21 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_4080000000000080 : Winning 30 0x19 0x4080000000000080 :=
  nodePacked 48 1 false
    [(0xaf6eee6eee6eee66, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x1010111011101100, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 12 8 (.force 9 6 (.force 13 5 (.force 37 25 (.fork 15 14 26))))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8000000b0000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8000000d0000000,
     True.intro⟩

public theorem win_19_4080000000000100 : Winning 30 0x19 0x4080000000000100 :=
  nodePacked 5 1 false
    [(0xbf7fffffffff7206, .force 7 6 (.fork 15 10 11)),
    (0x8c00, .force 1 2 (.force 9 13 (.fork 6 7 12)))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_4080000000000140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_4080000000000180,
     True.intro⟩

public theorem win_19_4080000000000200 : Winning 30 0x19 0x4080000000000200 :=
  nodePacked 60 1 false
    [(0xa0000e0000e00006, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0xf7ff0ffff0ffde0, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_4080000000000400 : Winning 30 0x19 0x4080000000000400 :=
  nodePacked 60 1 false
    [(0xa0000e0000e04046, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0xf7ff0ffff0fbba0, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 22 41 (.force 12 8 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_4080000000001000 : Winning 30 0x19 0x4080000000001000 :=
  nodePacked 60 1 false
    [(0xa000000000a00006, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0xf7ff0ffff0fefe0, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0xe0000400000, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_400000402010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_400000482000000,
     True.intro⟩

public theorem win_19_4080000000004000 : Winning 30 0x19 0x4080000000004000 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xbf72bff0bff0bfe0, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 12 8 (.force 36 24 (.force 6 9 (.force 52 20 (.force 7 5 (.force 22 37 (.fork 60 41 56)))))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_b00000080000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_d00000080000000,
     True.intro⟩

public theorem win_19_4080000000008000 : Winning 30 0x19 0x4080000000008000 :=
  nodePacked 60 1 false
    [(0xa0000e0000e00006, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0xf7ff0ffff0f7fe0, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 41 22 (.force 12 8 (.force 9 6 (.force 25 57 (.force 44 28 (.fork 38 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_8000000000200100 : Winning 30 0x19 0x8000000000200100 :=
  nodePacked 5 1 false
    [(0x7fffffffffdf7206, .force 7 6 (.fork 15 10 11)),
    (0x8c00, .force 1 2 (.force 6 7 (.fork 9 12 13)))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_8000000000200140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_8000000000200180,
     True.intro⟩

public theorem win_19_8000000000201000 : Winning 30 0x19 0x8000000000201000 :=
  nodePacked 15 1 false
    [(0x7fffbfffdfdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 29, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000000408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000040408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000200000408000,
     True.intro⟩

public theorem win_19_8000002000001000 : Winning 30 0x19 0x8000002000001000 :=
  nodePacked 15 1 false
    [(0x7fffbfdfdfff6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 29, 46] (by decide +kernel)
    ⟨moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108d_1000004000008042),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000004000008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000004000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000004000008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000004000008100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000004040008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000204000008000,
     True.intro⟩

public theorem win_19_8080000000001000 : Winning 30 0x19 0x8080000000001000 :=
  nodePacked 51 1 false
    [(0x7f72bff0dff0efe0, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x10000, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x100000000, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4000000000000, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [1, 2, 17, 18, 19, 29, 33, 34, 35, 46, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8001000080000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8001000080000004,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_8001000080000024),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8001000080000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8001000080000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8021000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8001000080000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8001000080000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8001000080000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8401000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8001000080001000,
     True.intro⟩

public theorem win_23_40000010004 : Winning 30 0x23 0x40000010004 :=
  nodePacked 21 3 false
    [(0x9dddd9ddfd9cddd8, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2022200, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x2200220200000000, .force 13 9 (.force 15 10 (.force 14 12 (.force 37 53 (.force 26 48 (.force 38 50 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))))))),
    (0x22002000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 3 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 57)))))))))))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_40000410004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_4000040000010004,
     True.intro⟩

public theorem win_23_40000010008 : Winning 30 0x23 0x40000010008 :=
  nodePacked 21 2 false
    [(0xd7ddd9ddfddccc94, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2023340, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x800220200000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x22002000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 61 41 (.force 45 29 (.force 60 30 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))))),
    (0x2000000000000000, .force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
