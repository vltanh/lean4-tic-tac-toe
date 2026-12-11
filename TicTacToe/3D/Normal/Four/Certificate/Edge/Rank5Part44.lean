module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20042c0000_40044080400000 : Winning 28 0x20042c0000 0x40044080400000 :=
  nodePacked 6 0 false
    [(0xfbc19997b907731, .force 17 16 (.force 48 15 (.force 33 3 (.force 1 49 (.fork 41 45 61))))),
    (0x2002220000000002, .force 48 15 (.force 3 33 (.force 12 9 (.force 17 16 (.force 24 36 (.fork 25 27 29)))))),
    (0x9001800000008888, .force 53 5 (.force 17 16 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 61 41 57)))))),
    (0x200030000, .force 5 53 (.force 4 7 (.force 15 48 (.force 0 10 (.force 12 8 (.force 13 14 (.fork 9 1 3)))))))]
    [2, 34, 46, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0040_40044080400004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0040_40044480400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0040_40444080400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0040_4040044080400000,
     True.intro⟩

public theorem win_20042c0000_4000044080400000 : Winning 28 0x20042c0000 0x4000044080400000 :=
  nodePacked 2 0 false
    [(0x30003, .force 48 15 (.force 3 33 (.force 51 35 (.fork 50 34 49)))),
    (0x8000c00300000008, .force 34 50 (.force 5 53 (.force 17 16 (.force 0 51 (.fork 15 10 48))))),
    (0x3fbe3b987b907fb0, .force 16 17 (.force 48 15 (.force 0 32 (.fork 3 1 33)))),
    (0x1000000008000, .force 53 5 (.force 17 16 (.force 25 29 (.force 24 27 (.force 49 13 (.force 61 57 (.fork 1 33 41)))))))]
    [6, 34, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0004_4000044080400040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0004_4000044480400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042c0004_4040044080400000,
     True.intro⟩

public theorem win_2004400210_200020002200002 : Winning 28 0x2004400210 0x200020002200002 :=
  nodePacked 61 0 false
    [(0xdde6fd9fd99d6505, .force 7 52 (.force 6 5 (.force 3 12 (.fork 15 11 48)))),
    (0x1000000009828, .force 52 7 (.force 36 20 (.force 30 18 (.force 38 39 (.force 14 50 (.force 6 54 (.force 2 10 (.fork 62 42 46)))))))),
    (0x180040000000c0, .force 30 18 (.force 15 48 (.force 60 45 (.force 62 63 (.force 14 46 (.force 12 13 (.force 0 8 (.force 10 5 (.fork 42 2 58)))))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_6014020004_22e80000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_6014020004_22780000,
     True.intro⟩

public theorem win_2004400210_200020002220000 : Winning 28 0x2004400210 0x200020002220000 :=
  nodePacked 29 0 false
    [(0xcceefddfd99d6505, .force 7 52 (.force 6 5 (.force 15 48 (.fork 3 11 12)))),
    (0x101000000009808, .force 7 52 (.force 6 5 (.force 30 18 (.force 38 54 (.force 14 50 (.force 62 46 (.fork 2 10 42))))))),
    (0x10100000000000e0, .force 15 48 (.force 30 18 (.force 31 28 (.force 47 63 (.force 42 32 (.force 58 10 (.force 62 2 (.force 14 46 (.fork 50 38 54)))))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006800042_40004000700010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006800042_c0004000700000,
     True.intro⟩

public theorem win_2004400210_200020022200000 : Winning 28 0x2004400210 0x200020022200000 :=
  nodePacked 17 0 false
    [(0x5de6bd9fd99d6505, .force 7 52 (.force 6 5 (.force 3 12 (.fork 15 11 48)))),
    (0x1000000008008, .force 7 52 (.force 6 5 (.force 30 18 (.force 38 54 (.force 14 50 (.force 62 46 (.fork 2 10 42))))))),
    (0x100000000008e0, .force 18 30 (.force 16 19 (.force 48 15 (.force 0 32 (.force 3 33 (.force 34 51 (.fork 2 1 50))))))),
    (0x8008404000001000, .force 7 52 (.force 5 6 (.force 15 48 (.force 11 3 (.fork 10 0 8)))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004420210_200020022200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004420210_2200020022200000,
     True.intro⟩

public theorem win_2004400210_2200020002200000 : Winning 28 0x2004400210 0x2200020002200000 :=
  nodePacked 1 0 false
    [(0xddcdfddfd99ddd0d, .force 7 52 (.fork 5 6 13)),
    (0x100000000020e0, .force 18 30 (.force 48 15 (.force 3 33 (.force 0 2 (.force 32 16 (.force 42 47 (.force 10 58 (.fork 8 11 12))))))))]
    [17, 29, 49, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004400212_2200020002220000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004400212_2200020022200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004400212_2202020002200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004400212_2220020002200000,
     True.intro⟩

public theorem win_2004400401_8000040000208020 : Winning 28 0x2004400401 0x8000040000208020 :=
  nodePacked 38 1 false
    [(0x7fbb7b9f7b9f3b9a, .force 14 50 (.fork 6 2 54)),
    (0x44000000004044, .force 36 39 (.force 52 7 (.force 4 20 (.force 12 8 (.force 24 48 (.fork 25 27 51))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005601000_d005002000000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005601000_b005002000000,
     True.intro⟩

public theorem win_2004400401_8001040000200020 : Winning 28 0x2004400401 0x8001040000200020 :=
  nodePacked 38 1 false
    [(0x7b9afb9ffb9fbb9a, .force 6 54 (.fork 14 2 50)),
    (0x40000000000044, .force 36 39 (.force 52 7 (.force 4 20 (.force 12 8 (.force 14 50 (.force 13 15 (.fork 25 49 51))))))),
    (0x4000000004000, .force 36 39 (.force 30 18 (.force 52 7 (.force 20 4 (.force 6 54 (.force 60 40 (.force 45 15 (.fork 41 3 33))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005601000_800d002008000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_2005601000_800500a008000,
     True.intro⟩

public theorem win_2004400401_9000040000200020 : Winning 28 0x2004400401 0x9000040000200020 :=
  nodePacked 25 1 false
    [(0xffefbde60067bde, .force 24 27 (.force 28 19 (.force 16 20 (.fork 48 15 32)))),
    (0x8000, .force 24 27 (.force 28 19 (.force 16 20 (.force 48 32 (.force 12 36 (.force 49 13 (.fork 51 38 50))))))),
    (0x190090000, .force 13 49 (.force 27 24 (.force 15 48 (.force 51 39 (.fork 12 14 38))))),
    (0x9900000, .force 18 30 (.force 19 28 (.force 16 17 (.fork 48 15 32)))),
    (0x1000000000000, .force 18 30 (.force 19 28 (.force 17 16 (.force 34 51 (.force 2 50 (.force 49 13 (.fork 1 3 33)))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400401_8088040000200020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400401_8808040000200020,
     True.intro⟩

public theorem win_2004400c00_101840000000020 : Winning 28 0x2004400c00 0x101840000000020 :=
  nodePacked 3 0 false
    [(0xeeee7bdffbbf7357, .fork 7 15 52),
    (0x10000000008080, .force 60 41 (.force 9 8 (.force 6 12 (.force 14 2 (.fork 38 50 54))))),
    (0x1000000000000000, .force 52 7 (.force 9 8 (.force 6 12 (.force 14 2 (.fork 38 50 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004401040_400000010b : Winning 28 0x2004401040 0x400000010b :=
  nodePacked 2 4 false
    [(0xbbfffb9ffbbfaab0, .force 10 14 (.fork 42 58 62)),
    (0x4400040000004400, .force 7 52 (.force 5 4 (.force 21 53 (.force 16 31 (.force 20 23 (.force 24 28 (.fork 48 15 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004401040_400000010d : Winning 28 0x2004401040 0x400000010d :=
  nodePacked 1 4 false
    [(0x90001000300eb0, .force 15 48 (.force 13 14 (.force 25 49 (.force 28 19 (.force 60 44 (.fork 30 18 45)))))),
    (0x100000000e000, .force 7 52 (.force 5 4 (.force 18 30 (.force 21 53 (.force 16 31 (.force 17 19 (.force 33 49 (.fork 41 45 61)))))))),
    (0xff6eff8ffb8f0000, .force 7 52 (.force 5 4 (.force 13 9 (.fork 15 14 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004401040_8024002000200 : Winning 28 0x2004401040 0x8024002000200 :=
  nodePacked 57 0 false
    [(0x1110000000000091, .force 30 18 (.force 15 48 (.force 14 13 (.force 62 46 (.fork 2 10 42))))),
    (0x7000000006002, .force 30 18 (.force 7 52 (.force 5 4 (.force 21 53 (.force 31 16 (.force 29 28 (.force 63 46 (.force 47 15 (.fork 42 0 32))))))))),
    (0x424, .force 30 18 (.force 15 48 (.force 45 60 (.force 13 14 (.force 29 61 (.force 63 46 (.fork 31 28 47))))))),
    (0xece0ed97f9bf0908, .force 7 52 (.force 15 48 (.force 14 13 (.force 10 2 (.fork 5 0 4))))),
    (0x8000, .force 30 18 (.force 7 52 (.force 5 4 (.force 21 53 (.force 31 16 (.force 29 28 (.force 63 46 (.force 42 0 (.force 10 58 (.fork 2 14 62))))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2424201000_808444002000000,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2424201000_8444002000100,
     True.intro⟩

public theorem win_2004401040_208004002000200 : Winning 28 0x2004401040 0x208004002000200 :=
  nodePacked 41 0 false
    [(0xedb6dd9db9bb6db7, .force 45 33 (.force 30 18 (.fork 15 48 60))),
    (0x200240040008, .force 15 48 (.force 14 13 (.force 10 2 (.force 7 52 (.fork 5 0 4))))),
    (0x41000000008000, .force 60 3 (.force 44 28 (.force 18 30 (.force 45 33 (.force 47 46 (.force 42 32 (.force 10 58 (.fork 2 14 62))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_6006000021_8401040000200400,
     True.intro⟩

public theorem win_2004404004_4020002040200 : Winning 28 0x2004404004 0x4020002040200 :=
  nodePacked 57 0 false
    [(0xb9bbf9dff9bbb9bb, .force 42 62 (.fork 10 6 58)),
    (0x440, .force 62 42 (.force 48 15 (.force 52 7 (.force 60 56 (.force 63 61 (.force 53 58 (.fork 54 51 55))))))),
    (0x4440040000000000, .force 7 52 (.force 15 48 (.force 3 11 (.force 10 6 (.fork 0 1 5)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004404004_204000002040200 : Winning 28 0x2004404004 0x204000002040200 :=
  nodePacked 41 0 false
    [(0xb9bbf9dff9bbb9bb, .force 42 62 (.fork 10 6 58)),
    (0x4440040000000440, .force 48 15 (.force 52 7 (.fork 56 11 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004404004_204020002040000 : Winning 28 0x2004404004 0x204020002040000 :=
  nodePacked 9 0 false
    [(0xb9fbf9dff9bbb9bb, .force 10 6 (.fork 42 58 62)),
    (0x4400040000000440, .force 7 52 (.force 15 48 (.force 3 11 (.force 1 0 (.fork 13 5 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_1000008a80000 : Winning 28 0x2004408020 0x1000008a80000 :=
  nodePacked 31 0 false
    [(0x8420840100010401, .force 7 52 (.force 3 11 (.force 60 41 (.fork 30 18 45)))),
    (0x7bde7bde73167bde, .force 10 0 (.force 42 58 (.fork 47 32 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_1000012220000 : Winning 28 0x2004408020 0x1000012220000 :=
  nodePacked 29 0 false
    [(0xcceedddf89997555, .force 7 52 (.force 3 11 (.force 60 41 (.fork 30 18 45)))),
    (0x3310220040040a8a, .force 10 0 (.force 42 58 (.force 2 62 (.force 14 6 (.force 12 13 (.force 63 46 (.fork 47 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_1000032200000 : Winning 28 0x2004408020 0x1000032200000 :=
  nodePacked 17 0 false
    [(0xeeeedddd89997757, .force 30 18 (.force 7 52 (.force 3 11 (.fork 60 41 45)))),
    (0x1100220200040808, .force 10 0 (.force 42 58 (.force 2 62 (.force 6 14 (.fork 7 4 52))))),
    (0x10000000000080, .force 10 0 (.force 42 58 (.force 2 62 (.force 14 6 (.force 50 38 (.fork 18 30 34))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004428020_1000072200000,
     True.intro⟩

public theorem win_2004408020_1000080200480 : Winning 28 0x2004408020 0x1000080200480 :=
  nodePacked 38 0 false
    [(0xfff0ff0f719f0b5f, .force 14 50 (.force 12 13 (.force 39 36 (.fork 51 25 27)))),
    (0xa00900a003000, .force 54 6 (.force 18 30 (.force 50 14 (.force 2 34 (.fork 62 42 58))))),
    (0x4000000004000, .force 30 18 (.force 60 45 (.force 39 36 (.force 51 27 (.fork 54 6 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_1000080240008 : Winning 28 0x2004408020 0x1000080240008 :=
  nodePacked 33 0 false
    [(0x8a00270101010f03, .force 7 52 (.force 6 4 (.force 38 54 (.force 14 50 (.force 12 13 (.force 51 25 (.fork 39 27 36))))))),
    (0x400000000000004, .force 7 52 (.force 41 45 (.force 6 4 (.force 38 54 (.force 35 44 (.force 50 14 (.force 32 34 (.force 47 42 (.fork 39 36 43))))))))),
    (0x1112000002003010, .force 10 0 (.force 41 45 (.force 42 58 (.force 32 47 (.force 35 34 (.force 40 43 (.fork 44 36 38))))))),
    (0x60ecd8dc789a40c0, .force 10 0 (.force 41 45 (.force 11 56 (.force 9 8 (.force 25 57 (.fork 13 1 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_1000080a80000 : Winning 28 0x2004408020 0x1000080a80000 :=
  nodePacked 27 0 false
    [(0xfff0ff0f70170fdf, .force 25 24 (.force 13 49 (.force 12 14 (.fork 51 38 39)))),
    (0xe00d003007000, .force 30 18 (.force 7 52 (.force 60 45 (.fork 3 11 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_1000082220000 : Winning 28 0x2004408020 0x1000082220000 :=
  nodePacked 29 0 false
    [(0xeeeedddf19907757, .force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45)))),
    (0x2200400d0808, .force 7 52 (.force 6 4 (.force 38 54 (.force 14 50 (.fork 10 0 2))))),
    (0x1110000000000080, .force 10 0 (.force 18 30 (.force 42 58 (.force 2 62 (.force 14 6 (.fork 50 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_1000088280000 : Winning 28 0x2004408020 0x1000088280000 :=
  nodePacked 23 0 false
    [(0xefeedddd33107757, .force 30 18 (.force 7 52 (.force 60 45 (.fork 3 11 41)))),
    (0x220240070808, .force 7 52 (.force 6 4 (.force 38 54 (.fork 39 36 55)))),
    (0x1010000000000080, .force 10 0 (.force 18 30 (.force 42 58 (.force 2 62 (.force 14 6 (.fork 50 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_1000088a00000 : Winning 28 0x2004408020 0x1000088a00000 :=
  nodePacked 19 0 false
    [(0xefeedddd33137757, .force 30 18 (.force 7 52 (.force 60 45 (.fork 3 11 41)))),
    (0x220240040808, .force 10 0 (.force 42 58 (.force 2 62 (.force 7 52 (.fork 6 4 14))))),
    (0x1010000000000080, .force 10 0 (.force 42 58 (.force 2 62 (.force 14 6 (.force 13 12 (.fork 25 28 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_10000a2200000 : Winning 28 0x2004408020 0x10000a2200000 :=
  nodePacked 17 0 false
    [(0xeeeedddd19997757, .force 30 18 (.force 7 52 (.force 3 11 (.fork 60 41 45)))),
    (0x1100220200040808, .force 10 0 (.force 42 58 (.force 2 62 (.force 6 14 (.fork 7 4 52))))),
    (0x10000000000080, .force 10 0 (.force 42 58 (.force 2 62 (.force 14 6 (.force 50 38 (.fork 18 30 34))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004428020_10000e2200000,
     True.intro⟩

public theorem win_2004408020_1020000200802 : Winning 28 0x2004408020 0x1020000200802 :=
  nodePacked 61 0 false
    [(0x8000040000000405, .force 7 52 (.force 6 4 (.force 38 54 (.force 14 50 (.force 12 13 (.force 51 25 (.fork 39 27 36))))))),
    (0x24200640040008, .force 7 52 (.force 6 4 (.force 10 0 (.force 2 14 (.fork 42 58 62))))),
    (0xbdad9d9bb9b73d0, .force 30 18 (.force 60 45 (.force 62 63 (.force 42 2 (.fork 10 0 58))))),
    (0x4400000000000000, .force 7 52 (.force 6 4 (.force 38 54 (.force 10 0 (.fork 14 2 50))))),
    (0x1000000000000000, .force 10 0 (.force 42 58 (.force 2 62 (.force 6 14 (.fork 7 4 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_1020080200002 : Winning 28 0x2004408020 0x1020080200002 :=
  nodePacked 61 0 false
    [(0x800004014001040d, .force 7 52 (.force 6 4 (.force 38 54 (.force 14 50 (.force 12 13 (.force 51 25 (.fork 39 27 36))))))),
    (0xbded9dc3b9a7bd0, .force 30 18 (.force 60 45 (.force 62 63 (.force 10 0 (.fork 42 2 58))))),
    (0x1000200200040000, .force 10 0 (.force 42 58 (.force 2 62 (.force 6 14 (.fork 7 4 52))))),
    (0x4420000000000000, .force 30 18 (.force 7 52 (.force 6 4 (.force 10 0 (.force 14 2 (.force 3 11 (.fork 12 9 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_1040000004404 : Winning 28 0x2004408020 0x1040000004404 :=
  nodePacked 6 0 false
    [(0xffeefbdffbbf3b0b, .fork 7 4 52),
    (0x10000000000090, .force 21 53 (.force 16 31 (.force 20 23 (.force 18 30 (.force 28 24 (.fork 19 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_401040000000480 : Winning 28 0x2004408020 0x401040000000480 :=
  nodePacked 63 0 false
    [(0x7bde7bdf7b9e7b5f, .force 31 47 (.fork 21 16 53)),
    (0x800080010000, .force 30 18 (.force 60 45 (.force 21 53 (.force 23 20 (.fork 3 41 43))))),
    (0x20000000200000, .force 31 47 (.force 30 18 (.force 60 45 (.force 62 61 (.force 29 28 (.fork 46 12 14))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_421040000000400 : Winning 28 0x2004408020 0x421040000000400 :=
  nodePacked 63 0 false
    [(0x6bced0ddbbbb7357, .force 30 18 (.force 60 45 (.force 3 41 (.fork 7 11 52)))),
    (0x100b0000000888, .force 18 30 (.force 31 47 (.force 16 21 (.force 19 17 (.force 25 28 (.fork 27 23 24)))))),
    (0x1000200240040000, .force 31 47 (.force 21 16 (.force 23 20 (.force 3 43 (.fork 7 11 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_2001000080200002 : Winning 28 0x2004408020 0x2001000080200002 :=
  nodePacked 41 0 false
    [(0xcffedddd3b9b7fd5, .force 30 18 (.fork 45 33 60)),
    (0x200240040008, .force 7 52 (.force 6 4 (.force 38 54 (.force 14 50 (.fork 10 0 2))))),
    (0x1000000000000000, .force 10 0 (.force 11 56 (.force 52 7 (.force 8 9 (.force 42 58 (.force 59 25 (.fork 43 27 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408020_2001020000200800 : Winning 28 0x2004408020 0x2001020000200800 :=
  nodePacked 1 0 false
    [(0x11102000200000dd, .force 13 9 (.force 12 14 (.force 25 49 (.force 27 24 (.fork 51 38 39))))),
    (0xceeedddfdb9f4100, .force 9 13 (.force 0 10 (.force 7 52 (.force 3 2 (.fork 6 4 12))))),
    (0x3200, .force 7 52 (.force 10 0 (.force 42 58 (.force 2 62 (.fork 6 4 14))))),
    (0x400, .force 7 52 (.force 6 4 (.force 38 54 (.force 14 50 (.fork 13 9 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408040_1804000000088 : Winning 28 0x2004408040 0x1804000000088 :=
  nodePacked 21 0 false
    [(0xc420040300004425, .force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0x3bde7b9cfb9a3b12, .force 5 53 (.force 10 0 (.force 2 14 (.fork 42 58 62)))),
    (0x10000, .force 5 53 (.force 0 10 (.force 20 23 (.force 60 40 (.fork 30 18 45)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004608040_1804000040088,
     True.intro⟩

public theorem win_2004408400_1000102002001 : Winning 28 0x2004408400 0x1000102002001 :=
  nodePacked 16 1 false
    [(0xeeeedddeb9ba5376, .force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45)))),
    (0x1110220000000888, .force 18 30 (.force 42 58 (.force 2 62 (.force 14 6 (.fork 50 34 38))))),
    (0x40040000, .force 7 52 (.force 21 31 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408400_1004000200050 : Winning 28 0x2004408400 0x1004000200050 :=
  nodePacked 55 0 false
    [(0xee6edd8fbb8b7327, .force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45)))),
    (0x1000221040140008, .force 42 58 (.force 47 32 (.force 63 31 (.force 51 59 (.force 39 27 (.fork 7 23 52)))))),
    (0x110000000000880, .force 5 0 (.force 42 58 (.force 62 2 (.force 30 18 (.force 60 45 (.force 63 61 (.fork 47 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408400_1005000001020 : Winning 28 0x2004408400 0x1005000001020 :=
  nodePacked 24 0 false
    [(0xefe6cd85b8bb6357, .force 30 18 (.force 60 45 (.force 3 41 (.fork 7 11 52)))),
    (0x1008320a00000888, .force 25 27 (.force 28 19 (.force 16 20 (.force 31 21 (.fork 30 18 29))))),
    (0x10000040040000, .force 25 27 (.force 42 58 (.force 8 59 (.force 56 40 (.fork 11 9 41)))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005408400_1005002001020,
     True.intro⟩

public theorem win_2004408400_1005001000020 : Winning 28 0x2004408400 0x1005001000020 :=
  nodePacked 12 0 false
    [(0x3bdefb8ffabf0999, .force 14 13 (.force 42 58 (.fork 2 6 62))),
    (0xc420040000006246, .force 30 18 (.force 60 45 (.force 3 41 (.fork 7 11 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408400_1840100000001 : Winning 28 0x2004408400 0x1840100000001 :=
  nodePacked 16 1 false
    [(0x6eee59debb9a7376, .force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45)))),
    (0x9110220000000888, .force 21 31 (.force 20 23 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x40040000, .force 52 7 (.force 21 31 (.force 20 23 (.force 53 5 (.force 55 54 (.fork 4 36 38))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004418400_1840100200001,
     True.intro⟩

public theorem win_2004408400_81004000200040 : Winning 28 0x2004408400 0x81004000200040 :=
  nodePacked 4 0 false
    [(0xcf6ecd95bb9b7325, .force 30 18 (.force 60 45 (.force 3 41 (.fork 7 11 52)))),
    (0x2000320a40040002, .force 0 5 (.force 7 52 (.force 8 12 (.fork 11 3 9)))),
    (0x1010000000000888, .force 0 5 (.force 12 8 (.force 14 13 (.force 42 58 (.force 62 2 (.fork 30 18 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408400_421000000200020 : Winning 28 0x2004408400 0x421000000200020 :=
  nodePacked 63 0 false
    [(0x6a0edddfbb9b7357, .force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45)))),
    (0x11d0220000000888, .force 47 31 (.force 18 30 (.force 42 32 (.force 2 62 (.force 50 34 (.fork 14 6 38)))))),
    (0x40040000, .force 31 47 (.force 7 52 (.force 3 11 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408400_421000040000020 : Winning 28 0x2004408400 0x421000040000020 :=
  nodePacked 63 0 false
    [(0x111310001, .force 31 47 (.force 7 52 (.force 3 11 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))),
    (0x7bce77562a0e7356, .force 31 47 (.force 21 16 (.force 23 20 (.force 3 43 (.fork 7 11 52))))),
    (0x80800000808, .force 7 52 (.force 31 47 (.force 21 16 (.force 23 20 (.force 27 19 (.fork 39 51 55)))))),
    (0x10008000800080, .force 47 31 (.force 42 32 (.force 62 2 (.force 60 61 (.force 41 3 (.force 40 43 (.fork 0 20 21))))))),
    (0x800080000000, .force 7 52 (.force 3 11 (.force 60 41 (.force 62 61 (.force 42 2 (.force 23 43 (.fork 21 0 20)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408400_421020000000020 : Winning 28 0x2004408400 0x421020000000020 :=
  nodePacked 63 0 false
    [(0x9dc90dd9b9b1b91, .force 30 18 (.force 60 45 (.force 62 61 (.force 2 42 (.fork 14 6 46))))),
    (0x6202650260046046, .force 7 52 (.force 3 11 (.force 31 47 (.force 21 16 (.fork 23 20 43))))),
    (0x1000080000200008, .force 18 30 (.force 47 31 (.force 42 32 (.force 2 62 (.force 14 6 (.fork 50 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004408400_8401000002002000 : Winning 28 0x2004408400 0x8401000002002000 :=
  nodePacked 53 0 false
    [(0x200021, .force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45)))),
    (0x7bdeffdff99f5bde, .fork 5 0 21)]
    [] (by decide +kernel)
    True.intro

public theorem win_2004418000_18400c0000000 : Winning 28 0x2004418000 0x18400c0000000 :=
  nodePacked 28 0 false
    [(0xfffe7bdf20a67fff, .force 24 20 (.fork 25 19 27)),
    (0xb180000, .force 7 52 (.force 3 11 (.force 60 41 (.force 12 44 (.force 14 13 (.force 38 50 (.fork 6 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004424000_9000440000001 : Winning 28 0x2004424000 0x9000440000001 :=
  nodePacked 16 1 false
    [(0xfff0ffd90990bff2, .force 19 18 (.force 21 31 (.fork 25 28 29))),
    (0x2000000000004, .force 50 38 (.force 19 18 (.force 21 31 (.fork 25 28 29)))),
    (0x2020c0008, .force 52 7 (.force 21 31 (.force 53 5 (.force 55 54 (.fork 38 4 50))))),
    (0xa0200000, .force 19 18 (.force 28 25 (.force 20 24 (.force 52 7 (.force 36 4 (.fork 38 39 50)))))),
    (0x10000000, .force 52 7 (.force 21 31 (.force 29 25 (.force 53 5 (.force 54 55 (.fork 38 6 50))))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004434000_d000440000001,
     True.intro⟩

public theorem win_2004444000_4020042000004 : Winning 28 0x2004444000 0x4020042000004 :=
  nodePacked 38 0 false
    [(0xfd0bfd0fb90bbd2b, .force 36 39 (.force 52 7 (.force 4 20 (.force 54 6 (.fork 55 21 53))))),
    (0xb0000000b00090, .force 48 15 (.force 36 39 (.force 12 24 (.force 3 33 (.fork 6 9 54))))),
    (0x40000000000040, .force 52 7 (.force 48 15 (.force 36 39 (.force 12 24 (.force 60 56 (.force 44 28 (.force 40 32 (.fork 20 0 4)))))))),
    (0x9000000000, .force 15 48 (.force 12 13 (.force 7 52 (.force 3 11 (.fork 6 9 54)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_200e210000_44481080000,
     transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_200e210000_444081080000,
     True.intro⟩

public theorem win_2004480200_248020002000000 : Winning 28 0x2004480200 0x248020002000000 :=
  nodePacked 60 0 false
    [(0xedb6dd9fb9b36dff, .force 30 18 (.fork 15 45 48)),
    (0x1000000008000, .force 52 7 (.force 18 30 (.force 16 17 (.force 21 31 (.force 20 23 (.force 28 24 (.force 4 36 (.force 12 44 (.fork 0 8 40))))))))),
    (0x200040040000, .force 52 7 (.fork 48 15 56))]
    [12, 38] (by decide +kernel)
    ⟨transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000802009040_8020010480008,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000802009040_1008000010480008,
     True.intro⟩

public theorem win_2004480200_1240020002000000 : Winning 28 0x2004480200 0x1240020002000000 :=
  nodePacked 51 0 false
    [(0xeca6ed97f9b77577, .force 3 35 (.force 15 48 (.fork 7 11 52))),
    (0x104800000888, .force 18 30 (.force 15 48 (.force 16 17 (.force 27 39 (.fork 31 21 23))))),
    (0x111000000000000, .force 18 30 (.force 17 16 (.force 35 3 (.force 34 0 (.force 32 33 (.force 2 50 (.fork 42 47 62)))))))]
    [15] (by decide +kernel)
    ⟨moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2404201030_8021444020000000),
     True.intro⟩

public theorem win_2004520000_1000000022200010 : Winning 28 0x2004520000 0x1000000022200010 :=
  nodePacked 38 0 false
    [(0xcc000404000005e5, .force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.fork 18 3 30))))),
    (0x23bbfb9b9989ba0a, .force 50 14 (.force 54 6 (.force 62 58 (.force 2 42 (.fork 18 30 34))))),
    (0x44000040044000, .force 39 36 (.force 15 48 (.force 51 27 (.force 34 0 (.force 42 46 (.force 32 47 (.force 35 33 (.force 3 19 (.fork 7 11 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004520000_1000000022200020 : Winning 28 0x2004520000 0x1000000022200020 :=
  nodePacked 38 0 false
    [(0xefefff0fd98dff4f, .force 36 39 (.fork 52 4 7)),
    (0x10009000000090, .force 6 54 (.force 14 50 (.force 2 10 (.force 30 18 (.fork 62 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004520000_1000000022200040 : Winning 28 0x2004520000 0x1000000022200040 :=
  nodePacked 38 0 false
    [(0xefefff0fd98dff2f, .force 36 39 (.fork 52 4 7)),
    (0x10009000000090, .force 50 14 (.force 48 15 (.force 51 49 (.force 34 0 (.fork 18 2 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004520000_1000000022200080 : Winning 28 0x2004520000 0x1000000022200080 :=
  nodePacked 42 0 false
    [(0x1a00190098001, .force 58 10 (.force 62 2 (.force 50 54 (.force 30 18 (.fork 14 38 46))))),
    (0xeffe5bde09807f7e, .force 18 30 (.force 16 19 (.force 32 47 (.fork 48 0 15)))),
    (0x40040000, .force 2 62 (.force 10 58 (.force 15 48 (.force 0 5 (.force 34 51 (.force 38 46 (.fork 14 6 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004520000_1000000022a00000 : Winning 28 0x2004520000 0x1000000022a00000 :=
  nodePacked 38 0 false
    [(0xef6fff0fd90dff6f, .force 36 39 (.fork 52 4 7)),
    (0x90009000000090, .force 18 30 (.force 50 14 (.force 2 34 (.force 54 6 (.fork 62 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004520000_1000001022200000 : Winning 28 0x2004520000 0x1000001022200000 :=
  nodePacked 42 0 false
    [(0x1a00190098001, .force 58 10 (.force 62 2 (.force 50 54 (.force 30 18 (.fork 14 38 46))))),
    (0xeffe5bce09807ffe, .force 18 30 (.force 16 19 (.force 32 47 (.fork 48 0 15)))),
    (0x40040000, .force 2 62 (.force 32 47 (.force 10 58 (.force 15 48 (.force 0 5 (.force 3 1 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004520000_1000004022200000 : Winning 28 0x2004520000 0x1000004022200000 :=
  nodePacked 12 0 false
    [(0xef7edf8f08806fef, .force 48 15 (.force 24 36 (.force 16 28 (.fork 18 19 30)))),
    (0x2000d10d0000, .force 52 7 (.force 4 36 (.force 0 8 (.force 15 48 (.force 10 5 (.force 42 58 (.force 2 62 (.fork 14 6 13)))))))),
    (0x1000000000000, .force 18 30 (.force 19 16 (.force 52 7 (.force 4 36 (.force 0 8 (.force 51 34 (.force 3 35 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 42 58 62)))))))))))]
    [4, 15, 36, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004521000_1000004022200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004521000_1000004022208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004521000_1000005022200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004521000_1080004022200000,
     True.intro⟩

public theorem win_2004520000_1000008022200000 : Winning 28 0x2004520000 0x1000008022200000 :=
  nodePacked 42 0 false
    [(0x1a80990098001, .force 58 10 (.force 62 2 (.force 50 54 (.force 30 18 (.fork 14 38 46))))),
    (0xeffe535609807ffe, .force 18 30 (.force 16 19 (.force 32 47 (.fork 48 0 15)))),
    (0x40040000, .force 2 62 (.force 32 47 (.force 10 58 (.force 15 48 (.force 0 5 (.force 3 1 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004520000_1010000022200000 : Winning 28 0x2004520000 0x1010000022200000 :=
  nodePacked 42 0 false
    [(0xa00190098001, .force 62 2 (.force 58 10 (.force 30 18 (.force 14 46 (.fork 50 38 54))))),
    (0xeeee5bde09807ffe, .force 18 30 (.force 16 19 (.force 32 47 (.fork 48 0 15)))),
    (0x100000000040000, .force 48 15 (.force 32 47 (.force 0 16 (.force 51 34 (.force 50 49 (.force 58 10 (.fork 62 2 54))))))),
    (0x40000000, .force 2 62 (.force 10 58 (.force 14 6 (.force 50 38 (.force 34 18 (.force 51 0 (.fork 48 15 49)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6024200200_8200020082008000,
     True.intro⟩

public theorem win_2004520000_1080000022200000 : Winning 28 0x2004520000 0x1080000022200000 :=
  nodePacked 38 0 false
    [(0xef6fff0fd90dff6f, .force 36 39 (.fork 52 4 7)),
    (0x10009000800090, .force 18 30 (.force 50 14 (.force 2 34 (.force 54 6 (.fork 62 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_70200000020 : Winning 28 0x2004600002 0x70200000020 :=
  nodePacked 43 0 false
    [(0x6eeef0ddfb0f7755, .force 7 52 (.force 15 48 (.force 3 11 (.fork 23 20 63)))),
    (0x9111000000008888, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x900000, .force 18 30 (.force 16 31 (.force 48 15 (.force 0 32 (.force 2 3 (.force 34 50 (.fork 17 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_e0200000020 : Winning 28 0x2004600002 0xe0200000020 :=
  nodePacked 40 0 false
    [(0x1111000000008cd9, .force 16 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0xeeeef0ddfb0f7304, .force 52 7 (.force 48 15 (.force 60 56 (.fork 20 0 23)))),
    (0x900000, .force 16 31 (.force 48 15 (.force 52 7 (.force 56 60 (.force 24 8 (.force 36 12 (.fork 32 0 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_270000000020 : Winning 28 0x2004600002 0x270000000020 :=
  nodePacked 43 0 false
    [(0x6eeed0dffb0f7755, .force 7 52 (.force 15 48 (.force 3 11 (.fork 23 20 63)))),
    (0x9111000000008888, .force 31 16 (.force 30 18 (.force 28 29 (.force 19 25 (.fork 23 20 27))))),
    (0x900000, .force 16 31 (.force 48 15 (.force 0 32 (.force 3 2 (.fork 18 30 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2e0000000020 : Winning 28 0x2004600002 0x2e0000000020 :=
  nodePacked 40 0 false
    [(0x1111000000008cd9, .force 30 18 (.force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27))))),
    (0xeeeed0dffb0f7304, .force 52 7 (.force 48 15 (.force 60 56 (.fork 20 0 23)))),
    (0x900000, .force 16 31 (.force 48 15 (.force 0 32 (.force 3 2 (.fork 18 30 33)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
