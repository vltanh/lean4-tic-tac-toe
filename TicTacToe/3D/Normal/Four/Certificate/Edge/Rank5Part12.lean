module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208019_42102000020 : Winning 28 0x208019 0x42102000020 :=
  nodePacked 47 1 false
    [(0xf000020000500006, .force 7 11 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 35 19 43))))),
    (0x7fd71de7d0f5ec0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 31 43))))),
    (0x800080080800000, .force 8 12 (.force 1 2 (.force 41 61 (.force 38 55 (.force 44 35 (.force 45 46 (.fork 60 22 30)))))))]
    [8, 13, 49] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104009801_842000400480,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104009801_842000400404,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104009801_4000842000400400,
     True.intro⟩

public theorem win_208019_102010001020 : Winning 28 0x208019 0x102010001020 :=
  nodePacked 60 1 false
    [(0x2000020000000006, .force 20 40 (.force 23 22 (.fork 63 42 43))),
    (0xcfffeddfef9f6fc0, .force 1 2 (.fork 41 22 61)),
    (0x400000, .force 1 2 (.force 61 41 (.fork 63 42 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_102010001040 : Winning 28 0x208019 0x102010001040 :=
  nodePacked 60 1 false
    [(0x2000020000004406, .force 20 40 (.force 23 22 (.fork 63 42 43))),
    (0xcfffeddfef9f2ba0, .force 1 2 (.fork 41 22 61)),
    (0x400000, .force 1 2 (.force 61 41 (.fork 63 42 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_102010001800 : Winning 28 0x208019 0x102010001800 :=
  nodePacked 60 1 false
    [(0x6fefe2ceed076766, .force 20 40 (.force 23 22 (.fork 63 42 43))),
    (0x80100d1102d80080, .force 1 2 (.force 5 10 (.force 61 41 (.force 45 30 (.fork 13 9 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_222000000120 : Winning 28 0x208019 0x222000000120 :=
  nodePacked 33 1 false
    [(0x7efe59dc3b9a76c6, .force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x81018401c4450800, .force 1 2 (.force 17 49 (.force 25 29 (.force 38 55 (.fork 51 12 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_222000000140 : Winning 28 0x208019 0x222000000140 :=
  nodePacked 33 1 false
    [(0x7efe59dc3b9a76a6, .force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x81018401c4450800, .force 1 2 (.force 17 49 (.force 25 29 (.force 38 55 (.fork 51 12 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_222000000180 : Winning 28 0x208019 0x222000000180 :=
  nodePacked 33 1 false
    [(0x7eee59dc3b9a7666, .force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x81018401c4050800, .force 1 2 (.force 17 49 (.force 25 29 (.force 38 55 (.fork 51 12 34)))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208019_222000400180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208019_10222000000180,
     True.intro⟩

public theorem win_208019_222000001002 : Winning 28 0x208019 0x222000001002 :=
  nodePacked 33 2 false
    [(0xffffddddffdf6304, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 38 55 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 42 46 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_222000001020 : Winning 28 0x208019 0x222000001020 :=
  nodePacked 33 1 false
    [(0x7efe59dc3b9a67c6, .force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x8100840104000800, .force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x10000c0450000, .force 7 11 (.force 55 38 (.force 63 42 (.fork 23 39 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_222000001040 : Winning 28 0x208019 0x222000001040 :=
  nodePacked 33 1 false
    [(0x7efe59dc3b9a67a6, .force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x8100840104400800, .force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x10000c0050000, .force 7 11 (.force 55 38 (.force 63 42 (.fork 23 39 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_222000001400 : Winning 28 0x208019 0x222000001400 :=
  nodePacked 33 1 false
    [(0x7afe59dc3b9a63e6, .force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x8500840104000800, .force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x10000c0450000, .force 7 11 (.force 55 38 (.force 63 42 (.fork 23 39 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_222000001800 : Winning 28 0x208019 0x222000001800 :=
  nodePacked 33 1 false
    [(0xb001c030f2006, .force 38 55 (.force 5 10 (.force 63 42 (.force 6 7 (.force 22 54 (.fork 23 20 43)))))),
    (0xfef4ddc1f8d047e0, .force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208019_222004001800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200208019_100222000001800,
     True.intro⟩

public theorem win_208019_842002000020 : Winning 28 0x208019 0x842002000020 :=
  nodePacked 32 1 false
    [(0xf7707b9e79de0ec6, .force 16 48 (.force 26 31 (.force 38 55 (.force 14 50 (.fork 12 8 13))))),
    (0x8c004000005000, .force 16 48 (.force 1 2 (.force 26 31 (.force 41 61 (.fork 11 7 56))))),
    (0x801000084010000, .force 8 12 (.force 1 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 55 38 39)))))))]
    [8, 13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208019_842002000120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208019_842002002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100208019_2842002000020,
     True.intro⟩

public theorem win_208019_1002001001020 : Winning 28 0x208019 0x1002001001020 :=
  nodePacked 36 1 false
    [(0x3010030000500086, .force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 55 38 (.fork 51 19 59)))))),
    (0xcfeefccffe8f6f40, .force 1 2 (.force 41 61 (.force 20 52 (.fork 60 22 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_1003000001020 : Winning 28 0x208019 0x1003000001020 :=
  nodePacked 24 1 false
    [(0x7776f30f74576746, .force 7 11 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x8000000880, .force 38 55 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0x88880c008a880000, .force 1 2 (.force 11 7 (.force 41 61 (.force 56 26 (.force 40 8 (.fork 60 20 22))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249003_1022200000028,
     True.intro⟩

public theorem win_208019_2042002000020 : Winning 28 0x208019 0x2042002000020 :=
  nodePacked 13 1 false
    [(0xf7fd7bdefddf0ec6, .fork 12 8 14),
    (0x5000, .force 1 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 55 38 39)))))),
    (0x800000000000000, .force 8 12 (.force 1 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 55 38 39)))))))]
    [8, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209083_10042000400024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209083_10042100400020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209083_10842000400020,
     True.intro⟩

public theorem win_208019_8006000001002 : Winning 28 0x208019 0x8006000001002 :=
  nodePacked 25 2 false
    [(0xfff7ff0ffddf6304, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 31 27 47)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609003_1000022200000018,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609003_1000222000000018,
     True.intro⟩

public theorem win_208019_10022000000180 : Winning 28 0x208019 0x10022000000180 :=
  nodePacked 22 1 false
    [(0x7fefd1ddff0f7e66, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 2 1 (.force 10 5 (.force 6 14 (.fork 38 54 55))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601089_80044400000810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601089_80444000000810,
     True.intro⟩

public theorem win_208019_100022000001800 : Winning 28 0x208019 0x100022000001800 :=
  nodePacked 26 1 false
    [(0x7eff59dd7bde67e6, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 2 1 (.force 38 55 (.force 14 50 (.fork 10 5 6))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401089_800044400008100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401089_800444000008100,
     True.intro⟩

public theorem win_208019_1000002010001020 : Winning 28 0x208019 0x1000002010001020 :=
  nodePacked 44 1 false
    [(0x2000020800000006, .force 7 11 (.force 63 42 (.force 55 38 (.fork 23 39 43)))),
    (0xcf7fed97efdf6fc0, .force 1 2 (.force 38 55 (.fork 41 35 61))),
    (0x80004000000000, .force 11 7 (.force 63 42 (.force 1 2 (.force 41 61 (.force 26 56 (.fork 31 16 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_1000002010001040 : Winning 28 0x208019 0x1000002010001040 :=
  nodePacked 44 1 false
    [(0x2000020800000006, .force 7 11 (.force 63 42 (.force 55 38 (.fork 23 39 43)))),
    (0xcf7fed97efdf6fa0, .force 38 55 (.force 41 35 (.fork 1 2 61))),
    (0x80004000000000, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_1000102000001020 : Winning 28 0x208019 0x1000102000001020 :=
  nodePacked 28 1 false
    [(0x6767631e67176746, .force 11 7 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51))))),
    (0x10000080000880, .force 55 38 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 25 (.fork 51 35 59)))))),
    (0x88808c108880000, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000840000400000, .force 2 1 (.force 7 11 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_1000102000001040 : Winning 28 0x208019 0x1000102000001040 :=
  nodePacked 28 1 false
    [(0x677f601ee75f6726, .force 7 11 (.force 63 42 (.force 23 43 (.fork 55 38 39)))),
    (0x80008000000880, .force 63 42 (.force 23 43 (.force 22 20 (.force 19 25 (.fork 31 27 47))))),
    (0x8008c4108800000, .force 1 2 (.force 10 5 (.force 11 7 (.force 9 8 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.fork 19 22 35))))))))),
    (0x30000000000, .force 11 7 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51))))),
    (0x8000000000000000, .force 1 2 (.force 7 11 (.force 55 38 (.force 39 23 (.force 51 27 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_1000102000001800 : Winning 28 0x208019 0x1000102000001800 :=
  nodePacked 28 1 false
    [(0x27ee60ce620e6762, .force 63 42 (.force 23 43 (.force 20 22 (.force 16 24 (.fork 31 26 47))))),
    (0x8000040004000004, .force 5 10 (.force 6 7 (.force 38 55 (.force 22 54 (.force 19 25 (.force 23 20 (.force 27 31 (.fork 51 35 39)))))))),
    (0x48118b1189d10080, .force 10 5 (.force 38 55 (.force 2 1 (.force 14 6 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_4000040002400002 : Winning 28 0x208019 0x4000040002400002 :=
  nodePacked 2 5 false
    [(0x420, .force 55 38 (.force 7 11 (.force 39 23 (.force 51 27 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))),
    (0x800000000000040, .force 8 12 (.force 10 5 (.fork 11 7 9))),
    (0x880, .force 10 5 (.force 14 6 (.fork 12 8 13))),
    (0xb7fffbffed977200, .force 7 11 (.fork 5 6 10))]
    [8, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20801d_4000040002400102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20801d_4000040002480002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20801d_4000040012400002,
     True.intro⟩

public theorem win_208019_8000002000001024 : Winning 28 0x208019 0x8000002000001024 :=
  nodePacked 60 1 false
    [(0x6fffbcdfdf0f6fc2, .force 20 40 (.fork 22 23 41)),
    (0x10000900000, .force 22 41 (.force 38 55 (.force 54 6 (.force 51 57 (.force 17 34 (.force 19 35 (.fork 25 28 29))))))),
    (0x20000400000, .force 20 40 (.force 7 11 (.force 52 36 (.force 55 38 (.force 39 23 (.force 54 53 (.fork 51 27 57)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006c00008_8020040280002,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006c00008_2008020040280000,
     True.intro⟩

public theorem win_208019_8000002020001800 : Winning 28 0x208019 0x8000002020001800 :=
  nodePacked 46 1 false
    [(0x4000000040406666, .force 38 55 (.force 34 42 (.force 51 17 (.force 39 27 (.force 35 19 (.force 44 41 (.fork 47 43 45))))))),
    (0x3777bb9b9f9f0180, .force 10 5 (.force 2 1 (.force 14 6 (.force 38 55 (.force 42 34 (.fork 62 22 30)))))),
    (0x888044400000000, .force 10 5 (.force 2 1 (.force 14 6 (.force 30 62 (.force 60 45 (.force 20 40 (.fork 22 23 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000402000001800 : Winning 28 0x208019 0x8000402000001800 :=
  nodePacked 29 1 false
    [(0x2100220000004766, .force 17 25 (.force 51 34 (.force 27 39 (.force 19 35 (.force 31 23 (.fork 16 18 26)))))),
    (0x5eff9ddddbdf0080, .force 5 10 (.force 1 2 (.force 61 41 (.fork 13 9 45)))),
    (0x204002000, .force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 17 25 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8010000020001020 : Winning 28 0x208019 0x8010000020001020 :=
  nodePacked 46 1 false
    [(0x7101002154402086, .force 38 55 (.force 34 42 (.force 51 17 (.force 39 27 (.force 35 19 (.force 47 43 (.fork 44 41 45))))))),
    (0xeee9dde0b9e4740, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x220080010800, .force 2 1 (.force 38 55 (.force 34 42 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 17 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8010000020001040 : Winning 28 0x208019 0x8010000020001040 :=
  nodePacked 46 1 false
    [(0x5000020000400006, .force 10 5 (.force 38 55 (.force 42 34 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0x2707b8bbdf0f6fa0, .force 2 1 (.force 38 55 (.force 42 34 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x8e8054400900000, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8010000020001400 : Winning 28 0x208019 0x8010000020001400 :=
  nodePacked 46 1 false
    [(0x5000020000400006, .force 7 11 (.force 38 55 (.force 34 42 (.force 51 17 (.force 39 27 (.force 37 36 (.fork 5 6 53))))))),
    (0x2707b8bbdf0f6be0, .force 2 1 (.force 38 55 (.force 42 34 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x8e8054400900000, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8010400000001020 : Winning 28 0x208019 0x8010400000001020 :=
  nodePacked 29 1 false
    [(0x7f67bb3bd55d6746, .force 7 11 (.force 55 38 (.force 39 23 (.force 17 25 (.fork 51 27 34))))),
    (0x880, .force 38 55 (.force 1 2 (.force 17 25 (.force 41 61 (.force 51 34 (.fork 35 19 44)))))),
    (0x8804c40a820000, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8010400000001040 : Winning 28 0x208019 0x8010400000001040 :=
  nodePacked 29 1 false
    [(0x2000b22200006626, .force 7 11 (.force 55 38 (.force 39 23 (.force 17 25 (.fork 51 27 34))))),
    (0x5fef0ddddfdf0980, .force 1 2 (.force 61 41 (.force 13 45 (.fork 5 9 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8010400000001400 : Winning 28 0x208019 0x8010400000001400 :=
  nodePacked 29 1 false
    [(0x7f67bb3bd55d6066, .force 7 11 (.force 55 38 (.force 39 23 (.force 17 25 (.fork 51 27 34))))),
    (0xb80, .force 17 25 (.force 51 34 (.force 27 39 (.force 19 35 (.force 16 18 (.fork 31 23 26)))))),
    (0x8804c40a820000, .force 1 2 (.force 7 11 (.force 61 41 (.force 13 45 (.fork 5 6 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208023_8202000000000408 : Winning 28 0x208023 0x8202000000000408 :=
  nodePacked 26 2 false
    [(0x5ddcf7dffb5f7bd4, .fork 37 48 53),
    (0x2000000000, .force 16 31 (.force 13 9 (.force 12 14 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))))),
    (0x1000000000000, .force 13 9 (.force 12 14 (.force 8 4 (.force 16 31 (.force 41 61 (.force 53 37 (.force 56 11 (.force 24 40 (.force 25 27 (.force 17 29 (.fork 51 34 38))))))))))),
    (0x20000000000000, .force 61 41 (.force 16 31 (.fork 48 32 37))),
    (0x2000000000000000, .force 53 37 (.force 13 9 (.force 12 14 (.force 8 4 (.force 16 31 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240104c_1404000000100201,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240104c_1404010000000201,
     True.intro⟩

public theorem win_208029_80010444 : Winning 28 0x208029 0x80010444 :=
  nodePacked 14 1 false
    [(0xff0aff9f7bde0082, .force 12 13 (.force 4 8 (.force 37 53 (.force 38 55 (.fork 26 48 50))))),
    (0xc5004000003310, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.fork 7 11 52))))),
    (0x30002004000800, .force 12 13 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_80010d00 : Winning 28 0x208029 0x80010d00 :=
  nodePacked 9 1 false
    [(0x2006, .force 37 53 (.force 6 12 (.force 7 4 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffffffff7fde50d0, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_80010e00 : Winning 28 0x208029 0x80010e00 :=
  nodePacked 8 1 false
    [(0x77f7f3bb55dc60c6, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x88080c442a021010, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_80014404 : Winning 28 0x208029 0x80014404 :=
  nodePacked 6 1 false
    [(0xffffffff7fde3302, .fork 7 4 11),
    (0x890, .force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_180000d00 : Winning 28 0x208029 0x180000d00 :=
  nodePacked 9 1 false
    [(0x2006, .force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0xfffffffe7fdf50d0, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_180000e00 : Winning 28 0x208029 0x180000e00 :=
  nodePacked 8 1 false
    [(0x77f7f3ba55dd60c6, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x880808442a021010, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_4002001410 : Winning 28 0x208029 0x4002001410 :=
  nodePacked 51 1 false
    [(0x3560f000f4046, .force 7 11 (.force 39 27 (.force 23 55 (.force 37 53 (.fork 22 20 52))))),
    (0xfff4a9b0fdd02b80, .force 19 35 (.force 17 34 (.force 18 16 (.force 1 2 (.fork 33 48 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_20000010444 : Winning 28 0x208029 0x20000010444 :=
  nodePacked 14 1 false
    [(0x7a0ff0dffb0e3012, .force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))),
    (0xf0002000000980, .force 12 13 (.force 63 42 (.force 46 29 (.force 43 23 (.force 47 31 (.force 45 44 (.fork 30 60 62))))))),
    (0x85000d0004d00200, .force 12 13 (.force 4 8 (.force 11 7 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_24800000402 : Winning 28 0x208029 0x24800000402 :=
  nodePacked 44 2 false
    [(0x7bde69977bde7bd4, .force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))),
    (0x21000000010000, .force 63 42 (.force 7 11 (.force 6 4 (.force 47 31 (.force 46 45 (.fork 12 9 29)))))),
    (0x4000000, .force 37 53 (.force 42 63 (.force 32 47 (.force 40 36 (.force 20 60 (.force 22 23 (.fork 7 11 52))))))),
    (0x8400840080000000, .force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 40 60 (.force 32 36 (.fork 48 16 26)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409048_846000000280,
     True.intro⟩

public theorem win_208029_40084010400 : Winning 28 0x208029 0x40084010400 :=
  nodePacked 58 1 false
    [(0x3056, .force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))),
    (0xa80, .force 1 2 (.force 41 61 (.force 37 53 (.force 45 33 (.fork 60 22 30))))),
    (0xbbfffbff7b9e0100, .force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 11)))),
    (0x4000000000404000, .force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_124000000402 : Winning 28 0x208029 0x124000000402 :=
  nodePacked 35 2 false
    [(0x7bff21337b5f7bd4, .force 63 42 (.force 43 23 (.fork 47 31 39))),
    (0x8000c88080800000, .force 37 53 (.force 48 26 (.force 32 16 (.fork 33 18 34)))),
    (0x400040404000000, .force 51 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_800000010d00 : Winning 28 0x208029 0x800000010d00 :=
  nodePacked 9 1 false
    [(0x2006, .force 37 53 (.force 6 12 (.force 7 4 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffff7fffffde50d0, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_800000010e00 : Winning 28 0x208029 0x800000010e00 :=
  nodePacked 8 1 false
    [(0x77f773bbd5dc60c6, .force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x88080c442a021010, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_3001001020 : Winning 28 0x208049 0x3001001020 :=
  nodePacked 48 1 false
    [(0x7ffe6a0e70de6f96, .force 16 32 (.force 31 26 (.fork 63 42 47))),
    (0x100010000, .force 11 7 (.force 1 2 (.force 41 61 (.force 56 26 (.fork 60 22 52))))),
    (0x800095008e000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [38, 39] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004600018_400400000d080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004600018_400400000e080,
     True.intro⟩

public theorem win_208049_6002001002 : Winning 28 0x208049 0x6002001002 :=
  nodePacked 51 2 false
    [(0xfff5ff0ffddf4304, .force 7 11 (.fork 5 4 10)),
    (0x1000000cb0, .force 39 27 (.force 35 19 (.force 43 47 (.fork 63 23 42))))]
    [13, 39, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600018_800c000809000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600018_800400080b000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600018_8004008809000,
     True.intro⟩

public theorem win_208049_7000001002 : Winning 28 0x208049 0x7000001002 :=
  nodePacked 39 2 false
    [(0xfff6ff0ffcdf6304, .force 7 11 (.fork 5 4 10)),
    (0x2000cb0, .force 51 27 (.force 35 19 (.force 43 47 (.fork 63 23 42))))]
    [24, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001029_222040008100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001029_1000222000008100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001029_1222000008100,
     True.intro⟩

public theorem win_208049_7000001020 : Winning 28 0x208049 0x7000001020 :=
  nodePacked 39 1 false
    [(0x7776f30ff65f6716, .force 51 27 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x880000000800880, .force 63 42 (.force 47 31 (.force 35 43 (.fork 51 19 27)))),
    (0x80000c0008000000, .force 7 11 (.force 1 2 (.force 23 55 (.force 22 20 (.fork 41 60 61)))))]
    [24, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001029_222040008200,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001029_1000222000008200,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001029_1222000008200,
     True.intro⟩

public theorem win_208049_b000001020 : Winning 28 0x208049 0xb000001020 :=
  nodePacked 38 1 false
    [(0x3040020000400006, .force 55 4 (.force 63 42 (.force 43 23 (.force 59 51 (.fork 11 7 27))))),
    (0xcfbefd0ffe9f6f90, .force 1 2 (.force 22 54 (.fork 41 60 61)))]
    [24, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401029_d008008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401029_800d000008040,
     True.intro⟩

public theorem win_208049_e000001002 : Winning 28 0x208049 0xe000001002 :=
  nodePacked 36 2 false
    [(0xfff7ff0ffddf6304, .force 5 10 (.fork 7 4 11)),
    (0x890, .force 42 63 (.force 10 5 (.force 2 14 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x420, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209201_222000400018,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209201_1000222000000018,
     True.intro⟩

public theorem win_208049_e000001020 : Winning 28 0x208049 0xe000001020 :=
  nodePacked 36 1 false
    [(0x6000000000000006, .force 63 42 (.force 11 7 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47))))))),
    (0xff7e10fed0f6f90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x1000100000500000, .force 2 1 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))),
    (0x20000800000, .force 2 1 (.force 10 14 (.force 7 11 (.force 42 63 (.force 22 62 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))))),
    (0x80000c0010000000, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 32 48 (.force 40 44 (.fork 60 20 22))))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209201_222000400028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209201_1000222000000028,
     True.intro⟩

public theorem win_208049_22200001020 : Winning 28 0x208049 0x22200001020 :=
  nodePacked 45 1 false
    [(0x6fefd0ddbb0b6f16, .force 60 30 (.force 20 40 (.force 23 22 (.fork 63 42 43)))),
    (0x10090004940080, .force 2 1 (.force 14 10 (.force 30 60 (.force 42 63 (.fork 62 22 46))))),
    (0x1000000040400000, .force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x8000000000000000, .force 2 1 (.force 14 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 42 62 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202009408_226000000201,
     True.intro⟩

public theorem win_208049_202200001020 : Winning 28 0x208049 0x202200001020 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.fork 22 20 60))),
    (0xdfffddddffdf6f90, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_8000002001410 : Winning 28 0x208049 0x8000002001410 :=
  nodePacked 38 1 false
    [(0x6da7f3affd0f6ba6, .force 22 54 (.force 23 20 (.fork 63 42 43))),
    (0x92500c1000d00000, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_8001001001020 : Winning 28 0x208049 0x8001001001020 :=
  nodePacked 48 1 false
    [(0xfff6ff0e78de6f96, .force 26 37 (.fork 16 31 32)),
    (0xa184010000, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004600018_c004002004080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2004600018_4004002005080,
     True.intro⟩

public theorem win_208049_8001002001020 : Winning 28 0x208049 0x8001002001020 :=
  nodePacked 38 1 false
    [(0x3040020000400006, .force 7 11 (.force 55 4 (.force 23 39 (.fork 63 42 43)))),
    (0xcfb6fdaffc9f6f90, .force 1 2 (.force 41 61 (.fork 22 54 60)))]
    [24, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401029_100800c008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401029_9008004008040,
     True.intro⟩

public theorem win_208049_8004000001410 : Winning 28 0x208049 0x8004000001410 :=
  nodePacked 25 1 false
    [(0x7010030000400006, .force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43))))),
    (0xfe7f0affd8f6ba0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c1000100000, .force 1 2 (.force 7 11 (.force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_8005000001020 : Winning 28 0x208049 0x8005000001020 :=
  nodePacked 25 1 false
    [(0x884000024006f86, .force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.fork 19 27 28))))),
    (0x7772bb0fd8df0010, .force 2 1 (.force 10 14 (.force 11 7 (.force 42 63 (.fork 8 9 59))))),
    (0x8000440000000000, .force 1 2 (.force 11 7 (.force 29 17 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [24, 37, 39, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609201_1000020200040028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609201_1000022200000028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609201_1000220200000028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609201_1001020200000028,
     True.intro⟩

public theorem win_208049_8006000001002 : Winning 28 0x208049 0x8006000001002 :=
  nodePacked 25 2 false
    [(0xfff7ff0ffddf6304, .force 5 10 (.fork 7 4 11)),
    (0xcb0, .force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 31 27 47)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609201_1000022200000018,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609201_1000222000000018,
     True.intro⟩

public theorem win_208049_8006000001020 : Winning 28 0x208049 0x8006000001020 :=
  nodePacked 25 1 false
    [(0x894000024006f86, .force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 31 27 47))))),
    (0x7763bb0fd99f0010, .force 2 1 (.force 10 14 (.force 11 7 (.force 42 63 (.fork 8 9 59))))),
    (0x400000400000, .force 1 2 (.force 7 11 (.force 29 17 (.force 61 41 (.force 45 13 (.force 60 30 (.fork 63 42 62))))))),
    (0x40000000000, .force 1 2 (.force 11 7 (.force 17 29 (.force 33 49 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 18 19 48)))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 57 9 (.force 11 7 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 17 19 29)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609201_1000022200000028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609201_1000222000000028,
     True.intro⟩

end TicTacToe.Qubic
