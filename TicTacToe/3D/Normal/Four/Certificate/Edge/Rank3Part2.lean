module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_19_8200080 : Winning 30 0x19 0x8200080 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfff0fff1f7d0ff60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_8200100 : Winning 30 0x19 0x8200100 :=
  nodePacked 48 1 false
    [(0xfff4fff073d0fee0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x884000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100208000,
     True.intro⟩

public theorem win_19_8200200 : Winning 30 0x19 0x8200200 :=
  nodePacked 33 1 false
    [(0xa000c000a0006, .force 12 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))),
    (0xfff4fff1f7d0fde0, .force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x10000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 18 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x40000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x1000000000000, .force 1 2 (.force 17 49 (.force 51 34 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 5 (.fork 37 45 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_8200400 : Winning 30 0x19 0x8200400 :=
  nodePacked 51 1 false
    [(0x3000784070006, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff4fff073d0fbe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 12 8 (.force 25 38 (.force 13 37 (.fork 9 5 6))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 41 60 (.fork 9 6 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_8201000 : Winning 30 0x19 0x8201000 :=
  nodePacked 15 1 false
    [(0xfffffffff7df6306, .force 5 10 (.fork 7 6 11))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1408100,
     True.intro⟩

public theorem win_19_8204000 : Winning 30 0x19 0x8204000 :=
  nodePacked 48 1 false
    [(0xeeeeeeeef0ceaee6, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110111007101100, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 18 33 (.force 12 8 (.force 6 9 (.force 7 5 (.force 36 24 (.force 52 20 (.force 11 15 (.force 56 60 (.force 26 41 (.fork 22 30 37)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_8208000 : Winning 30 0x19 0x8208000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xfff0fff1f7d07fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_10200100 : Winning 30 0x19 0x10200100 :=
  nodePacked 48 1 false
    [(0xfff0fff0efd8fee0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100208000,
     True.intro⟩

public theorem win_19_10201000 : Winning 30 0x19 0x10201000 :=
  nodePacked 15 1 false
    [(0xefffefffefdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 44, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800080408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000080408000,
     True.intro⟩

public theorem win_19_12400000 : Winning 30 0x19 0x12400000 :=
  nodePacked 19 1 false
    [(0xfff4fff0eca0ffe0, .force 51 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0xb000f01170000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10089_84200004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10089_84200002,
     True.intro⟩

public theorem win_19_20200002 : Winning 30 0x19 0x20200002 :=
  nodePacked 41 2 false
    [(0xedf7fdb7cd95eca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))))),
    (0x208004800080240, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x1000, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 38 44 (.force 47 42 (.force 43 39 (.force 63 23 (.fork 15 26 31))))))))))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x1000000010000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [8, 17, 25] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_220000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_220200000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_222000000002,
     True.intro⟩

public theorem win_19_20200020 : Winning 30 0x19 0x20200020 :=
  nodePacked 17 1 false
    [(0x3000300050006, .force 12 8 (.force 9 6 (.force 51 34 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35))))))),
    (0xffd4ffd0dfd8ffc0, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))))))),
    (0x8000800000000, .force 12 8 (.force 1 2 (.force 33 49 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10029_20000002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10029_20000020220000,
     True.intro⟩

public theorem win_19_20200040 : Winning 30 0x19 0x20200040 :=
  nodePacked 17 1 false
    [(0x2, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.force 37 45 (.force 9 57 (.force 13 49 (.force 15 14 (.fork 7 11 52))))))))))))),
    (0x4404, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 49 1 (.force 12 8 (.force 25 38 (.force 22 28 (.force 37 13 (.fork 41 45 60)))))))))),
    (0xfff4fff1dfd0bba0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x3000200050000, .force 2 1 (.force 51 34 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 42 62 (.force 43 40 (.force 39 47 (.force 27 15 (.force 59 11 (.fork 63 23 55))))))))))))),
    (0x8000800080000, .force 1 2 (.force 33 49 (.force 48 18 (.force 32 16 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10029_20000000240400,
     True.intro⟩

public theorem win_19_20200080 : Winning 30 0x19 0x20200080 :=
  nodePacked 17 1 false
    [(0x3000200050006, .force 51 34 (.force 35 19 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.fork 41 44 60))))))),
    (0xfff4fff1dfd0ff60, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x8000800080000, .force 12 8 (.force 1 2 (.force 33 49 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 12 8 (.force 9 6 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_20200200 : Winning 30 0x19 0x20200200 :=
  nodePacked 17 1 false
    [(0x3000000000002, .force 12 8 (.force 51 34 (.force 25 38 (.force 19 35 (.force 16 18 (.force 28 22 (.force 20 24 (.fork 60 40 44)))))))),
    (0x200050004, .force 51 34 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 5 (.force 37 52 (.force 39 36 (.fork 15 11 27))))))))))),
    (0xfff4fff1dfd0fde0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x8000800080000, .force 12 8 (.force 1 2 (.force 33 49 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10029_20000200200400,
     True.intro⟩

public theorem win_19_20200400 : Winning 30 0x19 0x20200400 :=
  nodePacked 17 1 false
    [(0x2005000300050006, .force 51 34 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54))))))),
    (0xdff2fdf8dfd0fbe0, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x8020000080000, .force 12 8 (.force 1 2 (.force 33 49 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_20201000 : Winning 30 0x19 0x20201000 :=
  nodePacked 15 1 false
    [(0x7fffbfffdddd6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 17, 25, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_40448000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_44408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200040408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000040408000,
     True.intro⟩

public theorem win_19_20204000 : Winning 30 0x19 0x20204000 :=
  nodePacked 17 1 false
    [(0x3000384050006, .force 12 8 (.force 51 34 (.force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))))),
    (0xfff4fff05bd0bfe0, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x8000800080000, .force 12 8 (.force 1 2 (.force 33 49 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_20208000 : Winning 30 0x19 0x20208000 :=
  nodePacked 17 1 false
    [(0x7000200050006, .force 12 8 (.force 6 9 (.force 51 34 (.force 38 25 (.force 22 54 (.force 35 19 (.fork 41 44 60))))))),
    (0xfff0fff1dfd07fe0, .force 51 34 (.force 1 2 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x8000800080000, .force 12 8 (.force 1 2 (.force 33 49 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 12 8 (.force 9 6 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_20220000 : Winning 30 0x19 0x20220000 :=
  nodePacked 25 1 false
    [(0xcca6, .force 12 8 (.force 9 6 (.force 41 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))))),
    (0x240, .force 8 12 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.force 41 60 (.force 40 43 (.force 24 56 (.force 16 20 (.force 48 32 (.force 33 18 (.force 37 45 (.fork 26 15 27))))))))))))),
    (0xffffffffdddd2000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20800c_d00002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20800c_d00001,
     True.intro⟩

public theorem win_19_22200000 : Winning 30 0x19 0x22200000 :=
  nodePacked 17 1 false
    [(0x2, .force 34 51 (.force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 18 50 (.force 16 19 (.fork 48 32 33))))))))),
    (0xfff4ffd1ddd0dfe0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0xb002e000d2000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10029_20002000200004,
     True.intro⟩

public theorem win_19_40200100 : Winning 30 0x19 0x40200100 :=
  nodePacked 48 1 false
    [(0xfff2fff0bfd0fee0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100208000,
     True.intro⟩

public theorem win_19_40201000 : Winning 30 0x19 0x40201000 :=
  nodePacked 60 1 false
    [(0xcfeec00cbe8f6304, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x20002ee000008ce0, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 1 2 (.force 34 35 (.fork 17 49 51)))))))),
    (0x400000, .force 20 40 (.force 52 36 (.force 48 56 (.force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))),
    (0x200000000, .force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 22 41 (.force 37 7 (.force 42 47 (.fork 2 1 62))))))))]
    [1, 20, 24, 32, 36, 40, 44, 48, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_100000002000021,
     moveForcesPacked 22 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_2004408040_1804000000088),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_100000012000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_100000002800001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_100000002080001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_100000082000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_10000000a000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_100000002400001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_100000002040001,
     True.intro⟩

public theorem win_19_80200100 : Winning 30 0x19 0x80200100 :=
  nodePacked 48 1 false
    [(0xfff0fff07bd8fee0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x2000004000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100204000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100208000,
     True.intro⟩

public theorem win_19_80201000 : Winning 30 0x19 0x80201000 :=
  nodePacked 48 1 false
    [(0xdff0fdf87fd0efe0, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000020000080000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_81000000200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_81000000200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_81000000200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_81000000200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_81000000200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_81000000200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_81000000200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_81000000200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_81000000204000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_81000000208000,
     True.intro⟩

public theorem win_19_84200000 : Winning 30 0x19 0x84200000 :=
  nodePacked 16 1 false
    [(0x2, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 14 50))))))))),
    (0x4, .force 12 8 (.force 6 9 (.force 48 32 (.force 18 33 (.force 19 17 (.force 24 36 (.force 28 20 (.force 35 51 (.force 44 60 (.force 38 41 (.fork 22 25 54))))))))))),
    (0xfff2fff07350ffe0, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0xd000f088e0000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_100200002 : Winning 30 0x19 0x100200002 :=
  nodePacked 41 2 false
    [(0xedf7fdb6ed97eca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))))),
    (0x208004802080240, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x10000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 22 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24)))))))))))]
    [8, 12, 60] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000080082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000088002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_8000020000080002,
     True.intro⟩

public theorem win_19_100200020 : Winning 30 0x19 0x100200020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0xffd0ffd0ffd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_2220100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_20220100,
     True.intro⟩

public theorem win_19_100200080 : Winning 30 0x19 0x100200080 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0xfff0fff0ffd0ff60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_100200100 : Winning 30 0x19 0x100200100 :=
  nodePacked 48 1 false
    []
    [1, 2, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200014,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100220100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100240100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100280100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_300200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_500200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_900200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200006,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200024,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200140,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200180,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100220004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100600100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a00100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_300200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2100200004,
     moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11049_4100200300),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_20000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_40000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200044,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200404,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200900,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100240004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100600004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_104200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_500200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_40000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_400000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200084,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200804,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100208004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100280004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100a00004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_108200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_180200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_800000100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8000000100200004,
     True.intro⟩

public theorem win_19_100200200 : Winning 30 0x19 0x100200200 :=
  nodePacked 51 1 false
    [(0x2, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 62 (.fork 34 17 46))))))))))),
    (0x4, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 5 (.force 37 52 (.force 36 39 (.force 48 24 (.fork 15 11 26))))))))))),
    (0xfff0fff0ffd0fde0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600050000, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.force 10 15 (.fork 2 1 14))))))))),
    (0x20000, .force 2 1 (.force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 59 55 (.force 11 27 (.force 7 15 (.force 5 6 (.force 37 52 (.force 49 13 (.force 48 50 (.fork 33 18 45)))))))))))))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_200200180,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_200200900,
     True.intro⟩

public theorem win_19_100200400 : Winning 30 0x19 0x100200400 :=
  nodePacked 51 1 false
    [(0x7000600054006, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54)))))),
    (0xfff0fff0ffd0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x40, .force 2 1 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 42 62 (.fork 34 17 46)))))))),
    (0x20000, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0x800080000, .force 2 1 (.force 34 17 (.force 18 50 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_100201000 : Winning 30 0x19 0x100201000 :=
  nodePacked 15 1 false
    [(0xfffffffeffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800408100,
     True.intro⟩

public theorem win_19_100204000 : Winning 30 0x19 0x100204000 :=
  nodePacked 51 1 false
    [(0x7000600050406, .force 12 8 (.force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54)))))),
    (0xfff0fff0ffd0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x40, .force 2 1 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 42 62 (.fork 34 17 46)))))))),
    (0x20000, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0x800080000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_100208000 : Winning 30 0x19 0x100208000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0xfff0fff0ffd07fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_200200100 : Winning 30 0x19 0x200200100 :=
  nodePacked 15 1 false
    [(0xfffffffdffdf7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400400840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400400820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400400810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400400c00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400400a00,
     True.intro⟩

public theorem win_19_200201000 : Winning 30 0x19 0x200201000 :=
  nodePacked 15 1 false
    [(0xfffffffdffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1099_400408140),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400408100,
     True.intro⟩

public theorem win_19_400200100 : Winning 30 0x19 0x400200100 :=
  nodePacked 12 1 false
    [(0x800, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))),
    (0xfffffffbffdf2000, .force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14))))]
    [1, 2, 5, 6, 7, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_10000200014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_10000200104,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_10000200024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_10000200204,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_10000202004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_10000200044,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_10000200404,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_10000200804,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_10000208004,
     True.intro⟩

public theorem win_19_400201000 : Winning 30 0x19 0x400201000 :=
  nodePacked 15 1 false
    [(0xfffffffbffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200408100,
     True.intro⟩

public theorem win_19_800200100 : Winning 30 0x19 0x800200100 :=
  nodePacked 48 1 false
    [(0xdff0fdf0ffd0fee0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [1, 2, 16, 17, 18, 19, 32, 33, 34, 41, 49, 50, 51, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200802,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200804,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200810,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200820,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200840,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200880,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200900,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200a00,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100200c00,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_4100204000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100202800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100204800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100208800,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80000100204000,
     True.intro⟩

public theorem win_19_800201000 : Winning 30 0x19 0x800201000 :=
  nodePacked 15 1 false
    [(0xfffffff7ffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100408100,
     True.intro⟩

public theorem win_19_1000200002 : Winning 30 0x19 0x1000200002 :=
  nodePacked 41 2 false
    [(0xedf7fd07ed97eca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))))),
    (0x208002810080000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 54))))))))))),
    (0x8002000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 22 60 (.force 42 62 (.force 43 40 (.force 38 54 (.force 46 34 (.fork 63 23 29))))))))))),
    (0x4000000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 7 11 52))))))))))))),
    (0x1000000000000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [6, 8, 9, 12, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20008000402,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20008000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20008000022,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20008008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_60008000002,
     True.intro⟩

public theorem win_19_1000200004 : Winning 30 0x19 0x1000200004 :=
  nodePacked 15 1 false
    [(0xffffffefffdf7302, .force 7 11 (.fork 5 6 10)),
    (0x40, .force 11 7 (.force 10 5 (.fork 8 9 12))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x800, .force 5 10 (.force 6 7 (.fork 12 8 9)))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000400042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000400012,
     True.intro⟩

public theorem win_19_1000200020 : Winning 30 0x19 0x1000200020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0xffd0ffc1ffd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 37 45 (.force 7 52 (.force 15 11 (.fork 48 18 26))))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_3220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_21220000,
     True.intro⟩

public theorem win_19_1000200040 : Winning 30 0x19 0x1000200040 :=
  nodePacked 51 1 false
    [(0x6, .force 17 34 (.force 19 35 (.force 18 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 41 60 (.force 11 56 (.force 15 7 (.fork 48 33 37))))))))))),
    (0xfff0ffe1ffd0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000200054400, .force 2 1 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 42 62 (.fork 34 17 46)))))))),
    (0x400020000, .force 1 2 (.force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 5 (.force 37 49 (.force 7 52 (.fork 15 11 14)))))))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1240080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1240800,
     True.intro⟩

public theorem win_19_1000200080 : Winning 30 0x19 0x1000200080 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfff0ffe1ffd0ff60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_1000200100 : Winning 30 0x19 0x1000200100 :=
  nodePacked 48 1 false
    [(0xfff0ffe0ffd8fee0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100240010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100240100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100240002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100240020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100240200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100240004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100240040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100240400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100248000,
     True.intro⟩

public theorem win_19_1000200200 : Winning 30 0x19 0x1000200200 :=
  nodePacked 51 1 false
    [(0x6, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.force 17 34 (.force 18 16 (.force 26 30 (.force 11 56 (.force 15 7 (.fork 27 24 39))))))))))),
    (0xfff0ffe1ffd0fde0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600050000, .force 2 1 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))))),
    (0x20000, .force 2 1 (.force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 59 55 (.force 11 27 (.force 7 15 (.force 5 6 (.force 37 52 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))))))))))))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_201200080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_201200800,
     True.intro⟩

public theorem win_19_1000200400 : Winning 30 0x19 0x1000200400 :=
  nodePacked 51 1 false
    [(0x3000600070006, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff0ffe1ffd0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4000000004040, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 50 48 (.force 12 8 (.force 38 25 (.force 9 6 (.force 14 26 (.fork 13 5 15))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 41 60 (.fork 9 6 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_1000201000 : Winning 30 0x19 0x1000201000 :=
  nodePacked 48 1 false
    [(0xfff0ffa0fdd8efe0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4004002000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000240010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000240100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000240002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000240020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000240200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000240004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000240040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000240400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000248000,
     True.intro⟩

public theorem win_19_1000204000 : Winning 30 0x19 0x1000204000 :=
  nodePacked 51 1 false
    [(0x3000600070006, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff0ffe1ffd0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4000000000440, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x800080000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_1000208000 : Winning 30 0x19 0x1000208000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfff0ffe1ffd07fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000001002 : Winning 30 0x19 0x2000001002 :=
  nodePacked 21 2 false
    [(0x7777200275576664, .force 55 38 (.force 63 42 (.force 23 43 (.force 51 59 (.force 19 35 (.force 27 31 (.fork 39 7 15))))))),
    (0x80008080, .force 55 38 (.force 63 42 (.force 23 43 (.force 22 20 (.force 51 59 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))))),
    (0x808509c0a080900, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 18 30 (.force 16 31 (.fork 48 32 33))))))))))))]
    [23, 32, 38, 40, 41, 42, 43, 47, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2000801002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2100001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_6000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_12000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_22000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_42000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_82000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_802000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_80002000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_8000002000001002,
     True.intro⟩

public theorem win_19_2000001004 : Winning 30 0x19 0x2000001004 :=
  nodePacked 15 1 false
    [(0xffffffdfffff6302, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4000008042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4000008022,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4000008012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4000008202,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4000008102,
     True.intro⟩

public theorem win_19_2000001020 : Winning 30 0x19 0x2000001020 :=
  nodePacked 21 1 false
    [(0x3000000000500006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0x4fff70deff0fefc0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x8b0100800000, .force 38 55 (.force 42 63 (.force 46 34 (.force 2 1 (.force 62 22 (.force 14 30 (.force 10 6 (.fork 26 50 58)))))))),
    (0x40000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000001040 : Winning 30 0x19 0x2000001040 :=
  nodePacked 60 1 false
    [(0x200000006, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))),
    (0x2fffd0ddff0fefa0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x10000100000, .force 1 2 (.force 41 22 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))))),
    (0xc0002e0000e00000, .force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000001080 : Winning 30 0x19 0x2000001080 :=
  nodePacked 60 1 false
    [(0x6, .force 22 41 (.force 20 40 (.force 21 23 (.force 52 36 (.force 48 56 (.force 32 16 (.force 42 63 (.force 33 18 (.force 34 35 (.fork 38 46 55)))))))))),
    (0xfffd8ddff0fef60, .force 22 41 (.force 2 1 (.force 42 62 (.force 20 40 (.fork 21 23 63))))),
    (0x10000100000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 38 55 (.force 54 6 (.force 51 57 (.fork 34 17 46)))))))),
    (0xe000260000a00000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x200000000, .force 1 2 (.force 20 40 (.force 41 22 (.force 52 36 (.force 21 61 (.force 48 56 (.force 32 16 (.force 38 55 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.fork 57 9 54)))))))))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_1000202000008,
     True.intro⟩

public theorem win_19_2000001100 : Winning 30 0x19 0x2000001100 :=
  nodePacked 21 1 false
    [(0x3000000000000002, .force 55 38 (.force 63 42 (.force 23 43 (.force 20 22 (.force 7 39 (.force 36 52 (.force 15 11 (.fork 5 6 10)))))))),
    (0x4, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 7 5 (.force 11 15 (.force 41 60 (.force 1 61 (.force 26 56 (.force 31 16 (.force 19 27 (.fork 35 44 51))))))))))))),
    (0xfeff0dfff8fee60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4010090000500080, .force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x20000000000, .force 38 55 (.force 2 1 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))),
    (0x40000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000001200 : Winning 30 0x19 0x2000001200 :=
  nodePacked 60 1 false
    [(0x6, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))),
    (0xc2002e0002e02020, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 1 2 (.force 34 35 (.fork 17 49 51)))))))),
    (0x2dffd0ddfd0fcdc0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x10200100000, .force 1 2 (.force 41 22 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000001400 : Winning 30 0x19 0x2000001400 :=
  nodePacked 60 1 false
    [(0x200000006, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))),
    (0x2fffd0ddff0febe0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x10000100000, .force 1 2 (.force 41 22 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))))),
    (0xc0002e0000e00000, .force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000001800 : Winning 30 0x19 0x2000001800 :=
  nodePacked 21 1 false
    [(0x7000000010500006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0xfffe1dfef0fe7e0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x1a0000800000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 10 14 (.fork 5 7 15))))))),
    (0x40000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000003000 : Winning 30 0x19 0x2000003000 :=
  nodePacked 15 1 false
    [(0xfffdffdffdff4306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 25, 49] (by decide +kernel)
    ⟨moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108d_400000c042),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000c020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000c010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000c200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000c100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400400c000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400400000c000,
     True.intro⟩

public theorem win_19_2000005000 : Winning 30 0x19 0x2000005000 :=
  nodePacked 15 1 false
    [(0xffffffdfffff2306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000a040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000a020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000a010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000a200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000a100,
     True.intro⟩

public theorem win_19_2000009000 : Winning 30 0x19 0x2000009000 :=
  nodePacked 48 1 false
    [(0xfff4ffd0fff00fe0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 13, 14, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1100d_1001000000400012),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000002000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_b000002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_d000002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000002000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000002000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000002000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000002000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000002000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000002000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_9000002008000,
     True.intro⟩

end TicTacToe.Qubic
