module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2206220400_a000028008021 : Winning 26 0x2206220400 0xa000028008021 :=
  nodePacked 39 1 false
    [(0xccf0dd5d91dd50de, .force 41 45 (.force 11 56 (.fork 9 8 57))),
    (0x3300220040002b00, .force 38 36 (.force 42 58 (.force 34 46 (.fork 32 35 47))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5006460200_9000041081048,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5006460200_1000841081048,
     True.intro⟩

public theorem win_2206220400_b000020008021 : Winning 26 0x2206220400 0xb000020008021 :=
  nodePacked 50 1 false
    [(0xcce0dd5c91dc50de, .force 41 45 (.force 11 56 (.fork 9 8 57))),
    (0x3310220100002b00, .force 16 31 (.force 19 18 (.force 28 22 (.fork 24 20 27)))),
    (0x8040000000, .force 27 24 (.force 42 58 (.force 59 8 (.force 11 43 (.fork 41 45 56)))))]
    [16, 27] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5806460000_d000041081008,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5806460000_9000041081048,
     True.intro⟩

public theorem win_2206220400_e000020008021 : Winning 26 0x2206220400 0xe000020008021 :=
  nodePacked 48 1 false
    [(0x7ff07f5d01d07bd6, .force 16 31 (.fork 18 3 19)),
    (0x80008000900d0008, .force 41 45 (.force 11 56 (.fork 9 8 57))),
    (0x8040000000, .force 27 24 (.force 18 3 (.fork 16 19 31)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_220ce08000_8021800080140008,
     True.intro⟩

public theorem win_2206300004_100000085000b : Winning 26 0x2206300004 0x100000085000b :=
  nodePacked 32 4 false
    [(0x4ff0d5dcd900dff0, .force 13 49 (.force 45 41 (.fork 29 17 61))),
    (0x3006020020402000, .force 34 35 (.force 42 47 (.force 38 46 (.force 4 55 (.fork 36 39 52))))),
    (0x8200000080000, .force 17 29 (.force 5 53 (.force 42 47 (.force 22 62 (.force 7 52 (.force 6 4 (.fork 10 14 58)))))))]
    [17, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2306300004_100000087000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2306300004_108000085000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2306300004_800100000085000b,
     True.intro⟩

public theorem win_2206300004_108000084000b : Winning 26 0x2206300004 0x108000084000b :=
  nodePacked 63 4 false
    [(0x7ffef7dd6042fff0, .force 16 31 (.fork 24 27 28)),
    (0x99080000, .force 45 41 (.force 13 49 (.fork 29 17 61)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_102a000604200_100100b0c8,
     True.intro⟩

public theorem win_2206300004_800100000084000b : Winning 26 0x2206300004 0x800100000084000b :=
  nodePacked 43 4 false
    [(0x7bdef7dc6042fff0, .force 24 27 (.fork 16 28 31)),
    (0x400000099080000, .force 53 5 (.force 13 49 (.force 45 41 (.fork 29 17 61)))),
    (0x100000000, .force 16 31 (.fork 24 27 28))]
    [16, 53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14406c00002_10080000001a000d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14406c00002_104800000012000d,
     True.intro⟩

public theorem win_2206300400_1000010400028021 : Winning 26 0x2206300400 0x1000010400028021 :=
  nodePacked 51 1 false
    [(0xef67ce09a9cd0bce, .force 38 12 (.force 4 55 (.fork 36 39 52))),
    (0x9010d050007010, .force 45 41 (.force 27 24 (.force 31 16 (.fork 23 19 22))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6204c01400_8401080000040248,
     True.intro⟩

public theorem win_2206300400_1000210000028021 : Winning 26 0x2206300400 0x1000210000028021 :=
  nodePacked 30 1 false
    [(0xeff7ded9b9097bde, .fork 22 18 23),
    (0xc40000, .force 24 27 (.fork 16 28 31))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2246300400_1000210400028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2246300400_1008210000028021,
     True.intro⟩

public theorem win_2206300400_1008010000028021 : Winning 26 0x2206300400 0x1008010000028021 :=
  nodePacked 34 1 false
    [(0xe9b75a50b1cd7bde, .force 42 58 (.fork 32 35 47)),
    (0x40000000, .force 45 41 (.force 42 58 (.fork 32 35 47))),
    (0x400848900000000, .force 27 24 (.force 23 22 (.fork 31 16 19)))]
    [27, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606300400_1008010008028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606300400_1008210000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606300400_1048010000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606300400_1208010000028021,
     True.intro⟩

public theorem win_2206400041_1044000240018 : Winning 26 0x2206400041 0x1044000240018 :=
  nodePacked 55 1 false
    [(0xee6ebb096003ff26, .force 19 28 (.force 7 52 (.force 23 39 (.fork 27 24 31)))),
    (0x80, .force 19 28 (.force 41 45 (.force 11 56 (.force 9 57 (.force 10 8 (.force 5 15 (.fork 13 1 49))))))),
    (0x1100009099980000, .force 49 13 (.force 52 7 (.force 53 54 (.force 41 45 (.fork 57 9 61))))),
    (0x10000000000000, .force 19 28 (.force 49 13 (.force 17 1 (.force 27 24 (.force 23 31 (.force 39 7 (.fork 51 15 34)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014220408_20002488221,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014220408_200020002488021,
     True.intro⟩

public theorem win_2206400041_1044400240008 : Winning 26 0x2206400041 0x1044400240008 :=
  nodePacked 46 1 false
    [(0x2000220000000002, .force 28 19 (.force 24 27 (.force 13 49 (.force 7 52 (.force 4 5 (.force 12 8 (.force 29 63 (.force 14 15 (.fork 30 31 62))))))))),
    (0x100000000000a0, .force 28 19 (.force 24 27 (.force 13 49 (.force 45 41 (.force 44 47 (.force 60 12 (.fork 20 16 40))))))),
    (0xdd409999f99bdd00, .force 13 49 (.force 41 45 (.force 9 57 (.force 5 1 (.fork 7 4 52))))),
    (0x22a000000002200, .force 24 27 (.force 45 41 (.force 44 47 (.force 7 52 (.force 4 5 (.force 12 8 (.fork 28 19 60)))))))]
    [2, 4, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1640c200008_80e8800408000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1640c200008_80e8000408004,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1640c200008_88e8000408000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1640c200008_40080e8000408000,
     True.intro⟩

public theorem win_2206400041_1444000240008 : Winning 26 0x2206400041 0x1444000240008 :=
  nodePacked 34 1 false
    [(0xa000000022002, .force 24 27 (.force 7 52 (.force 4 5 (.force 41 45 (.force 56 11 (.fork 8 12 40)))))),
    (0xff74bb99f999dfa4, .force 49 13 (.fork 17 1 51))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606400041_1444000240018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2606400041_81444000240008,
     True.intro⟩

public theorem win_2206400041_81044000240008 : Winning 26 0x2206400041 0x81044000240008 :=
  nodePacked 4 1 false
    [(0xff6ebb99f99bff06, .fork 7 5 52),
    (0x100000000000a0, .force 8 12 (.force 24 27 (.force 41 45 (.fork 56 11 40))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206400051_81044400240008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206400051_81444000240008,
     True.intro⟩

public theorem win_220c600200_1000001841048 : Winning 26 0x220c600200 0x1000001841048 :=
  nodePacked 36 0 false
    [(0x5bded5cdf21bcd95, .force 5 53 (.force 41 45 (.fork 1 13 61))),
    (0x2420220000002022, .force 52 7 (.force 4 20 (.fork 38 39 55)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_320c600200_1080001841048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_320c600200_8001000001841048,
     True.intro⟩

public theorem win_220c600200_1080000841048 : Winning 26 0x220c600200 0x1080000841048 :=
  nodePacked 63 0 false
    [(0x7dfed5cdf01bedb7, .force 41 45 (.fork 25 24 57)),
    (0x200220002000000, .force 31 16 (.force 47 15 (.fork 42 0 32))),
    (0x1000000000, .force 24 25 (.force 41 45 (.force 5 53 (.fork 1 13 61))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6025400028_8021401000001240,
     True.intro⟩

public theorem win_220c600200_8001000000841048 : Winning 26 0x220c600200 0x8001000000841048 :=
  nodePacked 43 0 false
    [(0x72de95cdd21be5b7, .force 41 45 (.fork 11 56 59)),
    (0x900001000000800, .force 24 25 (.force 41 45 (.force 1 61 (.fork 5 13 53)))),
    (0x400220000000000, .force 53 5 (.force 16 31 (.force 24 25 (.force 20 28 (.force 52 7 (.force 4 36 (.fork 55 38 54)))))))]
    [24, 29, 46, 53] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6025400220_8021401000001048,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6025400220_8001401000801048,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6025400220_8001481000001048,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6025400220_8001401000041048,
     True.intro⟩

public theorem win_2240600201_1000001041058 : Winning 26 0x2240600201 0x1000001041058 :=
  nodePacked 36 1 false
    [(0xa420220000002022, .force 7 52 (.force 23 20 (.fork 39 38 55))),
    (0x5bdeddcdbe9bcd84, .force 5 53 (.force 41 45 (.fork 1 13 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2240600201_1001000041058 : Winning 26 0x2240600201 0x1001000041058 :=
  nodePacked 24 1 false
    [(0x2030220000002002, .force 20 23 (.force 28 16 (.force 29 31 (.fork 25 17 19)))),
    (0xdfceddcd9e8bcd04, .force 41 45 (.force 1 61 (.fork 5 13 53))),
    (0x20, .force 7 52 (.force 20 23 (.force 45 41 (.fork 60 15 40)))),
    (0x20000080, .force 5 53 (.force 41 45 (.fork 1 13 61))),
    (0x100000, .force 52 7 (.force 5 53 (.force 1 13 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2240608200_10000000410e8 : Winning 26 0x2240608200 0x10000000410e8 :=
  nodePacked 4 0 false
    [(0x6e6ef70dbe0b6d07, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x919008c000900000, .force 41 45 (.force 1 61 (.force 25 57 (.fork 49 13 17))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240608210_10000010410e8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240608210_10010000410e8,
     True.intro⟩

public theorem win_2240608200_1000001041068 : Winning 26 0x2240608200 0x1000001041068 :=
  nodePacked 36 0 false
    [(0xeffeddcdbe9b6d07, .fork 45 41 60),
    (0x10, .force 7 52 (.fork 45 41 60)),
    (0x1000220000000000, .force 20 23 (.fork 52 4 7))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_320a208040_1000001043228,
     True.intro⟩

public theorem win_2240608200_10000010410c8 : Winning 26 0x2240608200 0x10000010410c8 :=
  nodePacked 36 0 false
    [(0xeffeddcdbe9b6d07, .fork 45 41 60),
    (0x1000220000000010, .force 5 53 (.force 13 1 (.force 25 49 (.force 28 19 (.fork 29 17 31)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_320a208040_1000001043228,
     True.intro⟩

public theorem win_2240608200_1001000041068 : Winning 26 0x2240608200 0x1001000041068 :=
  nodePacked 24 0 false
    [(0xeffeddcdbe9b6d07, .fork 45 41 60),
    (0x10, .force 7 52 (.force 20 23 (.fork 45 41 60))),
    (0x1000220000000000, .force 20 23 (.force 28 16 (.force 29 31 (.fork 25 17 19))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2241608200_10010000410e8,
     True.intro⟩

public theorem win_2240608200_10010000410c8 : Winning 26 0x2240608200 0x10010000410c8 :=
  nodePacked 24 0 false
    [(0xeffeddcdbe9b6d07, .fork 45 41 60),
    (0x1000220000000010, .force 5 53 (.force 13 1 (.force 25 49 (.force 28 19 (.fork 29 17 31)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2241608200_10010000410e8,
     True.intro⟩

public theorem win_2241600001_1001000041058 : Winning 26 0x2241600001 0x1001000041058 :=
  nodePacked 9 1 false
    [(0x2030220000002002, .force 20 23 (.force 28 16 (.force 29 31 (.fork 25 17 19)))),
    (0xdfceddcd9e8bcd04, .force 41 45 (.force 1 61 (.fork 5 13 53))),
    (0x20, .force 7 52 (.force 20 23 (.force 45 41 (.fork 60 15 40)))),
    (0x20000080, .force 5 53 (.force 41 45 (.fork 1 13 61))),
    (0x100000, .force 52 7 (.force 5 53 (.force 1 13 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2241600001_1001000041218 : Winning 26 0x2241600001 0x1001000041218 :=
  nodePacked 6 1 false
    [(0xf000400000a8a2, .force 20 23 (.force 28 16 (.force 29 31 (.fork 25 17 19)))),
    (0xff0eff8dbe9b4504, .force 52 7 (.force 53 5 (.fork 54 38 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2241608000_10010000410c8 : Winning 26 0x2241608000 0x10010000410c8 :=
  nodePacked 9 0 false
    [(0xeffeddcdbe9b6d07, .fork 45 41 60),
    (0x1000220000000010, .force 5 53 (.force 13 1 (.force 25 49 (.force 28 19 (.fork 29 17 31)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2241608200_10010000410e8,
     True.intro⟩

public theorem win_2241608000_1001000041288 : Winning 26 0x2241608000 0x1001000041288 :=
  nodePacked 6 0 false
    [(0xeffeddcdbe9b6d37, .fork 45 41 60),
    (0x1000220000000000, .force 20 23 (.force 28 16 (.force 29 31 (.fork 25 17 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242600008_10002000000e8080 : Winning 26 0x2242600008 0x10002000000e8080 :=
  nodePacked 16 0 false
    [(0xef7fdf5d08007f77, .force 20 23 (.force 31 26 (.fork 28 24 29))),
    (0x800080b5900000, .force 5 53 (.force 13 49 (.force 1 9 (.force 0 2 (.force 32 48 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242600040_104010041028 : Winning 26 0x2242600040 0x104010041028 :=
  nodePacked 60 0 false
    [(0xefffcd95ad9b6f97, .fork 45 15 41),
    (0x200000008000, .force 17 29 (.fork 49 1 13)),
    (0x800000000, .force 41 45 (.force 1 61 (.fork 17 29 49)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_540c601000_8048002040111,
     True.intro⟩

public theorem win_2242600040_1004001041028 : Winning 26 0x2242600040 0x1004001041028 :=
  nodePacked 36 0 false
    [(0xfffeff8d0c90ef97, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 52 7 (.fork 20 4 23))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242600040_1004001041208 : Winning 26 0x2242600040 0x1004001041208 :=
  nodePacked 36 0 false
    [(0xfffeff8d0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 7 52 (.fork 5 4 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242600040_1005000041028 : Winning 26 0x2242600040 0x1005000041028 :=
  nodePacked 24 0 false
    [(0x7ffef78dac02ef97, .force 20 23 (.fork 28 16 19)),
    (0x8000080010990000, .force 49 13 (.fork 17 1 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242600040_1005000041208 : Winning 26 0x2242600040 0x1005000041208 :=
  nodePacked 24 0 false
    [(0xfffeff8d0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 5 53 (.fork 7 4 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242600040_2004010041028 : Winning 26 0x2242600040 0x2004010041028 :=
  nodePacked 60 0 false
    [(0xeffddd9dad9b6f97, .fork 45 15 41),
    (0x8000, .force 20 23 (.force 0 40 (.force 41 45 (.force 61 1 (.fork 63 42 62))))),
    (0x220000000000, .force 20 23 (.force 0 40 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242600040_1000004010041028 : Winning 26 0x2242600040 0x1000004010041028 :=
  nodePacked 44 0 false
    [(0x6ffdaf9d8d99cf95, .force 17 29 (.fork 49 1 13)),
    (0x2000020022002, .force 52 7 (.force 20 23 (.force 36 4 (.force 32 40 (.force 47 42 (.fork 45 41 46)))))),
    (0x8000400000000000, .force 49 13 (.fork 17 1 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242600200_1004001041048 : Winning 26 0x2242600200 0x1004001041048 :=
  nodePacked 36 0 false
    [(0xfdfedd8dbc9bedb7, .fork 41 45 57),
    (0x200220000000000, .force 29 17 (.fork 28 19 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242600200_1005000041048 : Winning 26 0x2242600200 0x1005000041048 :=
  nodePacked 24 0 false
    [(0xfdfedd8dbc9bedb7, .fork 41 45 57),
    (0x200220000000000, .force 29 17 (.fork 28 19 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2242601000_1011004010040008 : Winning 26 0x2242601000 0x1011004010040008 :=
  nodePacked 56 0 false
    [(0xeeecff9d8d99cff5, .force 17 29 (.fork 49 1 13)),
    (0x2000020022002, .force 20 23 (.force 41 45 (.force 9 57 (.force 11 26 (.force 8 10 (.force 0 4 (.fork 42 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2243600000_1005000041048 : Winning 26 0x2243600000 0x1005000041048 :=
  nodePacked 9 0 false
    [(0xfdfedd8dbc9bedb7, .fork 41 45 57),
    (0x200220000000000, .force 29 17 (.fork 28 19 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2243600000_1005000041208 : Winning 26 0x2243600000 0x1005000041208 :=
  nodePacked 6 0 false
    [(0xfffeff8d0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 5 53 (.fork 7 4 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_2244600040_1008001041028 : Winning 26 0x2244600040 0x1008001041028 :=
  nodePacked 36 0 false
    [(0x7f6ef74dba0bef07, .force 20 23 (.fork 52 4 7)),
    (0x8090080000900090, .force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2244600040_1009000041028 : Winning 26 0x2244600040 0x1009000041028 :=
  nodePacked 24 0 false
    [(0xfffeff4d2a0aef97, .force 16 31 (.fork 20 23 28)),
    (0x90910000, .force 25 27 (.force 49 13 (.fork 17 1 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2244600040_81000001041028 : Winning 26 0x2244600040 0x81000001041028 :=
  nodePacked 36 0 false
    [(0xff3eff0dba9bef97, .fork 38 39 54),
    (0x4000c000000000, .force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2244600040_81001000041028 : Winning 26 0x2244600040 0x81001000041028 :=
  nodePacked 24 0 false
    [(0xff7effcd2a0aef97, .force 16 31 (.fork 20 23 28)),
    (0x90910000, .force 25 27 (.force 17 29 (.fork 49 1 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2246200040_1000021041208 : Winning 26 0x2246200040 0x1000021041208 :=
  nodePacked 36 0 false
    [(0x7b5ebf0d98dbed07, .force 5 53 (.force 38 39 (.fork 4 7 55))),
    (0x4a000c0000000b0, .force 49 13 (.force 1 17 (.fork 41 45 61)))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_320c600200_1080001841048,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_320c600200_8001000001841048,
     True.intro⟩

public theorem win_2246200040_1400020041208 : Winning 26 0x2246200040 0x1400020041208 :=
  nodePacked 63 0 false
    [(0x5ffc9dcd98d00db5, .force 49 13 (.force 1 17 (.fork 41 45 61))),
    (0x220000010002, .force 5 53 (.force 4 7 (.force 55 38 (.force 59 51 (.fork 42 0 8))))),
    (0x20020010000ae000, .force 24 27 (.force 42 0 (.force 8 59 (.force 40 56 (.fork 41 43 45)))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26422108000_1208210040020001,
     True.intro⟩

public theorem win_2246200040_8001000020041208 : Winning 26 0x2246200040 0x8001000020041208 :=
  nodePacked 46 0 false
    [(0x5bdc95dd90500db5, .force 24 27 (.force 49 13 (.force 1 17 (.fork 41 45 61)))),
    (0x2200080ba002, .force 14 62 (.force 38 50 (.force 4 55 (.fork 5 7 53)))),
    (0x2402000000004000, .force 53 5 (.force 45 41 (.force 47 44 (.force 42 32 (.force 38 34 (.force 55 4 (.fork 54 22 52)))))))]
    [23, 24, 43, 53] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_12646200000_1208200000128001,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_12646200000_1008200000128021,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_12646200000_1048200000128001,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_12646200000_1008200008128001,
     True.intro⟩

public theorem win_2246200200_1000021041048 : Winning 26 0x2246200200 0x1000021041048 :=
  nodePacked 36 0 false
    [(0x7dfe9dcd98dbedb7, .fork 41 45 57),
    (0x200220000000000, .force 5 53 (.fork 13 1 49))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2246300400_1000210400028021,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2246300400_1008210000028021,
     True.intro⟩

public theorem win_2246200200_1400020041048 : Winning 26 0x2246200200 0x1400020041048 :=
  nodePacked 63 0 false
    [(0x7dfe9dcd98dbedb7, .fork 41 45 57),
    (0x200221000000000, .force 24 27 (.force 5 53 (.fork 13 1 49)))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_504a600001_1048218000108000,
     True.intro⟩

public theorem win_2246200200_8001000020041048 : Winning 26 0x2246200200 0x8001000020041048 :=
  nodePacked 46 0 false
    [(0x79de95cd985bedb7, .fork 41 45 57),
    (0x200221000000000, .force 24 27 (.force 13 49 (.fork 5 1 53))),
    (0x400000000000000, .force 53 5 (.fork 41 45 57))]
    [23, 24, 43, 53] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2646300000_1208210000028001,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2646300000_1008210000028021,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2646300000_1048210000028001,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2646300000_1008210008028001,
     True.intro⟩

public theorem win_2246200400_1000200000128021 : Winning 26 0x2246200400 0x1000200000128021 :=
  nodePacked 40 1 false
    [(0xe2f7da59b0cd7ade, .force 24 27 (.force 42 58 (.fork 8 56 59))),
    (0xd00048009000100, .force 31 16 (.force 28 29 (.fork 22 18 19)))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_320c600200_1080001841048,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_320c600200_8001000001841048,
     True.intro⟩

public theorem win_2246200400_1000200400028021 : Winning 26 0x2246200400 0x1000200400028021 :=
  nodePacked 51 1 false
    [(0x2113004120007202, .force 24 27 (.force 22 18 (.force 20 23 (.fork 28 16 19)))),
    (0xcee0de9899cc09dc, .force 49 13 (.force 50 48 (.fork 38 12 14))),
    (0x4000000010000, .force 18 22 (.force 24 27 (.force 12 38 (.fork 48 3 36))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26423000008_8021401200041000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26423000008_8401401200041000,
     True.intro⟩

public theorem win_2246200400_1000210000028021 : Winning 26 0x2246200400 0x1000210000028021 :=
  nodePacked 20 1 false
    [(0xeff7ded9b9097bde, .fork 22 18 23),
    (0xc40000, .force 24 27 (.fork 16 28 31))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2246300400_1000210400028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2246300400_1008210000028021,
     True.intro⟩

public theorem win_2246200400_1008200000028021 : Winning 26 0x2246200400 0x1008200000028021 :=
  nodePacked 34 1 false
    [(0xe9b75a50b1cd7bde, .force 42 58 (.fork 32 35 47)),
    (0x400848900000000, .force 27 24 (.force 22 18 (.force 19 28 (.fork 23 20 31))))]
    [20, 27, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1008200000128021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1008200008028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1008210000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1048200000028021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2646200400_1208200000028021,
     True.intro⟩

public theorem win_2248600001_1048208000008020 : Winning 26 0x2248600001 0x1048208000008020 :=
  nodePacked 57 1 false
    [(0xedb7df5d33027fde, .force 26 18 (.force 23 20 (.fork 31 16 19))),
    (0x80990000, .force 26 18 (.force 25 24 (.force 49 13 (.fork 17 1 29)))),
    (0x4040000, .force 23 20 (.force 19 31 (.force 25 28 (.force 17 29 (.fork 49 1 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2248600001_1048208000108000 : Winning 26 0x2248600001 0x1048208000108000 :=
  nodePacked 57 1 false
    [(0x6996db5db38b7bd6, .force 53 5 (.force 63 42 (.force 18 26 (.fork 48 3 58)))),
    (0x8421040000000428, .force 26 18 (.force 25 24 (.force 29 17 (.fork 28 19 31)))),
    (0x4040000, .force 53 5 (.force 49 61 (.force 17 1 (.fork 25 13 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2248600001_1208208000008020 : Winning 26 0x2248600001 0x1208208000008020 :=
  nodePacked 54 1 false
    [(0xedb7df5d33027fde, .force 23 20 (.force 26 18 (.fork 31 16 19))),
    (0x849d0000, .force 52 7 (.force 55 53 (.fork 38 4 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2248600001_1208208000108000 : Winning 26 0x2248600001 0x1208208000108000 :=
  nodePacked 54 1 false
    [(0xed07df5db78f7f5e, .force 53 5 (.fork 52 7 55)),
    (0xb00000000000a0, .force 26 18 (.force 31 16 (.force 25 24 (.fork 28 19 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224a200001_1048200000028020 : Winning 26 0x224a200001 0x1048200000028020 :=
  nodePacked 57 1 false
    [(0x20b2020000007202, .force 26 24 (.force 22 18 (.force 23 20 (.fork 19 28 31)))),
    (0xcd05ddddb5dd0ddc, .force 49 13 (.force 61 53 (.fork 41 1 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_224a200001_1208200000028020 : Winning 26 0x224a200001 0x1208200000028020 :=
  nodePacked 54 1 false
    [(0xedb7dfdd00047fde, .force 26 24 (.force 31 16 (.force 19 23 (.fork 28 22 29)))),
    (0x85010000, .force 42 63 (.force 47 32 (.force 59 8 (.force 43 11 (.force 39 35 (.force 38 36 (.force 55 4 (.force 7 23 (.fork 22 6 52))))))))),
    (0x30d80000, .force 26 24 (.force 16 31 (.force 32 48 (.fork 42 47 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2402600440_444000018021 : Winning 26 0x2402600440 0x444000018021 :=
  nodePacked 48 1 false
    [(0xa008008003202, .force 52 7 (.force 60 56 (.force 3 41 (.force 18 33 (.fork 2 14 50))))),
    (0x4000000044004, .force 52 7 (.force 60 56 (.force 3 41 (.force 12 9 (.fork 28 19 44))))),
    (0xfff0bb1bf59a0998, .force 49 13 (.force 50 51 (.fork 2 14 18)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2402600440_444000088021 : Winning 26 0x2402600440 0x444000088021 :=
  nodePacked 41 1 false
    [(0xedffb99bfd976996, .force 9 57 (.fork 3 12 60)),
    (0x1200000000001208, .force 13 49 (.force 45 33 (.fork 29 17 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2402600440_444010008021 : Winning 26 0x2402600440 0x444010008021 :=
  nodePacked 41 1 false
    [(0xedffb99bed9f6996, .force 9 57 (.fork 3 12 60)),
    (0x1200000000001208, .force 13 49 (.force 29 17 (.fork 45 33 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2402601004_8021444020000000 : Winning 26 0x2402601004 0x8021444020000000 :=
  nodePacked 58 0 false
    [(0x7bd0bb9b0990affb, .force 18 50 (.force 19 28 (.force 16 17 (.fork 26 30 31)))),
    (0xe0000d40f4000, .force 52 7 (.force 20 23 (.force 4 36 (.force 0 8 (.force 60 40 (.fork 3 1 41))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
