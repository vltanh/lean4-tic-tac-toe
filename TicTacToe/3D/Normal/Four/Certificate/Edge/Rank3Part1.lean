module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_19_288000 : Winning 30 0x19 0x288000 :=
  nodePacked 20 1 false
    [(0xefeeceeebec66ee6, .force 12 8 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x1000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x1000, .force 1 2 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x11201140010000, .force 12 8 (.force 9 6 (.force 60 40 (.force 44 28 (.force 41 22 (.force 25 57 (.fork 38 35 51))))))),
    (0x10000000000, .force 12 8 (.force 1 2 (.force 9 6 (.force 13 5 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 41 22 (.force 25 57 (.force 26 27 (.force 37 49 (.fork 38 39 51))))))))))))),
    (0x1000100000000000, .force 12 8 (.force 1 2 (.force 9 6 (.force 36 52 (.force 48 24 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_300002 : Winning 30 0x19 0x300002 :=
  nodePacked 41 2 false
    [(0xedf7fdb7ed87eca4, .force 22 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 19 28 35)))))),
    (0x208000800080000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 54))))))))))),
    (0x2000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 22 60 (.force 42 62 (.force 43 40 (.force 38 54 (.force 46 34 (.fork 63 23 29))))))))))),
    (0x1000000010000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 49 13 (.fork 48 18 50))))))))))]
    [6, 8, 9, 12, 22, 38] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_a0000000402,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_a0000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_a0000000022,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_a0000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_e0000000002,
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208809_a0004000082),
     True.intro⟩

public theorem win_19_300020 : Winning 30 0x19 0x300020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xffd0ffd1ff00ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))))]
    [22, 23, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_720000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_b20000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_2320000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_20320000,
     True.intro⟩

public theorem win_19_300040 : Winning 30 0x19 0x300040 :=
  nodePacked 51 1 false
    [(0x4000000000004, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 49 1 (.force 12 8 (.force 25 38 (.force 37 13 (.force 41 45 (.fork 22 28 60)))))))))),
    (0xfff2fff0dd00ffa0, .force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50))))),
    (0x1000000090000, .force 17 34 (.force 12 8 (.force 25 38 (.force 1 2 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x600060000, .force 1 2 (.force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 5 (.force 37 49 (.force 7 52 (.fork 15 11 14))))))))))),
    (0x122000000, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))]
    [1, 22, 23, 35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_340002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_740000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_b40000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_340800,
     True.intro⟩

public theorem win_19_300100 : Winning 30 0x19 0x300100 :=
  nodePacked 48 1 false
    [(0xfff2fff0ff00fee0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 22, 23, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100220010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100220100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100220002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100220020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100220200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100700000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100b00000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100220004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100220040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100220400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100228000,
     True.intro⟩

public theorem win_19_300200 : Winning 30 0x19 0x300200 :=
  nodePacked 51 1 false
    [(0x2, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 62 (.fork 34 17 46))))))))))),
    (0x4, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 5 (.force 37 52 (.force 39 36 (.fork 15 11 27)))))))))),
    (0xfff0fff1ff00fde0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600050000, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.force 10 15 (.fork 2 1 14))))))))),
    (0x20000, .force 2 1 (.force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 59 55 (.force 11 27 (.force 7 15 (.force 5 6 (.force 37 52 (.force 32 47 (.force 49 13 (.fork 48 16 50)))))))))))))))))]
    [19, 22, 23, 35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_200300080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_200700000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_200b00000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_200300800,
     True.intro⟩

public theorem win_19_300400 : Winning 30 0x19 0x300400 :=
  nodePacked 51 1 false
    [(0x7000600060006, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff0fff1ff00bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x14040, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x800080000, .force 2 1 (.force 34 17 (.force 18 50 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))))]
    [22, 23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_400700000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_400b00000,
     True.intro⟩

public theorem win_19_301000 : Winning 30 0x19 0x301000 :=
  nodePacked 15 1 false
    [(0xffffffffff0f6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 22, 23] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_c08040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_c08020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_c08010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_c08200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_c08100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_e08000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_d08000,
     True.intro⟩

public theorem win_19_308000 : Winning 30 0x19 0x308000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xfff0fff1ff007fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [22, 23] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000000700000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8000000b00000,
     True.intro⟩

public theorem win_19_600100 : Winning 30 0x19 0x600100 :=
  nodePacked 48 1 false
    [(0xdff0fdf8ff00fee0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x2002020000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 20, 23, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100600002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100600004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100600010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100600020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100600040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100700000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100e00000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100600100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100600200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100600400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100608000,
     True.intro⟩

public theorem win_19_601000 : Winning 30 0x19 0x601000 :=
  nodePacked 15 1 false
    [(0xffffffffff0f6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_608040,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1099_608120),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_608010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_608200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_608100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_e08000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_708000,
     True.intro⟩

public theorem win_19_700000 : Winning 30 0x19 0x700000 :=
  nodePacked 23 1 false
    [(0x2000020000004004, .force 12 8 (.force 6 9 (.force 7 5 (.force 39 55 (.force 43 63 (.force 35 47 (.force 51 19 (.fork 15 11 27)))))))),
    (0xdffffdffff0f0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0xa000, .force 1 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 55 39 (.force 63 43 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))))))]
    [1, 5, 6, 7, 8, 9, 10, 12] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_23001_22200100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_23001_22200200,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_23001_22200020,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_23001_22200002,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_23001_22204000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_23001_22200400,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_23001_22200040,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_23001_22208000,
     True.intro⟩

public theorem win_19_a00002 : Winning 30 0x19 0xa00002 :=
  nodePacked 41 2 false
    [(0xedf7fdb7ed17eca4, .force 22 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 19 28 35)))))),
    (0x208004802080240, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x1000, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 42 47 (.force 26 15 (.force 58 10 (.force 63 53 (.force 62 61 (.force 50 54 (.fork 38 14 44))))))))))))))),
    (0x1000000010000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [8, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_30000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_70000000002,
     True.intro⟩

public theorem win_19_a00004 : Winning 30 0x19 0xa00004 :=
  nodePacked 22 1 false
    [(0xedf7fdb7ed17a8a2, .force 41 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 19 28 35)))))),
    (0x208004802084640, .force 60 41 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x10001100, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x20000000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 25 51 (.force 37 52 (.force 13 49 (.fork 15 11 14)))))))),
    (0x1000000000000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 37 52 (.force 39 36 (.force 51 25 (.fork 15 11 27))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_a00020 : Winning 30 0x19 0xa00020 :=
  nodePacked 20 1 false
    [(0xefceeecfee4eeec6, .force 12 8 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0x1000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x10001000, .force 52 36 (.force 60 40 (.force 22 41 (.force 37 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))),
    (0x11001000010000, .force 12 8 (.force 9 6 (.force 60 40 (.force 44 28 (.force 41 22 (.force 25 57 (.fork 38 35 51))))))),
    (0x10000000000, .force 12 8 (.force 6 9 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 25 19 (.fork 38 51 54))))))))),
    (0x1000100000000000, .force 12 8 (.force 1 2 (.force 9 6 (.force 36 52 (.force 48 24 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21003_2020200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21003_20000020200020,
     True.intro⟩

public theorem win_19_a00040 : Winning 30 0x19 0xa00040 :=
  nodePacked 20 1 false
    [(0xefeeeeefee4eeea6, .force 12 8 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0x1000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x10011000, .force 52 36 (.force 60 40 (.force 22 41 (.force 37 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))),
    (0x10001000000000, .force 12 8 (.force 1 2 (.force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 5 (.force 37 49 (.force 33 45 (.force 48 18 (.fork 15 14 26))))))))))))),
    (0x1000100000000000, .force 12 8 (.force 1 2 (.force 36 52 (.force 48 24 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x1000000000000, .force 12 8 (.force 1 2 (.force 36 52 (.force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 5 (.fork 37 39 49)))))))))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21003_420200200,
     True.intro⟩

public theorem win_19_a00080 : Winning 30 0x19 0xa00080 :=
  nodePacked 20 1 false
    [(0xef6eee4efe0eee66, .force 12 8 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x1000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x401000, .force 2 1 (.force 52 36 (.force 60 40 (.force 48 56 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))),
    (0x11003100010000, .force 12 8 (.force 6 9 (.force 60 40 (.force 22 41 (.force 38 54 (.force 25 51 (.fork 28 19 44))))))),
    (0x10000000000, .force 12 8 (.force 6 9 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 25 19 (.fork 38 51 54))))))))),
    (0x1000100000000000, .force 12 8 (.force 1 2 (.force 36 52 (.force 48 24 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21003_200020202000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21003_2000000020202000,
     True.intro⟩

public theorem win_19_a00100 : Winning 30 0x19 0xa00100 :=
  nodePacked 48 1 false
    [(0xfff0fff0ff08fee0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 20, 22, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a00002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a00004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a00010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a00020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a00040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100b00000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100e00000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a00100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a00200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a00400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100a08000,
     True.intro⟩

public theorem win_19_a00200 : Winning 30 0x19 0xa00200 :=
  nodePacked 60 1 false
    [(0xefeeeeefee4ee0e6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x1000011011100, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x100000000c00, .force 1 2 (.force 8 12 (.force 40 20 (.force 22 41 (.force 56 24 (.force 48 52 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))),
    (0x10011000100000, .force 22 41 (.force 12 8 (.force 28 44 (.force 25 19 (.force 38 51 (.force 6 54 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_a00400 : Winning 30 0x19 0xa00400 :=
  nodePacked 20 1 false
    [(0xefeeeeefee4ee0e6, .force 12 8 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0x1000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x10001200, .force 60 40 (.force 22 41 (.force 52 36 (.force 37 7 (.force 48 56 (.force 26 15 (.fork 18 30 33))))))),
    (0x11001000010800, .force 12 8 (.force 9 6 (.force 60 40 (.force 44 28 (.force 41 22 (.force 25 57 (.fork 38 35 51))))))),
    (0x10000000000, .force 12 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 6 9 54))))))))),
    (0x1000100000000000, .force 2 1 (.force 12 8 (.force 36 52 (.force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_a01000 : Winning 30 0x19 0xa01000 :=
  nodePacked 48 1 false
    [(0xdff0fdf8ff00efe0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2004020000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [1, 2, 16, 17, 18, 20, 22, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000a00002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000a00004,
     moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11049_1000000a00210),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000a00020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000a00040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000b00000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000e00000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000a00100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000a00200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000a00400,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1100b_1000020208004),
     True.intro⟩

public theorem win_19_a04000 : Winning 30 0x19 0xa04000 :=
  nodePacked 22 1 false
    [(0xedb7fdb7ed17a8a2, .force 41 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0x248004802080644, .force 60 41 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x10001100, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x1000020000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 38 54 (.force 37 52 (.force 36 39 (.force 48 24 (.fork 15 11 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_a08000 : Winning 30 0x19 0xa08000 :=
  nodePacked 20 1 false
    [(0xefeeceeebe4e6ee6, .force 12 8 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x1000100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x1000, .force 1 2 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x11201140010000, .force 12 8 (.force 9 6 (.force 60 40 (.force 44 28 (.force 41 22 (.force 25 57 (.fork 38 35 51))))))),
    (0x10000000000, .force 12 8 (.force 6 9 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 25 19 (.fork 38 51 54))))))))),
    (0x1000100000000000, .force 12 8 (.force 1 2 (.force 9 6 (.force 36 52 (.force 48 24 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_b00000 : Winning 30 0x19 0xb00000 :=
  nodePacked 22 1 false
    [(0x8000800000cca6, .force 12 8 (.force 41 60 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 19 28 35)))))),
    (0x240, .force 2 1 (.force 8 12 (.force 42 62 (.force 41 60 (.force 40 43 (.force 59 25 (.force 56 24 (.force 26 11 (.fork 58 10 57))))))))),
    (0xff7fff7fff0f2000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_d00800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_d08000,
     True.intro⟩

public theorem win_19_e00000 : Winning 30 0x19 0xe00000 :=
  nodePacked 20 1 false
    [(0xefeeeecfee0eee66, .force 36 52 (.force 12 8 (.force 24 48 (.force 60 40 (.fork 28 16 44))))),
    (0x1080, .force 2 1 (.force 52 36 (.force 60 40 (.force 48 56 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))),
    (0x100, .force 1 2 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x1011113011010000, .force 12 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_1200002 : Winning 30 0x19 0x1200002 :=
  nodePacked 41 2 false
    [(0xecf7fcb7ec97eca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))))),
    (0x2000240, .force 8 12 (.force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 47 42 (.force 43 39 (.force 63 23 (.fork 15 26 31))))))))))))),
    (0x208004810080000, .force 60 22 (.force 20 40 (.force 52 36 (.force 12 8 (.force 56 48 (.force 11 26 (.force 6 9 (.fork 7 5 15)))))))),
    (0x1000000000000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [8, 12, 22, 40, 56] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_28000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_28000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_68000000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_28000800002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_80028000000002,
     True.intro⟩

public theorem win_19_1200004 : Winning 30 0x19 0x1200004 :=
  nodePacked 15 1 false
    [(0xfffffffffedf7302, .force 7 11 (.fork 5 6 10)),
    (0x40, .force 11 7 (.force 10 5 (.fork 8 9 12))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x800, .force 5 10 (.force 6 7 (.fork 12 8 9)))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8400042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8400012,
     True.intro⟩

public theorem win_19_1200020 : Winning 30 0x19 0x1200020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xffd0ffd1fed0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 52 7 20)))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1020220000,
     True.intro⟩

public theorem win_19_1200040 : Winning 30 0x19 0x1200040 :=
  nodePacked 51 1 false
    [(0x4000000000004, .force 12 8 (.force 25 38 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 49 1 (.force 37 13 (.force 41 45 (.fork 22 28 60)))))))))),
    (0xfff0fff1fed0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000000004400, .force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50))))),
    (0x1000000090000, .force 17 34 (.force 12 8 (.force 25 38 (.force 1 2 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x600060000, .force 1 2 (.force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 5 (.force 37 49 (.force 7 52 (.fork 15 11 14)))))))))))]
    [1, 35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000240002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000240800,
     True.intro⟩

public theorem win_19_1200080 : Winning 30 0x19 0x1200080 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xfff0fff1fed0ff60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_1200100 : Winning 30 0x19 0x1200100 :=
  nodePacked 15 1 false
    [(0xfefffefffedf7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10, 40, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8400840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8400820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8400810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8400c00,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1189_8400a10),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80008400800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000008400800,
     True.intro⟩

public theorem win_19_1200200 : Winning 30 0x19 0x1200200 :=
  nodePacked 51 1 false
    [(0x2, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 62 (.fork 34 17 46))))))))))),
    (0x4, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 5 (.force 37 52 (.force 39 36 (.fork 15 11 27)))))))))),
    (0xfff0fff1fed0fde0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600050000, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))))))]
    [17, 19, 35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1200200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1200200080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1200200800,
     True.intro⟩

public theorem win_19_1200400 : Winning 30 0x19 0x1200400 :=
  nodePacked 51 1 false
    [(0x7000600060006, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff0fff1fed0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x14040, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 12 8 (.force 25 38 (.force 13 37 (.fork 9 5 6))))))),
    (0x800000000, .force 2 1 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 19 28 (.force 16 18 (.force 32 48 (.force 42 62 (.force 37 47 (.force 52 7 (.force 36 20 (.fork 40 43 44)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_1201000 : Winning 30 0x19 0x1201000 :=
  nodePacked 48 1 false
    [(0xdff0fdf8fed0efe0, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000020000080000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200200002,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1100b_1000200200024),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200208000,
     True.intro⟩

public theorem win_19_1204000 : Winning 30 0x19 0x1204000 :=
  nodePacked 48 1 false
    [(0xfff2fff0fed0bfe0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4001000200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4001000200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4001000200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4001000200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4001000200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4001000200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4001000200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4001000200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4001000208000,
     True.intro⟩

public theorem win_19_1208000 : Winning 30 0x19 0x1208000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xfff0fff1fed07fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2200100 : Winning 30 0x19 0x2200100 :=
  nodePacked 15 1 false
    [(0xf7fffbffdddd7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10, 17, 29, 42, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4400840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4400820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4400810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4400c00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4400a00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4440800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_44400800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20004400800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000004400800,
     True.intro⟩

public theorem win_19_2201000 : Winning 30 0x19 0x2201000 :=
  nodePacked 15 1 false
    [(0xfff7ffbfdddd6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 17, 29, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4448000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_44408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2004408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000004408000,
     True.intro⟩

public theorem win_19_2400002 : Winning 30 0x19 0x2400002 :=
  nodePacked 21 2 false
    [(0x488849c400802004, .force 42 63 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x200000000000e20, .force 8 12 (.force 63 42 (.force 55 38 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15)))))))),
    (0x3577b03bed17c000, .force 12 8 (.force 6 9 (.force 55 38 (.force 63 42 (.force 59 51 (.force 23 43 (.fork 7 5 39))))))),
    (0x20000000000, .force 12 8 (.force 55 38 (.force 63 42 (.force 59 51 (.force 43 23 (.force 11 27 (.force 15 7 (.force 5 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))))))]
    [6, 7, 8, 12, 19, 28, 42, 63] (by decide +kernel)
    ⟨moveForcesPacked 38 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601048_8000000800211),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2400082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2400102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2401002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2480002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_12400002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_40002400002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_8000000002400002,
     True.intro⟩

public theorem win_19_2400004 : Winning 30 0x19 0x2400004 :=
  nodePacked 15 1 false
    [(0xbffffbffedb77302, .force 7 11 (.fork 5 6 10)),
    (0x40, .force 11 7 (.force 10 5 (.fork 8 9 12))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x800, .force 5 10 (.force 6 7 (.fork 12 8 9)))]
    [5, 7, 19, 28, 42, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4200042,
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_900b_2402104),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4210002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_84200002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_20004200002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000004200002,
     True.intro⟩

public theorem win_19_2400020 : Winning 30 0x19 0x2400020 :=
  nodePacked 48 1 false
    [(0xe000600062206, .force 12 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfff0fff8edb0ddc0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [19, 28, 32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000420080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2002002100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000420100,
     True.intro⟩

public theorem win_19_2400040 : Winning 30 0x19 0x2400040 :=
  nodePacked 48 1 false
    [(0xe000600060006, .force 12 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xffb0ffb8edb0ffa0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [19, 28, 32, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000440080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2002003000000,
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600020_21000000803000),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2004440000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_200b000000,
     True.intro⟩

public theorem win_19_2400080 : Winning 30 0x19 0x2400080 :=
  nodePacked 48 1 false
    [(0xe000600060006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xffe0ffd8edb0ff60, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [19, 28, 32, 37, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000480080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2002012000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000480100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2002480000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2010480000,
     True.intro⟩

public theorem win_19_2400100 : Winning 30 0x19 0x2400100 :=
  nodePacked 42 1 false
    [(0x777a9b3cd95eee0, .force 1 2 (.force 21 63 (.force 41 61 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 35 19 44))))))),
    (0x400020021000, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.force 38 55 (.force 44 35 (.force 36 32 (.fork 20 52 60)))))))),
    (0x400000000, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.force 38 55 (.force 44 35 (.force 32 36 (.force 47 37 (.force 45 46 (.force 60 20 (.force 15 30 (.force 5 10 (.fork 7 6 11))))))))))))),
    (0x7000120800000000, .force 2 1 (.force 21 63 (.force 38 55 (.force 34 46 (.force 18 50 (.force 48 33 (.force 16 32 (.fork 17 19 51))))))))]
    [1, 2, 19, 21, 28, 38, 51, 55, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_24000000014,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_24000000012,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_24800000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_64000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_124000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_24002000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_8024000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_800024000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_80024000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_8000024000000010,
     True.intro⟩

public theorem win_19_2400200 : Winning 30 0x19 0x2400200 :=
  nodePacked 48 1 false
    [(0xe000600062026, .force 12 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfdf0fdf8edb0ddc0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [19, 28, 32, 41, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2200400080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2003002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2200400100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_7002000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_b002000000,
     True.intro⟩

public theorem win_19_2400400 : Winning 30 0x19 0x2400400 :=
  nodePacked 48 1 false
    [(0xe000600060006, .force 12 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfff0fff8edb0fbe0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [19, 28, 32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2400400080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_2012002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2400400100,
     True.intro⟩

public theorem win_19_2401000 : Winning 30 0x19 0x2401000 :=
  nodePacked 15 1 false
    [(0xfff7ffbfedb76306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 19, 28, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4208040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4208020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4208010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4208200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4208100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4218000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_84208000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2004208000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000004208000,
     True.intro⟩

public theorem win_19_2404000 : Winning 30 0x19 0x2404000 :=
  nodePacked 48 1 false
    [(0xe004600060006, .force 12 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfff0ffb8e9b0bfe0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x4000000, .force 12 8 (.force 6 9 (.force 18 33 (.force 5 7 (.force 16 32 (.force 2 1 (.force 24 36 (.force 17 19 (.force 28 20 (.fork 34 50 51))))))))))]
    [19, 28, 32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4002000400080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_14002000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4002000400100,
     True.intro⟩

public theorem win_19_2408000 : Winning 30 0x19 0x2408000 :=
  nodePacked 48 1 false
    [(0xe000600060006, .force 12 8 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfff0fff8edb07fe0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [19, 28, 32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8002000400080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_18002000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8002000400100,
     True.intro⟩

public theorem win_19_2480000 : Winning 30 0x19 0x2480000 :=
  nodePacked 28 1 false
    [(0x20002000000e6e6, .force 12 8 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0xf5fff9ffedb70800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [8, 12, 42, 59] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1800c_84200002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1800c_84200001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1800c_20084200000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1800c_2000000084200000,
     True.intro⟩

public theorem win_19_4200002 : Winning 30 0x19 0x4200002 :=
  nodePacked 41 2 false
    [(0xedb7edb7699eeca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))),
    (0x248004802000240, .force 12 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48)))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x1000100010000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 49 13 (.fork 48 18 50))))))))))]
    [8, 12, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_24000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_24000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_24800000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_124000000002,
     True.intro⟩

public theorem win_19_4200004 : Winning 30 0x19 0x4200004 :=
  nodePacked 60 1 false
    [(0xefeeeecf6ace6ee2, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001100, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x11013001108000, .force 22 41 (.force 12 8 (.force 6 9 (.force 28 44 (.force 38 54 (.fork 25 19 51)))))),
    (0x100000000000, .force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_1020000000100001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_1020010000000001,
     True.intro⟩

public theorem win_19_4200040 : Winning 30 0x19 0x4200040 :=
  nodePacked 60 1 false
    [(0xeeeeeeef6aceeea6, .force 20 40 (.force 36 52 (.force 12 8 (.force 28 44 (.fork 24 16 48))))),
    (0x10001000, .force 20 40 (.force 2 1 (.force 52 36 (.force 48 56 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))),
    (0x110010001000000, .force 1 2 (.force 41 22 (.force 12 8 (.force 44 28 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 5 (.force 37 49 (.force 45 33 (.fork 15 14 30))))))))))),
    (0x101000000000, .force 1 2 (.force 8 12 (.force 40 20 (.force 56 24 (.force 48 52 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))),
    (0x1000000000000, .force 1 2 (.force 41 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 44 28 (.force 38 35 (.force 37 39 (.force 33 45 (.force 17 49 (.fork 51 25 34)))))))))))]
    [8, 16, 20, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_1002000020000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_1002000000100001,
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004700000_18000000810001),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_1002010000000001,
     True.intro⟩

public theorem win_19_4200080 : Winning 30 0x19 0x4200080 :=
  nodePacked 51 1 false
    [(0x3000600060006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfff0fff17bd0ff60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37))))))),
    (0x4000000000000, .force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 35 19 44))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4000280010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_80004000280000,
     True.intro⟩

public theorem win_19_4200100 : Winning 30 0x19 0x4200100 :=
  nodePacked 51 1 false
    [(0xfff0fff17bd0fee0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000000000000, .force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 1 50)))))]
    [1, 2, 16, 17, 18, 19, 31, 33, 34, 35, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100200080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_80004100200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100200800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100201000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4100204000,
     True.intro⟩

public theorem win_19_4200200 : Winning 30 0x19 0x4200200 :=
  nodePacked 60 1 false
    [(0xefeeeecf6ace60e6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x11001100, .force 1 2 (.force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0x103000008c00, .force 1 2 (.force 8 12 (.force 40 20 (.force 56 24 (.force 48 52 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))),
    (0x10010000100000, .force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 5 7 (.force 10 15 (.fork 2 1 14))))))))),
    (0x1000000000000, .force 20 40 (.force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 7 5 (.fork 52 36 37)))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_1000000000102001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_1000010000002001,
     True.intro⟩

public theorem win_19_4200400 : Winning 30 0x19 0x4200400 :=
  nodePacked 51 1 false
    [(0x5000600040006, .force 12 8 (.force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54)))))),
    (0xfbf0fbf17bd0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000000004040, .force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 1 50))))),
    (0x20000, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 12 8 (.force 25 38 (.force 13 37 (.fork 9 5 6))))))),
    (0x800000000, .force 2 1 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 19 28 (.force 16 18 (.force 32 48 (.force 42 62 (.force 37 47 (.force 52 7 (.force 36 20 (.fork 40 43 44)))))))))))))))]
    [16, 31, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_4400200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_80004400200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_44400200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_404400200000,
     True.intro⟩

public theorem win_19_4201000 : Winning 30 0x19 0x4201000 :=
  nodePacked 15 1 false
    [(0xfbfffbff7bde6306, .force 5 10 (.fork 7 6 11)),
    (0x400040000000000, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 16, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2488000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_12408000,
     True.intro⟩

public theorem win_19_4208000 : Winning 30 0x19 0x4208000 :=
  nodePacked 51 1 false
    [(0x2000600060006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfff0ffd17bd07fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37))))))),
    (0x4000000000000, .force 35 19 (.force 12 8 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))))]
    [16, 31, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8004000200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_88004000200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8004002200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8004000201000,
     True.intro⟩

public theorem win_19_4210000 : Winning 30 0x19 0x4210000 :=
  nodePacked 31 1 false
    [(0x1002000000800, .force 12 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0xfffeffdf7bde2000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [1, 2, 5, 6, 7, 8, 9, 10, 12, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84204000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84202000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84200400,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84200200,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84200100,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84200080,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84200040,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84200020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84200008,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84200002,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_19800_84200001,
     True.intro⟩

public theorem win_19_8200002 : Winning 30 0x19 0x8200002 :=
  nodePacked 41 2 false
    [(0xedf7fdb7e597eca4, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 51 38 (.fork 19 28 35)))))),
    (0x208004802080240, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x1000, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 38 44 (.force 47 42 (.force 43 39 (.force 63 23 (.fork 15 26 31))))))))))))),
    (0x1000000010000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [8, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_21000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_61000000002,
     True.intro⟩

public theorem win_19_8200004 : Winning 30 0x19 0x8200004 :=
  nodePacked 60 1 false
    [(0xefeeeeefe6ceeee2, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001100, .force 22 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x11011001110000, .force 22 41 (.force 12 8 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51)))))),
    (0x100000000000, .force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_8200020 : Winning 30 0x19 0x8200020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0xffd0ffd1f7d0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_8020220000,
     True.intro⟩

public theorem win_19_8200040 : Winning 30 0x19 0x8200040 :=
  nodePacked 33 1 false
    [(0xa000c000a4406, .force 12 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))),
    (0xfff4fff1f7d0bba0, .force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x10000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 18 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x40000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x1000000000000, .force 1 2 (.force 17 49 (.force 51 34 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 37 45 (.force 36 39 (.fork 52 7 20)))))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
