module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_700811_1110020004800000 : Winning 27 0x700811 0x1110020004800000 :=
  nodePacked 48 1 false
    [(0xeeeefdeeea0ee6ee, .force 16 32 (.force 24 28 (.fork 12 8 36))),
    (0x1111011100, .force 38 55 (.force 54 6 (.force 42 63 (.force 62 2 (.force 50 58 (.force 51 49 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_701028_40004808401 : Winning 27 0x701028 0x40004808401 :=
  nodePacked 58 1 false
    [(0xfb0ffbdffb0f6906, .force 37 53 (.force 7 52 (.fork 6 4 9))),
    (0xf00000000002d0, .force 60 41 (.force 28 44 (.force 24 16 (.force 25 19 (.force 17 29 (.force 48 36 (.force 33 18 (.force 49 1 (.fork 51 38 50)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182408808_8001000004210081,
     True.intro⟩

public theorem win_701028_400040000808401 : Winning 27 0x701028 0x400040000808401 :=
  nodePacked 26 1 false
    [(0xfbcffbdffb0f6006, .force 6 9 (.force 7 4 (.fork 37 52 53))),
    (0x30002000000bd0, .force 16 31 (.force 28 24 (.fork 60 41 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_701440_40000002808021 : Winning 27 0x701440 0x40000002808021 :=
  nodePacked 26 1 false
    [(0xbbbffbfff90f2b9a, .force 2 14 (.fork 42 58 62)),
    (0x4400040000004004, .force 16 31 (.force 28 24 (.force 60 44 (.fork 3 9 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_701810_1110020004800000 : Winning 27 0x701810 0x1110020004800000 :=
  nodePacked 48 0 false
    [(0x101, .force 24 36 (.force 28 16 (.force 25 19 (.fork 38 51 55)))),
    (0xeeeefdeeea0ee6ee, .force 24 36 (.force 16 28 (.fork 0 8 32))),
    (0x1111010000, .force 8 0 (.force 9 10 (.force 38 55 (.fork 6 3 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_704011_8004004004800008 : Winning 27 0x704011 0x8004004004800008 :=
  nodePacked 43 1 false
    [(0x7f4bf70ffb0f0a46, .force 52 36 (.force 12 8 (.force 15 13 (.force 37 7 (.fork 5 10 53))))),
    (0xa000a00000a4a0, .force 60 40 (.force 12 8 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x1100, .force 40 60 (.force 41 42 (.force 61 1 (.force 52 36 (.force 37 7 (.force 53 5 (.force 49 57 (.force 45 33 (.fork 13 25 29))))))))),
    (0x10001000000000, .force 12 8 (.force 15 13 (.force 10 5 (.force 2 6 (.force 40 60 (.fork 42 41 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_708018_1000000000800223 : Winning 27 0x708018 0x1000000000800223 :=
  nodePacked 13 2 false
    [(0xefefffcfff0f5544, .force 52 36 (.fork 7 11 37)),
    (0x880, .force 12 14 (.force 36 52 (.force 48 24 (.force 26 37 (.fork 18 30 33))))),
    (0x10003000000000, .force 12 14 (.force 38 55 (.force 25 51 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_708018_1000000000802221 : Winning 27 0x708018 0x1000000000802221 :=
  nodePacked 1 2 false
    [(0xefefffcfff0f5544, .force 52 36 (.fork 7 11 37)),
    (0x880, .force 36 52 (.force 38 55 (.force 39 37 (.force 51 27 (.force 19 35 (.fork 25 12 28)))))),
    (0x10001000000000, .force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 18 30 33))))),
    (0x2000000000, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 18 30 (.force 19 17 (.fork 28 24 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_708018_1000002000800221 : Winning 27 0x708018 0x1000002000800221 :=
  nodePacked 25 1 false
    [(0xef77ef97ed074dc4, .force 19 28 (.force 51 35 (.fork 38 12 55))),
    (0x88104800001000, .force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30)))),
    (0x10080000, .force 38 55 (.force 12 51 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.fork 14 13 50)))))))]
    [1, 13] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1609101_10000400b2000010,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_1609101_10000400d2000010,
     True.intro⟩

public theorem win_708018_1010000000800221 : Winning 27 0x708018 0x1010000000800221 :=
  nodePacked 48 1 false
    [(0xefeeffddbb0b5dc4, .force 18 33 (.fork 26 30 37)),
    (0x200040000, .force 38 55 (.force 54 6 (.force 37 26 (.force 39 36 (.force 51 27 (.force 19 35 (.fork 25 12 28))))))),
    (0x40000000, .force 18 33 (.force 26 37 (.force 16 31 (.force 19 17 (.fork 28 24 25))))),
    (0x2000000000, .force 18 33 (.force 26 30 (.force 16 31 (.force 19 17 (.fork 28 24 25)))))]
    [1, 13, 26] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200420004d_80040000c00482,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200420004d_80048000400482,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_200420004d_81040000400482,
     True.intro⟩

public theorem win_714001_8004004004800008 : Winning 27 0x714001 0x8004004004800008 :=
  nodePacked 43 1 false
    [(0xefaf60eea0eaee6, .force 48 32 (.force 24 28 (.force 12 36 (.force 40 60 (.fork 8 4 56))))),
    (0x100b100000010, .force 28 24 (.force 25 19 (.force 29 17 (.force 40 60 (.force 42 41 (.force 62 2 (.fork 30 31 46))))))),
    (0x11001100, .force 40 60 (.force 42 41 (.force 32 48 (.force 37 47 (.force 52 7 (.fork 36 4 44)))))),
    (0x7100000000000000, .force 24 28 (.force 48 32 (.force 12 36 (.force 15 13 (.force 5 10 (.force 4 8 (.force 7 6 (.fork 37 52 53))))))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2c4408010_81204000240008,
     True.intro⟩

public theorem win_780801_1110020004800000 : Winning 27 0x780801 0x1110020004800000 :=
  nodePacked 48 1 false
    [(0xeeeefdfee806f7fe, .force 16 32 (.fork 28 24 25)),
    (0x100010000, .force 25 28 (.force 17 29 (.force 51 34 (.force 3 35 (.force 33 18 (.fork 1 2 49)))))),
    (0x13000000, .force 16 32 (.force 18 17 (.force 3 33 (.force 42 63 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_781008_1000002012800001 : Winning 27 0x781008 0x1000002012800001 :=
  nodePacked 26 1 false
    [(0xeffdffdf0900cff6, .force 16 31 (.fork 18 17 30)),
    (0xe0070000, .force 6 9 (.force 51 35 (.force 38 54 (.force 4 55 (.force 7 5 (.force 15 11 (.fork 14 13 50)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_240804b_1020001201204,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_240804b_1021000201204,
     True.intro⟩

public theorem win_781008_1000006010800001 : Winning 27 0x781008 0x1000006010800001 :=
  nodePacked 18 1 false
    [(0xeff7ff0b2b00eff6, .force 16 17 (.fork 26 30 31)),
    (0x20000, .force 26 30 (.force 51 35 (.force 48 33 (.force 36 24 (.force 49 50 (.force 4 52 (.force 6 9 (.force 7 5 (.force 15 11 (.force 13 14 (.force 31 16 (.force 63 47 (.force 53 58 (.force 61 57 (.fork 29 45 46))))))))))))))),
    (0x4000000, .force 9 6 (.force 17 16 (.force 25 29 (.force 41 57 (.force 1 61 (.fork 33 48 49)))))),
    (0xc0000000, .force 48 33 (.force 51 35 (.force 36 24 (.force 52 4 (.force 17 16 (.force 29 25 (.force 63 46 (.force 53 58 (.fork 55 54 59))))))))),
    (0x8000400000000, .force 26 30 (.fork 16 17 31))]
    [16, 36, 39] (by decide +kernel)
    ⟨moveForcesPacked 48 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 36 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20024c200b_2020210229004)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7c1008_1000007010800001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7c1008_100000e010800001,
     True.intro⟩

public theorem win_781008_1008002010800001 : Winning 27 0x781008 0x1008002010800001 :=
  nodePacked 18 1 false
    [(0xedb7dfdb0b006ff6, .force 26 30 (.fork 16 17 31)),
    (0xe4018000, .force 6 9 (.force 48 33 (.force 36 24 (.force 4 52 (.fork 38 54 55))))),
    (0x400000000, .force 17 16 (.force 48 33 (.force 24 36 (.force 25 29 (.fork 26 27 30))))),
    (0x200000000000, .force 6 9 (.force 17 16 (.force 29 25 (.force 30 26 (.force 46 63 (.force 62 14 (.force 42 2 (.fork 38 34 54))))))))]
    [17, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7c1008_1008002010820001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7c1008_1048002010800001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7c1008_1208002010800001,
     True.intro⟩

public theorem win_b00811_8880080008400000 : Winning 27 0xb00811 0x8880080008400000 :=
  nodePacked 51 1 false
    [(0x7777f7bbd50de6ee, .force 17 34 (.force 25 29 (.fork 12 8 38))),
    (0x100, .force 17 34 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 25 29 (.fork 12 24 38))))))),
    (0x422021000, .force 52 36 (.force 60 40 (.force 48 56 (.force 49 50 (.force 57 54 (.force 53 61 (.force 5 37 (.force 15 10 (.fork 7 3 6))))))))),
    (0x4000000000, .force 17 34 (.force 36 52 (.force 40 60 (.force 32 44 (.force 48 16 (.force 25 29 (.fork 12 8 24)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081089_10002012402000 : Winning 27 0x1081089 0x10002012402000 :=
  nodePacked 49 1 false
    [(0xffe0ffc7ecb7cf76, .force 51 35 (.fork 48 36 50)),
    (0xd001800000000, .force 4 8 (.fork 6 5 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081089_12002012400000 : Winning 27 0x1081089 0x12002012400000 :=
  nodePacked 13 1 false
    [(0xffedffdfecb70776, .fork 15 11 14),
    (0xc800, .force 6 9 (.fork 4 5 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081109_40012400014 : Winning 27 0x1081109 0x40012400014 :=
  nodePacked 62 1 false
    [(0xbfeefbececa0eee2, .force 48 36 (.force 18 33 (.fork 16 17 32))),
    (0x1000300070000, .force 6 9 (.force 51 35 (.force 40 56 (.force 60 20 (.force 63 61 (.force 23 43 (.force 27 31 (.force 55 59 (.fork 39 7 15))))))))),
    (0x10001000100000, .force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089021_1012400440 : Winning 27 0x1089021 0x1012400440 :=
  nodePacked 38 1 false
    [(0x7b50ff8fe8970a8e, .force 14 13 (.force 26 50 (.force 37 48 (.force 21 53 (.fork 4 8 55))))),
    (0x80000000000110, .force 14 13 (.force 26 50 (.force 37 48 (.force 21 53 (.force 31 16 (.fork 63 42 47)))))),
    (0x4000004002000, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.force 37 53 (.force 32 47 (.force 35 33 (.fork 51 3 17)))))))),
    (0x200000, .force 8 4 (.force 56 40 (.force 14 13 (.force 26 50 (.force 11 41 (.force 3 7 (.force 1 2 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))),
    (0x21002000000000, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 3 35 (.force 2 1 (.force 50 18 (.fork 14 13 26))))))))),
    (0x840a000000000000, .force 4 8 (.force 21 55 (.force 37 53 (.force 14 13 (.fork 26 48 50)))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1802009401_124001002220,
     True.intro⟩

public theorem win_1089081_1000012402010 : Winning 27 0x1089081 0x1000012402010 :=
  nodePacked 51 1 false
    [(0xfff4ffd7ecb74766, .fork 3 11 35),
    (0x808, .force 17 34 (.force 27 39 (.force 31 23 (.force 63 47 (.force 21 42 (.fork 16 18 26)))))),
    (0x800000000, .force 17 34 (.force 16 18 (.force 39 27 (.force 55 23 (.force 63 59 (.force 31 47 (.fork 21 26 42)))))))]
    [37, 49] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2006424020_8004008048401,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2006424020_c008048401,
     True.intro⟩

public theorem win_1089081_1002012402000 : Winning 27 0x1089081 0x1002012402000 :=
  nodePacked 49 1 false
    [(0xfffcffdfecb74a0e, .force 5 10 (.fork 4 6 8)),
    (0x570, .force 3 11 (.force 51 35 (.force 17 34 (.fork 1 2 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089081_3000012402000 : Winning 27 0x1089081 0x3000012402000 :=
  nodePacked 37 1 false
    [(0xfff0ffdfecb74a0e, .force 5 10 (.fork 4 6 8)),
    (0x570, .force 3 11 (.force 1 2 (.force 51 35 (.force 34 17 (.force 39 27 (.force 38 36 (.force 42 46 (.force 47 32 (.fork 63 21 31)))))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1804009801_7124000004000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1804009801_d124000004000,
     True.intro⟩

public theorem win_108b001_1012404008 : Winning 27 0x108b001 0x1012404008 :=
  nodePacked 41 1 false
    [(0xfeeffcefe8a70006, .force 8 4 (.force 10 5 (.force 11 9 (.fork 56 26 40)))),
    (0x110010000100010, .force 5 10 (.force 1 9 (.force 21 61 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x4000ee0, .force 8 4 (.force 40 56 (.force 42 43 (.force 63 21 (.force 29 46 (.force 45 61 (.fork 60 20 30)))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180040d001_124001002018,
     True.intro⟩

public theorem win_10a1009_32700000 : Winning 27 0x10a1009 0x32700000 :=
  nodePacked 23 1 false
    [(0xfff7fff30c05eff6, .fork 51 34 35),
    (0x8000c40000000, .force 31 27 (.force 18 16 (.fork 48 33 36)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18a1009_b2700000,
     True.intro⟩

public theorem win_10a1009_32e00000 : Winning 27 0x10a1009 0x32e00000 :=
  nodePacked 20 1 false
    [(0xfff7fff30c05eff6, .fork 51 34 35),
    (0x8000c00000000, .force 36 48 (.fork 4 8 52))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a1009_72e00000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a1009_b2e00000,
     True.intro⟩

public theorem win_10a1009_72600000 : Winning 27 0x10a1009 0x72600000 :=
  nodePacked 31 1 false
    [(0xfff7fff30011eff6, .force 23 27 (.fork 51 34 35)),
    (0x8000c0c000000, .force 18 16 (.fork 48 33 36))]
    [18, 23] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2600682_704d,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2600682_514d,
     True.intro⟩

public theorem win_10a1009_b2600000 : Winning 27 0x10a1009 0xb2600000 :=
  nodePacked 30 1 false
    [(0xfff7fff30804eff6, .fork 51 34 35),
    (0x8000c04000000, .force 16 18 (.fork 48 32 36))]
    [16, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2602850_1729,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2602850_170b,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2602850_170d,
     True.intro⟩

public theorem win_1181009_12e20000 : Winning 27 0x1181009 0x12e20000 :=
  nodePacked 29 1 false
    [(0xeefffeffcc05eee6, .force 40 60 (.fork 8 4 56)),
    (0x1100010000000110, .force 35 51 (.force 48 36 (.force 32 16 (.fork 33 18 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1181009_32e00000 : Winning 27 0x1181009 0x32e00000 :=
  nodePacked 17 1 false
    [(0xfff7fff30c05eff6, .fork 51 34 35),
    (0x8000c00000000, .force 36 48 (.fork 4 8 52))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a1009_72e00000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11a1009_b2e00000,
     True.intro⟩

public theorem win_1181009_1012400012 : Winning 27 0x1181009 0x1012400012 :=
  nodePacked 15 2 false
    [(0xeeeefeefeca76004, .force 40 60 (.force 8 56 (.force 10 5 (.fork 9 6 11)))),
    (0x1111010000000760, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x880, .force 5 10 (.force 13 14 (.force 51 35 (.force 27 39 (.force 23 31 (.force 60 40 (.force 45 30 (.force 29 61 (.fork 63 43 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12480a0_4e480000 : Winning 27 0x12480a0 0x4e480000 :=
  nodePacked 28 0 false
    [(0x400040100110401, .force 6 4 (.force 3 11 (.force 48 33 (.fork 12 9 36)))),
    (0xfbfefbfc20027356, .force 0 10 (.force 16 20 (.force 48 32 (.fork 3 11 33)))),
    (0x1000200000808, .force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 20 16 52)))))]
    [23, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12ca020_7e400000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_12ca020_de400000,
     True.intro⟩

public theorem win_12480a0_5e400000 : Winning 27 0x12480a0 0x5e400000 :=
  nodePacked 19 0 false
    [(0x408040c00030401, .force 3 11 (.force 6 4 (.force 48 33 (.fork 12 9 36)))),
    (0xfbf7fbf300907356, .force 17 16 (.force 0 10 (.force 51 34 (.fork 3 11 35)))),
    (0x808, .force 0 10 (.force 16 17 (.force 37 53 (.force 42 63 (.fork 32 47 48)))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c80a0_7e400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c80a0_de400000,
     True.intro⟩

public theorem win_1281009_1004012400040 : Winning 27 0x1281009 0x1004012400040 :=
  nodePacked 54 1 false
    [(0xeca6fea7ec87ee06, .force 8 4 (.force 40 56 (.force 60 20 (.fork 51 35 57)))),
    (0x1100000000000110, .force 51 35 (.force 63 42 (.force 59 55 (.force 23 43 (.force 31 27 (.force 16 26 (.fork 17 18 34))))))),
    (0x2180018001000a0, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 8 4 56))))),
    (0x10000000000, .force 2 1 (.force 51 35 (.force 60 57 (.force 34 17 (.force 50 18 (.force 62 58 (.fork 63 42 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1281009_41000012400040 : Winning 27 0x1281009 0x41000012400040 :=
  nodePacked 38 1 false
    [(0xff3effbfec97eea6, .fork 4 8 55),
    (0x80000000000110, .force 51 35 (.force 34 17 (.fork 42 46 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_12880a0_1e440000 : Winning 27 0x12880a0 0x1e440000 :=
  nodePacked 30 0 false
    [(0x40000005555, .force 3 11 (.force 53 37 (.force 51 35 (.force 60 45 (.force 54 57 (.force 55 52 (.force 23 39 (.fork 63 43 59)))))))),
    (0xeabfdabfa0832a0a, .force 4 6 (.force 0 10 (.force 60 45 (.force 40 20 (.fork 8 12 56))))),
    (0x1540214000100000, .force 6 4 (.force 10 0 (.force 14 2 (.force 12 13 (.fork 3 9 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12880a0_5e400000 : Winning 27 0x12880a0 0x5e400000 :=
  nodePacked 18 0 false
    [(0x408040c00030401, .force 3 11 (.force 6 4 (.force 48 33 (.fork 12 9 36)))),
    (0xfbf7fbf300907356, .force 17 16 (.force 0 10 (.force 51 34 (.fork 3 11 35)))),
    (0x808, .force 0 10 (.force 16 17 (.force 37 53 (.force 42 63 (.fork 32 47 48)))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c80a0_7e400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12c80a0_de400000,
     True.intro⟩

public theorem win_1289001_1012500010 : Winning 27 0x1289001 0x1012500010 :=
  nodePacked 52 1 false
    [(0x7bce7bcee8866bce, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x421000000000420, .force 63 42 (.force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.fork 16 18 26)))))),
    (0x2100010000, .force 5 10 (.force 13 14 (.force 63 42 (.force 29 46 (.force 61 45 (.fork 1 9 41)))))),
    (0x8000840004000000, .force 5 10 (.force 13 14 (.force 1 9 (.force 53 37 (.force 54 55 (.force 61 41 (.force 57 49 (.force 51 60 (.fork 3 2 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1289001_10001012400010 : Winning 27 0x1289001 0x10001012400010 :=
  nodePacked 20 1 false
    [(0x7b0e7bcee8866b4e, .force 5 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x4e1800104010420, .force 13 14 (.force 63 42 (.force 29 46 (.force 45 61 (.fork 60 30 40))))),
    (0x8000040000000000, .force 13 14 (.force 60 40 (.force 45 30 (.force 5 10 (.force 1 9 (.fork 61 29 41))))))]
    [7, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1389001_10001012400090,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1389001_10003012400010,
     True.intro⟩

public theorem win_128a020_1e440000 : Winning 27 0x128a020 0x1e440000 :=
  nodePacked 30 0 false
    [(0xcfffcdff80934dd5, .force 45 60 (.force 61 29 (.fork 1 9 41))),
    (0x3000220000000202, .force 0 10 (.force 53 37 (.force 12 14 (.force 48 36 (.fork 63 42 58))))),
    (0x100020001008, .force 1 9 (.force 41 61 (.force 37 53 (.fork 45 33 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_128a020_5e400000 : Winning 27 0x128a020 0x5e400000 :=
  nodePacked 18 0 false
    [(0x400040100030401, .force 9 1 (.force 12 14 (.force 48 36 (.fork 3 6 33)))),
    (0xfbfefbee00900bde, .force 0 10 (.force 16 17 (.force 48 32 (.fork 12 14 36)))),
    (0x1001000005000, .force 1 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 17 16 49)))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12ca020_7e400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12ca020_de400000,
     True.intro⟩

public theorem win_1290108_1001000101011 : Winning 27 0x1290108 0x1001000101011 :=
  nodePacked 52 1 false
    [(0xefeefeef50c0eee6, .force 17 18 (.force 26 31 (.fork 25 27 29))),
    (0x20060000, .force 51 35 (.force 26 31 (.force 27 25 (.force 15 39 (.force 11 7 (.fork 56 40 41)))))),
    (0xa000000, .force 18 17 (.force 26 31 (.force 22 30 (.force 7 37 (.force 11 15 (.fork 56 40 41)))))),
    (0x84000000, .force 17 18 (.force 40 56 (.force 25 29 (.force 42 59 (.force 41 43 (.fork 22 28 60)))))),
    (0x1000000000000000, .force 40 56 (.force 17 18 (.force 26 31 (.fork 25 27 29))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_220402061_2002002002220002,
     True.intro⟩

public theorem win_1401209_1020012000050 : Winning 27 0x1401209 0x1020012000050 :=
  nodePacked 15 1 false
    [(0x6, .force 7 11 (.force 37 52 (.force 5 10 (.force 14 13 (.force 21 53 (.force 63 42 (.fork 23 20 43))))))),
    (0x6420, .force 7 11 (.force 37 52 (.force 2 1 (.force 42 62 (.force 47 32 (.fork 63 21 31)))))),
    (0xfffefdffecbf0980, .force 5 10 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1401501_40016000810 : Winning 27 0x1401501 0x40016000810 :=
  nodePacked 41 1 false
    [(0xeefff8ffe8afe2e6, .force 40 56 (.fork 60 3 20)),
    (0x1000000000000008, .force 15 5 (.force 14 13 (.force 6 2 (.force 40 56 (.force 38 54 (.force 44 35 (.fork 36 32 48))))))),
    (0x100010000100000, .force 3 60 (.force 6 9 (.fork 2 1 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1404049_400400e001000 : Winning 27 0x1404049 0x400400e001000 :=
  nodePacked 51 1 false
    [(0x406, .force 35 19 (.force 60 41 (.force 20 40 (.force 16 28 (.force 34 17 (.fork 32 33 48)))))),
    (0xfff3ffbff0bfabb0, .fork 2 1 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_1409041_100200e002000 : Winning 27 0x1409041 0x100200e002000 :=
  nodePacked 49 1 false
    [(0xf7fcfbdff0bf4a0e, .force 4 8 (.fork 5 7 10)),
    (0x8000400000005b0, .force 3 9 (.force 1 2 (.force 17 33 (.force 51 34 (.force 41 60 (.force 35 19 (.fork 38 44 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1409201_1208020002000008 : Winning 27 0x1409201 0x1208020002000008 :=
  nodePacked 54 1 false
    [(0xedb7fdf7fcb760c6, .force 10 5 (.fork 8 4 11)),
    (0xd30, .force 14 13 (.force 48 36 (.force 38 6 (.fork 26 37 50))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_186400801_8000842000208020,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_186400801_8020842000208000,
     True.intro⟩

public theorem win_1409201_1240020002000008 : Winning 27 0x1409201 0x1240020002000008 :=
  nodePacked 51 1 false
    [(0xedb7fdfffcbf60c6, .force 10 5 (.fork 8 4 11)),
    (0xd30, .force 17 34 (.force 48 36 (.force 26 37 (.force 18 30 (.fork 16 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140c041_1001004001402 : Winning 27 0x140c041 0x1001004001402 :=
  nodePacked 42 2 false
    [(0x4000000000000004, .force 21 63 (.force 20 23 (.force 28 16 (.force 25 19 (.force 8 59 (.fork 40 56 60)))))),
    (0xbfbebbabbabf2bb8, .force 38 54 (.force 46 34 (.fork 62 2 30))),
    (0x40404440000000, .force 63 21 (.force 62 2 (.force 60 61 (.force 41 3 (.fork 40 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140c041_1001004001408 : Winning 27 0x140c041 0x1001004001408 :=
  nodePacked 42 1 false
    [(0xbfbebba9babb2bb2, .force 38 54 (.force 46 34 (.fork 62 2 30))),
    (0x4000000040000004, .force 38 54 (.force 34 46 (.force 63 21 (.force 31 47 (.force 51 17 (.force 27 39 (.force 19 23 (.force 25 28 (.fork 59 8 55))))))))),
    (0x40404400000000, .force 63 21 (.force 31 47 (.force 62 2 (.force 60 61 (.force 20 40 (.force 28 16 (.fork 30 29 45)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808203_8000080020201028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002808203_8000480000201028,
     True.intro⟩

public theorem win_140c041_1001004041008 : Winning 27 0x140c041 0x1001004041008 :=
  nodePacked 33 1 false
    [(0xfffeffedfabb2b92, .fork 10 2 5),
    (0x20, .force 2 10 (.force 42 62 (.force 63 21 (.force 38 54 (.force 34 46 (.force 32 35 (.fork 47 31 37)))))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20140c041_100100404100c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20140c041_1001004041408,
     True.intro⟩

public theorem win_140c041_1001204001008 : Winning 27 0x140c041 0x1001204001008 :=
  nodePacked 18 1 false
    [(0xfffeffedfabb2b92, .fork 10 2 5),
    (0x4, .force 5 10 (.force 4 7 (.force 38 54 (.force 21 55 (.force 42 63 (.force 46 34 (.force 30 62 (.force 60 45 (.fork 20 23 40))))))))),
    (0x20, .force 38 54 (.force 2 10 (.force 42 62 (.fork 34 46 50))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_144c041_1001204001408,
     True.intro⟩

public theorem win_1421009_72280000 : Winning 27 0x1421009 0x72280000 :=
  nodePacked 31 1 false
    [(0x3001200040006, .force 8 4 (.force 40 56 (.fork 60 20 41))),
    (0xfffcffed0c91eff0, .force 1 2 (.force 48 36 (.fork 33 18 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1421009_b2280000 : Winning 27 0x1421009 0xb2280000 :=
  nodePacked 30 1 false
    [(0xfffeffed0010eff6, .force 48 36 (.fork 18 26 33)),
    (0x10000, .force 26 18 (.force 8 4 (.force 56 40 (.fork 41 11 60)))),
    (0x1001200040000, .force 8 4 (.force 40 56 (.fork 60 20 41)))]
    [23, 26, 27] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2602818_1745,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2602818_9741,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2602818_5741,
     True.intro⟩

public theorem win_1421050_2e210000 : Winning 27 0x1421050 0x2e210000 :=
  nodePacked 31 0 false
    [(0x100108001, .force 7 5 (.force 37 52 (.force 38 54 (.fork 36 39 48)))),
    (0xffeeffce508c6f0e, .force 36 48 (.force 52 20 (.fork 7 5 37))),
    (0x110030000000a0, .force 3 9 (.force 54 38 (.force 0 8 (.force 51 34 (.fork 60 41 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1421050_ae200000 : Winning 27 0x1421050 0xae200000 :=
  nodePacked 16 0 false
    [(0x1001140040101, .force 28 20 (.force 60 44 (.fork 3 9 41))),
    (0xfffeffee0090eeae, .force 19 18 (.force 48 36 (.fork 0 8 32)))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1431050_ae280000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1431050_be200000,
     True.intro⟩

public theorem win_1425040_2e210000 : Winning 27 0x1425040 0x2e210000 :=
  nodePacked 31 0 false
    [(0x20000000f0f, .force 15 13 (.force 54 38 (.force 63 47 (.force 48 36 (.force 58 53 (.force 62 50 (.force 30 46 (.fork 60 45 61)))))))),
    (0xf9fcf9ed5098a0b0, .force 2 10 (.force 3 9 (.force 48 36 (.force 33 18 (.fork 1 0 49))))),
    (0x603041200040000, .force 10 2 (.force 9 3 (.force 8 11 (.force 0 4 (.fork 15 5 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1425040_ae200000 : Winning 27 0x1425040 0xae200000 :=
  nodePacked 16 0 false
    [(0xefffedff4004adb7, .force 28 20 (.force 60 44 (.fork 3 9 41))),
    (0x1000120000100208, .force 10 2 (.force 15 13 (.force 48 36 (.fork 0 5 32)))),
    (0x800000, .force 19 18 (.force 28 20 (.force 60 44 (.fork 3 9 41))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1435040_ae280000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1435040_be200000,
     True.intro⟩

public theorem win_1444009_100100400b000 : Winning 27 0x1444009 0x100100400b000 :=
  nodePacked 37 1 false
    [(0x6, .force 52 7 (.force 60 41 (.force 20 40 (.force 16 28 (.force 17 19 (.force 51 34 (.force 54 57 (.force 53 55 (.fork 21 5 23))))))))),
    (0xbbbabb8bfabb0990, .force 2 1 (.force 6 10 (.force 38 54 (.force 42 62 (.fork 34 46 50))))),
    (0x444404400000660, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))),
    (0x4000040000000000, .force 2 1 (.force 7 52 (.force 34 50 (.force 51 17 (.force 35 19 (.force 33 32 (.fork 41 45 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1448009_1007000001080 : Winning 27 0x1448009 0x1007000001080 :=
  nodePacked 39 1 false
    [(0xeff6cd05b8bb6f76, .force 60 41 (.fork 30 26 45)),
    (0x1000320a46000000, .force 51 27 (.force 2 1 (.fork 34 17 50)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_240301009_1001222000008002,
     True.intro⟩

public theorem win_1448009_100b000001080 : Winning 27 0x1448009 0x100b000001080 :=
  nodePacked 38 1 false
    [(0xef7edd0fba3b6f76, .force 30 26 (.fork 60 41 45)),
    (0x1000220044000000, .force 2 1 (.force 42 62 (.fork 34 46 50)))]
    [23, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2008221009_800d000108010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2008221009_1800d000008010,
     True.intro⟩

public theorem win_1481009_800000e808000 : Winning 27 0x1481009 0x800000e808000 :=
  nodePacked 39 1 false
    [(0xfff6ff6cf0306ff6, .force 48 36 (.force 18 33 (.fork 16 17 32))),
    (0x1300070000, .force 8 4 (.force 40 56 (.fork 60 20 41)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_240219001_1001000004460008,
     True.intro⟩

public theorem win_1481009_800800e800000 : Winning 27 0x1481009 0x800800e800000 :=
  nodePacked 15 1 false
    [(0xff76ff0cf0306f76, .force 48 36 (.force 18 33 (.fork 16 17 32))),
    (0x81007300070000, .force 7 11 (.force 6 9 (.fork 4 5 8)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1489009_800800e800080,
     True.intro⟩

public theorem win_1489008_1000000810110001 : Winning 27 0x1489008 0x1000000810110001 :=
  nodePacked 40 1 false
    [(0xefeefe05aaa26fe6, .force 48 36 (.force 26 37 (.fork 18 30 33))),
    (0x1000f244040010, .force 13 14 (.force 9 6 (.force 5 1 (.force 11 7 (.fork 8 10 56)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_284029001_98000000d0008,
     True.intro⟩

end TicTacToe.Qubic
