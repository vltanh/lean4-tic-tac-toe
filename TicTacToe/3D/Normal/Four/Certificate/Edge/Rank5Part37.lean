module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_242600000_1000020041008 : Winning 28 0x242600000 0x1000020041008 :=
  nodePacked 24 0 false
    [(0x7ffeb7fd8c02edb7, .force 20 23 (.fork 28 16 19)),
    (0x80000010000, .force 19 28 (.force 23 20 (.fork 27 26 31))),
    (0x80000, .force 20 23 (.force 16 28 (.fork 26 27 31))),
    (0x800000, .force 28 19 (.force 16 20 (.fork 26 27 31)))]
    [6, 9, 20, 28, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600000_1000020041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600000_1000020041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600000_1000020141008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600000_1000030041008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600000_1400020041008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600000_8001000020041008,
     True.intro⟩

public theorem win_242600000_1001000041008 : Winning 28 0x242600000 0x1001000041008 :=
  nodePacked 24 0 false
    [(0xfffeffed0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0x10090000, .force 17 29 (.force 1 49 (.force 26 27 (.force 41 61 (.force 45 37 (.force 56 11 (.force 8 40 (.force 59 42 (.fork 57 9 58))))))))),
    (0xa0020000, .force 20 23 (.fork 28 16 19))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600000_1001000041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243600000_1001000041208,
     True.intro⟩

public theorem win_242600000_1001000020040008 : Winning 28 0x242600000 0x1001000020040008 :=
  nodePacked 37 0 false
    [(0xceecdddd9d90dff5, .force 49 13 (.force 1 17 (.fork 41 45 61))),
    (0x21022200000b2002, .force 52 7 (.force 20 23 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2242600000_1011000020040008,
     True.intro⟩

public theorem win_242600000_1011000000040008 : Winning 28 0x242600000 0x1011000000040008 :=
  nodePacked 56 0 false
    [(0xeeeefffd0d90fff7, .force 29 17 (.fork 28 19 31)),
    (0x90090000, .force 17 29 (.force 1 49 (.force 41 61 (.force 57 9 (.force 59 58 (.force 26 11 (.force 8 42 (.fork 24 27 40)))))))),
    (0x20000, .force 20 23 (.force 28 19 (.force 16 24 (.fork 31 26 29))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246200080_1000020048808,
     True.intro⟩

public theorem win_242600000_1101000000040008 : Winning 28 0x242600000 0x1101000000040008 :=
  nodePacked 52 0 false
    [(0xeeeefffd0d90fff7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 23 20 (.force 7 37 (.force 55 39 (.force 38 4 (.fork 54 6 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242600000_8001000000060008 : Winning 28 0x242600000 0x8001000000060008 :=
  nodePacked 16 0 false
    [(0x7bd6f7f5ac00fff7, .force 28 19 (.fork 20 23 24)),
    (0x80000, .force 31 26 (.force 28 29 (.fork 20 23 24))),
    (0x8000801100000, .force 31 26 (.fork 28 19 29)),
    (0x80000000000, .force 23 20 (.force 19 28 (.fork 31 26 27)))]
    [23, 28, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610000_8001000000860008,
     moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242e10000_8001000010160008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610000_8021000000060008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610000_8401000000060008,
     True.intro⟩

public theorem win_242600000_8001000000840008 : Winning 28 0x242600000 0x8001000000840008 :=
  nodePacked 43 0 false
    [(0x7bdef7fd0d10fff7, .force 29 17 (.fork 28 19 31)),
    (0x10090000, .force 17 29 (.force 1 49 (.force 41 61 (.force 45 37 (.force 42 40 (.force 62 2 (.force 46 14 (.force 44 47 (.fork 38 34 35))))))))),
    (0x80000000, .force 17 29 (.force 1 49 (.force 41 61 (.force 42 40 (.force 62 2 (.force 46 14 (.force 34 38 (.force 32 35 (.fork 37 45 47)))))))))]
    [17, 29, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_120c600000_1000001141008,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_120c600000_1000001841008,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_120c600000_1000001041048,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_120c600000_1000001041208,
     True.intro⟩

public theorem win_242600000_8001000020040008 : Winning 28 0x242600000 0x8001000020040008 :=
  nodePacked 41 0 false
    [(0xbdc95dd9d10cff5, .force 1 61 (.force 49 17 (.fork 37 13 45))),
    (0x2000080000000002, .force 23 20 (.force 37 45 (.force 13 49 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53))))))),
    (0x2000000002000, .force 23 20 (.force 61 1 (.force 37 45 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53))))))),
    (0x50000000000b0000, .force 57 9 (.force 37 45 (.force 49 13 (.fork 61 1 53)))),
    (0x200000000000, .force 9 57 (.force 1 61 (.force 13 5 (.fork 49 17 37))))]
    [12, 23, 37, 46, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2246200000_1008200000028001,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2246200000_1000021041008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2246200000_1020020041008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2246200000_1400020041008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2246200000_1000020041208,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2246200000_1000020041048,
     True.intro⟩

public theorem win_242600000_8021000000040008 : Winning 28 0x242600000 0x8021000000040008 :=
  nodePacked 58 0 false
    [(0x7bdef7fd0d10fff7, .force 29 17 (.fork 28 19 31)),
    (0x80000010000, .force 23 20 (.force 17 29 (.force 49 1 (.force 28 19 (.force 37 13 (.force 45 41 (.force 60 15 (.force 7 52 (.force 55 39 (.force 12 44 (.fork 38 4 51))))))))))),
    (0x90080000, .force 17 29 (.force 1 49 (.force 41 61 (.force 57 9 (.force 59 56 (.force 42 8 (.force 62 2 (.force 46 14 (.force 34 38 (.force 51 0 (.fork 54 50 60)))))))))))]
    [17, 23, 29] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246200040_1000000061208,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246200040_1000001041208,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246200040_1000020041208,
     True.intro⟩

public theorem win_242600000_8401000000040008 : Winning 28 0x242600000 0x8401000000040008 :=
  nodePacked 53 0 false
    [(0x7bdefffd0d00fff7, .force 23 20 (.force 29 17 (.fork 28 19 31))),
    (0xb01b0000, .force 37 5 (.force 49 13 (.force 61 57 (.fork 41 1 45))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246200200_1000001041048,
     True.intro⟩

public theorem win_244208000_222000010020 : Winning 28 0x244208000 0x222000010020 :=
  nodePacked 42 0 false
    [(0x8021000000000009, .force 22 18 (.force 58 10 (.force 62 2 (.force 50 54 (.fork 14 38 46))))),
    (0x7bded9ddbb9a7bd6, .force 58 10 (.force 63 0 (.force 48 53 (.fork 18 3 22)))),
    (0x400000000440400, .force 63 0 (.force 31 47 (.force 29 28 (.force 46 12 (.force 14 62 (.fork 38 34 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_244208000_222080000020 : Winning 28 0x244208000 0x222080000020 :=
  nodePacked 38 0 false
    [(0xbbbb999d3b9b3b9b, .force 22 18 (.force 6 54 (.force 14 50 (.force 2 10 (.fork 62 42 46))))),
    (0x440040000440444, .force 14 50 (.force 12 13 (.force 25 51 (.force 29 17 (.fork 46 62 63))))),
    (0x4004400000004000, .force 18 22 (.force 3 48 (.force 7 11 (.force 55 4 (.force 39 23 (.force 51 27 (.force 19 35 (.force 17 16 (.fork 25 12 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800401008_1000100000180001 : Winning 28 0x1800401008 0x1000100000180001 :=
  nodePacked 40 1 false
    [(0xeda6ee07e0a66536, .force 6 9 (.force 38 54 (.force 37 39 (.force 48 24 (.force 15 26 (.fork 7 11 52)))))),
    (0x248004002000240, .force 48 24 (.force 18 33 (.force 26 30 (.force 15 37 (.force 11 7 (.force 41 56 (.force 43 42 (.force 47 39 (.fork 63 23 31))))))))),
    (0x1100001d018880, .force 6 9 (.force 38 54 (.force 39 37 (.force 43 47 (.force 42 41 (.force 46 34 (.fork 63 23 29))))))),
    (0xa000000000, .force 6 9 (.force 38 54 (.force 48 24 (.force 51 25 (.force 18 33 (.force 26 30 (.fork 50 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1800401008_1000110000080001 : Winning 28 0x1800401008 0x1000110000080001 :=
  nodePacked 20 1 false
    [(0xee2eeea77707eda6, .force 4 52 (.force 6 9 (.force 21 23 (.fork 38 54 55)))),
    (0x111000000000010, .force 6 9 (.force 23 21 (.force 38 54 (.force 39 37 (.fork 43 47 63))))),
    (0xc0004088a00240, .force 48 24 (.force 18 33 (.force 26 30 (.force 52 4 (.fork 37 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000208003_20040020400004 : Winning 28 0x2000208003 0x20040020400004 :=
  nodePacked 62 3 false
    [(0xbde79df5b9e7ff8, .force 26 48 (.force 31 16 (.force 63 47 (.fork 61 41 60)))),
    (0xb000800080010000, .force 5 10 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50)))))),
    (0x401000004000000, .force 41 61 (.force 45 33 (.force 30 60 (.force 14 46 (.force 12 13 (.force 4 8 (.force 38 55 (.force 39 36 (.fork 51 25 27))))))))),
    (0x20000000000, .force 5 10 (.force 13 9 (.force 26 48 (.force 25 49 (.force 27 24 (.force 51 39 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000208003_2022000100400000 : Winning 28 0x2000208003 0x2022000100400000 :=
  nodePacked 57 2 false
    [(0x59d07bde7b9e7ffc, .force 26 48 (.force 31 16 (.fork 63 42 47))),
    (0x840d800084010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))),
    (0x40000000000, .force 5 10 (.force 9 13 (.force 41 25 (.force 26 48 (.force 11 56 (.fork 3 2 7))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000208003_a000000020402000 : Winning 28 0x2000208003 0xa000000020402000 :=
  nodePacked 45 2 false
    [(0xfdf9fdfdf9f4bdc, .fork 5 10 53),
    (0x20000000000420, .force 3 2 (.force 33 41 (.fork 48 18 26))),
    (0x4000000000000000, .force 60 30 (.fork 5 10 53))]
    [12, 46, 60] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_200022a001_300420000000a,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_200022a001_3004200040002,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_200022a001_b004200000002,
     True.intro⟩

public theorem win_2000208003_a000200000402000 : Winning 28 0x2000208003 0xa000200000402000 :=
  nodePacked 29 2 false
    [(0xfdfdfdfdf9f5bdc, .fork 5 10 53),
    (0x20000000000420, .force 17 25 (.force 49 33 (.force 51 34 (.fork 48 26 50))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_200040804a_8020002002220,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_200040804a_208020000002220,
     True.intro⟩

public theorem win_2000208003_b000000000402000 : Winning 28 0x2000208003 0xb000000000402000 :=
  nodePacked 62 2 false
    [(0xfdfdddfdf9f5bd4, .fork 5 10 53),
    (0x20020000000000, .force 3 2 (.force 7 11 (.force 10 5 (.force 26 48 (.force 58 42 (.force 50 54 (.force 38 14 (.force 55 4 (.fork 39 23 36)))))))))]
    [3, 5, 10, 29, 45] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_2422009000_644000200001,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_2422009000_644000002001,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_2422009000_2644000000001,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_2422009000_744000000001,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_2422009000_e44000000001,
     True.intro⟩

public theorem win_2000208003_b000000080000400 : Winning 28 0x2000208003 0xb000000080000400 :=
  nodePacked 62 2 false
    [(0x84000041000c, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50)))))),
    (0xbfe7bde7b9e7bf0, .force 48 26 (.force 32 16 (.force 42 47 (.fork 2 3 22)))),
    (0x401000104000000, .force 53 5 (.force 3 2 (.force 7 11 (.force 52 22 (.force 55 54 (.force 38 4 (.fork 39 23 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000208003_e000000000402000 : Winning 28 0x2000208003 0xe000000000402000 :=
  nodePacked 60 2 false
    [(0xfdfdbdfdf9f5bd8, .fork 5 10 53),
    (0x20000020000420, .force 45 30 (.force 33 41 (.force 48 26 (.force 18 3 (.force 16 32 (.fork 17 19 49)))))),
    (0x40000000000, .force 2 3 (.fork 5 10 53))]
    [2, 45] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002408048_248020000000220,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002408048_208020000002220,
     True.intro⟩

public theorem win_2000208003_e000000080000400 : Winning 28 0x2000208003 0xe000000080000400 :=
  nodePacked 60 2 false
    [(0x100200000048cc, .force 26 48 (.force 30 45 (.force 20 40 (.fork 22 18 23)))),
    (0xfeffddf7f9f3330, .force 3 2 (.force 22 41 (.fork 7 11 52))),
    (0x400000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 45 30 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000218001_840180000020 : Winning 28 0x2000218001 0x840180000020 :=
  nodePacked 22 1 false
    [(0x301002000000088e, .force 20 23 (.force 28 24 (.force 19 25 (.force 18 17 (.fork 26 30 48))))),
    (0xcfef79de7f9e7750, .force 7 52 (.force 3 11 (.force 1 2 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000218001_20840180000000 : Winning 28 0x2000218001 0x20840180000000 :=
  nodePacked 22 1 false
    [(0x30d002000000088e, .force 20 23 (.force 28 24 (.force 19 25 (.force 18 17 (.fork 26 30 48))))),
    (0xcf0f79de7f9e7770, .force 7 52 (.force 3 11 (.force 1 2 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000228001_8000c40020000000 : Winning 28 0x2000228001 0x8000c40020000000 :=
  nodePacked 12 1 false
    [(0x7fdf0b9bdfdd6bde, .fork 5 10 53),
    (0x20000000000420, .force 4 8 (.force 38 55 (.fork 51 25 34))),
    (0x4000000000, .force 34 51 (.fork 5 10 53))]
    [34, 44, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000229001_8000c40420000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000229001_8000d40020000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000229001_8000e40020000000,
     True.intro⟩

public theorem win_2000228001_8000c40400000000 : Winning 28 0x2000228001 0x8000c40400000000 :=
  nodePacked 38 1 false
    [(0x7fdf0b9bdfdd6bde, .fork 5 10 53),
    (0x20000000000420, .force 39 36 (.force 51 27 (.fork 25 12 29))),
    (0x1000, .force 29 25 (.fork 5 10 53))]
    [29, 44, 45] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000489008_1000320810000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000489008_1000720010000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000489008_1000b20010000000,
     True.intro⟩

public theorem win_2000228001_8000d40000000000 : Winning 28 0x2000228001 0x8000d40000000000 :=
  nodePacked 45 1 false
    [(0x7fdf0b9bdfdd6bde, .fork 5 10 53),
    (0x20000000001420, .force 29 25 (.force 41 33 (.fork 61 1 13))),
    (0x4000000000, .force 34 51 (.fork 5 10 53))]
    [29, 34] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_200040a00c_5000404044000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_200040a00c_7000404040000,
     True.intro⟩

public theorem win_2000228001_8000e40000000000 : Winning 28 0x2000228001 0x8000e40000000000 :=
  nodePacked 44 1 false
    [(0x7fdf0b9bdfdd6bde, .fork 5 10 53),
    (0x20004000000020, .force 34 51 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.fork 2 1 50)))))),
    (0x400, .force 29 25 (.force 53 5 (.force 26 48 (.force 31 16 (.force 28 30 (.force 12 60 (.force 14 13 (.force 38 50 (.fork 4 8 55))))))))),
    (0x1000, .force 29 25 (.fork 5 10 53))]
    [29, 34] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002809100_8800c000000090,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002809100_88800c000000080,
     True.intro⟩

public theorem win_2000401005_20000004210020 : Winning 28 0x2000401005 0x20000004210020 :=
  nodePacked 31 1 false
    [(0x301000000000008a, .force 42 62 (.force 47 32 (.force 63 15 (.force 46 29 (.force 38 34 (.force 25 51 (.fork 8 4 59))))))),
    (0x31000102310, .force 42 62 (.force 47 32 (.force 15 63 (.force 7 52 (.fork 3 1 11))))),
    (0xcfcffccf7b8ecc40, .force 3 1 (.force 4 8 (.force 52 7 (.force 20 36 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401005_20000084200020 : Winning 28 0x2000401005 0x20000084200020 :=
  nodePacked 16 1 false
    [(0xbfde7bde7b9eefda, .force 42 62 (.fork 32 47 48)),
    (0x4001840100000000, .force 4 8 (.force 52 7 (.force 20 36 (.force 28 24 (.fork 60 40 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401018_45400000040 : Winning 28 0x2000401018 0x45400000040 :=
  nodePacked 46 0 false
    [(0xbfeebb8bbbbb0727, .force 7 52 (.force 15 11 (.force 14 13 (.force 30 62 (.fork 26 18 48))))),
    (0x401100004404e880, .force 0 8 (.force 63 29 (.force 23 43 (.force 20 21 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401018_640000000c0 : Winning 28 0x2000401018 0x640000000c0 :=
  nodePacked 48 0 false
    [(0xfffea091bbbb6f27, .force 18 33 (.fork 26 15 30)),
    (0x244048000, .force 36 24 (.force 20 52 (.force 0 8 (.force 40 60 (.fork 32 16 44)))))]
    [34, 35, 40, 43, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_800800008000a200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_800800000800a200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_808800000000a200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_880800000000a200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_800800800000a200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_800880000000a200,
     True.intro⟩

public theorem win_2000401018_64400000040 : Winning 28 0x2000401018 0x64400000040 :=
  nodePacked 46 0 false
    [(0x7fefa083df0fef27, .force 63 29 (.force 52 7 (.force 20 36 (.fork 23 21 43)))),
    (0x8000001020b00000, .force 7 52 (.force 15 11 (.force 14 13 (.force 30 62 (.fork 26 18 48)))))]
    [7, 35, 40, 43, 44, 52] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000428011_262000a0,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000428011_a6200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000428011_27200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000428011_2e200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000428011_26210020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000428011_10000026200020,
     True.intro⟩

public theorem win_2000401018_64800000040 : Winning 28 0x2000401018 0x64800000040 :=
  nodePacked 44 0 false
    [(0xeeeea083eeaeef27, .force 60 28 (.force 52 7 (.force 36 20 (.fork 48 24 56)))),
    (0x111001001110080, .force 28 60 (.force 25 19 (.force 13 49 (.force 0 8 (.force 1 2 (.force 5 9 (.fork 15 10 14))))))),
    (0x1000000010000000, .force 52 7 (.force 36 20 (.force 40 32 (.force 24 48 (.fork 8 0 56)))))]
    [34, 40, 43, 46] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000418011_a6200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000418011_87200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000418011_8e200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2000418011_86220020,
     True.intro⟩

public theorem win_2000401018_74000000040 : Winning 28 0x2000401018 0x74000000040 :=
  nodePacked 43 0 false
    [(0x8000000000b00001, .force 7 52 (.force 15 11 (.force 26 48 (.force 30 18 (.force 60 45 (.force 13 14 (.force 25 49 (.fork 28 19 44)))))))),
    (0x7fefa083ff0fef26, .force 23 63 (.force 52 7 (.fork 20 21 36))),
    (0x10001000000080, .force 0 8 (.force 1 2 (.force 23 63 (.force 21 20 (.force 5 53 (.force 13 9 (.fork 15 10 14)))))))]
    [34, 35, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2008408011_27200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2008408011_87200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2008408011_7210020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2008408011_7220020,
     True.intro⟩

public theorem win_2000401018_e4000000040 : Winning 28 0x2000401018 0xe4000000040 :=
  nodePacked 40 0 false
    [(0x1000000101, .force 7 52 (.force 15 11 (.force 13 14 (.force 26 48 (.force 30 18 (.force 25 49 (.force 28 19 (.fork 60 44 45)))))))),
    (0xefefa083ffafee26, .force 52 7 (.force 20 36 (.fork 0 8 60))),
    (0x1010000000100080, .force 8 0 (.force 24 56 (.force 48 36 (.force 18 33 (.fork 26 15 30)))))]
    [34, 35, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2001408011_2e200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2001408011_8e200020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2001408011_e210020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2001408011_e220020,
     True.intro⟩

public theorem win_2000401018_164000000040 : Winning 28 0x2000401018 0x164000000040 :=
  nodePacked 35 0 false
    [(0xffeea081aaaa6f27, .force 52 7 (.force 36 20 (.force 48 24 (.force 18 33 (.fork 26 15 30))))),
    (0x10000014008080, .force 51 19 (.force 0 8 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50)))))),
    (0x1001241150000, .force 7 52 (.force 19 51 (.force 15 11 (.force 25 28 (.fork 13 14 49)))))]
    [34, 40, 43, 46] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200a001028_800800808000a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200a001028_808800800000a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200a001028_880800800000a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200a001028_800880800000a000,
     True.intro⟩

public theorem win_2000401018_445000000040 : Winning 28 0x2000401018 0x445000000040 :=
  nodePacked 34 0 false
    [(0xeeee998bbbbb6727, .force 7 52 (.force 15 11 (.force 26 48 (.force 30 18 (.fork 60 41 45))))),
    (0x111000044048880, .force 0 8 (.force 1 2 (.force 41 60 (.force 17 51 (.fork 33 45 49))))),
    (0x1000220000000000, .force 0 8 (.force 2 1 (.force 18 50 (.force 26 30 (.fork 48 15 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000401018_464000000040 : Winning 28 0x2000401018 0x464000000040 :=
  nodePacked 34 0 false
    [(0xffeea081aaaa6f27, .force 52 7 (.force 36 20 (.force 48 24 (.force 26 15 (.fork 18 30 33))))),
    (0x10001055108080, .force 0 8 (.force 2 1 (.force 51 17 (.force 35 19 (.force 33 32 (.fork 18 48 50)))))),
    (0x1000200050000, .force 7 52 (.force 15 11 (.force 13 14 (.force 25 49 (.force 19 28 (.force 0 8 (.fork 51 17 35)))))))]
    [35, 40, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002808003_84700020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002808003_4740020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002808003_44700020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002808003_4710020,
     True.intro⟩

public theorem win_2000401018_10064000000040 : Winning 28 0x2000401018 0x10064000000040 :=
  nodePacked 48 0 false
    [(0xffeea091bbbb6fa7, .force 18 33 (.fork 26 15 30)),
    (0x4008000, .force 18 33 (.force 0 8 (.force 16 32 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))),
    (0x240040000, .force 24 36 (.force 26 15 (.force 25 27 (.force 19 28 (.force 49 13 (.fork 51 35 50))))))]
    [34, 35, 40, 43, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_800800008000a040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_800800000800a040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_808800000000a040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_880800000000a040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_800800800000a040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002401028_800880000000a040,
     True.intro⟩

public theorem win_2000401048_404400000201 : Winning 28 0x2000401048 0x404400000201 :=
  nodePacked 42 1 false
    [(0xbfe7bb9bffbd0032, .force 7 52 (.force 2 62 (.force 14 10 (.fork 15 11 13)))),
    (0x400000000000ed04, .force 60 41 (.force 44 28 (.force 32 47 (.force 52 7 (.force 36 40 (.fork 48 24 56)))))),
    (0x10000000000080, .force 41 60 (.force 40 43 (.force 33 45 (.force 48 18 (.force 36 24 (.fork 32 44 47))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002408021_80000b00408,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002408021_8000000000b00408,
     True.intro⟩

public theorem win_2000401048_444000000201 : Winning 28 0x2000401048 0x444000000201 :=
  nodePacked 34 1 false
    [(0x6eee999abb9a6036, .force 7 52 (.force 15 11 (.force 26 48 (.force 30 18 (.fork 60 41 45))))),
    (0x110000000000880, .force 41 60 (.force 33 45 (.force 35 32 (.force 19 51 (.force 25 28 (.force 13 49 (.force 48 18 (.fork 15 14 26)))))))),
    (0x200040018500, .force 60 41 (.force 44 28 (.force 52 7 (.force 48 56 (.force 33 18 (.force 32 35 (.fork 36 24 40))))))),
    (0x104040000, .force 7 52 (.force 5 4 (.force 41 60 (.force 45 33 (.force 21 53 (.force 61 1 (.force 13 29 (.fork 15 11 14)))))))),
    (0x1001020000000000, .force 7 52 (.force 5 4 (.force 15 11 (.force 13 14 (.force 21 53 (.force 20 23 (.force 25 49 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))))))))]
    [21, 63] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002808021_20000700408,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2002808021_1000000000700408,
     True.intro⟩

public theorem win_2000405008_d000008040 : Winning 28 0x2000405008 0xd000008040 :=
  nodePacked 0 1 false
    [(0xe0006400f0000006, .force 52 7 (.force 60 41 (.force 40 20 (.force 56 48 (.fork 8 4 24))))),
    (0xff7990f07bf2fb0, .force 2 1 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 60 41 61))))),
    (0x20000000000, .force 2 1 (.force 42 62 (.force 32 47 (.force 48 16 (.force 18 33 (.force 26 30 (.force 34 50 (.force 58 10 (.fork 63 21 53))))))))),
    (0x1000000000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 32 47 (.force 48 16 (.force 18 33 (.force 63 21 (.force 58 53 (.fork 26 10 30)))))))))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405009_d008008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000405009_800d000008040,
     True.intro⟩

public theorem win_200040800a_2001000000010005 : Winning 28 0x200040800a 0x2001000000010005 :=
  nodePacked 32 4 false
    [(0xdfeeffdeffbe7770, .fork 7 11 52),
    (0x10000000000880, .force 47 42 (.force 60 41 (.force 45 30 (.force 44 46 (.force 12 28 (.force 9 6 (.fork 13 5 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200040800a_2001000100000005 : Winning 28 0x200040800a 0x2001000100000005 :=
  nodePacked 16 4 false
    [(0xdfeeffdeffbe7770, .fork 7 11 52),
    (0x10000000000880, .force 60 41 (.force 30 45 (.force 26 18 (.force 21 31 (.force 5 53 (.force 13 9 (.force 12 14 (.force 20 23 (.fork 28 24 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200040800a_2001008000010001 : Winning 28 0x200040800a 0x2001008000010001 :=
  nodePacked 32 2 false
    [(0xdfeeff5effbe7774, .fork 7 11 52),
    (0x10000000000880, .force 47 42 (.force 60 41 (.force 45 30 (.force 44 46 (.force 12 28 (.force 9 6 (.fork 13 5 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200040800a_2001008100000001 : Winning 28 0x200040800a 0x2001008100000001 :=
  nodePacked 16 2 false
    [(0xdfeeff5effbe7774, .fork 7 11 52),
    (0x10000000000880, .force 60 41 (.force 30 45 (.force 26 18 (.force 21 31 (.force 5 53 (.force 13 9 (.force 12 14 (.force 28 44 (.fork 20 23 24)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200040800a_2801000000010001 : Winning 28 0x200040800a 0x2801000000010001 :=
  nodePacked 32 2 false
    [(0xd7eeffdeffbe7774, .fork 7 11 52),
    (0x10000000000880, .force 47 42 (.force 60 41 (.force 45 30 (.force 44 46 (.force 12 28 (.force 9 6 (.fork 13 5 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200040800a_2801000100000001 : Winning 28 0x200040800a 0x2801000100000001 :=
  nodePacked 16 2 false
    [(0xd7eeffdeffbe7774, .fork 7 11 52),
    (0x10000000000880, .force 60 41 (.force 30 45 (.force 26 18 (.force 21 31 (.force 5 53 (.force 13 9 (.force 12 14 (.force 20 23 (.fork 28 24 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240000a_2000020000000444 : Winning 28 0x200240000a 0x2000020000000444 :=
  nodePacked 14 0 false
    [(0xddcdfddffdbf0331, .force 13 49 (.force 7 52 (.fork 15 11 12))),
    (0x230000000009880, .force 19 28 (.force 49 13 (.force 33 17 (.force 48 18 (.fork 51 35 50))))),
    (0x2000000002000, .force 7 52 (.force 15 11 (.force 26 48 (.force 19 28 (.force 51 35 (.fork 38 12 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240000a_2000020000004044 : Winning 28 0x200240000a 0x2000020000004044 :=
  nodePacked 10 0 false
    [(0xdff0ddd1cdb10bb1, .force 19 28 (.force 49 13 (.force 33 17 (.force 48 18 (.fork 51 35 50))))),
    (0xe200e300e3000, .force 7 52 (.force 15 11 (.force 0 5 (.force 26 48 (.force 42 58 (.force 47 32 (.fork 63 21 31))))))),
    (0x1000000008000, .force 19 28 (.force 51 35 (.force 38 12 (.force 13 49 (.force 36 39 (.force 5 9 (.force 52 7 (.force 4 20 (.fork 21 53 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200240000a_2000220000002004 : Winning 28 0x200240000a 0x2000220000002004 :=
  nodePacked 29 0 false
    [(0xceeedddf09b35771, .force 7 52 (.force 15 11 (.force 28 19 (.force 26 48 (.fork 30 18 31))))),
    (0x11110000d40c8880, .force 21 17 (.force 5 53 (.force 23 20 (.force 63 43 (.force 12 46 (.force 6 9 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_70040000008000 : Winning 28 0x2002400028 0x70040000008000 :=
  nodePacked 55 0 false
    [(0xcd0df9ddfdbd5dd5, .force 13 49 (.force 9 1 (.fork 41 57 60))),
    (0x2202000200022202, .force 19 28 (.force 51 35 (.force 63 59 (.force 23 43 (.force 39 7 (.fork 38 12 36)))))),
    (0x1000020000000000, .force 19 28 (.force 51 35 (.force 13 49 (.force 9 1 (.fork 12 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_b0040000008000 : Winning 28 0x2002400028 0xb0040000008000 :=
  nodePacked 54 0 false
    [(0xed07f9d7edb77fd7, .force 19 28 (.force 51 35 (.fork 60 41 57))),
    (0x1208020810080000, .force 6 38 (.force 9 12 (.fork 13 1 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_2022004000008000 : Winning 28 0x2002400028 0x2022004000008000 :=
  nodePacked 57 0 false
    [(0xcdddfd9ffdbf7dd7, .fork 41 9 60),
    (0x200, .force 19 28 (.force 51 35 (.fork 60 41 54))),
    (0x1000000000000000, .force 7 52 (.force 6 4 (.fork 9 12 41)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2003c08000_4014110008,
     True.intro⟩

public theorem win_2002400028_8000000080008082 : Winning 28 0x2002400028 0x8000000080008082 :=
  nodePacked 47 0 false
    [(0xddd5ddf3d9f0d55, .force 41 60 (.force 57 9 (.force 49 13 (.fork 53 21 61)))),
    (0x6222200000207200, .force 19 28 (.force 35 51 (.force 39 43 (.force 38 36 (.fork 41 44 60))))),
    (0x40000000, .force 53 21 (.force 49 13 (.force 57 61 (.fork 41 9 60)))),
    (0x1000020000000000, .force 19 28 (.force 51 35 (.force 21 53 (.force 49 13 (.force 48 50 (.force 18 33 (.fork 17 16 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_8000000080008280 : Winning 28 0x2002400028 0x8000000080008280 :=
  nodePacked 47 0 false
    [(0x6421040100210007, .force 19 28 (.force 51 35 (.force 60 41 (.force 54 57 (.fork 38 6 12))))),
    (0xbde79de7d9e7d50, .force 21 53 (.force 42 32 (.force 2 62 (.force 1 0 (.fork 41 60 61))))),
    (0x1000020000000000, .force 19 28 (.force 51 35 (.force 21 53 (.force 49 13 (.force 48 50 (.force 33 18 (.fork 17 1 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_8000000080808200 : Winning 28 0x2002400028 0x8000000080808200 :=
  nodePacked 47 0 false
    [(0x7fa77f870d276d07, .force 19 28 (.force 7 52 (.force 51 35 (.force 6 4 (.fork 38 12 54))))),
    (0x580058701010d0, .force 42 32 (.force 2 62 (.force 1 0 (.force 21 53 (.fork 41 60 61)))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002c08004_800202b,
     True.intro⟩

public theorem win_2002400028_8000010080008080 : Winning 28 0x2002400028 0x8000010080008080 :=
  nodePacked 47 0 false
    [(0x6dfd7cdd7dbd5d55, .force 13 49 (.force 9 1 (.fork 41 57 60))),
    (0x2000000002202, .force 19 28 (.force 51 35 (.force 60 41 (.force 54 57 (.fork 38 6 12))))),
    (0x1200020200020000, .force 13 49 (.force 1 9 (.force 42 32 (.fork 2 0 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_8000020080008080 : Winning 28 0x2002400028 0x8000020080008080 :=
  nodePacked 47 0 false
    [(0x4000040100000005, .force 19 28 (.force 13 49 (.force 9 1 (.force 12 6 (.fork 51 35 38))))),
    (0x2, .force 19 28 (.force 51 35 (.force 21 53 (.force 49 13 (.force 48 50 (.force 18 33 (.fork 17 16 29))))))),
    (0x3ffd79de7dbf5d50, .force 13 49 (.force 1 9 (.force 42 32 (.fork 2 0 62)))),
    (0x2000000002200, .force 19 28 (.force 51 35 (.force 21 53 (.force 42 32 (.force 2 62 (.force 0 1 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_8000800000008082 : Winning 28 0x2002400028 0x8000800000008082 :=
  nodePacked 31 0 false
    [(0x7bde7fdf0d957f55, .force 21 53 (.force 28 19 (.fork 29 17 30))),
    (0x4010000300a0000, .force 49 13 (.force 41 60 (.force 57 9 (.fork 53 21 61)))),
    (0x20000040200000, .force 19 28 (.force 51 35 (.force 12 38 (.force 9 6 (.fork 41 57 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_8000800000008280 : Winning 28 0x2002400028 0x8000800000008280 :=
  nodePacked 31 0 false
    [(0x7bde7fdf0d957d57, .force 21 53 (.force 29 17 (.fork 28 19 30))),
    (0x421000060220000, .force 60 41 (.force 19 28 (.force 51 35 (.force 54 57 (.fork 38 6 12))))),
    (0x10080000, .force 13 49 (.force 41 60 (.force 45 33 (.force 21 53 (.fork 61 1 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_8000800000808200 : Winning 28 0x2002400028 0x8000800000808200 :=
  nodePacked 31 0 false
    [(0xbdc5ddd5d1d5dd5, .force 13 49 (.force 41 60 (.force 45 33 (.force 21 53 (.fork 61 1 29))))),
    (0x7423220220222002, .force 7 52 (.force 19 28 (.force 51 35 (.force 6 4 (.fork 38 12 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400028_8000810000008080 : Winning 28 0x2002400028 0x8000810000008080 :=
  nodePacked 31 0 false
    [(0x7fd77e5f65077f57, .force 19 28 (.force 23 27 (.fork 21 20 53))),
    (0x28008018b80000, .force 13 49 (.force 9 1 (.fork 41 57 60)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
