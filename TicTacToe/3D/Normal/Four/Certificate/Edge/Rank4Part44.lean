module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200109_800001000000014 : Winning 29 0x200109 0x800001000000014 :=
  nodePacked 48 1 false
    [(0xf7ee6a0e7bce7002, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 11 7 9))))),
    (0x80e0000086e0, .force 16 32 (.force 18 33 (.force 19 17 (.force 31 26 (.force 23 27 (.fork 63 42 43)))))),
    (0x110180010800, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))),
    (0x40004000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 49 1 (.force 25 29 (.force 37 13 (.force 5 53 (.force 10 15 (.force 9 11 (.fork 41 45 57)))))))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_800000070100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8000000d0100,
     True.intro⟩

public theorem win_200109_800001000100010 : Winning 29 0x200109 0x800001000100010 :=
  nodePacked 52 1 false
    [(0x4666f0eff68ff6e0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.force 40 43 (.fork 56 24 48)))))),
    (0x20000000800, .force 2 1 (.force 42 63 (.force 22 62 (.force 37 7 (.force 32 47 (.force 5 53 (.force 15 10 (.fork 48 16 26)))))))),
    (0x400000, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 56 24 (.force 11 26 (.force 10 9 (.fork 15 5 7)))))))),
    (0x1890d0009000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 37 7 (.force 5 53 (.force 10 15 (.fork 9 11 13))))))),
    (0x2000000000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.force 48 56 (.force 32 16 (.fork 37 7 47))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 56 48 (.force 11 26 (.force 10 9 (.fork 15 5 7)))))))]
    [1, 2, 60] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100281001_800000070010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100281001_800000070100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100281001_8800000070000,
     True.intro⟩

public theorem win_200109_800004000000014 : Winning 29 0x200109 0x800004000000014 :=
  nodePacked 15 1 false
    [(0xf7ffffbfffdf7002, .force 10 5 (.fork 11 7 9)),
    (0xee0, .force 63 42 (.force 31 47 (.force 23 43 (.force 27 19 (.force 22 20 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_800020004000010 : Winning 29 0x200109 0x800020004000010 :=
  nodePacked 11 1 false
    [(0xf7fffdfffbdf7006, .force 15 7 (.fork 10 5 9)),
    (0x660, .force 2 1 (.force 7 15 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 52 37 (.force 48 56 (.force 16 32 (.force 28 24 (.force 25 19 (.force 17 29 (.force 33 18 (.force 51 34 (.fork 12 38 44))))))))))))))),
    (0x80, .force 1 2 (.force 9 10 (.force 5 13 (.force 6 12 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))))),
    (0x8000, .force 2 1 (.force 9 10 (.force 12 6 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_800021000000010 : Winning 29 0x200109 0x800021000000010 :=
  nodePacked 48 1 false
    [(0xe000e00060006, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xf7e0fde0ffc8fee0, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 18 33 (.force 22 30 (.fork 23 20 43)))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_804000070000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8040000d0000,
     True.intro⟩

public theorem win_200109_800024000000010 : Winning 29 0x200109 0x800024000000010 :=
  nodePacked 48 1 false
    [(0xe000600060006, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xf7f0edb0ffd8fee0, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 2 1 (.force 18 33 (.force 42 63 (.force 22 62 (.force 26 30 (.force 10 58 (.fork 15 5 37)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_804004014000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_4804004010000,
     True.intro⟩

public theorem win_200109_800040004000010 : Winning 29 0x200109 0x800040004000010 :=
  nodePacked 10 1 false
    [(0xf7fffbfffbdf7046, .force 11 9 (.fork 15 5 7)),
    (0x80a0, .force 2 1 (.force 6 14 (.fork 9 11 12))),
    (0xa00, .force 1 2 (.force 5 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_800041000000010 : Winning 29 0x200109 0x800041000000010 :=
  nodePacked 48 1 false
    [(0x808e000000020006, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x7760fbe8ffc0fee0, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x100090000, .force 1 2 (.force 41 61 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x600040000, .force 16 32 (.force 1 2 (.force 41 61 (.force 26 31 (.force 56 11 (.force 40 24 (.fork 60 20 22)))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_840000070000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8400000d0000,
     True.intro⟩

public theorem win_200109_800044000000010 : Winning 29 0x200109 0x800044000000010 :=
  nodePacked 48 1 false
    [(0x6, .force 16 32 (.force 26 31 (.force 18 33 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))),
    (0x100010000, .force 1 2 (.force 41 61 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 53 10)))))),
    (0x48880ecc0eee0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x7770333811100000, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 32 19))))),
    (0x80880000020e1000, .force 1 2 (.force 16 32 (.force 26 31 (.force 41 61 (.force 11 56 (.fork 15 7 37)))))),
    (0x2000200000000, .force 16 32 (.force 1 2 (.force 41 61 (.force 26 31 (.force 56 11 (.fork 60 52 22))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100201009_840004010400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100201009_400840004010000,
     True.intro⟩

public theorem win_200109_810001000000010 : Winning 29 0x200109 0x810001000000010 :=
  nodePacked 20 1 false
    [(0x77eff3efff0ffee6, .force 63 42 (.fork 23 22 43)),
    (0xc00000, .force 60 40 (.force 1 2 (.force 61 41 (.fork 63 42 62)))),
    (0x80000c0000000000, .force 22 23 (.fork 60 40 41))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_900000000000012 : Winning 29 0x200109 0x900000000000012 :=
  nodePacked 48 2 false
    [(0x70defbde7bde7ec4, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8020040000008020, .force 16 32 (.force 18 33 (.force 17 19 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40))))))),
    (0x184010000, .force 33 18 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 37 45 (.fork 53 5 58))))))),
    (0x2000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_808800010010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_880800010010,
     True.intro⟩

public theorem win_200109_900000000000014 : Winning 29 0x200109 0x900000000000014 :=
  nodePacked 48 1 false
    [(0x7076fbde7bde7ac2, .force 16 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58))))),
    (0x8088042000008420, .force 16 32 (.force 18 33 (.force 19 17 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))),
    (0x184010000, .force 33 18 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 37 45 (.fork 53 5 58)))))))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_808800010100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_880800010100,
     True.intro⟩

public theorem win_200109_900000000100010 : Winning 29 0x200109 0x900000000100010 :=
  nodePacked 48 1 false
    [(0x70cefbce7bce7ec6, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8020042084008020, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x100010000, .force 63 42 (.force 1 2 (.force 41 61 (.force 33 18 (.force 37 45 (.fork 53 5 58))))))]
    [36, 52, 57, 58] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_800800070000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8008000b0000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_808800030000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_880800030000,
     True.intro⟩

public theorem win_200109_900000000400010 : Winning 29 0x200109 0x900000000400010 :=
  nodePacked 48 1 false
    [(0xe0006000e0006, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xf0f0fff8ff90fee0, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x100010000, .force 1 2 (.force 41 61 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26))))))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_808802010000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_880802010000,
     True.intro⟩

public theorem win_200109_900020000000010 : Winning 29 0x200109 0x900020000000010 :=
  nodePacked 11 1 false
    [(0xf0fffdfffddf7046, .force 10 9 (.fork 15 5 7)),
    (0x20, .force 2 1 (.force 7 15 (.force 9 10 (.force 6 12 (.force 42 63 (.force 22 62 (.force 23 20 (.force 52 37 (.force 54 38 (.fork 55 39 53)))))))))),
    (0x80, .force 2 1 (.force 10 9 (.force 5 15 (.force 14 6 (.force 42 63 (.force 62 22 (.force 46 30 (.force 38 34 (.fork 26 50 58))))))))),
    (0x2000600, .force 2 1 (.force 15 7 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 30 45 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))))))),
    (0x8000, .force 2 1 (.force 10 9 (.force 14 6 (.force 42 63 (.force 62 22 (.force 46 30 (.force 38 34 (.fork 26 50 58))))))))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200909_b00020000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200909_d00020000000010,
     True.intro⟩

public theorem win_200109_900040000000010 : Winning 29 0x200109 0x900040000000010 :=
  nodePacked 10 1 false
    [(0xf0fffbffffdf7046, .force 11 9 (.fork 15 5 7)),
    (0x80a0, .force 2 1 (.force 6 14 (.fork 9 11 12))),
    (0xa00, .force 1 2 (.force 5 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200509_b00040000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200509_d00040000000010,
     True.intro⟩

public theorem win_200109_b00000000000010 : Winning 29 0x200109 0xb00000000000010 :=
  nodePacked 58 1 false
    [(0x7077f9fffbdf7006, .force 42 63 (.force 10 26 (.force 15 5 (.fork 11 7 9)))),
    (0x88000004008ee0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x20000000000, .force 2 1 (.force 63 42 (.force 48 53 (.force 18 33 (.force 16 32 (.force 17 19 (.fork 34 50 51))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 10 26 (.force 11 9 (.fork 15 5 7))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_105408000_1111008000000,
     True.intro⟩

public theorem win_200109_d00000000000010 : Winning 29 0x200109 0xd00000000000010 :=
  nodePacked 57 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 9 (.force 17 29 (.force 51 34 (.fork 19 28 35)))))))),
    (0x8000a00ae20, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd0fff5fff5df50c0, .force 1 2 (.force 41 61 (.force 9 25 (.force 10 11 (.fork 5 13 15)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104500008_1111000800000,
     True.intro⟩

public theorem win_200109_1800000004000010 : Winning 29 0x200109 0x1800000004000010 :=
  nodePacked 37 1 false
    [(0x20000000002226, .force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.force 44 36 (.fork 35 34 38)))))))),
    (0xe7dfffdffbdf50c0, .force 1 2 (.force 5 53 (.force 9 13 (.fork 10 11 15)))),
    (0x8c00, .force 1 2 (.force 5 53 (.force 41 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_1800001000000010 : Winning 29 0x200109 0x1800001000000010 :=
  nodePacked 48 1 false
    [(0xa000e000e0006, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xe7e4ffe0ffc0fee0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 1 2 (.force 41 61 (.fork 33 18 45))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8800000070000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_88000000d0000,
     True.intro⟩

public theorem win_200109_1800004000000010 : Winning 29 0x200109 0x1800004000000010 :=
  nodePacked 15 1 false
    [(0xe7ffffbfffdf7006, .force 10 5 (.fork 11 7 9)),
    (0xee0, .force 1 2 (.force 63 42 (.force 31 47 (.force 23 43 (.force 27 19 (.force 22 20 (.force 26 16 (.force 18 30 (.fork 48 33 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_1900000000000010 : Winning 29 0x200109 0x1900000000000010 :=
  nodePacked 48 1 false
    [(0x60dedbde3bde7ec6, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x80202420c4008020, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 63 42 (.force 1 2 (.force 41 61 (.force 33 18 (.force 37 45 (.fork 53 5 58))))))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8808800010000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8880800010000,
     True.intro⟩

public theorem win_200109_8000024000000010 : Winning 29 0x200109 0x8000024000000010 :=
  nodePacked 48 1 false
    [(0xe000400060006, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 11 7 9))))),
    (0x7ff0edb0ffd8fee0, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.force 19 16 (.force 25 29 (.force 22 28 (.fork 42 59 62))))))))]
    [16, 33, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8000004004010002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8000004004010040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8000004004014000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100201009_8004004004010000,
     True.intro⟩

public theorem win_200109_8800000004000010 : Winning 29 0x200109 0x8800000004000010 :=
  nodePacked 51 1 false
    [(0x7000000050006, .force 17 34 (.force 25 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x77f0fff1fbd0fee0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x600020000, .force 1 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 12 25 (.force 6 9 (.fork 22 54 60))))))),
    (0x800080000, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 57 54 (.force 25 9 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_8800001000000010 : Winning 29 0x200109 0x8800001000000010 :=
  nodePacked 51 1 false
    [(0x7000000050006, .force 17 34 (.force 25 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x77e0ffe1ffc0fee0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0xe00020000, .force 1 2 (.force 41 61 (.force 60 22 (.force 57 54 (.force 9 25 (.force 10 11 (.fork 5 13 15))))))),
    (0x80000, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 57 54 (.force 25 9 (.fork 17 29 34)))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100208009_8000800001110000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100208009_8000800011010000,
     True.intro⟩

public theorem win_200109_8880004000000000 : Winning 29 0x200109 0x8880004000000000 :=
  nodePacked 51 1 false
    [(0x6, .force 17 34 (.force 25 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x7772ffb0ffd0fef0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x5000f000f0000, .force 1 2 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200109_8900000000000010 : Winning 29 0x200109 0x8900000000000010 :=
  nodePacked 51 1 false
    [(0x7000000050006, .force 17 34 (.force 25 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x70f0fff1ffd0fee0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x600020000, .force 1 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 25 12 (.force 57 9 (.fork 60 22 54))))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54)))))))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100208009_8000b00000010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100208009_8000d00000010000,
     True.intro⟩

public theorem win_200209_2c80000 : Winning 29 0x200209 0x2c80000 :=
  nodePacked 28 1 false
    [(0x800000000cca6, .force 42 63 (.force 12 6 (.force 4 8 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))))),
    (0xfff7ffbf65172010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x4000001140, .force 42 63 (.force 1 2 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))]
    [27, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281041_72400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281041_b2400000,
     True.intro⟩

public theorem win_200209_12c00000 : Winning 29 0x200209 0x12c00000 :=
  nodePacked 19 1 false
    [(0x6, .force 51 35 (.force 34 17 (.force 42 63 (.force 12 6 (.force 38 46 (.fork 4 8 55)))))),
    (0xfff4fff0ec00fdf0, .force 51 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0xb000f01170000, .force 12 6 (.force 8 4 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_4000004004010 : Winning 29 0x200209 0x4000004004010 :=
  nodePacked 38 1 false
    [(0x3ff3bbbb99ddada6, .force 42 63 (.force 34 46 (.force 51 17 (.fork 12 6 25)))),
    (0x8000402001040, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xc000440060020000, .force 1 2 (.force 41 61 (.force 25 57 (.fork 12 6 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8000008008400 : Winning 29 0x200209 0x8000008008400 :=
  nodePacked 39 1 false
    [(0x5800830080100002, .force 12 6 (.force 4 8 (.force 55 38 (.force 23 7 (.fork 63 42 43))))),
    (0x400004, .force 63 42 (.force 23 43 (.force 55 7 (.force 4 38 (.fork 12 6 8))))),
    (0x2777787f770f79f0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8080040000800000, .force 6 12 (.force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8008000008400 : Winning 29 0x200209 0x8008000008400 :=
  nodePacked 27 1 false
    [(0x6000000000004046, .force 63 42 (.force 23 43 (.force 19 31 (.force 22 20 (.force 41 60 (.fork 25 28 57)))))),
    (0xff7f07ff78f39b0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000d0000500000, .force 1 2 (.force 6 12 (.force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))))),
    (0x1000020000000000, .force 12 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 26 24 (.force 31 16 (.fork 23 19 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_8010000000404 : Winning 29 0x200209 0x8010000000404 :=
  nodePacked 41 1 false
    [(0x2000000000004002, .force 6 12 (.force 63 42 (.force 23 43 (.fork 22 20 60)))),
    (0xff7f8ffff9fb9b0, .force 61 1 (.force 60 22 (.fork 63 42 62))),
    (0xd000040000400000, .force 57 25 (.force 61 1 (.force 53 49 (.force 37 5 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2000208003_2022000100400000,
     True.intro⟩

public theorem win_200209_8010000000440 : Winning 29 0x200209 0x8010000000440 :=
  nodePacked 41 1 false
    [(0x2, .force 22 60 (.force 23 20 (.fork 63 42 43))),
    (0xdff7fcffffdfb9b0, .fork 1 2 61),
    (0x2000000000004000, .force 2 1 (.force 42 63 (.fork 22 60 62)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2000208003_2022000100400000,
     True.intro⟩

public theorem win_200209_208000000000404 : Winning 29 0x200209 0x208000000000404 :=
  nodePacked 60 1 false
    [(0xedf7fcffff0fb9b2, .force 20 40 (.fork 22 23 41)),
    (0x20000004000, .force 6 12 (.force 20 40 (.force 23 22 (.fork 63 42 43)))),
    (0x10000900000, .force 41 22 (.force 61 1 (.fork 63 42 62))),
    (0x400000, .force 42 63 (.force 40 20 (.force 41 43 (.force 1 61 (.force 13 5 (.force 12 6 (.force 14 15 (.force 4 8 (.force 44 28 (.fork 38 35 55))))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200081_b0020000000800,
     True.intro⟩

public theorem win_200209_248000000000400 : Winning 29 0x200209 0x248000000000400 :=
  nodePacked 60 1 false
    [(0xedb7fcffff0ff9f6, .force 20 40 (.fork 22 23 41)),
    (0x10000d00000, .force 1 2 (.force 61 41 (.fork 63 42 62))),
    (0x20000000000, .force 20 40 (.force 23 22 (.fork 63 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_840000000000042 : Winning 29 0x200209 0x840000000000042 :=
  nodePacked 22 2 false
    [(0xe7bffcffff0ffdb4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600209_840000000100042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600209_840000000800042,
     True.intro⟩

public theorem win_200209_840000000400040 : Winning 29 0x200209 0x840000000400040 :=
  nodePacked 38 1 false
    [(0x7737bbbbcd95eca6, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.fork 4 8 55))))),
    (0x8080400430020110, .force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 25 12 57))))),
    (0x8000000001000, .force 1 2 (.force 5 13 (.force 37 53 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 15 10 11))))))),
    (0x40002080000, .force 4 55 (.force 8 12 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_840004000000040 : Winning 29 0x200209 0x840004000000040 :=
  nodePacked 22 1 false
    [(0xc000040000000006, .force 20 23 (.fork 60 40 41)),
    (0x37bffbbfff9ffdb0, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_1008000000000404 : Winning 29 0x200209 0x1008000000000404 :=
  nodePacked 26 1 false
    [(0x29967bde7b9e3992, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x421802100008020, .force 31 16 (.force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.force 28 29 (.fork 19 25 27))))))),
    (0x80014000, .force 6 12 (.force 63 42 (.force 23 43 (.force 22 20 (.force 18 30 (.force 48 33 (.force 53 58 (.fork 37 5 15)))))))),
    (0x4000000000400000, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8000040000000000, .force 16 31 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))))]
    [6, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_240b0000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_1240a0000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2288001_248a0000000,
     True.intro⟩

public theorem win_200209_1048000000000400 : Winning 29 0x200209 0x1048000000000400 :=
  nodePacked 57 1 false
    [(0x2000004000000006, .force 25 41 (.force 29 17 (.force 63 42 (.fork 12 6 46)))),
    (0xcdb7fdbffddfe9f0, .force 41 25 (.fork 1 2 61)),
    (0x20002001000, .force 1 2 (.force 5 13 (.force 53 37 (.force 49 61 (.force 33 17 (.force 48 18 (.fork 63 42 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209_1208000000000400 : Winning 29 0x200209 0x1208000000000400 :=
  nodePacked 54 1 false
    [(0x69b7f0bffb0fe9b6, .force 63 42 (.force 23 43 (.force 22 20 (.fork 6 12 38)))),
    (0x40, .force 2 1 (.force 42 63 (.force 62 22 (.force 50 58 (.force 34 18 (.force 38 46 (.force 26 14 (.force 16 31 (.force 55 4 (.force 53 52 (.force 48 32 (.fork 37 5 15)))))))))))),
    (0x4000401000, .force 1 2 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))))),
    (0x84000f0004900000, .force 6 12 (.force 1 2 (.force 5 13 (.force 4 7 (.fork 38 22 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020a_4000c00040 : Winning 29 0x20020a 0x4000c00040 :=
  nodePacked 54 0 false
    [(0xdd9ddd9ddd1ddd95, .force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 5 37))))),
    (0x22202220022020, .force 0 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.fork 57 25 51)))))),
    (0x2200020002000000, .force 5 13 (.force 0 2 (.force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200228_10002000c00000 : Winning 29 0x200228 0x10002000c00000 :=
  nodePacked 7 0 false
    [(0xffefffdfff1fed07, .fork 6 4 12),
    (0x1050, .force 15 11 (.force 0 10 (.fork 1 2 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200248_c01400 : Winning 29 0x200248 0xc01400 :=
  nodePacked 1 0 false
    [(0x5ddd9ddddd1dc995, .force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000020, .force 0 2 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))),
    (0x2000, .force 0 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 25 57 (.force 8 59 (.force 56 24 (.force 48 52 (.force 16 32 (.fork 26 11 31))))))))))),
    (0x2202020222020000, .force 5 13 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 0 2 42)))))))),
    (0x8020600000000000, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200403_2022002000 : Winning 29 0x200403 0x2022002000 :=
  nodePacked 49 2 false
    [(0x5800090000d0010c, .force 17 33 (.force 51 34 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 50)))))),
    (0x7fd50dedd0fdaf0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x100000000, .force 3 2 (.force 17 33 (.force 42 63 (.force 26 58 (.force 16 31 (.force 19 18 (.fork 51 34 35))))))),
    (0x820000000000, .force 3 2 (.force 33 17 (.force 48 18 (.force 50 51 (.force 42 63 (.force 26 58 (.fork 16 31 32))))))),
    (0x8000040000000000, .force 3 2 (.force 17 33 (.force 51 34 (.force 15 5 (.force 7 11 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 41 60 61))))))))),
    (0x200000000000, .force 61 41 (.force 33 17 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 42 58 63)))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20040400c_4044004004000000,
     True.intro⟩

public theorem win_200403_2002022000000 : Winning 29 0x200403 0x2002022000000 :=
  nodePacked 13 2 false
    [(0xfffdffdfdddf59dc, .fork 5 9 15),
    (0x8220, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_40000500002 : Winning 29 0x200405 0x40000500002 :=
  nodePacked 26 3 false
    [(0xfffe7bde7b8e7bd8, .force 16 31 (.force 48 32 (.fork 15 5 37))),
    (0x8020, .force 14 6 (.force 38 50 (.force 16 31 (.force 4 55 (.force 12 8 (.force 25 51 (.force 48 32 (.fork 24 27 36)))))))),
    (0x1802180010000, .force 14 6 (.force 38 50 (.force 4 55 (.force 15 5 (.fork 12 8 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_40000500020 : Winning 29 0x200405 0x40000500020 :=
  nodePacked 12 1 false
    [(0x20a, .force 4 8 (.force 14 6 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 15 13 37))))))),
    (0xfffffbffff8fa990, .force 6 14 (.fork 3 1 9)),
    (0x4040, .force 4 8 (.force 1 3 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 36 39 (.force 48 24 (.force 16 32 (.fork 26 15 31)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_40000500080 : Winning 29 0x200405 0x40000500080 :=
  nodePacked 37 1 false
    [(0xffdffbdfff8f7b5a, .fork 5 15 53),
    (0x20, .force 1 3 (.force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 35 32 (.force 50 18 (.force 38 44 (.fork 14 6 26))))))))),
    (0x20000000000000, .force 1 3 (.force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 15))))))]
    [15] (by decide +kernel)
    ⟨moveForcesPacked 3 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20440000b_1020000a10004),
     True.intro⟩

public theorem win_200405_40000508000 : Winning 29 0x200405 0x40000508000 :=
  nodePacked 12 1 false
    [(0x20a, .force 4 8 (.force 38 55 (.force 25 51 (.force 14 6 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 24 27 36)))))))),
    (0xfffffbffff8f29b0, .force 6 14 (.fork 3 1 9)),
    (0x4040, .force 4 8 (.force 1 3 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_40000c00020 : Winning 29 0x200405 0x40000c00020 :=
  nodePacked 26 1 false
    [(0x20a, .force 16 31 (.force 48 32 (.force 14 6 (.force 38 50 (.force 4 55 (.force 12 8 (.fork 15 13 37))))))),
    (0xfff07bd87310d9d0, .force 3 1 (.force 16 31 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))),
    (0xb8027880f2000, .force 14 6 (.force 38 50 (.force 4 55 (.force 1 3 (.force 41 61 (.force 11 56 (.fork 8 9 12))))))),
    (0x4000000000000, .force 16 31 (.force 6 14 (.force 3 1 (.force 9 12 (.force 11 8 (.force 48 32 (.fork 15 7 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_40084000008 : Winning 29 0x200405 0x40084000008 :=
  nodePacked 12 1 false
    [(0xfffffbff7bdf0b92, .force 14 6 (.fork 15 5 13)),
    (0xa020, .force 4 8 (.force 38 55 (.force 6 14 (.force 22 54 (.force 20 23 (.force 25 51 (.force 60 40 (.fork 28 19 44)))))))),
    (0x4040, .force 5 15 (.force 37 53 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_40084000020 : Winning 29 0x200405 0x40084000020 :=
  nodePacked 12 1 false
    [(0x220a, .force 4 8 (.force 6 14 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.force 60 40 (.fork 28 19 44)))))))),
    (0xfffffbff7bdf8990, .force 3 1 (.fork 6 9 14)),
    (0x4040, .force 4 8 (.force 3 1 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_4000000000010042 : Winning 29 0x200405 0x4000000000010042 :=
  nodePacked 38 3 false
    [(0xbdabbbbbbdabbb8, .force 42 63 (.force 26 58 (.force 50 14 (.fork 34 18 46)))),
    (0x3425000444044000, .force 4 55 (.force 12 8 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x40000000000, .force 4 55 (.force 15 5 (.force 12 8 (.force 25 51 (.force 13 14 (.force 37 49 (.force 48 26 (.fork 36 24 39)))))))),
    (0x400000000000, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 63 (.force 26 58 (.fork 50 14 18))))))),
    (0x8000000000000000, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 26 58 (.fork 50 14 18)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_4000000000014002 : Winning 29 0x200405 0x4000000000014002 :=
  nodePacked 30 3 false
    [(0x3465090004c00008, .force 15 5 (.force 63 42 (.force 31 47 (.force 29 28 (.force 12 46 (.force 4 8 (.force 25 17 (.fork 38 51 55)))))))),
    (0xb9ad2ffbb003bd0, .force 42 63 (.force 26 58 (.force 22 18 (.force 20 23 (.force 60 40 (.fork 15 5 45)))))),
    (0x20, .force 42 63 (.force 26 58 (.force 22 18 (.force 20 23 (.force 60 40 (.force 15 45 (.force 3 41 (.force 7 11 (.fork 37 48 52))))))))),
    (0x80000000000a0000, .force 15 5 (.force 60 45 (.force 20 40 (.force 22 23 (.force 3 41 (.force 7 11 (.force 37 52 (.fork 26 18 48)))))))),
    (0x40000, .force 15 5 (.force 42 63 (.force 26 58 (.force 60 45 (.force 40 20 (.force 41 43 (.force 11 56 (.fork 3 7 22)))))))),
    (0x100000, .force 42 63 (.force 15 5 (.force 26 58 (.force 48 37 (.force 22 18 (.force 60 45 (.force 56 52 (.fork 41 3 11)))))))),
    (0x40000000000, .force 15 5 (.force 60 45 (.force 20 40 (.force 22 23 (.force 26 18 (.force 41 3 (.force 56 11 (.fork 48 37 52)))))))),
    (0x200000000000, .force 42 63 (.force 26 58 (.force 22 18 (.force 20 23 (.force 60 40 (.force 15 5 (.force 3 41 (.force 7 11 (.fork 37 48 52)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1400a08_100000000081180,
     True.intro⟩

public theorem win_200405_4000000000048002 : Winning 29 0x200405 0x4000000000048002 :=
  nodePacked 38 3 false
    [(0x3bbbfbbffbdb3bb8, .force 14 6 (.force 26 50 (.fork 42 58 63))),
    (0x444000004004040, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x8000040000000000, .force 6 14 (.force 4 55 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_4000000000108002 : Winning 29 0x200405 0x4000000000108002 :=
  nodePacked 26 3 false
    [(0x3bfffbfffbcf7bf8, .fork 42 58 63),
    (0x400040000000000, .force 14 6 (.force 50 38 (.force 34 18 (.force 16 31 (.force 48 32 (.fork 51 17 49)))))),
    (0x8000000000000000, .force 14 6 (.force 38 50 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_4000000000808002 : Winning 29 0x200405 0x4000000000808002 :=
  nodePacked 26 3 false
    [(0x3bfffbfffb5f7bf8, .fork 42 58 63),
    (0x400040000000000, .force 16 31 (.force 14 6 (.force 50 38 (.force 48 32 (.force 34 18 (.fork 51 17 49)))))),
    (0x8000000000000000, .force 14 6 (.force 38 50 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_4000010000008002 : Winning 29 0x200405 0x4000010000008002 :=
  nodePacked 26 3 false
    [(0x3bfffafffbdf7bf8, .fork 42 58 63),
    (0x400040000000000, .force 14 6 (.force 50 38 (.force 34 18 (.force 16 31 (.force 51 17 (.fork 48 32 49)))))),
    (0x8000000000000000, .force 14 6 (.force 38 50 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_4000080000008002 : Winning 29 0x200405 0x4000080000008002 :=
  nodePacked 26 3 false
    [(0x3bfff3fffbdf7bf8, .fork 42 58 63),
    (0x400040000000000, .force 14 6 (.force 50 38 (.force 34 18 (.force 16 31 (.force 48 32 (.fork 51 17 49)))))),
    (0x8000000000000000, .force 14 6 (.force 38 50 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200405_8000000000500020 : Winning 29 0x200405 0x8000000000500020 :=
  nodePacked 12 1 false
    [(0x24a, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 50 14 18))))))))),
    (0x7fffffffff8fa990, .force 6 14 (.fork 3 1 9)),
    (0x4000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 50 18 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_82022 : Winning 29 0x200409 0x82022 :=
  nodePacked 9 2 false
    [(0xffffffffffd7c084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 2 62 (.force 60 41 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_2002022 : Winning 29 0x200409 0x2002022 :=
  nodePacked 9 2 false
    [(0xfffdffdffddfc084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 22 30 (.force 2 62 (.fork 34 50 51)))))))))]
    [37, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200609_2002002022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200609_2000002002022,
     True.intro⟩

end TicTacToe.Qubic
