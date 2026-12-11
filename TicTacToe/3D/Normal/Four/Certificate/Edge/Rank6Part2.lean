module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2080b8_4002001841 : Winning 27 0x2080b8 0x4002001841 :=
  nodePacked 51 1 false
    [(0x7f37773760176706, .force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63)))),
    (0x8000888889880000, .force 37 53 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))),
    (0x80000014000000, .force 37 53 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 22 20 52)))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20622000a_b022020008000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20622000a_7022020008000,
     True.intro⟩

public theorem win_2080b8_20000002001841 : Winning 27 0x2080b8 0x20000002001841 :=
  nodePacked 39 1 false
    [(0xff57ff3ffd5f6706, .fork 55 23 38),
    (0x8000000800000, .force 38 55 (.force 37 36 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))),
    (0x4000000000, .force 51 27 (.force 35 19 (.force 43 47 (.fork 23 55 63)))),
    (0x80000000000000, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 22 20 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080b8_8000000020001841 : Winning 27 0x2080b8 0x8000000020001841 :=
  nodePacked 46 1 false
    [(0x4ece9ddd9b9b4706, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60))))),
    (0x3100220244442000, .force 38 55 (.force 42 34 (.force 37 53 (.force 39 36 (.force 51 27 (.force 35 19 (.fork 47 32 43))))))),
    (0x1000000000000, .force 55 38 (.force 23 39 (.force 22 20 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 52 53))))))),
    (0x10000000000000, .force 55 38 (.force 23 39 (.force 22 20 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 53))))))),
    (0x20000000000000, .force 55 38 (.force 23 39 (.force 22 20 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204001d01_1040000048218,
     True.intro⟩

public theorem win_2080b8_8000400000001841 : Winning 27 0x2080b8 0x8000400000001841 :=
  nodePacked 29 1 false
    [(0x6b0ebe1fdf0f6706, .force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))),
    (0x10d001c000d00000, .force 25 17 (.force 37 53 (.force 13 49 (.force 1 9 (.fork 61 41 45))))),
    (0x421000000000000, .force 25 17 (.force 55 38 (.force 23 39 (.force 22 20 (.force 28 19 (.force 30 31 (.fork 60 41 45)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_50d044_1000014000002409,
     True.intro⟩

public theorem win_20810d_40000441802 : Winning 27 0x20810d 0x40000441802 :=
  nodePacked 26 4 false
    [(0xfffefbde7b9a66f0, .force 16 31 (.fork 48 32 37)),
    (0x180010000, .force 5 10 (.fork 37 48 53))]
    [37, 48] (by decide +kernel)
    ⟨moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10421810d_1042080441802)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240180b_8020000228104,
     True.intro⟩

public theorem win_208449_40040040b0 : Winning 27 0x208449 0x40040040b0 :=
  nodePacked 50 1 false
    [(0x400006, .force 9 12 (.force 11 8 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xffbf0bffb8f3b00, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x70000b0000100000, .force 2 1 (.force 34 18 (.force 17 51 (.force 63 42 (.force 29 25 (.fork 12 9 46)))))),
    (0x40000000000, .force 1 2 (.force 9 12 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 51 34 48))))))),
    (0x8000000000000000, .force 1 2 (.force 9 12 (.force 11 8 (.force 41 61 (.force 60 22 (.force 57 25 (.force 51 54 (.force 17 34 (.fork 49 33 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208449_40040000040b0 : Winning 27 0x208449 0x40040000040b0 :=
  nodePacked 26 1 false
    [(0x7bfbfbbffbdf3b06, .fork 42 58 63),
    (0x8400040000000000, .force 16 31 (.fork 48 32 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_208489_4002001830 : Winning 27 0x208489 0x4002001830 :=
  nodePacked 51 1 false
    [(0x7777f33ff05f6346, .force 39 27 (.force 23 55 (.fork 63 42 43))),
    (0x88800c800d800000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208489_8004000001830 : Winning 27 0x208489 0x8004000001830 :=
  nodePacked 25 1 false
    [(0x7356bb9e59de6346, .force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))),
    (0xca14021a4010000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x40000000000, .force 1 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 16 32 (.fork 26 31 37)))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 57 9 (.force 60 22 (.force 45 30 (.force 33 37 (.fork 17 29 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208a09_8000200000000e2 : Winning 27 0x208a09 0x8000200000000e2 :=
  nodePacked 4 2 false
    [(0xf7fffdffffdf6004, .fork 8 10 12),
    (0x400, .force 38 55 (.force 12 8 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x1000, .force 10 8 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a19_8000200000001e2,
     True.intro⟩

public theorem win_208a09_8000200000001a2 : Winning 27 0x208a09 0x8000200000001a2 :=
  nodePacked 25 2 false
    [(0xf7f7fdbbdddd6404, .force 17 29 (.force 51 34 (.fork 12 6 38))),
    (0x10, .force 6 12 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43)))))),
    (0x8004420021000, .force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_60b028_20000020000044c2,
     True.intro⟩

public theorem win_20900d_24004004012 : Winning 27 0x20900d 0x24004004012 :=
  nodePacked 50 5 false
    [(0x7af3a0b3999923e0, .force 63 42 (.force 34 18 (.force 17 51 (.fork 29 25 46)))),
    (0x500440000000400, .force 11 7 (.force 34 18 (.force 51 17 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))),
    (0x8090422060000, .force 5 10 (.force 42 63 (.force 22 62 (.force 37 53 (.fork 7 11 52))))),
    (0x8000000040400000, .force 18 34 (.force 6 9 (.force 5 10 (.force 48 33 (.force 49 51 (.force 37 53 (.force 25 13 (.force 17 29 (.fork 16 19 32)))))))))]
    [11, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206621000_8001000021840008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206621000_8021000021040008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206621000_8401000021040008,
     True.intro⟩

public theorem win_20900d_24800004012 : Winning 27 0x20900d 0x24800004012 :=
  nodePacked 44 5 false
    [(0x7ffb00b75bdf2fe0, .force 63 42 (.force 46 29 (.fork 47 31 45))),
    (0x8000ed00a0000000, .force 5 10 (.force 7 11 (.force 37 53 (.force 60 28 (.force 52 22 (.fork 48 26 56))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409809_842002000184,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100409809_800842000000184,
     True.intro⟩

public theorem win_20900d_124000004012 : Winning 27 0x20900d 0x124000004012 :=
  nodePacked 35 5 false
    [(0xfff2eca0fbd02fe0, .force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))),
    (0x90117000f0000, .force 7 11 (.force 5 10 (.force 42 63 (.force 22 62 (.fork 37 52 53)))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040900b_842002002084,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10040900b_2842000002084,
     True.intro⟩

public theorem win_20900d_4024000004012 : Winning 27 0x20900d 0x4024000004012 :=
  nodePacked 26 5 false
    [(0x7ffb69b77bde2fe0, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 5 10 (.fork 37 48 53))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240900b_2042100002084,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240900b_2842000002084,
     True.intro⟩

public theorem win_20901c_d000040000400001 : Winning 27 0x20901c 0xd000040000400001 :=
  nodePacked 61 1 false
    [(0xffffaffff8f09a2, .force 14 13 (.fork 6 9 10)),
    (0x6640, .force 41 1 (.force 38 55 (.force 51 25 (.fork 35 19 44))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_246a00008_1000222000408080,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_246a00008_1010222000408000,
     True.intro⟩

public theorem win_20901c_e000040000400001 : Winning 27 0x20901c 0xe000040000400001 :=
  nodePacked 60 1 false
    [(0xffffbffff9f6502, .force 7 11 (.fork 6 5 9)),
    (0xae0, .force 44 28 (.force 38 55 (.force 35 41 (.fork 51 19 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209029_8021000000000640 : Winning 27 0x209029 0x8021000000000640 :=
  nodePacked 58 1 false
    [(0x400002, .force 11 7 (.force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 51 25 (.force 41 56 (.fork 35 19 44)))))))),
    (0x2000010, .force 14 13 (.force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 60 22 (.force 38 50 (.fork 44 28 35)))))))),
    (0x100, .force 11 7 (.force 14 13 (.force 1 2 (.force 41 61 (.force 26 56 (.force 31 16 (.force 60 22 (.force 28 44 (.fork 30 29 45))))))))),
    (0x4, .force 14 13 (.force 11 7 (.force 4 8 (.force 38 55 (.force 26 50 (.force 31 16 (.force 51 25 (.force 19 35 (.fork 27 23 39))))))))),
    (0x5006a827ac072000, .force 11 7 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 1 2 61))))))),
    (0x918419041900080, .force 14 13 (.force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 4 8 55))))))),
    (0x800, .force 8 4 (.force 14 13 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 24 (.force 42 43 (.fork 59 25 57))))))))),
    (0x4000, .force 2 1 (.force 11 7 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 42 46 (.fork 62 22 54))))))))),
    (0x2200060800080000, .force 11 7 (.force 14 13 (.force 2 1 (.force 4 8 (.force 38 55 (.force 50 26 (.force 34 18 (.fork 51 17 25)))))))),
    (0xc0104010000000, .force 14 13 (.force 11 7 (.force 8 4 (.force 1 2 (.force 41 61 (.force 56 26 (.force 40 24 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209049_c000004004210 : Winning 27 0x209049 0xc000004004210 :=
  nodePacked 38 1 false
    [(0x3040020400440006, .force 5 10 (.force 11 7 (.force 37 53 (.force 36 39 (.force 42 63 (.force 32 47 (.fork 48 16 24))))))),
    (0xcfb0fdbbfb9b2da0, .force 1 2 (.force 41 61 (.fork 22 54 60)))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000409029_b000002002480,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000409029_7000002002480,
     True.intro⟩

public theorem win_209083_42000400034 : Winning 27 0x209083 0x42000400034 :=
  nodePacked 62 3 false
    [(0xffd10dcbd9f0f48, .force 14 13 (.force 61 41 (.force 60 63 (.fork 30 45 46)))),
    (0x2000, .force 3 11 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 46 (.force 23 43 (.force 55 39 (.fork 51 38 59))))))))),
    (0x4000, .force 11 3 (.force 61 41 (.force 60 63 (.force 45 30 (.force 29 13 (.force 17 25 (.force 49 33 (.force 51 34 (.fork 57 53 54))))))))),
    (0x2400002000000, .force 61 41 (.force 60 63 (.force 45 30 (.fork 13 14 29)))),
    (0x9000090240000000, .force 3 11 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x2000220000000000, .force 14 13 (.force 46 30 (.force 29 63 (.force 25 17 (.force 38 51 (.force 26 50 (.force 24 27 (.force 16 31 (.fork 48 32 36)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_246a08000_8401000088040008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_246a08000_8021000088040008,
     True.intro⟩

public theorem win_209083_42000400038 : Winning 27 0x209083 0x42000400038 :=
  nodePacked 60 2 false
    [(0x8fff50de9f9f0f40, .force 13 14 (.force 61 41 (.fork 45 29 30))),
    (0x200060006000, .force 28 44 (.force 41 61 (.force 20 40 (.force 16 24 (.force 26 31 (.force 56 11 (.fork 48 32 52))))))),
    (0x2000010000000000, .force 28 44 (.force 30 45 (.force 29 31 (.force 46 63 (.fork 14 13 62))))),
    (0xa0000000000, .force 13 14 (.force 45 30 (.force 29 61 (.force 44 28 (.fork 46 47 63)))))]
    [2, 32, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200a640008_1008000044888000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200a640008_1048000004888000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200a640008_1208000004888000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200a640008_1008200004888000,
     True.intro⟩

public theorem win_209083_42000400830 : Winning 27 0x209083 0x42000400830 :=
  nodePacked 47 2 false
    [(0x2ffd0bdf0d9f0748, .force 14 13 (.force 63 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))),
    (0x2000002006000, .force 63 31 (.force 46 29 (.force 45 44 (.force 61 41 (.fork 60 30 62))))),
    (0x1000200050000000, .force 14 13 (.force 63 31 (.force 29 46 (.force 25 17 (.force 41 61 (.force 9 57 (.fork 3 2 6))))))),
    (0x8000000080000000, .force 13 14 (.force 61 41 (.force 45 29 (.force 44 46 (.fork 60 28 30))))),
    (0x500000000000, .force 13 14 (.force 63 31 (.force 61 41 (.force 45 29 (.fork 60 30 62))))),
    (0x4000000000000000, .force 2 3 (.force 13 14 (.force 41 61 (.force 63 31 (.force 46 29 (.force 44 45 (.force 28 60 (.force 35 38 (.force 39 43 (.force 55 23 (.fork 51 27 59)))))))))))]
    [2, 29] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104009805_42000404482,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104009805_42001404402,
     True.intro⟩

public theorem win_209083_42100400030 : Winning 27 0x209083 0x42100400030 :=
  nodePacked 47 2 false
    [(0x808, .force 13 14 (.force 63 31 (.force 29 46 (.fork 61 41 45)))),
    (0xbfff7bdeff9f6740, .fork 3 2 11),
    (0x4000000000000000, .force 2 3 (.force 14 13 (.force 10 6 (.force 41 61 (.force 63 31 (.force 29 46 (.force 25 17 (.force 9 57 (.force 11 8 (.force 26 56 (.fork 38 50 51)))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104009805_842000404480,
     True.intro⟩

public theorem win_209083_842000400030 : Winning 27 0x209083 0x842000400030 :=
  nodePacked 32 2 false
    [(0x8, .force 14 13 (.force 16 48 (.force 26 31 (.force 38 50 (.force 41 61 (.force 44 35 (.force 40 36 (.fork 60 20 28)))))))),
    (0xbfff7bdeff9f6740, .fork 3 2 11),
    (0x4000000000000800, .force 2 3 (.force 14 13 (.force 16 48 (.force 26 31 (.force 50 38 (.force 34 18 (.force 33 35 (.fork 17 49 51))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100209083_842000400034,
     True.intro⟩

public theorem win_209083_10022000400028 : Winning 27 0x209083 0x10022000400028 :=
  nodePacked 60 2 false
    [(0xfef99df9b9b0f54, .force 45 30 (.force 13 14 (.force 29 61 (.fork 63 42 46)))),
    (0xe000400064046000, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x40000000000, .force 45 30 (.force 13 14 (.force 29 61 (.force 46 63 (.fork 44 28 47)))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200a640008_b008004088000,
     True.intro⟩

public theorem win_209083_10042000400024 : Winning 27 0x209083 0x10042000400024 :=
  nodePacked 62 3 false
    [(0xfef50dc9f9f0b18, .force 13 14 (.force 61 41 (.force 60 63 (.fork 45 29 30)))),
    (0x2000020000000040, .force 3 11 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 14 13 (.fork 46 30 63))))))),
    (0x1000290260006400, .force 41 61 (.force 4 8 (.force 38 55 (.force 25 51 (.force 3 11 (.fork 9 6 57)))))),
    (0x8000000000000000, .force 14 13 (.force 30 46 (.force 11 3 (.force 4 8 (.force 38 55 (.force 26 50 (.fork 41 56 61)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_246a08000_8401080080040008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_246a08000_8021080080040008,
     True.intro⟩

public theorem win_209083_10042100400020 : Winning 27 0x209083 0x10042100400020 :=
  nodePacked 47 2 false
    [(0x808, .force 13 14 (.force 63 31 (.force 29 46 (.fork 61 41 45)))),
    (0xbfef7bdeff9f6750, .fork 3 2 11),
    (0x4000000000000000, .force 2 3 (.force 14 13 (.force 4 8 (.force 31 63 (.force 26 16 (.fork 38 50 55))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104009805_4000842000400480,
     True.intro⟩

public theorem win_209083_10842000400020 : Winning 27 0x209083 0x10842000400020 :=
  nodePacked 32 2 false
    [(0x808, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 16 31 48))))),
    (0xbfef7bdeff9f6750, .fork 3 2 11),
    (0x4000000000000000, .force 2 3 (.force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 16 31 48))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100209083_10842000400024,
     True.intro⟩

public theorem win_209089_2020000b20 : Winning 27 0x209089 0x2020000b20 :=
  nodePacked 10 1 false
    [(0x7000000000500006, .force 13 14 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x7ff70ded50f6050, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8008b0108800000, .force 1 2 (.force 14 13 (.force 42 63 (.force 26 58 (.force 38 50 (.force 34 46 (.fork 51 17 25))))))),
    (0x2000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 42 43)))))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))))),
    (0x8000000000000000, .force 1 2 (.force 13 14 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 55 4 (.force 39 23 (.fork 51 25 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209089_402000000b20 : Winning 27 0x209089 0x402000000b20 :=
  nodePacked 10 1 false
    [(0x3000000000500006, .force 13 14 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x4fffb0dfff8f6050, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x10000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 42 43)))))))),
    (0x20000000000, .force 1 2 (.force 14 13 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 33 18 (.force 49 17 (.fork 50 38 51))))))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))))),
    (0x80000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 42 47)))))))),
    (0x8000000000000000, .force 1 2 (.force 13 14 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 55 4 (.force 39 23 (.fork 51 25 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20908c_6000400822 : Winning 27 0x20908c 0x6000400822 :=
  nodePacked 63 0 false
    [(0xfbb1b0b0b9f0711, .force 13 14 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x4800084004000, .force 23 43 (.force 29 46 (.force 25 17 (.force 42 0 (.force 59 8 (.fork 55 39 51)))))),
    (0x7040640470000000, .force 6 9 (.force 13 14 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))]
    [6, 13, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002e48000_80080000c0180008,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2012e48000_80080000e0180008),
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002e48000_88080000c0100008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002e48000_80880000c0100008,
     True.intro⟩

public theorem win_20908c_6100000822 : Winning 27 0x20908c 0x6100000822 :=
  nodePacked 39 0 false
    [(0x4000000000500201, .force 13 14 (.force 23 55 (.force 27 51 (.force 63 43 (.fork 31 19 47))))),
    (0x3f7f731eff0f4550, .force 23 55 (.force 22 20 (.force 42 62 (.fork 63 0 43)))),
    (0x8000080000002000, .force 9 6 (.force 23 55 (.force 22 20 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 27 31 51)))))))]
    [23, 42, 47, 55] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200801b_122000020304,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200801b_126000000304,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200801b_122800000304,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200801b_2122000000304,
     True.intro⟩

public theorem win_20908c_80004000000851 : Winning 27 0x20908c 0x80004000000851 :=
  nodePacked 22 1 false
    [(0xee6ecd95bb9b6722, .force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52)))),
    (0x101302a44040000, .force 23 20 (.force 43 63 (.force 42 62 (.fork 41 40 60)))),
    (0x1010020000000000, .force 14 13 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209091_6020000128 : Winning 27 0x209091 0x6020000128 :=
  nodePacked 36 1 false
    [(0xefeeee8dceca6e46, .force 20 52 (.force 24 48 (.force 60 40 (.fork 28 16 44)))),
    (0x1010001010000, .force 13 14 (.force 20 52 (.force 23 22 (.force 39 55 (.force 27 51 (.force 63 42 (.fork 31 19 47))))))),
    (0x1010100210140000, .force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209091_80002020000128 : Winning 27 0x209091 0x80002020000128 :=
  nodePacked 48 1 false
    [(0x7f7e7bde5bde6e46, .force 16 32 (.force 31 26 (.fork 63 42 47))),
    (0x10000, .force 13 14 (.force 36 24 (.force 20 52 (.force 23 22 (.force 42 63 (.force 40 60 (.force 41 43 (.force 44 32 (.force 38 35 (.force 51 25 (.fork 34 17 46))))))))))),
    (0x8000840084000000, .force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))),
    (0x100000000, .force 14 13 (.force 36 24 (.force 20 52 (.force 22 23 (.force 40 60 (.force 42 63 (.force 43 41 (.force 62 2 (.force 30 46 (.force 26 18 (.force 16 31 (.force 50 38 (.fork 58 10 54)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209092_2002402220 : Winning 27 0x209092 0x2002402220 :=
  nodePacked 49 0 false
    [(0x101, .force 33 17 (.force 55 38 (.force 39 23 (.force 51 27 (.force 48 50 (.fork 3 11 18)))))),
    (0x200000000000c0c, .force 41 61 (.force 17 33 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 0 8 34)))))),
    (0xfdfdfddfed974040, .force 3 11 (.fork 0 2 8))]
    [19, 28, 41] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_205520001_10000000d1208,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_205520001_10000000d1048,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_205520001_90000000d1008,
     True.intro⟩

public theorem win_209092_2002000402220 : Winning 27 0x209092 0x2002000402220 :=
  nodePacked 25 0 false
    [(0xff75ff9ffd9f4d4d, .fork 38 51 55),
    (0x88004000000000, .force 0 8 (.fork 3 2 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_209148_220000002b0 : Winning 27 0x209148 0x220000002b0 :=
  nodePacked 25 0 false
    [(0x400020020001, .force 38 51 (.force 22 54 (.force 42 59 (.force 2 62 (.fork 14 10 13))))),
    (0x8800040000000002, .force 13 14 (.force 29 17 (.force 45 61 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 30 31 60))))))),
    (0x77ef99dddd9d4c04, .force 29 17 (.force 42 59 (.fork 63 0 46)))]
    [13, 22, 33, 45, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_60920c_60000020e2,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_60920c_6002002062,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_60920c_7000002062,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_60920c_e000002062,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_60920c_2006000002062,
     True.intro⟩

public theorem win_209188_22000000870 : Winning 27 0x209188 0x22000000870 :=
  nodePacked 26 0 false
    [(0x1500022020001, .force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x77fe09dc59dc6606, .force 31 16 (.force 63 47 (.force 29 46 (.force 42 0 (.fork 25 17 59))))),
    (0x800180010000, .force 14 13 (.force 38 50 (.force 25 51 (.force 29 17 (.force 63 46 (.fork 42 0 59)))))),
    (0x8800040000000000, .force 31 16 (.force 14 13 (.force 38 50 (.force 25 51 (.force 29 17 (.force 28 30 (.force 19 22 (.fork 27 23 24))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2408819_222000000780,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2408819_22200000780,
     True.intro⟩

public theorem win_209188_22000400830 : Winning 27 0x209188 0x22000400830 :=
  nodePacked 26 0 false
    [(0x7777505c73166647, .force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x8000840180010000, .force 14 13 (.force 38 50 (.force 25 51 (.force 24 27 (.force 17 29 (.force 40 56 (.force 48 36 (.force 33 18 (.force 6 9 (.force 1 49 (.fork 2 0 10))))))))))),
    (0x888098008880000, .force 13 14 (.force 31 16 (.force 63 47 (.force 29 46 (.force 45 61 (.fork 30 28 60))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2408819_222004000380,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2408819_22204000380,
     True.intro⟩

public theorem win_209188_26000000830 : Winning 27 0x209188 0x26000000830 :=
  nodePacked 39 0 false
    [(0x7e774515f3576647, .force 23 55 (.force 43 63 (.force 51 27 (.fork 35 19 47)))),
    (0x8800000080000, .force 23 55 (.force 63 43 (.force 42 0 (.force 29 46 (.fork 25 17 59))))),
    (0x80000000000, .force 23 55 (.force 27 51 (.force 31 19 (.force 26 16 (.force 25 24 (.force 42 59 (.fork 63 0 47)))))))]
    [23, 26, 27, 33, 35, 44, 45, 55, 56, 63] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200c00b_62000022204,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200c00b_62000402204,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200c00b_62000042204,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200c00b_72000002204,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200c00b_62100002204,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200c00b_862000002204,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200c00b_e2000002204,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200c00b_2062000002204,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200c00b_4000062000002204,
     moveForcesPacked 51 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 35 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5082ea8000_800803c100089))),
     True.intro⟩

public theorem win_209188_822000000830 : Winning 27 0x209188 0x822000000830 :=
  nodePacked 42 0 false
    [(0x1, .force 25 59 (.force 29 17 (.force 46 63 (.fork 38 34 51)))),
    (0x76ff09ddd9dd6646, .force 63 0 (.force 29 46 (.fork 25 17 59))),
    (0x500020020000, .force 63 0 (.force 23 43 (.force 59 25 (.fork 55 39 51)))),
    (0x2000000, .force 13 14 (.force 63 0 (.force 23 43 (.force 22 20 (.force 62 2 (.force 29 46 (.fork 61 45 60))))))),
    (0x800000000000000, .force 13 14 (.force 6 9 (.force 63 0 (.force 46 29 (.force 38 34 (.force 22 54 (.fork 23 20 43))))))),
    (0x8000000000000000, .force 25 59 (.force 17 29 (.force 51 38 (.force 0 34 (.force 2 1 (.force 22 62 (.fork 19 28 35)))))))]
    [26, 33, 45, 56] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2004001189_44100200c10,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2004001189_444100000c10,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2004001189_44500000c10,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2004001189_80044100000c10,
     True.intro⟩

public theorem win_209188_10022000000830 : Winning 27 0x209188 0x10022000000830 :=
  nodePacked 20 0 false
    [(0x800450022020001, .force 23 22 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47))))),
    (0x76ef90ddd10d6646, .force 23 22 (.force 63 43 (.force 29 46 (.force 25 17 (.fork 42 0 59))))),
    (0x8000080008000000, .force 13 14 (.force 6 9 (.force 22 23 (.force 38 54 (.force 25 51 (.force 29 17 (.force 45 61 (.force 60 30 (.fork 28 19 44)))))))))]
    [22, 23, 26, 33, 45, 56] (by decide +kernel)
    ⟨moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22b08c_2006002004822),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22b00c_2006020004022,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22b00c_2006004004022,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22b00c_2007000004022,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22b00c_200e000004022,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22b00c_6006000004022,
     True.intro⟩

public theorem win_209290_2002402022 : Winning 27 0x209290 0x2002402022 :=
  nodePacked 49 0 false
    [(0xfffdffdfed974505, .fork 3 6 11),
    (0x808, .force 0 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x40, .force 8 0 (.fork 11 3 10))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_205580001_1000000071208,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_205580001_1000000071048,
     True.intro⟩

public theorem win_209290_2002000402022 : Winning 27 0x209290 0x2002000402022 :=
  nodePacked 25 0 false
    [(0xfffdffddfd9d4505, .fork 3 6 11),
    (0x200000848, .force 17 29 (.fork 38 51 55))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605025_800040048000d0,
     True.intro⟩

public theorem win_209409_8021002004000020 : Winning 27 0x209409 0x8021002004000020 :=
  nodePacked 58 1 false
    [(0x8ce8ccf8a8f6006, .force 11 7 (.fork 8 4 9)),
    (0x7310731071500990, .force 14 13 (.fork 2 1 6)),
    (0x40, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 44 28 (.force 38 35 (.force 46 34 (.fork 45 30 47))))))))),
    (0x200, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 41 44 (.force 43 40 (.fork 39 27 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940c_d000040000400001 : Winning 27 0x20940c 0xd000040000400001 :=
  nodePacked 61 1 false
    [(0xffffaffff8f0bb2, .fork 14 6 13),
    (0x40, .force 13 14 (.force 1 41 (.force 11 7 (.fork 9 5 8)))),
    (0x6000, .force 9 6 (.fork 11 7 8))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_256200008_1000222000408080,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_256200008_1010222000408000,
     True.intro⟩

public theorem win_20940c_e000040000400001 : Winning 27 0x20940c 0xe000040000400001 :=
  nodePacked 60 1 false
    [(0xffffbffff9f0bb2, .fork 14 6 13),
    (0x40, .force 28 44 (.force 30 45 (.force 29 31 (.force 25 17 (.force 11 7 (.force 9 8 (.force 57 41 (.fork 51 38 54)))))))),
    (0x6000, .force 9 6 (.fork 11 7 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_209428_8420040004000001 : Winning 27 0x209428 0x8420040004000001 :=
  nodePacked 48 1 false
    [(0x8ce88ef88cf6006, .force 11 7 (.fork 9 6 8)),
    (0x7310731073100990, .force 14 13 (.fork 6 9 2)),
    (0x40, .force 24 36 (.force 13 14 (.force 1 9 (.force 61 41 (.force 29 45 (.force 33 18 (.fork 17 25 49))))))),
    (0x200, .force 18 33 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 36 24 (.fork 20 22 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209488_80004000000851 : Winning 27 0x209488 0x80004000000851 :=
  nodePacked 22 1 false
    [(0x7a4af58ffb0f2306, .force 37 52 (.force 53 5 (.force 48 26 (.force 63 58 (.fork 23 20 43))))),
    (0x8434081000904020, .force 60 41 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 28 29 44))))),
    (0x101022004000000, .force 23 20 (.force 63 43 (.force 31 47 (.force 29 46 (.force 25 17 (.fork 19 27 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209809_40840040a0 : Winning 27 0x209809 0x40840040a0 :=
  nodePacked 50 1 false
    [(0x2, .force 4 8 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))),
    (0x400004, .force 6 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 48 33 49))))))))),
    (0xffbf1bf7b0f2510, .force 6 9 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0x70000a0000900040, .force 4 8 (.force 2 1 (.force 34 18 (.force 17 51 (.force 29 25 (.fork 63 42 46)))))),
    (0x40000000200, .force 4 8 (.force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 36 52 (.force 48 24 (.force 49 51 (.fork 33 17 18))))))))),
    (0x8000000000000000, .force 6 9 (.force 4 8 (.force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209811_80000000044001a0 : Winning 27 0x209811 0x80000000044001a0 :=
  nodePacked 60 1 false
    [(0x6feeeeceaa8a664e, .force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))),
    (0x1011101150000, .force 30 45 (.force 28 44 (.force 29 31 (.force 25 17 (.fork 38 51 55))))),
    (0x100010000000, .force 30 45 (.force 14 13 (.force 40 20 (.force 46 62 (.force 38 55 (.force 42 34 (.force 43 41 (.force 27 59 (.fork 51 25 39)))))))))]
    [30, 37, 52] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2003e00008_2000818b000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2003e00008_8020008189000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2003e00008_28008189000,
     True.intro⟩

public theorem win_209811_80000000440001a0 : Winning 27 0x209811 0x80000000440001a0 :=
  nodePacked 60 1 false
    [(0x6feeeeeeaa8a664e, .force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))),
    (0x11011101110000, .force 44 28 (.force 38 55 (.force 41 35 (.force 1 61 (.fork 3 2 22))))),
    (0x100010000000, .force 38 55 (.force 51 25 (.force 54 57 (.force 22 6 (.fork 20 23 40)))))]
    [18, 22] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2003e00008_20008187000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2003e00008_2000818b000,
     True.intro⟩

public theorem win_209811_80000020040001a0 : Winning 27 0x209811 0x80000020040001a0 :=
  nodePacked 20 1 false
    [(0x6eeeeeceea8e664e, .force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))),
    (0x11101110010000, .force 22 23 (.force 60 40 (.force 3 41 (.force 6 9 (.fork 38 54 55))))),
    (0x1400000, .force 52 36 (.force 13 14 (.force 38 55 (.force 60 40 (.force 56 48 (.force 44 28 (.force 41 35 (.force 61 1 (.fork 45 29 30))))))))),
    (0x1100010000000000, .force 23 22 (.force 52 36 (.force 38 55 (.force 51 25 (.force 17 34 (.force 27 39 (.force 19 31 (.force 3 35 (.force 1 2 (.force 18 16 (.fork 33 48 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209841_44400b0 : Winning 27 0x209841 0x44400b0 :=
  nodePacked 30 1 false
    [(0x400040000000002, .force 9 3 (.force 14 13 (.fork 10 2 8))),
    (0x660c, .force 60 45 (.force 28 44 (.force 29 31 (.fork 63 42 46)))),
    (0xfbeffbdfbb9b0100, .force 14 13 (.force 2 10 (.fork 3 1 9)))]
    [37, 52] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1403409_400e004044,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1403409_400000e004044,
     True.intro⟩

public theorem win_209841_440400b0 : Winning 27 0x209841 0x440400b0 :=
  nodePacked 22 1 false
    [(0x300002000000220e, .force 38 54 (.force 42 63 (.force 51 25 (.fork 34 17 46)))),
    (0xcffffdffbb9b4500, .force 3 9 (.force 41 60 (.fork 1 2 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_209841_444000b0 : Winning 27 0x209841 0x444000b0 :=
  nodePacked 18 1 false
    [(0x220a, .force 63 42 (.force 29 46 (.force 17 25 (.force 19 16 (.force 31 47 (.force 27 23 (.fork 51 34 39))))))),
    (0x400040000004404, .force 3 9 (.force 48 33 (.force 16 32 (.force 17 19 (.force 25 29 (.fork 51 34 38)))))),
    (0xfbeffbdfbb9b0100, .force 14 13 (.force 2 10 (.fork 3 1 9)))]
    [37, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249841_20444000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_249841_100000444000b0,
     True.intro⟩

public theorem win_209841_20044000b0 : Winning 27 0x209841 0x20044000b0 :=
  nodePacked 52 1 false
    [(0xefeffddfbb9b0002, .force 9 3 (.force 10 8 (.fork 14 2 13))),
    (0x6004, .force 9 3 (.force 8 10 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x8, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))),
    (0x1000020000000100, .force 14 13 (.force 2 10 (.fork 3 1 9))),
    (0x200, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62)))))),
    (0x400, .force 3 9 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 48 56 (.force 36 24 (.fork 32 16 44)))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_246280001_1000000078088,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_246280001_1000000078808,
     True.intro⟩

public theorem win_209841_100000044000b0 : Winning 27 0x209841 0x100000044000b0 :=
  nodePacked 37 1 false
    [(0xefeffdcfbb8b0002, .force 14 13 (.force 9 3 (.fork 10 2 8))),
    (0x100002000000670c, .force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.force 38 39 (.force 34 46 (.fork 51 17 25)))))))]
    [18, 20, 30, 36] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000208149_804440000000b0,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000208149_8004c0000000b0,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000208149_800444000000b0,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000208149_800440008000b0,
     True.intro⟩

public theorem win_209841_100020040000b0 : Winning 27 0x209841 0x100020040000b0 :=
  nodePacked 22 1 false
    [(0xef6ffc5ffb0f6506, .force 20 23 (.force 60 40 (.fork 3 9 41))),
    (0x1080038000800208, .force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 54))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609128_800040028000d0,
     True.intro⟩

public theorem win_209c08_80000400020000c1 : Winning 27 0x209c08 0x80000400020000c1 :=
  nodePacked 26 1 false
    [(0x6800000000006002, .force 8 9 (.force 41 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))),
    (0x6fff9fff9df0004, .force 13 14 (.force 41 56 (.force 1 61 (.fork 9 5 8)))),
    (0x1100020000000200, .force 16 31 (.force 48 37 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 18 30 33))))))]
    [4, 5, 8] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_240804d_8004004003022,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_240804d_8004004001222,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_240804d_8004004005022,
     True.intro⟩

public theorem win_20a089_2080401820 : Winning 27 0x20a089 0x2080401820 :=
  nodePacked 51 1 false
    [(0x7777f35f771f4756, .force 39 27 (.force 23 55 (.fork 63 42 43))),
    (0x88800c8008800000, .force 17 34 (.force 29 25 (.force 61 45 (.fork 1 2 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a089_8000002000001830 : Winning 27 0x20a089 0x8000002000001830 :=
  nodePacked 29 1 false
    [(0x2000220000000006, .force 17 25 (.force 51 34 (.force 27 39 (.force 19 35 (.force 31 23 (.fork 16 18 26)))))),
    (0x5fffdddfdfdf4740, .force 1 2 (.fork 61 41 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_20b801_10000200000440c : Winning 27 0x20b801 0x10000200000440c :=
  nodePacked 6 1 false
    [(0x7677ba9bfcdd02a2, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x888010003020110, .force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))),
    (0x4400000000, .force 4 8 (.force 5 7 (.force 1 9 (.force 61 41 (.force 63 42 (.fork 29 45 46)))))),
    (0x8000440000000000, .force 4 8 (.force 5 7 (.force 1 9 (.force 38 55 (.force 22 54 (.force 41 61 (.force 44 35 (.force 60 28 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
