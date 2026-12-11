module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_19_40000200002 : Winning 30 0x19 0x40000200002 :=
  nodePacked 41 2 false
    [(0xe5b7e9b7ed9feca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))),
    (0x248004800000240, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x800000012000000, .force 60 22 (.force 20 40 (.force 52 36 (.force 56 48 (.force 11 26 (.force 15 7 (.force 10 5 (.fork 8 9 12)))))))),
    (0x1000100000000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000400082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000408002,
     True.intro⟩

public theorem win_19_40000200004 : Winning 30 0x19 0x40000200004 :=
  nodePacked 22 1 false
    [(0xe5b7e9bfed97e0a2, .force 12 8 (.force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44)))))),
    (0x200, .force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 6 54 (.force 7 5 (.force 37 52 (.force 13 49 (.fork 15 11 14)))))))))),
    (0x200000000000c00, .force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54)))))),
    (0x1008120010080000, .force 12 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 37 52 (.force 36 39 (.force 48 24 (.fork 15 11 26)))))))),
    (0x40004000000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 11 26))))))))]
    [6, 8, 12, 25, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_20000400022,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_20000400802,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_20000408002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_20004400002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_100020000400002,
     True.intro⟩

public theorem win_19_40000200020 : Winning 30 0x19 0x40000200020 :=
  nodePacked 48 1 false
    [(0xc800e000e0006, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xffd27bd0ffd0ffc0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [32, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000220100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000700000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000b00000,
     True.intro⟩

public theorem win_19_40000200040 : Winning 30 0x19 0x40000200040 :=
  nodePacked 48 1 false
    [(0xe6eeeaeefcceeea6, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1910111003101100, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000240100,
     True.intro⟩

public theorem win_19_40000200080 : Winning 30 0x19 0x40000200080 :=
  nodePacked 48 1 false
    [(0x400e000e00460006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xbff0fbf0ff98ff60, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 12 8 (.force 36 24 (.force 9 6 (.force 13 5 (.force 14 15 (.force 38 26 (.fork 37 25 39)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_40000200100 : Winning 30 0x19 0x40000200100 :=
  nodePacked 15 1 false
    [(0xf7fffbfffddf7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10, 25, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000400840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000400820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000400810,
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_11c9_20000400e10)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000400a00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20004400800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100020000400800,
     True.intro⟩

public theorem win_19_40000200200 : Winning 30 0x19 0x40000200200 :=
  nodePacked 48 1 false
    [(0x400e000e00460006, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xbff0fbf0ff98fde0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40200200100,
     True.intro⟩

public theorem win_19_40000200400 : Winning 30 0x19 0x40000200400 :=
  nodePacked 51 1 false
    [(0x1000300070006, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfbf4bbb07bd0fbe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x800080000, .force 2 1 (.force 34 17 (.force 18 50 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))))),
    (0x2404080000000, .force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 1 50)))))]
    [26, 34, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_44400200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40400200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_440400200000,
     True.intro⟩

public theorem win_19_40000201000 : Winning 30 0x19 0x40000201000 :=
  nodePacked 15 1 false
    [(0xfffffbffffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20000408100,
     True.intro⟩

public theorem win_19_40000204000 : Winning 30 0x19 0x40000204000 :=
  nodePacked 48 1 false
    [(0xe6eeeaeefcceaee6, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1910111003101100, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 18 33 (.force 12 8 (.force 6 9 (.force 7 5 (.force 36 24 (.force 52 20 (.force 11 15 (.force 56 60 (.force 26 41 (.fork 22 30 37)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_40000208000 : Winning 30 0x19 0x40000208000 :=
  nodePacked 48 1 false
    [(0xe6eecaeebcce6ee6, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1910311043101100, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 33 18 (.force 34 35 (.force 1 2 (.fork 17 49 51)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8040000200100,
     True.intro⟩

public theorem win_19_40002200000 : Winning 30 0x19 0x40002200000 :=
  nodePacked 15 1 false
    [(0xf7fffbffdddd7206, .force 7 11 (.fork 5 6 10)),
    (0x800000000000040, .force 8 12 (.force 11 7 (.fork 10 5 9))),
    (0x880, .force 2 1 (.force 10 5 (.force 6 14 (.fork 12 8 9)))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [5, 8, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20004400040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20004400800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20004440000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20044400000,
     True.intro⟩

public theorem win_19_40002400000 : Winning 30 0x19 0x40002400000 :=
  nodePacked 15 1 false
    [(0xb7fffbffedb77202, .force 7 11 (.fork 5 6 10)),
    (0x800000000000040, .force 8 12 (.force 10 5 (.fork 11 7 9))),
    (0x4000000000000880, .force 2 1 (.force 10 5 (.force 6 14 (.fork 12 8 9)))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [2, 5, 8, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20004200002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20004200040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20004200800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20004210000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20084200000,
     True.intro⟩

public theorem win_19_42000000004 : Winning 30 0x19 0x42000000004 :=
  nodePacked 15 1 false
    [(0xbfff7bdeffbf7302, .force 7 11 (.fork 5 6 10)),
    (0x40, .force 11 7 (.force 8 12 (.fork 10 5 9))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x800, .force 5 10 (.force 6 7 (.fork 12 8 9)))]
    [5, 7, 22, 32, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_24000000042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_24000000012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_24000200002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_24800000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_124000000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000024000000002,
     True.intro⟩

public theorem win_19_42000000020 : Winning 30 0x19 0x42000000020 :=
  nodePacked 21 1 false
    [(0x2, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0xa208000000000004, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x1040000000000340, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))),
    (0x4537799efddfec80, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))),
    (0x1000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x800000002000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 22 60 (.force 6 54 (.fork 12 8 9)))))),
    (0x80004000000000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 25 57 (.force 29 17 (.fork 63 43 46))))))))),
    (0x20000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_42100000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_842000000020,
     True.intro⟩

public theorem win_19_42000000040 : Winning 30 0x19 0x42000000040 :=
  nodePacked 38 1 false
    [(0x6000000c00004406, .force 12 8 (.force 21 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x8f776992cd95aba0, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 25 12 (.fork 17 29 34))))))),
    (0x1000, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x80000020a0000, .force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 22 60 (.force 20 23 (.force 36 52 (.force 32 40 (.force 48 16 (.fork 12 8 24)))))))))),
    (0x1000120010400000, .force 12 8 (.force 55 21 (.force 51 25 (.force 59 63 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))))),
    (0x20000000, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 12 (.force 57 9 (.fork 60 22 54)))))))))]
    [21, 32, 47, 55] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_20002400020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2480020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_12400020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2000000002400020,
     True.intro⟩

public theorem win_19_42000000080 : Winning 30 0x19 0x42000000080 :=
  nodePacked 22 1 false
    [(0xe5b77996edb7ec26, .force 12 8 (.force 41 60 (.force 9 6 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0x40000000000340, .force 1 2 (.force 41 60 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))),
    (0x208000810080000, .force 41 60 (.force 1 2 (.force 12 8 (.force 21 61 (.force 38 55 (.fork 6 9 54)))))),
    (0x800000002000000, .force 41 60 (.force 1 2 (.force 21 61 (.force 38 55 (.force 6 54 (.fork 12 8 9)))))),
    (0x4000000000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 60 (.force 21 61 (.force 23 20 (.force 25 57 (.force 29 17 (.fork 63 43 46))))))))),
    (0x20000000000, .force 12 8 (.force 6 9 (.force 38 54 (.force 21 55 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46)))))))),
    (0x1000000000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 54 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))))]
    [12, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_24000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_24800000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_124000000010,
     True.intro⟩

public theorem win_19_42000000100 : Winning 30 0x19 0x42000000100 :=
  nodePacked 51 1 false
    [(0xf7f07bd0fdf1fee0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x4000000000000, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [1, 2, 17, 18, 19, 25, 32, 33, 34, 35, 47, 48, 49, 59] (by decide +kernel)
    ⟨moveForcesPacked 35 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18809_40102000082),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40102000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40102000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40102000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40102000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_42102000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40102000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40102000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40102000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40102000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_800040102000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40102001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_40102002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_840102000000,
     True.intro⟩

public theorem win_19_42000000200 : Winning 30 0x19 0x42000000200 :=
  nodePacked 38 1 false
    [(0x6004000c00000006, .force 12 8 (.force 21 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x9f736992dd91ede0, .force 21 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))),
    (0x1000, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 19 51 (.force 22 60 (.force 28 25 (.force 20 23 (.force 16 24 (.force 26 31 (.fork 18 17 30))))))))))),
    (0x80000220e0000, .force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 22 60 (.force 20 23 (.force 36 52 (.force 32 40 (.force 48 16 (.fork 12 8 24)))))))))),
    (0x100000400000, .force 12 8 (.force 55 21 (.force 51 25 (.force 59 63 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))))),
    (0x20000000000, .force 12 8 (.force 1 2 (.force 21 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))))))]
    [21, 32, 47, 55] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_20002400400,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2480400,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_12400400,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2000000002400400,
     True.intro⟩

public theorem win_19_42000000400 : Winning 30 0x19 0x42000000400 :=
  nodePacked 38 1 false
    [(0xa080000000200002, .force 12 8 (.force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28)))))),
    (0x4044, .force 21 55 (.force 12 8 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x4137799ef9dfa8a0, .force 12 8 (.force 9 6 (.force 21 55 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))),
    (0x1040000000000300, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))),
    (0x1000, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x800000002000000, .force 21 55 (.force 1 2 (.force 41 61 (.force 22 60 (.force 6 54 (.fork 12 8 9)))))),
    (0x20000000000, .force 12 8 (.force 1 2 (.force 55 21 (.force 51 25 (.force 59 63 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0x208000000000000, .force 1 2 (.force 21 55 (.force 41 61 (.force 22 60 (.force 12 8 (.fork 6 9 54))))))]
    [26, 32, 47, 58] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_4002400040,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2480040,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_12400040,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_40000002400040,
     True.intro⟩

public theorem win_19_42000001000 : Winning 30 0x19 0x42000001000 :=
  nodePacked 51 1 false
    [(0xfff07bd0fff1efe0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x4000000000000, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [1, 2, 17, 18, 19, 32, 33, 34, 35, 47, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_801040002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1040002002000,
     True.intro⟩

public theorem win_19_42000004000 : Winning 30 0x19 0x42000004000 :=
  nodePacked 21 1 false
    [(0x2000000000000446, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x9f776996fd97aaa0, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 8 25)))))),
    (0x2000100, .force 1 2 (.force 38 55 (.force 41 61 (.force 22 60 (.force 6 54 (.force 5 7 (.fork 9 12 13))))))),
    (0x1000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x4000100800480000, .force 38 55 (.force 12 8 (.force 25 51 (.force 9 6 (.force 41 57 (.fork 1 2 61)))))),
    (0x88004000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 41 61 (.force 22 60 (.force 20 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.fork 16 31 32))))))))))),
    (0x20000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_42100004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_842000004000,
     True.intro⟩

public theorem win_19_42002000000 : Winning 30 0x19 0x42002000000 :=
  nodePacked 15 1 false
    [(0xf7fd7bdefdff5206, .force 7 11 (.fork 5 6 10)),
    (0x800000000000040, .force 8 12 (.force 11 7 (.fork 10 5 9))),
    (0x880, .force 2 1 (.force 10 5 (.force 6 14 (.fork 12 8 9)))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [5, 8, 13, 32, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_24004000040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_24004000800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_24004004000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_24804000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_124004000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4024004000000,
     True.intro⟩

public theorem win_19_42100000000 : Winning 30 0x19 0x42100000000 :=
  nodePacked 47 1 false
    [(0xf7ff7bdefdff0800, .force 12 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x2000, .force 12 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [1, 2, 5, 6, 7, 8, 9, 10, 12, 14, 15, 25, 59] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84202000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84204000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84200020,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84200040,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84200010,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84200800,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84200200,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84200400,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84200008,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84200004,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_84200001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_20084200000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_19080_100000084200000,
     True.intro⟩

public theorem win_19_80000200002 : Winning 30 0x19 0x80000200002 :=
  nodePacked 41 2 false
    [(0xedf7f5b7ed97eca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))))),
    (0x208004802080240, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x1000, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 42 47 (.force 26 15 (.force 58 10 (.force 63 53 (.force 62 61 (.force 50 54 (.fork 38 14 44))))))))))))))),
    (0x1000000010000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [8, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000100082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_60000100002,
     True.intro⟩

public theorem win_19_80000200020 : Winning 30 0x19 0x80000200020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0xffd0f7d1ffd0ffc0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_80002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_80020220000,
     True.intro⟩

public theorem win_19_80000200040 : Winning 30 0x19 0x80000200040 :=
  nodePacked 33 1 false
    [(0xa000c000a4406, .force 12 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))),
    (0xfff4f7f1ffd0bba0, .force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x10000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 18 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x40000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x1000000000000, .force 1 2 (.force 17 49 (.force 51 34 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 37 45 (.force 36 39 (.fork 52 7 20)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000200080 : Winning 30 0x19 0x80000200080 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0xfff0f7f1ffd0ff60, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000200100 : Winning 30 0x19 0x80000200100 :=
  nodePacked 48 1 false
    [(0xfff2f7f0ffd0fee0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80100200010,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1100b_80100200024),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80100200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80100208000,
     True.intro⟩

public theorem win_19_80000200200 : Winning 30 0x19 0x80000200200 :=
  nodePacked 33 1 false
    [(0xa000c00020006, .force 12 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))),
    (0xfff4f7f0ffd8fde0, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 18 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x40000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x1000100000000, .force 1 2 (.force 17 49 (.force 51 34 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 5 (.fork 37 45 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000200400 : Winning 30 0x19 0x80000200400 :=
  nodePacked 51 1 false
    [(0x7000600060006, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff0f7f1ffd0bba0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x14040, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 12 8 (.force 25 38 (.force 13 37 (.fork 9 5 6))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 41 60 (.fork 9 6 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000201000 : Winning 30 0x19 0x80000201000 :=
  nodePacked 48 1 false
    [(0xfff2f7b0fdd0efe0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x4802000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1080000200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1080000200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1080000200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1080000200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1080000200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1080000200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1080000200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1080000200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1080000208000,
     True.intro⟩

public theorem win_19_80000204000 : Winning 30 0x19 0x80000204000 :=
  nodePacked 51 1 false
    [(0x3000780070006, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff477707bd0bfe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x808804080000, .force 2 1 (.force 12 8 (.force 38 25 (.force 6 9 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80000208000 : Winning 30 0x19 0x80000208000 :=
  nodePacked 51 1 false
    [(0x7002604070006, .force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0xfff0f7d1fbd07fe0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_82000001000 : Winning 30 0x19 0x82000001000 :=
  nodePacked 21 1 false
    [(0xfffb0dfdf0fefe0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x4000010020d00000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x3000020000000000, .force 2 1 (.force 38 55 (.force 42 63 (.force 46 34 (.force 62 22 (.force 14 30 (.force 10 6 (.fork 26 50 58)))))))),
    (0x40000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000400000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_82000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_82000001004,
     True.intro⟩

public theorem win_19_100000200002 : Winning 30 0x19 0x100000200002 :=
  nodePacked 41 2 false
    [(0xedf7edb7ed97eca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))))),
    (0x208000810080000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 54))))))))))),
    (0x2000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 22 60 (.force 42 62 (.force 43 40 (.force 38 54 (.force 46 34 (.fork 63 23 29))))))))))),
    (0x4000000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))))),
    (0x1000000000000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [6, 8, 9, 12, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20080000402,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20080000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20080000022,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20080008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_60080000002,
     True.intro⟩

public theorem win_19_100000200004 : Winning 30 0x19 0x100000200004 :=
  nodePacked 15 1 false
    [(0xffffefffffdf7302, .force 7 11 (.fork 5 6 10)),
    (0x40, .force 11 7 (.force 10 5 (.fork 8 9 12))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x800, .force 5 10 (.force 6 7 (.fork 12 8 9)))]
    [5, 7] (by decide +kernel)
    ⟨moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900b_800200124),
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900b_800202104),
     True.intro⟩

public theorem win_19_100000200020 : Winning 30 0x19 0x100000200020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xffd0efd1ffd0ffc0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_100000002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_100000020220000,
     True.intro⟩

public theorem win_19_100000200040 : Winning 30 0x19 0x100000200040 :=
  nodePacked 15 1 false
    [(0xffdfefdfffdf6006, .force 11 7 (.force 10 5 (.fork 8 9 12))),
    (0x20002000000000, .force 11 7 (.force 8 12 (.fork 10 5 9)))]
    [5, 7, 8, 9, 10, 11, 12] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000400060,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000400030,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000400820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000400420,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000400220,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000400120,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000408020,
     True.intro⟩

public theorem win_19_100000200080 : Winning 30 0x19 0x100000200080 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xfff0eff1ffd0ff60, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x800080000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_100000200100 : Winning 30 0x19 0x100000200100 :=
  nodePacked 48 1 false
    [(0xfff0eff0ffd8fee0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100208000,
     True.intro⟩

public theorem win_19_100000200200 : Winning 30 0x19 0x100000200200 :=
  nodePacked 48 1 false
    [(0xfff0eff0ffd8fde0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4001000200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4001000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4001000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4001000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4001000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4001000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4001000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4001000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4001000208000,
     True.intro⟩

public theorem win_19_100000200400 : Winning 30 0x19 0x100000200400 :=
  nodePacked 51 1 false
    [(0x7000600060002, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xfff0eff1ffd0bba0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x14040, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x800080000, .force 2 1 (.force 34 17 (.force 18 50 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_100000400200004,
     True.intro⟩

public theorem win_19_100000201000 : Winning 30 0x19 0x100000201000 :=
  nodePacked 15 1 false
    [(0xefffefffefdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 28, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800080408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000800000408000,
     True.intro⟩

public theorem win_19_100000204000 : Winning 30 0x19 0x100000204000 :=
  nodePacked 51 1 false
    [(0x3000600070002, .force 12 8 (.force 25 38 (.force 9 6 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0x800080004, .force 17 34 (.force 12 8 (.force 6 9 (.force 7 5 (.force 38 25 (.force 22 54 (.force 37 52 (.force 39 36 (.fork 15 11 27))))))))),
    (0xfff0eff1ffd0bba0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x4000000000440, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_100000208000 : Winning 30 0x19 0x100000208000 :=
  nodePacked 51 1 false
    [(0x7002604070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xfff0efd1fbd07fe0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x800080000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_102000000002 : Winning 30 0x19 0x102000000002 :=
  nodePacked 21 2 false
    [(0x7f75ab9bfdddcee4, .force 12 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x3100, .force 55 38 (.force 63 42 (.force 23 43 (.force 20 22 (.force 7 39 (.force 36 52 (.force 15 11 (.fork 5 6 10)))))))),
    (0x800a440402020000, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x4000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))))),
    (0x80000000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_102000000004 : Winning 30 0x19 0x102000000004 :=
  nodePacked 21 1 false
    [(0x7777ab9fddddeee2, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x100, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 12 9 (.force 25 51 (.fork 29 17 46)))))))),
    (0x1000, .force 63 42 (.force 23 43 (.force 55 38 (.force 39 7 (.force 51 59 (.force 27 15 (.fork 19 31 35))))))),
    (0x8808440022020000, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x80004000000000, .force 12 8 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 25 57 (.fork 29 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_102000000020 : Winning 30 0x19 0x102000000020 :=
  nodePacked 21 1 false
    [(0x7777ab9fddddeec6, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888404022021100, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_102000000040 : Winning 30 0x19 0x102000000040 :=
  nodePacked 51 1 false
    [(0x5000b000c0006, .force 12 8 (.force 38 25 (.force 21 55 (.force 42 63 (.fork 34 17 46))))),
    (0xfff0efd0fff1ffa0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x400020000, .force 1 2 (.force 12 8 (.force 38 25 (.force 21 55 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))))),
    (0x2000000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_102000000080 : Winning 30 0x19 0x102000000080 :=
  nodePacked 21 1 false
    [(0x70000b0000100006, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0xfefe0dfff8fff60, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_102000400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_10102000000080,
     True.intro⟩

public theorem win_19_102000000100 : Winning 30 0x19 0x102000000100 :=
  nodePacked 21 1 false
    [(0x6, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 12 9 (.force 29 46 (.fork 25 17 51)))))))),
    (0xfffe0dfff8ffee0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000100000, .force 1 2 (.force 38 55 (.force 41 61 (.force 22 60 (.force 6 54 (.force 5 7 (.fork 9 12 13))))))),
    (0x7000020000400000, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 2 1 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 34 46 (.force 51 17 (.force 19 35 (.force 57 54 (.fork 25 9 12)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_102000000200 : Winning 30 0x19 0x102000000200 :=
  nodePacked 51 1 false
    [(0x5000b000c0026, .force 12 8 (.force 38 25 (.force 21 55 (.force 42 63 (.fork 34 17 46))))),
    (0xfff0efd0fff1ddc0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x2000000002000, .force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50))))),
    (0x400020000, .force 1 2 (.force 12 8 (.force 38 25 (.force 21 55 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_102000000400 : Winning 30 0x19 0x102000000400 :=
  nodePacked 51 1 false
    [(0x5000b000c0006, .force 12 8 (.force 38 25 (.force 21 55 (.force 42 63 (.fork 34 17 46))))),
    (0xfff0efd0fff1fbe0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x2000400020000, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_102000001000 : Winning 30 0x19 0x102000001000 :=
  nodePacked 15 1 false
    [(0xefffefdfefff6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 28, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_804000008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_804000008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_804000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_804000008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_804000008100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_804080008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000804000008000,
     True.intro⟩

public theorem win_19_102000004000 : Winning 30 0x19 0x102000004000 :=
  nodePacked 21 1 false
    [(0x7777ab9fddddaee6, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888404022021100, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_102000008000 : Winning 30 0x19 0x102000008000 :=
  nodePacked 21 1 false
    [(0x7774ab9bf9dd4ee6, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88a404402023100, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_102004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_1102000008000,
     True.intro⟩

public theorem win_19_200000200002 : Winning 30 0x19 0x200000200002 :=
  nodePacked 41 2 false
    [(0xefeecccfee8eee64, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x11113001110080, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 13 49 (.force 15 14 (.fork 48 24 26)))))))))))),
    (0x10000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 22 (.force 20 40 (.force 36 52 (.force 37 39 (.force 13 49 (.force 15 14 (.fork 48 24 26))))))))))))]
    [8, 12, 60] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20020000082,
     moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 20 40 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004238000_1000082000821)),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_8000020020000002,
     True.intro⟩

public theorem win_19_200000200004 : Winning 30 0x19 0x200000200004 :=
  nodePacked 60 1 false
    [(0xefeeceefeeceeee2, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x1000, .force 20 40 (.force 52 36 (.force 48 56 (.force 22 41 (.force 37 7 (.force 18 33 (.fork 26 15 30))))))),
    (0x11011001110000, .force 22 41 (.force 12 8 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44)))))),
    (0x100010000000, .force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20000020000801,
     True.intro⟩

public theorem win_19_200000200020 : Winning 30 0x19 0x200000200020 :=
  nodePacked 33 1 false
    [(0xa000c00020006, .force 12 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))),
    (0xffd4dfd0ffd8ffc0, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x1000100010000, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))))),
    (0x40000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10209_200000002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10209_200000020220000,
     True.intro⟩

public theorem win_19_200000200040 : Winning 30 0x19 0x200000200040 :=
  nodePacked 20 1 false
    [(0xefeeceefeeceeea6, .force 12 8 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0x1000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x10011000, .force 52 36 (.force 60 40 (.force 22 41 (.force 37 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))),
    (0x1000000000, .force 12 8 (.force 1 2 (.force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 5 (.force 14 15 (.force 26 50 (.force 27 24 (.force 56 11 (.force 37 49 (.force 48 52 (.force 18 33 (.force 32 16 (.force 42 47 (.force 46 34 (.force 58 10 (.fork 63 29 53))))))))))))))))))))),
    (0x10000000000, .force 12 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.force 38 51 (.force 50 14 (.fork 2 1 34)))))))))))),
    (0x1000100000000000, .force 12 8 (.force 1 2 (.force 36 52 (.force 48 24 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x1000000000000, .force 12 8 (.force 1 2 (.force 36 52 (.force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 5 (.fork 37 39 49))))))))))),
    (0x10000000000000, .force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_200000200080 : Winning 30 0x19 0x200000200080 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfff0dff1ffd0ff60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_200000200100 : Winning 30 0x19 0x200000200100 :=
  nodePacked 48 1 false
    [(0xfff0dff0ffd8fee0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100208000,
     True.intro⟩

public theorem win_19_200000200200 : Winning 30 0x19 0x200000200200 :=
  nodePacked 48 1 false
    [(0xe000e00060006, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xfff0dff0ffd8fde0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40001000200004,
     True.intro⟩

end TicTacToe.Qubic
