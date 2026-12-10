module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004700000_801411 : Winning 28 0x2004700000 0x801411 :=
  nodePacked 8 1 false
    [(0xffd7ffdb0800eace, .force 5 53 (.force 18 30 (.force 16 31 (.force 19 17 (.fork 28 24 25))))),
    (0x40000020, .force 15 48 (.force 7 52 (.force 11 3 (.force 56 41 (.force 24 40 (.fork 16 28 31)))))),
    (0xb1090000, .force 18 30 (.force 52 7 (.force 5 53 (.force 48 15 (.force 60 56 (.fork 3 33 41)))))),
    (0x28000402060000, .force 16 31 (.force 24 28 (.force 52 7 (.force 56 40 (.fork 48 15 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_841011 : Winning 28 0x2004700000 0x841011 :=
  nodePacked 8 1 false
    [(0xee4eee5f02026e4e, .force 5 53 (.force 16 31 (.force 24 28 (.force 52 7 (.force 56 40 (.fork 48 15 60)))))),
    (0xb10080000080a0, .force 16 31 (.force 24 28 (.force 56 40 (.force 11 41 (.force 10 9 (.force 42 58 (.fork 25 27 59))))))),
    (0xa9090000, .force 48 15 (.force 52 7 (.force 56 60 (.force 11 41 (.force 10 9 (.force 58 42 (.fork 53 5 63))))))),
    (0x40000000, .force 16 31 (.force 28 24 (.force 19 25 (.force 48 15 (.force 52 7 (.force 60 56 (.force 3 41 (.force 51 35 (.force 49 50 (.force 57 54 (.fork 53 5 61))))))))))),
    (0x110000000000, .force 16 31 (.force 28 24 (.force 48 15 (.force 52 7 (.force 56 60 (.force 11 41 (.force 10 9 (.force 42 58 (.fork 25 19 59))))))))),
    (0x100000000000000, .force 5 53 (.force 15 48 (.force 16 31 (.force 24 28 (.force 27 25 (.force 39 51 (.force 38 36 (.force 50 14 (.force 54 6 (.force 58 62 (.force 10 42 (.force 11 9 (.force 3 7 (.force 43 59 (.force 35 47 (.fork 41 44 60))))))))))))))))]
    [28, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004700100_10841011,
     moveForcesPacked 5 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004700120_1020000000841011),
     True.intro⟩

public theorem win_2004700000_841081 : Winning 28 0x2004700000 0x841081 :=
  nodePacked 4 1 false
    [(0xff6fff0ffb0bef6e, .force 36 52 (.fork 38 39 55)),
    (0x1000000000, .force 16 31 (.force 15 48 (.force 24 28 (.force 27 25 (.force 51 39 (.force 55 38 (.force 53 5 (.force 54 52 (.force 60 57 (.force 30 45 (.force 63 59 (.force 61 62 (.fork 41 1 3))))))))))))),
    (0x8000000000, .force 55 38 (.force 53 5 (.fork 52 36 54))),
    (0x10000000000000, .force 15 48 (.force 16 31 (.force 24 28 (.force 27 25 (.force 38 55 (.fork 39 36 51))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004700010_4000841081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004700010_80000000841081,
     True.intro⟩

public theorem win_2004700000_841101 : Winning 28 0x2004700000 0x841101 :=
  nodePacked 4 1 false
    [(0xffcfffdffb0bee0e, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 16 31 (.force 24 28 (.force 27 25 (.force 38 55 (.force 39 36 (.fork 15 48 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_80880041 : Winning 28 0x2004700000 0x80880041 :=
  nodePacked 27 1 false
    [(0xff0fff0f7307ff0e, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))),
    (0xe000d000000030, .force 30 18 (.force 15 48 (.force 60 45 (.force 3 41 (.fork 7 11 52))))),
    (0x10000000000080, .force 25 24 (.force 13 49 (.force 15 48 (.force 12 14 (.fork 51 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_88800041 : Winning 28 0x2004700000 0x88800041 :=
  nodePacked 19 1 false
    [(0xffffffdf2000ffbe, .force 18 30 (.force 28 25 (.fork 16 17 24))),
    (0x53070000, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_400820041 : Winning 28 0x2004700000 0x400820041 :=
  nodePacked 51 1 false
    [(0xff07bb0bfb0dff0e, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))),
    (0xf044d0000000b0, .force 18 30 (.force 16 31 (.force 28 24 (.force 19 25 (.force 3 35 (.fork 48 15 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_4000841001 : Winning 28 0x2004700000 0x4000841001 :=
  nodePacked 25 1 false
    [(0xffffff9f6002eeee, .force 16 31 (.fork 24 27 28)),
    (0x99090000, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006620000_2002100000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006620000_2002100000d,
     True.intro⟩

public theorem win_2004700000_10001802100 : Winning 28 0x2004700000 0x10001802100 :=
  nodePacked 56 0 false
    [(0xfe0ffe8ffa0fdc0d, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))),
    (0xf00050000002f2, .force 48 15 (.force 18 30 (.force 3 33 (.fork 41 11 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10001810100 : Winning 28 0x2004700000 0x10001810100 :=
  nodePacked 56 0 false
    [(0xeefedcddba0a76f7, .force 48 15 (.force 18 30 (.force 3 33 (.fork 41 11 60)))),
    (0x1001220240048808, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10001820100 : Winning 28 0x2004700000 0x10001820100 :=
  nodePacked 56 0 false
    [(0xfe0ffe8ffa0dfe0f, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))),
    (0xf00050000000f0, .force 48 15 (.force 18 30 (.force 3 33 (.fork 41 11 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10001840100 : Winning 28 0x2004700000 0x10001840100 :=
  nodePacked 56 0 false
    [(0xeeeefedffa0b7e7f, .force 48 15 (.fork 52 7 60)),
    (0x1011000000008080, .force 53 5 (.force 31 16 (.force 41 11 (.force 61 1 (.force 49 57 (.force 13 25 (.fork 45 29 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10001880100 : Winning 28 0x2004700000 0x10001880100 :=
  nodePacked 56 0 false
    [(0xeeeefedf72077e7f, .force 48 15 (.fork 52 7 60)),
    (0x1011000008008080, .force 31 16 (.force 53 5 (.force 41 11 (.force 61 1 (.force 49 57 (.force 45 33 (.fork 13 25 29)))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004e00800_800080018110000,
     True.intro⟩

public theorem win_2004700000_10011800100 : Winning 28 0x2004700000 0x10011800100 :=
  nodePacked 56 0 false
    [(0xfe0ffe8fea0ffe0f, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))),
    (0xf00050000000f0, .force 30 18 (.force 41 11 (.force 45 33 (.fork 60 3 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10021800100 : Winning 28 0x2004700000 0x10021800100 :=
  nodePacked 56 0 false
    [(0xfe0ffe8fda0ffe0f, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))),
    (0xf00050000000f0, .force 30 18 (.force 41 11 (.force 45 33 (.fork 60 3 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10041800100 : Winning 28 0x2004700000 0x10041800100 :=
  nodePacked 56 0 false
    [(0xee6efe5fba0f7e7f, .force 52 7 (.fork 48 15 60)),
    (0x1091008000008080, .force 53 5 (.force 31 16 (.force 41 11 (.force 61 1 (.force 49 57 (.force 45 33 (.fork 13 25 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10080880040 : Winning 28 0x2004700000 0x10080880040 :=
  nodePacked 27 0 false
    [(0xff0fee0e7307ff0f, .force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54)))),
    (0xe010d100000030, .force 30 18 (.force 15 48 (.force 60 45 (.force 7 52 (.fork 3 11 41))))),
    (0x10000000000080, .force 25 24 (.force 13 49 (.force 15 48 (.force 12 14 (.fork 51 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10080880100 : Winning 28 0x2004700000 0x10080880100 :=
  nodePacked 27 0 false
    [(0xfe0ffe8f7207fe0f, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))),
    (0x90001000000090, .force 53 5 (.force 48 15 (.force 63 58 (.force 30 18 (.force 24 25 (.force 16 28 (.fork 0 32 42))))))),
    (0x160004000000060, .force 24 25 (.force 52 7 (.force 48 15 (.fork 36 4 12))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2005e00000_800080018110000,
     True.intro⟩

public theorem win_2004700000_10080881000 : Winning 28 0x2004700000 0x10080881000 :=
  nodePacked 27 0 false
    [(0xff0ffe8f7307ef0f, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))),
    (0x900050000000f0, .force 48 15 (.force 25 24 (.force 29 17 (.force 18 30 (.force 13 49 (.force 45 61 (.fork 33 3 41))))))),
    (0x60000000000000, .force 52 7 (.force 36 4 (.force 15 48 (.fork 39 38 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10080882000 : Winning 28 0x2004700000 0x10080882000 :=
  nodePacked 27 0 false
    [(0xff0fee0e7307df4f, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))),
    (0x1000d000000090, .force 53 5 (.force 48 15 (.force 63 58 (.force 24 25 (.force 16 28 (.fork 0 32 42)))))),
    (0xe0100100000020, .force 15 48 (.force 52 7 (.force 39 51 (.fork 36 4 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10081800100 : Winning 28 0x2004700000 0x10081800100 :=
  nodePacked 56 0 false
    [(0x6eee7edf72077e7f, .force 48 15 (.fork 52 7 60)),
    (0x9011800000008080, .force 41 11 (.force 61 1 (.force 45 33 (.force 53 5 (.force 13 29 (.fork 49 25 57))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004e00800_800080018110000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2004e00800_800080009110000,
     True.intro⟩

public theorem win_2004700000_10088800040 : Winning 28 0x2004700000 0x10088800040 :=
  nodePacked 19 0 false
    [(0xfffffedf0100ffbf, .force 18 30 (.force 17 16 (.fork 25 28 29))),
    (0x72070000, .force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10088800100 : Winning 28 0x2004700000 0x10088800100 :=
  nodePacked 19 0 false
    [(0xfefffedf0000feff, .force 18 30 (.force 16 17 (.fork 28 24 25))),
    (0x72070000, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004780000_10089800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004780000_100010088800100,
     True.intro⟩

public theorem win_2004700000_10088801000 : Winning 28 0x2004700000 0x10088801000 :=
  nodePacked 19 0 false
    [(0xfffffedf0100efff, .force 18 30 (.force 17 16 (.fork 25 28 29))),
    (0x72070000, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10088802000 : Winning 28 0x2004700000 0x10088802000 :=
  nodePacked 19 0 false
    [(0xfffffedf0100dfff, .force 18 30 (.force 17 16 (.fork 25 28 29))),
    (0x72070000, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_11100800001 : Winning 28 0x2004700000 0x11100800001 :=
  nodePacked 44 1 false
    [(0xfff7eeca0000fffe, .force 16 31 (.force 18 30 (.force 19 17 (.fork 28 24 25)))),
    (0x80000bb0b0000, .force 48 15 (.force 52 7 (.force 18 30 (.force 3 33 (.fork 60 41 56))))),
    (0x440040000, .force 16 31 (.force 52 7 (.force 28 24 (.force 60 12 (.fork 48 15 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_11100804000 : Winning 28 0x2004700000 0x11100804000 :=
  nodePacked 44 0 false
    [(0xbfffaece0800bfff, .force 18 30 (.force 16 31 (.force 19 17 (.fork 28 24 25)))),
    (0x81010000, .force 52 7 (.force 18 30 (.force 48 15 (.force 3 33 (.fork 60 41 56))))),
    (0x40004000720e0000, .force 31 16 (.force 5 53 (.force 15 48 (.force 0 10 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_14002801000 : Winning 28 0x2004700000 0x14002801000 :=
  nodePacked 51 0 false
    [(0x84228c0d880b2777, .force 30 18 (.force 15 48 (.force 60 45 (.force 7 52 (.fork 3 11 41))))),
    (0x7bd4728270044888, .force 5 53 (.force 15 48 (.force 0 10 (.force 31 16 (.fork 63 47 42))))),
    (0x8000, .force 18 30 (.force 16 31 (.force 19 17 (.force 3 35 (.force 33 48 (.fork 41 45 60)))))),
    (0x1000001000000, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.force 31 16 (.force 47 15 (.fork 42 0 32))))))),
    (0x1000000000, .force 18 30 (.force 16 31 (.force 19 17 (.force 3 35 (.force 7 52 (.force 11 15 (.fork 41 60 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_18000800081 : Winning 28 0x2004700000 0x18000800081 :=
  nodePacked 55 1 false
    [(0xff0ffe1ffb0f7b0e, .force 53 5 (.force 54 52 (.fork 38 4 6))),
    (0x70004000008470, .force 18 30 (.force 16 31 (.force 19 17 (.fork 28 24 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_110100800010 : Winning 28 0x2004700000 0x110100800010 :=
  nodePacked 36 0 false
    [(0x7ffe6ece62066fef, .force 48 15 (.force 16 31 (.fork 24 12 28))),
    (0x1000091019000, .force 30 18 (.force 53 5 (.force 38 39 (.force 14 50 (.force 62 46 (.force 6 54 (.fork 2 10 42))))))),
    (0x8000800008080000, .force 48 15 (.force 24 12 (.fork 16 28 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_110100800020 : Winning 28 0x2004700000 0x110100800020 :=
  nodePacked 36 0 false
    [(0xffefeecefb0fff4f, .fork 52 4 7),
    (0x10000000000090, .force 16 31 (.force 24 28 (.fork 48 12 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_110100800040 : Winning 28 0x2004700000 0x110100800040 :=
  nodePacked 36 0 false
    [(0xffefeecefb0fff2f, .fork 52 4 7),
    (0x10000000000090, .force 48 15 (.force 16 31 (.fork 24 12 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_110100800080 : Winning 28 0x2004700000 0x110100800080 :=
  nodePacked 36 0 false
    [(0xff6fee0efb0fff6f, .force 4 52 (.fork 38 39 55)),
    (0x10004000000010, .force 48 15 (.force 24 12 (.fork 16 28 31))),
    (0x80000000000000, .force 39 38 (.force 16 31 (.force 24 28 (.fork 48 12 15))))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2005700000_100010088800100,
     True.intro⟩

public theorem win_2004700000_111000800001 : Winning 28 0x2004700000 0x111000800001 :=
  nodePacked 32 1 false
    [(0xfff7eeca0800fffe, .force 18 30 (.force 16 31 (.force 19 17 (.fork 28 24 25)))),
    (0x80004f30f0000, .force 7 52 (.force 5 53 (.force 6 4 (.force 54 38 (.force 42 47 (.force 2 62 (.fork 10 14 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_8000000820041 : Winning 28 0x2004700000 0x8000000820041 :=
  nodePacked 34 1 false
    [(0xff07ff0bf90def0e, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))),
    (0xe000d002001030, .force 7 52 (.force 15 48 (.force 3 11 (.force 60 41 (.fork 30 18 45))))),
    (0x10000000000080, .force 18 30 (.force 2 50 (.force 42 62 (.force 32 47 (.force 33 35 (.fork 48 3 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_8010002801000 : Winning 28 0x2004700000 0x8010002801000 :=
  nodePacked 38 0 false
    [(0xff67fe0ff90fef6f, .force 52 7 (.fork 36 4 39)),
    (0x90009000000090, .force 30 18 (.force 14 50 (.force 6 54 (.force 2 10 (.fork 62 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10000000840041 : Winning 28 0x2004700000 0x10000000840041 :=
  nodePacked 25 1 false
    [(0xffefffdf6002ffbe, .force 16 31 (.fork 24 27 28)),
    (0x99090000, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10000000841001 : Winning 28 0x2004700000 0x10000000841001 :=
  nodePacked 25 1 false
    [(0xffefffdf6002eeee, .force 16 31 (.fork 24 27 28)),
    (0x99090000, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006620000_200002100000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006620000_200002100000d,
     True.intro⟩

public theorem win_2004700000_10000020810001 : Winning 28 0x2004700000 0x10000020810001 :=
  nodePacked 42 1 false
    [(0xbbaa33500b0a3ff2, .force 32 47 (.force 18 30 (.force 2 62 (.force 34 50 (.force 33 35 (.fork 48 3 15)))))),
    (0x4044000400000004, .force 32 47 (.force 30 18 (.force 10 58 (.force 15 48 (.force 60 45 (.force 3 41 (.force 11 7 (.force 9 8 (.force 12 6 (.force 13 14 (.fork 5 1 53))))))))))),
    (0x1488a90008008, .force 32 47 (.force 53 5 (.force 10 58 (.force 2 62 (.force 14 6 (.force 50 38 (.fork 18 30 34))))))),
    (0x400000000004000, .force 48 15 (.force 32 47 (.force 18 30 (.force 5 53 (.force 33 3 (.force 34 35 (.fork 2 50 62))))))),
    (0x800140040000, .force 48 15 (.force 10 58 (.force 2 62 (.force 14 6 (.force 50 38 (.force 53 5 (.force 49 51 (.force 25 13 (.force 8 59 (.force 9 11 (.fork 57 41 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10000020840001 : Winning 28 0x2004700000 0x10000020840001 :=
  nodePacked 25 1 false
    [(0xffefffdf4002fffe, .force 16 31 (.fork 28 19 24)),
    (0x10010000, .force 24 27 (.force 48 15 (.force 12 36 (.force 51 38 (.fork 49 13 50))))),
    (0x89080000, .force 5 53 (.force 13 49 (.force 9 1 (.force 15 48 (.force 12 14 (.force 3 6 (.fork 41 57 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_10110100800000 : Winning 28 0x2004700000 0x10110100800000 :=
  nodePacked 36 0 false
    [(0xefeeeece6a0e0fff, .force 48 15 (.force 24 12 (.fork 16 28 31))),
    (0x1000091019000, .force 30 18 (.force 53 5 (.force 38 39 (.force 14 50 (.force 62 46 (.force 6 54 (.fork 2 10 42))))))),
    (0x1000000000006000, .force 48 15 (.force 16 31 (.fork 24 12 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_12000000810001 : Winning 28 0x2004700000 0x12000000810001 :=
  nodePacked 42 1 false
    [(0x20000006000a, .force 32 47 (.force 10 58 (.force 2 62 (.force 6 14 (.force 5 53 (.force 4 7 (.fork 38 54 55))))))),
    (0x4000000000000004, .force 32 47 (.force 30 18 (.force 10 58 (.force 15 48 (.force 60 45 (.force 3 41 (.force 11 7 (.force 9 8 (.force 12 6 (.force 13 14 (.fork 5 1 53))))))))))),
    (0xbba90b9abb00bbf0, .force 32 47 (.force 62 2 (.force 30 18 (.force 14 46 (.force 50 38 (.fork 58 10 54)))))),
    (0x400000000000400, .force 48 15 (.force 5 53 (.force 32 47 (.force 2 62 (.force 18 30 (.force 33 3 (.fork 34 35 50))))))),
    (0x44d04500084000, .force 48 15 (.force 62 2 (.force 18 30 (.force 3 33 (.force 60 41 (.force 63 61 (.fork 58 10 53))))))),
    (0x40000000, .force 32 47 (.force 10 58 (.force 2 62 (.force 14 6 (.force 50 38 (.force 34 18 (.force 53 5 (.force 33 35 (.force 41 45 (.force 43 40 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_18000000810001 : Winning 28 0x2004700000 0x18000000810001 :=
  nodePacked 32 1 false
    [(0xbba37b9abb08bbba, .force 18 30 (.force 42 47 (.force 10 58 (.force 2 62 (.force 14 6 (.fork 50 34 38)))))),
    (0x440004000004444, .force 15 48 (.force 30 18 (.force 60 45 (.force 47 42 (.force 63 31 (.force 61 62 (.fork 41 1 3))))))),
    (0x40040000, .force 42 47 (.force 2 62 (.force 10 58 (.force 15 48 (.force 14 6 (.force 50 38 (.force 13 12 (.force 25 49 (.force 8 59 (.force 9 11 (.fork 5 1 53))))))))))),
    (0x4000840000000000, .force 5 53 (.force 15 48 (.force 30 18 (.force 60 45 (.force 3 41 (.force 7 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 38 50 54)))))))))),
    (0x4000000000000, .force 18 30 (.force 48 15 (.force 3 33 (.force 42 47 (.force 62 2 (.force 60 41 (.force 63 61 (.fork 53 5 58))))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004e00800_801010c8,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004e00800_80101288,
     True.intro⟩

public theorem win_2004700000_20110100800000 : Winning 28 0x2004700000 0x20110100800000 :=
  nodePacked 36 0 false
    [(0xffcfeecefb0fff6f, .fork 52 4 7),
    (0x10000000000090, .force 48 15 (.force 24 12 (.fork 16 28 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_40110100800000 : Winning 28 0x2004700000 0x40110100800000 :=
  nodePacked 36 0 false
    [(0xffafeecefb0fff6f, .fork 52 4 7),
    (0x10000000000090, .force 48 15 (.force 24 12 (.fork 16 28 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_80010000800081 : Winning 28 0x2004700000 0x80010000800081 :=
  nodePacked 39 1 false
    [(0xfe7ffe5f2000fe7e, .force 18 30 (.force 16 31 (.force 28 24 (.fork 19 17 25)))),
    (0x1000000400c0100, .force 15 48 (.force 16 31 (.force 27 51 (.fork 24 25 28)))),
    (0x9b030000, .force 48 15 (.force 38 36 (.force 50 14 (.force 54 6 (.force 58 62 (.fork 53 5 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_80110100800000 : Winning 28 0x2004700000 0x80110100800000 :=
  nodePacked 36 0 false
    [(0xff6fee4efb0fff6f, .fork 52 4 7),
    (0x10000000000090, .force 39 38 (.force 48 15 (.force 24 12 (.fork 16 28 31)))),
    (0x8000000000, .force 7 52 (.force 48 15 (.force 24 12 (.fork 16 28 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_100000000808021 : Winning 28 0x2004700000 0x100000000808021 :=
  nodePacked 10 1 false
    [(0x7eff7edf20007ade, .force 16 31 (.force 28 24 (.force 19 25 (.fork 18 17 30)))),
    (0x80008100db0f0100, .force 52 7 (.force 4 36 (.force 42 58 (.force 2 62 (.force 14 6 (.fork 38 50 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_100000000810021 : Winning 28 0x2004700000 0x100000000810021 :=
  nodePacked 42 1 false
    [(0xb0f2bb9abb08bb9a, .force 10 58 (.force 18 30 (.force 2 62 (.force 50 34 (.fork 14 6 38))))),
    (0x4e0c004400004044, .force 7 52 (.force 32 47 (.force 30 18 (.force 15 48 (.force 60 45 (.fork 3 11 41)))))),
    (0x400, .force 15 48 (.force 32 47 (.force 62 2 (.force 30 18 (.force 60 45 (.force 3 41 (.fork 7 11 52))))))),
    (0x400100020000, .force 48 15 (.force 10 58 (.force 2 62 (.force 14 6 (.force 50 38 (.fork 18 30 34)))))),
    (0x1000040040000, .force 32 47 (.force 62 2 (.force 52 7 (.force 4 36 (.force 55 38 (.force 54 53 (.fork 58 10 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_100000040800021 : Winning 28 0x2004700000 0x100000040800021 :=
  nodePacked 10 1 false
    [(0x7a0ebb0bbb0f7b4e, .force 52 7 (.force 4 36 (.force 55 38 (.force 53 54 (.force 58 42 (.fork 48 15 63)))))),
    (0x9000d000000090, .force 16 31 (.force 28 24 (.force 19 25 (.force 18 17 (.force 42 58 (.force 2 62 (.force 47 32 (.force 48 15 (.force 50 34 (.force 51 49 (.fork 3 33 35))))))))))),
    (0x8021400400008000, .force 52 7 (.force 4 36 (.force 42 58 (.force 2 62 (.force 14 6 (.fork 38 50 55)))))),
    (0x400040000000000, .force 16 31 (.force 28 24 (.force 19 25 (.force 18 17 (.force 48 15 (.force 3 33 (.force 51 35 (.force 49 50 (.force 52 7 (.force 4 36 (.force 55 38 (.force 54 53 (.fork 60 41 57))))))))))))),
    (0x40000000000000, .force 7 52 (.force 16 31 (.force 28 24 (.force 19 25 (.force 18 17 (.force 42 58 (.force 48 15 (.force 2 62 (.force 50 34 (.force 51 49 (.fork 3 33 35)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_1000000000810024 : Winning 28 0x2004700000 0x1000000000810024 :=
  nodePacked 38 0 false
    [(0xef6fff0ffb0eff4b, .force 52 7 (.fork 4 36 55)),
    (0x90009000000090, .force 6 54 (.force 48 15 (.force 50 14 (.force 51 49 (.force 12 25 (.force 3 9 (.fork 18 30 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_1000000010801004 : Winning 28 0x2004700000 0x1000000010801004 :=
  nodePacked 44 0 false
    [(0xed07ef8feb0fef0b, .force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))),
    (0x2d80050000000d0, .force 53 5 (.force 48 15 (.force 63 58 (.force 0 42 (.fork 16 31 32))))),
    (0x20, .force 30 18 (.force 31 16 (.force 52 7 (.force 15 48 (.force 47 63 (.force 32 42 (.fork 36 4 40))))))),
    (0x20000000000000, .force 52 7 (.force 16 31 (.force 36 4 (.force 32 40 (.fork 48 0 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_1000000080880004 : Winning 28 0x2004700000 0x1000000080880004 :=
  nodePacked 27 0 false
    [(0xef0fff0f7307ff4b, .force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54)))),
    (0x5000d000000090, .force 48 15 (.force 25 24 (.force 49 13 (.force 17 29 (.force 33 1 (.fork 18 3 30)))))),
    (0xa0000000000020, .force 15 48 (.force 52 7 (.force 39 51 (.fork 36 4 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_1000000088800004 : Winning 28 0x2004700000 0x1000000088800004 :=
  nodePacked 19 0 false
    [(0xefffffdf2000fffb, .force 28 25 (.force 16 24 (.fork 18 17 30))),
    (0x53070000, .force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_1000000400840004 : Winning 28 0x2004700000 0x1000000400840004 :=
  nodePacked 50 0 false
    [(0xef6bff0bfb0bbf6b, .force 52 7 (.force 4 36 (.fork 38 14 55))),
    (0x9000d000004090, .force 16 31 (.force 48 15 (.force 0 32 (.force 53 5 (.fork 63 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_1000100010800004 : Winning 28 0x2004700000 0x1000100010800004 :=
  nodePacked 12 0 false
    [(0xefeecfcfaa0f6f6b, .force 48 15 (.force 36 24 (.fork 52 4 7))),
    (0x10001000000090, .force 16 31 (.force 53 5 (.force 48 15 (.force 63 58 (.fork 0 32 42))))),
    (0x1200041008000, .force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_1004000000840004 : Winning 28 0x2004700000 0x1004000000840004 :=
  nodePacked 34 0 false
    [(0xef0bff0bfb0bff4b, .force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54)))),
    (0xd000d000000090, .force 16 31 (.force 48 15 (.force 0 32 (.force 53 5 (.fork 63 42 58))))),
    (0x20000000000020, .force 16 31 (.force 48 15 (.force 52 7 (.force 24 28 (.fork 36 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_1010000000810004 : Winning 28 0x2004700000 0x1010000000810004 :=
  nodePacked 56 0 false
    [(0xc0dddddf90cd0d9, .force 41 11 (.force 1 61 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))),
    (0x2002020000000002, .force 30 18 (.force 15 48 (.force 5 53 (.force 0 10 (.force 63 42 (.force 31 47 (.force 29 28 (.force 12 46 (.force 14 13 (.force 4 8 (.fork 38 50 55))))))))))),
    (0x20, .force 48 15 (.force 41 11 (.force 61 1 (.force 45 33 (.force 13 29 (.force 49 25 (.force 53 57 (.force 58 63 (.force 50 51 (.force 54 62 (.fork 38 6 14))))))))))),
    (0x40000202022300, .force 53 5 (.force 48 15 (.force 58 63 (.force 57 59 (.force 61 49 (.fork 41 1 11)))))),
    (0x4080200000000400, .force 41 11 (.force 61 1 (.force 53 5 (.force 57 49 (.force 58 59 (.fork 48 15 63)))))),
    (0x800, .force 30 18 (.force 15 48 (.force 5 53 (.force 0 10 (.force 63 42 (.force 31 47 (.force 29 28 (.force 12 46 (.force 8 4 (.force 24 40 (.fork 25 17 27))))))))))),
    (0x8220000000000000, .force 30 18 (.force 41 11 (.force 61 1 (.force 45 33 (.force 29 13 (.force 28 31 (.fork 25 17 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700000_1020000000810004 : Winning 28 0x2004700000 0x1020000000810004 :=
  nodePacked 38 0 false
    [(0xef4fff0ffb0eff6b, .force 52 7 (.fork 36 4 39)),
    (0x90000000000090, .force 48 15 (.force 50 14 (.force 51 49 (.force 12 25 (.fork 36 24 39))))),
    (0x9000000000, .force 6 54 (.force 48 15 (.force 50 14 (.force 51 49 (.force 12 25 (.force 3 9 (.fork 18 30 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004a01000_8000004020400040 : Winning 28 0x2004a01000 0x8000004020400040 :=
  nodePacked 54 0 false
    [(0x7fbeff8f50166fbf, .force 31 16 (.force 48 15 (.force 24 36 (.fork 27 19 25)))),
    (0x80090000, .force 53 5 (.force 55 52 (.force 15 48 (.force 13 14 (.force 25 49 (.force 27 24 (.fork 39 7 51))))))),
    (0x1001000000, .force 31 16 (.force 53 5 (.force 55 52 (.force 15 48 (.force 27 19 (.fork 39 7 51)))))),
    (0xa000000, .force 48 15 (.force 36 24 (.force 53 5 (.force 52 55 (.force 4 20 (.force 0 8 (.fork 16 31 32))))))),
    (0x1000000000000, .force 31 16 (.force 53 5 (.force 55 52 (.force 27 19 (.force 25 24 (.force 13 49 (.force 15 14 (.fork 39 7 51))))))))]
    [15] (by decide +kernel)
    ⟨moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2004c21080_10000022208048),
     True.intro⟩

public theorem win_2004a01000_8001004020400000 : Winning 28 0x2004a01000 0x8001004020400000 :=
  nodePacked 10 0 false
    [(0x8001, .force 42 58 (.force 53 5 (.force 31 16 (.force 32 47 (.force 27 19 (.force 25 24 (.force 8 59 (.force 9 11 (.force 49 13 (.fork 57 41 61)))))))))),
    (0x7b90ff9e40000b9e, .force 31 16 (.force 27 19 (.force 25 24 (.force 13 49 (.force 15 14 (.fork 5 0 53)))))),
    (0x20, .force 31 16 (.force 27 19 (.force 25 24 (.force 13 49 (.force 14 15 (.force 6 2 (.force 9 3 (.force 11 8 (.fork 41 56 57))))))))),
    (0x2000, .force 5 53 (.force 58 42 (.force 0 15 (.force 4 8 (.force 6 7 (.force 3 9 (.fork 2 1 14))))))),
    (0xe00011b1f4000, .force 5 53 (.force 58 42 (.force 0 15 (.force 8 4 (.force 9 11 (.force 1 13 (.fork 3 2 6))))))),
    (0x80000000, .force 5 53 (.force 58 42 (.force 15 0 (.force 13 14 (.force 9 1 (.force 11 8 (.fork 3 6 7))))))),
    (0x20000000000000, .force 58 42 (.force 31 16 (.force 27 19 (.force 25 24 (.force 13 49 (.force 15 14 (.force 0 5 (.force 8 4 (.force 11 9 (.force 7 3 (.fork 39 51 55))))))))))),
    (0x400000000000000, .force 53 5 (.force 31 16 (.force 27 19 (.force 25 24 (.force 13 49 (.force 14 15 (.force 6 2 (.force 9 3 (.force 11 8 (.fork 41 56 57))))))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004a01400_8001004020400040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004a01400_8041004020400000,
     True.intro⟩

public theorem win_2004a01000_8040004020400000 : Winning 28 0x2004a01000 0x8040004020400000 :=
  nodePacked 6 0 false
    [(0x7fbeff8f50166fbf, .force 31 16 (.force 48 15 (.force 24 36 (.fork 27 19 25)))),
    (0x1000000008000, .force 9 3 (.force 31 16 (.force 27 19 (.force 25 24 (.force 13 49 (.fork 5 1 53)))))),
    (0x108b090000, .force 5 53 (.force 4 7 (.force 0 8 (.fork 15 10 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004c00200_10011048 : Winning 28 0x2004c00200 0x10011048 :=
  nodePacked 25 0 false
    [(0xefddefdfe00ecd95, .force 21 20 (.force 24 27 (.force 5 53 (.fork 13 1 49)))),
    (0x2000000202022, .force 7 52 (.force 15 48 (.force 39 55 (.fork 27 24 51)))),
    (0x20000000100000, .force 24 27 (.force 13 49 (.force 1 5 (.force 41 57 (.force 61 21 (.fork 45 29 33)))))),
    (0x9000000, .force 20 21 (.force 41 57 (.force 13 49 (.force 5 1 (.force 11 56 (.force 52 7 (.force 15 48 (.force 36 4 (.fork 10 0 8)))))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c00200_100010011048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c00200_1000000010011048,
     True.intro⟩

public theorem win_2004c00200_80201048 : Winning 28 0x2004c00200 0x80201048 :=
  nodePacked 42 0 false
    [(0x401000000000403, .force 47 32 (.force 2 62 (.force 18 30 (.force 50 34 (.force 7 52 (.force 39 55 (.fork 38 14 36))))))),
    (0xcaeef9df7b1f6004, .force 52 7 (.force 10 58 (.force 11 8 (.force 56 41 (.fork 48 15 60))))),
    (0x31100200000089b0, .force 58 10 (.force 30 18 (.force 62 2 (.force 14 46 (.fork 50 38 54)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
