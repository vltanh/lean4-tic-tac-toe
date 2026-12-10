module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002600c40_40000080ad : Winning 26 0x2002600c40 0x40000080ad :=
  nodePacked 1 4 false
    [(0xddfffd9ffd9f7010, .force 41 61 (.fork 9 8 57)),
    (0x2200020000000300, .force 17 29 (.fork 49 13 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600e00_200001081a8 : Winning 26 0x2002600e00 0x200001081a8 :=
  nodePacked 38 0 false
    [(0x1, .force 17 29 (.force 19 28 (.force 16 18 (.force 6 54 (.force 2 14 (.force 42 62 (.fork 26 31 58))))))),
    (0x45000004004006, .force 17 29 (.force 19 28 (.force 51 12 (.force 13 49 (.force 0 34 (.force 63 42 (.fork 55 4 59))))))),
    (0xffb0fd9ff98f0010, .force 6 54 (.force 49 13 (.force 14 2 (.force 50 26 (.fork 51 12 48))))),
    (0x40, .force 4 55 (.force 17 29 (.force 19 28 (.force 16 18 (.force 51 12 (.force 0 34 (.force 48 32 (.fork 49 13 50)))))))),
    (0xa000000003000, .force 17 29 (.force 19 28 (.force 16 18 (.force 4 55 (.force 6 54 (.force 14 2 (.fork 26 31 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600e00_60004008128 : Winning 26 0x2002600e00 0x60004008128 :=
  nodePacked 63 0 false
    [(0x7767f00ff90f6047, .force 7 52 (.force 23 20 (.force 55 39 (.force 51 59 (.fork 38 4 12))))),
    (0x10, .force 23 20 (.force 13 49 (.force 29 17 (.force 61 45 (.force 12 46 (.force 60 62 (.fork 28 19 44))))))),
    (0x898009000900080, .force 13 49 (.force 29 17 (.force 61 45 (.force 46 12 (.force 62 60 (.force 30 14 (.fork 28 19 31))))))),
    (0x4000001000, .force 7 52 (.force 23 20 (.force 55 39 (.force 19 28 (.force 59 51 (.fork 27 31 43))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14005600108_300060002101001,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14005600108_100060002101201,
     True.intro⟩

public theorem win_2002600e00_70004008108 : Winning 26 0x2002600e00 0x70004008108 :=
  nodePacked 43 0 false
    [(0xfeddf0dff89f50d5, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 19 28 (.force 27 59 (.fork 23 20 31)))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004600700_e000a001801,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14004600700_8000e0002001801,
     True.intro⟩

public theorem win_2002600e00_e0004008108 : Winning 26 0x2002600e00 0xe0004008108 :=
  nodePacked 40 0 false
    [(0x7fddf0dff91f50d5, .force 5 53 (.fork 13 1 49)),
    (0x8002000000002002, .force 23 20 (.force 7 52 (.force 5 53 (.force 4 6 (.fork 55 38 39))))),
    (0x20, .force 13 49 (.force 7 52 (.force 28 19 (.force 29 17 (.force 23 20 (.force 45 61 (.force 39 55 (.force 36 38 (.force 44 32 (.force 12 60 (.fork 46 47 63))))))))))),
    (0x20000000000000, .force 13 49 (.force 5 1 (.force 7 52 (.force 4 6 (.force 28 19 (.force 23 20 (.fork 55 38 39)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2402604440_444024009004,
     True.intro⟩

public theorem win_2002601802_1000020060008088 : Winning 26 0x2002601802 0x1000020060008088 :=
  nodePacked 45 0 false
    [(0xefdddddf0d9f4555, .force 13 49 (.fork 5 9 53)),
    (0x22000000002220, .force 28 19 (.force 20 23 (.force 24 16 (.force 36 48 (.fork 38 39 51))))),
    (0x80000000, .force 28 19 (.force 13 49 (.fork 5 9 53)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5004602081_100200111d000,
     True.intro⟩

public theorem win_2002601802_1000220020008088 : Winning 26 0x2002601802 0x1000220020008088 :=
  nodePacked 30 0 false
    [(0xefdddddf9d9f4555, .force 13 49 (.fork 5 9 53)),
    (0x22000000000220, .force 19 28 (.force 23 20 (.force 27 31 (.fork 26 18 24))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a604018_800c00080b080,
     True.intro⟩

public theorem win_2002601840_401000a089 : Winning 26 0x2002601840 0x401000a089 :=
  nodePacked 10 1 false
    [(0x800000000000022, .force 2 14 (.force 9 8 (.force 41 57 (.force 42 62 (.fork 26 56 58))))),
    (0xb7fffb9fed9f0010, .force 8 9 (.force 42 59 (.fork 2 14 62))),
    (0x300, .force 2 14 (.force 5 53 (.force 42 62 (.force 26 58 (.force 27 24 (.force 43 59 (.fork 41 40 56))))))),
    (0x4000000000004000, .force 8 9 (.force 42 59 (.force 26 58 (.force 56 41 (.fork 24 27 40))))),
    (0x40000000000, .force 9 8 (.force 29 17 (.force 41 57 (.force 26 56 (.force 30 18 (.force 46 63 (.fork 14 2 62)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002601c40_401000a08d,
     True.intro⟩

public theorem win_2002601840_401000a0a8 : Winning 26 0x2002601840 0x401000a0a8 :=
  nodePacked 0 1 false
    [(0x7fffbb9fcd9d4514, .force 29 17 (.fork 63 42 46)),
    (0x400020020000, .force 8 4 (.fork 42 59 63)),
    (0x40000000000, .force 4 8 (.force 20 23 (.force 36 52 (.force 48 24 (.force 32 16 (.fork 40 44 60)))))),
    (0x8000000000000000, .force 8 4 (.force 42 59 (.force 2 62 (.fork 10 9 14))))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002601841_401000a0aa,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002601841_401000a2a8,
     True.intro⟩

public theorem win_2002601840_401002a088 : Winning 26 0x2002601840 0x401002a088 :=
  nodePacked 42 0 false
    [(0x8000000000000011, .force 2 62 (.force 8 59 (.fork 10 9 14))),
    (0x77fffb9fed9d4626, .force 8 59 (.fork 0 4 63)),
    (0x800000000000100, .force 2 62 (.force 10 14 (.force 53 5 (.force 63 0 (.fork 58 26 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002601840_403000a088 : Winning 26 0x2002601840 0x403000a088 :=
  nodePacked 31 0 false
    [(0xdff7df9740064737, .force 23 20 (.force 27 19 (.fork 26 16 24))),
    (0x980000, .force 26 16 (.force 24 27 (.force 56 41 (.force 8 40 (.force 42 59 (.fork 0 4 63)))))),
    (0x1000000, .force 16 26 (.force 23 20 (.force 27 19 (.force 59 43 (.force 42 8 (.force 0 63 (.fork 32 47 48))))))),
    (0x8000808000000, .force 5 53 (.force 26 16 (.force 41 56 (.force 9 57 (.force 8 10 (.force 0 4 (.fork 42 59 63)))))))]
    [16, 26, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082601840_403001a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082601840_403400a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082601840_20403000a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082601840_200000403000a088,
     True.intro⟩

public theorem win_2002601840_441000a088 : Winning 26 0x2002601840 0x441000a088 :=
  nodePacked 42 0 false
    [(0x8008400020020001, .force 2 62 (.force 8 59 (.fork 10 9 14))),
    (0x7ff7bb9bcd9d4736, .force 29 17 (.fork 63 0 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002601840_4401000a088 : Winning 26 0x2002601840 0x4401000a088 :=
  nodePacked 63 0 false
    [(0x7fffbb9bcd9d4737, .fork 29 17 46),
    (0x20020000, .force 53 5 (.force 48 58 (.force 24 36 (.force 26 27 (.force 56 41 (.force 40 8 (.force 60 52 (.fork 20 0 23)))))))),
    (0x400000000, .force 46 29 (.force 53 5 (.force 20 23 (.force 48 58 (.force 36 24 (.force 4 52 (.force 0 8 (.force 40 60 (.fork 32 16 44)))))))))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_280a608001_8040004082488,
     True.intro⟩

public theorem win_2002601840_40401000a088 : Winning 26 0x2002601840 0x40401000a088 :=
  nodePacked 42 0 false
    [(0x8000000000000011, .force 2 62 (.force 8 59 (.fork 10 9 14))),
    (0x77ffbb9fed9f4626, .force 8 59 (.fork 0 4 63)),
    (0x100, .force 0 63 (.force 2 62 (.force 14 10 (.force 17 29 (.force 34 51 (.force 18 50 (.force 26 30 (.force 31 16 (.force 32 47 (.force 41 56 (.fork 33 35 45))))))))))),
    (0x800000000000000, .force 0 63 (.force 8 4 (.force 10 9 (.fork 2 14 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002601a00_1000020060008088 : Winning 26 0x2002601a00 0x1000020060008088 :=
  nodePacked 45 0 false
    [(0xefdddddf0d9f4555, .force 13 49 (.fork 5 1 53)),
    (0x22000000002022, .force 38 51 (.force 4 55 (.fork 8 0 10))),
    (0x80000000, .force 28 19 (.force 13 49 (.fork 5 1 53)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5004602021_100200111d000,
     True.intro⟩

public theorem win_2002601a00_1000220020008088 : Winning 26 0x2002601a00 0x1000220020008088 :=
  nodePacked 30 0 false
    [(0xefdddddf9d9f4555, .force 13 49 (.fork 5 1 53)),
    (0x22000000000022, .force 38 51 (.force 4 55 (.fork 8 0 10)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a604048_800c00080b080,
     True.intro⟩

public theorem win_2002604840_400400a08c : Winning 26 0x2002604840 0x400400a08c :=
  nodePacked 0 1 false
    [(0x77ff739f60061632, .force 19 28 (.force 23 20 (.force 42 63 (.force 59 8 (.fork 27 31 43))))),
    (0x800800099090100, .force 5 53 (.force 20 23 (.force 29 17 (.force 60 40 (.force 63 42 (.force 46 12 (.fork 62 30 61))))))),
    (0x8000080000900000, .force 17 29 (.force 19 28 (.force 16 18 (.force 34 51 (.force 32 48 (.force 33 35 (.force 41 45 (.force 61 1 (.force 9 57 (.force 8 10 (.fork 42 47 59))))))))))),
    (0x40000000000, .force 20 23 (.force 28 19 (.force 24 16 (.force 60 40 (.force 12 44 (.force 4 8 (.fork 36 48 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002604840_200400400808c : Winning 26 0x2002604840 0x200400400808c :=
  nodePacked 1 0 false
    [(0xddddfd9ff99f1511, .force 5 53 (.force 9 13 (.fork 41 57 61))),
    (0x2220, .force 28 19 (.force 29 17 (.force 30 31 (.force 41 61 (.force 45 33 (.force 46 62 (.force 47 44 (.force 42 32 (.fork 63 0 12))))))))),
    (0x2200020000000000, .force 28 19 (.force 29 17 (.force 30 31 (.force 46 62 (.force 63 12 (.force 42 0 (.force 8 59 (.force 9 10 (.fork 5 13 53))))))))),
    (0x20000000000000, .force 19 28 (.force 23 20 (.force 27 31 (.force 29 17 (.force 59 43 (.force 61 41 (.force 13 45 (.force 9 5 (.fork 8 10 42)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608050_8004000021121 : Winning 26 0x2002608050 0x8004000021121 :=
  nodePacked 34 1 false
    [(0xffe7ff8bfd0d6e0e, .force 20 23 (.fork 52 7 36)),
    (0x10001000900080, .force 26 48 (.force 24 27 (.force 18 30 (.force 2 50 (.force 49 13 (.force 10 14 (.fork 42 58 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608050_18004000021101 : Winning 26 0x2002608050 0x18004000021101 :=
  nodePacked 34 1 false
    [(0xffc7ff9bfd9d6e0e, .fork 5 7 53),
    (0x200000000000a0, .force 19 28 (.force 23 20 (.force 31 27 (.fork 26 16 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608060_2000400400008b : Winning 26 0x2002608060 0x2000400400008b :=
  nodePacked 2 4 false
    [(0xfbddfb9ff99f0b10, .force 14 10 (.fork 13 12 49)),
    (0x2000000003400, .force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.fork 47 32 63))))),
    (0x400040000000000, .force 13 49 (.fork 14 10 12))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608064_2000400400408b,
     True.intro⟩

public theorem win_2002608060_2000400400408a : Winning 26 0x2002608060 0x2000400400408a :=
  nodePacked 50 0 false
    [(0xfbd0bb9bd99d1b14, .force 0 10 (.force 17 29 (.force 51 34 (.fork 49 13 48)))),
    (0x40000000400, .force 19 28 (.force 23 20 (.force 27 31 (.force 51 39 (.fork 49 13 48))))),
    (0x40b400420022000, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.fork 0 10 42)))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_26210220008_1200102480003,
     True.intro⟩

public theorem win_2002608060_2400400400008a : Winning 26 0x2002608060 0x2400400400008a :=
  nodePacked 14 0 false
    [(0x1, .force 2 10 (.fork 13 12 49)),
    (0x4, .force 0 10 (.fork 13 12 49)),
    (0xffdbff9ff99f3b10, .fork 10 0 2),
    (0x400, .fork 13 12 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608140_8004000021031 : Winning 26 0x2002608140 0x8004000021031 :=
  nodePacked 34 1 false
    [(0x3376bb9bb99d2a8a, .force 42 59 (.force 2 62 (.force 10 14 (.fork 26 48 58)))),
    (0xcc80440040004404, .force 20 23 (.force 28 19 (.force 16 24 (.fork 26 31 48)))),
    (0x1000004000000, .force 42 59 (.force 2 62 (.force 7 52 (.force 11 3 (.fork 10 9 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608140_18004000021011 : Winning 26 0x2002608140 0x18004000021011 :=
  nodePacked 34 1 false
    [(0xeee0ff9a60046eae, .force 20 23 (.force 26 48 (.force 24 27 (.fork 16 28 31)))),
    (0x1106000199890000, .force 42 59 (.force 2 62 (.force 10 14 (.fork 26 48 58)))),
    (0x4000000, .force 5 53 (.force 13 49 (.force 1 9 (.force 42 59 (.force 32 47 (.force 33 35 (.fork 41 45 61))))))),
    (0x1000000000000, .force 42 59 (.force 2 62 (.force 10 14 (.force 26 58 (.fork 18 30 50)))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402608140_18004000121011,
     True.intro⟩

public theorem win_2002608140_18004000101011 : Winning 26 0x2002608140 0x18004000101011 :=
  nodePacked 36 1 false
    [(0x6fe6ae8f09806eae, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48)))),
    (0x1000b00d0000, .force 42 59 (.force 2 62 (.force 10 14 (.fork 26 48 58)))),
    (0x8001400044000000, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33)))))]
    [17, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2202608204_100202000012000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2202608204_100202040002000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2202608204_100a02000002000b,
     True.intro⟩

public theorem win_2002608a00_10024004007000 : Winning 26 0x2002608a00 0x10024004007000 :=
  nodePacked 50 0 false
    [(0xe0000000000521, .force 23 20 (.force 19 28 (.force 31 27 (.force 63 47 (.fork 3 7 43))))),
    (0xff0bed97f99f00de, .force 5 53 (.fork 10 0 8))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2842605000_1002124014000800,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2842605000_1102124014000000,
     True.intro⟩

public theorem win_2002608a00_14020004007000 : Winning 26 0x2002608a00 0x14020004007000 :=
  nodePacked 38 0 false
    [(0x20000000000531, .force 3 7 (.force 19 28 (.force 51 35 (.fork 39 27 36)))),
    (0xffcbfd9ff99f00ce, .force 10 8 (.fork 5 0 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608a00_100024004007000 : Winning 26 0x2002608a00 0x100024004007000 :=
  nodePacked 50 0 false
    [(0xfeebed97f99f0577, .fork 7 3 52),
    (0x10000000000088, .force 5 53 (.fork 10 0 8))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2842605000_1004124014000800,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2842605000_1104124014000000,
     True.intro⟩

public theorem win_2002608a00_104020004007000 : Winning 26 0x2002608a00 0x104020004007000 :=
  nodePacked 38 0 false
    [(0xfeebfd9ff99f0577, .fork 7 3 52),
    (0x10000000000088, .force 5 53 (.fork 10 0 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618400_408040004080088 : Winning 26 0x2002618400 0x408040004080088 :=
  nodePacked 35 0 false
    [(0x20000000000021, .force 13 49 (.force 12 14 (.force 20 23 (.force 28 24 (.force 60 44 (.force 30 45 (.fork 29 17 31))))))),
    (0xfbd7fbd7f9967b56, .fork 5 0 53)]
    [] (by decide +kernel)
    True.intro

public theorem win_20026200a0_30020020808008 : Winning 26 0x20026200a0 0x30020020808008 :=
  nodePacked 63 0 false
    [(0x1, .force 19 28 (.force 49 13 (.force 18 16 (.force 4 6 (.force 55 38 (.force 59 51 (.force 42 8 (.force 33 1 (.force 2 62 (.force 34 50 (.fork 32 35 47))))))))))),
    (0x7707b09bdd1d7f06, .force 0 42 (.force 51 34 (.force 55 59 (.fork 4 6 38)))),
    (0x50, .force 19 28 (.force 49 13 (.force 33 1 (.force 16 18 (.force 0 42 (.force 51 34 (.fork 48 32 50))))))),
    (0x808094400000000, .force 19 28 (.force 6 4 (.force 42 0 (.force 18 16 (.force 2 62 (.force 10 14 (.fork 26 30 58))))))),
    (0x440000000000, .force 19 28 (.force 49 13 (.force 33 1 (.force 18 16 (.force 4 6 (.force 55 38 (.force 51 59 (.force 50 48 (.fork 34 0 2)))))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2022e00081_10001004128028,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2022e00081_10000004128038,
     True.intro⟩

public theorem win_2002620102_2000020001059 : Winning 26 0x2002620102 0x2000020001059 :=
  nodePacked 9 2 false
    [(0x7fddbfdfdd9dcc84, .fork 5 13 53),
    (0x20000000002020, .force 7 52 (.fork 41 57 61))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620302_2400020001059,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620302_8002000020001059,
     True.intro⟩

public theorem win_2002620102_2000020001219 : Winning 26 0x2002620102 0x2000020001219 :=
  nodePacked 6 2 false
    [(0x7f0dbf9fdd9d6804, .force 53 5 (.force 54 38 (.fork 52 7 55))),
    (0xf00040000084a0, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620142_2400020001219,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620142_8002000020001219,
     True.intro⟩

public theorem win_2002620102_2400020001019 : Winning 26 0x2002620102 0x2400020001019 :=
  nodePacked 63 2 false
    [(0x5ddd9ddfdd9d0c84, .force 5 53 (.force 9 13 (.fork 41 57 61))),
    (0x222022000000e020, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_10260802000a0_8420880000008018,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_10260802000a0_8420800000808018,
     True.intro⟩

public theorem win_2002620102_8002000020001019 : Winning 26 0x2002620102 0x8002000020001019 :=
  nodePacked 46 2 false
    [(0x59dc95dfdd1d0c84, .force 5 53 (.force 9 13 (.fork 41 57 61))),
    (0x26212a000000e020, .force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))]
    [6, 9, 23] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004e00082_108000000010840d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004e00082_108000000010802d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004e00082_108000004010800d,
     True.intro⟩

public theorem win_2002620108_9024820080000 : Winning 26 0x2002620108 0x9024820080000 :=
  nodePacked 44 0 false
    [(0x6800240700012007, .force 5 53 (.force 7 52 (.force 6 4 (.force 11 15 (.fork 9 10 12))))),
    (0x97f4c990dd94def0, .force 49 13 (.force 1 33 (.force 2 0 (.fork 42 59 62))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802701004_1011124010800000,
     True.intro⟩

public theorem win_2002620108_9120820080000 : Winning 26 0x2002620108 0x9120820080000 :=
  nodePacked 38 0 false
    [(0xff00ed97dd95fe07, .force 53 5 (.force 54 6 (.fork 52 7 55))),
    (0xf40000000000f0, .force 49 13 (.force 1 33 (.force 0 2 (.fork 42 59 63))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2106600028_12002000000b880,
     True.intro⟩

public theorem win_2002620108_b020820080000 : Winning 26 0x2002620108 0xb020820080000 :=
  nodePacked 50 0 false
    [(0x8800040000000001, .force 52 7 (.force 53 5 (.force 55 54 (.force 20 23 (.fork 4 36 38))))),
    (0x77f0e197dd05fef6, .force 23 20 (.force 42 59 (.fork 63 0 43))),
    (0x80000900000, .force 42 59 (.force 2 62 (.fork 0 1 63)))]
    [38, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2102601820_2000400400e088,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2102601820_2400400000e088,
     True.intro⟩

public theorem win_2002620201_70020108020 : Winning 26 0x2002620201 0x70020108020 :=
  nodePacked 43 1 false
    [(0x20002000000054da, .force 19 28 (.force 16 18 (.force 51 34 (.force 48 32 (.fork 49 13 50))))),
    (0x2000200002004, .force 7 52 (.force 19 28 (.force 16 18 (.force 31 26 (.force 23 27 (.force 3 63 (.force 12 6 (.fork 51 34 35)))))))),
    (0xdff5d099dd8d0900, .force 49 13 (.force 1 33 (.force 3 2 (.force 12 6 (.fork 51 34 38))))),
    (0x400000000, .force 7 52 (.force 19 28 (.force 16 18 (.force 31 26 (.force 23 27 (.force 3 63 (.force 12 6 (.fork 51 35 38)))))))),
    (0x8004000000000, .force 19 28 (.force 16 18 (.force 31 26 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 23 27 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620201_e0020108020 : Winning 26 0x2002620201 0xe0020108020 :=
  nodePacked 40 1 false
    [(0x20002000000054da, .force 19 28 (.force 16 18 (.force 48 32 (.force 51 34 (.fork 49 13 50))))),
    (0xa004600002004, .force 52 7 (.force 19 28 (.force 16 18 (.force 48 32 (.force 56 60 (.force 24 8 (.fork 26 27 31))))))),
    (0xdff5d099dd8d0900, .force 49 13 (.force 1 33 (.force 3 2 (.force 12 6 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620440_44020088021 : Winning 26 0x2002620440 0x44020088021 :=
  nodePacked 9 1 false
    [(0xedffb99bdd956996, .force 41 57 (.fork 3 12 60)),
    (0x1000000000001008, .force 41 57 (.force 1 61 (.fork 49 13 33))),
    (0x200020000000000, .force 2 14 (.force 11 8 (.force 12 3 (.force 20 23 (.force 52 7 (.force 36 4 (.force 24 48 (.force 16 28 (.fork 26 27 31)))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620640_44420088021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620640_444020088021,
     True.intro⟩

public theorem win_2002620802_20000200080a9 : Winning 26 0x2002620802 0x20000200080a9 :=
  nodePacked 10 2 false
    [(0xddfdfddfdd9d6004, .force 9 8 (.fork 41 57 61)),
    (0x2200020000001300, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620c02_20000200080b9,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620c02_20000200080e9,
     True.intro⟩

public theorem win_2002622004_200002000802b : Winning 26 0x2002622004 0x200002000802b :=
  nodePacked 10 4 false
    [(0xbbfcfbdd09905350, .force 19 28 (.force 16 18 (.force 42 62 (.fork 26 31 58)))),
    (0x44010402d40d0800, .force 7 52 (.force 6 14 (.force 38 54 (.force 39 36 (.fork 23 20 55)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622404_20000200080ab,
     True.intro⟩

public theorem win_2002622004_200002000808b : Winning 26 0x2002622004 0x200002000808b :=
  nodePacked 11 4 false
    [(0xdddcffdd01005750, .force 5 53 (.force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))),
    (0x22210002d09d0000, .force 42 62 (.force 8 59 (.force 10 9 (.force 26 58 (.force 56 41 (.fork 24 27 40)))))),
    (0xc000000, .force 42 62 (.force 8 59 (.force 10 9 (.force 6 14 (.force 38 54 (.force 4 55 (.force 39 36 (.force 46 34 (.force 47 32 (.force 35 43 (.fork 44 41 45)))))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622804_20000200080ab,
     True.intro⟩

public theorem win_2002622004_200022004000b : Winning 26 0x2002622004 0x200022004000b :=
  nodePacked 48 4 false
    [(0xfff0ff0dd8990ff0, .force 15 26 (.force 12 14 (.force 36 24 (.fork 38 39 51)))),
    (0xc00d000005000, .force 23 20 (.force 19 28 (.force 31 27 (.fork 26 15 16)))),
    (0x5008000, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002622004_200082008000b : Winning 26 0x2002622004 0x200082008000b :=
  nodePacked 51 4 false
    [(0xf0000000000cf0, .force 12 38 (.force 15 14 (.force 27 39 (.fork 26 24 48)))),
    (0xff05ff97dd954300, .force 53 5 (.force 52 7 (.force 55 54 (.fork 38 4 12)))),
    (0x4000009000, .force 7 52 (.force 23 20 (.force 55 39 (.force 42 62 (.fork 59 8 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002638000_b000120000021 : Winning 26 0x2002638000 0xb000120000021 :=
  nodePacked 50 1 false
    [(0xfff0ffdecd907fde, .fork 19 18 28),
    (0x100c0000, .force 23 20 (.force 31 26 (.force 63 47 (.force 7 52 (.fork 3 11 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640401_4080400040a0008 : Winning 26 0x2002640401 0x4080400040a0008 :=
  nodePacked 35 1 false
    [(0xfbd7fbd7f9917bd6, .fork 5 15 53),
    (0x20, .force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 60 40 (.force 44 28 (.fork 38 41 55))))))),
    (0x8000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x20000000000000, .force 5 15 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640401_408040004820020 : Winning 26 0x2002640401 0x408040004820020 :=
  nodePacked 3 1 false
    [(0xe9b6d9ddf919fbd6, .force 41 60 (.fork 33 45 48)),
    (0x1241220200000000, .force 7 52 (.force 11 15 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640401_408044404020000 : Winning 26 0x2002640401 0x408044404020000 :=
  nodePacked 46 1 false
    [(0xfbd3bb9bf9993bde, .fork 5 15 53),
    (0x20000000008020, .force 20 23 (.force 60 40 (.force 52 7 (.force 48 56 (.fork 3 33 41)))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1400c600208_82000e0002800100,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1400c600208_8a000e0002800000,
     True.intro⟩

public theorem win_2002640401_408440404020000 : Winning 26 0x2002640401 0x408440404020000 :=
  nodePacked 38 1 false
    [(0xfbd7bb9bf9997bde, .fork 5 15 53),
    (0x20000000008020, .force 7 52 (.force 23 20 (.fork 39 36 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640401_c88040004020000 : Winning 26 0x2002640401 0xc88040004020000 :=
  nodePacked 63 1 false
    [(0x7057fbdff9997bde, .fork 5 15 53),
    (0x20000000008020, .force 23 20 (.force 3 43 (.force 41 60 (.fork 1 2 61))))]
    [56, 57] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_1026000348000_4000001044407000,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_1026000348000_401044407000,
     True.intro⟩

public theorem win_2002640401_8488040004020000 : Winning 26 0x2002640401 0x8488040004020000 :=
  nodePacked 59 1 false
    [(0x7356fbdff9997bde, .fork 5 15 53),
    (0x20, .force 49 13 (.force 20 23 (.force 28 19 (.force 16 24 (.force 48 32 (.force 3 33 (.fork 60 40 41))))))),
    (0x1000000008000, .force 53 5 (.force 49 13 (.force 20 23 (.force 61 57 (.force 60 40 (.fork 41 1 3))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_21806201020_800e008080208,
     True.intro⟩

public theorem win_2002640810_240080a9 : Winning 26 0x2002640810 0x240080a9 :=
  nodePacked 10 1 false
    [(0x7f6ff70fd90b7340, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x8010089000900000, .force 8 9 (.force 42 59 (.force 2 62 (.force 6 14 (.fork 38 54 55))))),
    (0x80004000000000, .force 8 9 (.force 19 28 (.force 59 42 (.force 27 43 (.fork 23 20 31)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002640c10_240080ab,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002640c10_240080ad,
     True.intro⟩

public theorem win_2002640810_240084a8 : Winning 26 0x2002640810 0x240084a8 :=
  nodePacked 0 1 false
    [(0xfb77fb9fd99b6246, .force 12 8 (.fork 38 51 55)),
    (0x1100, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x488004000000000, .force 42 63 (.fork 8 12 59))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002640811_400240084a8,
     True.intro⟩

public theorem win_2002641800_40014008488 : Winning 26 0x2002641800 0x40014008488 :=
  nodePacked 58 0 false
    [(0x8001404400000001, .force 5 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x7bdebb9bc9996356, .force 29 17 (.force 63 46 (.fork 53 5 48))),
    (0x20020000, .force 23 20 (.force 49 13 (.force 51 38 (.force 50 48 (.force 54 62 (.force 57 60 (.fork 53 5 61))))))),
    (0x20000000000000, .force 49 13 (.force 51 38 (.force 50 48 (.force 34 2 (.fork 17 0 29)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1028080005009_8000807100008200,
     True.intro⟩

public theorem win_2002641800_20002400a088 : Winning 26 0x2002641800 0x20002400a088 :=
  nodePacked 61 0 false
    [(0x1, .force 1 41 (.force 19 28 (.force 17 16 (.force 49 33 (.fork 53 5 57))))),
    (0x222020000000672, .force 28 19 (.force 60 44 (.force 20 23 (.force 63 62 (.fork 0 40 42))))),
    (0xcddddddf999b4104, .force 53 5 (.force 57 49 (.fork 41 1 9)))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000408403009_400000704c004,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000408403009_4004007048004,
     True.intro⟩

public theorem win_2002641800_800002400a088 : Winning 26 0x2002641800 0x800002400a088 :=
  nodePacked 27 0 false
    [(0xdff7dfd741034777, .force 23 20 (.fork 19 28 31)),
    (0x90100000, .force 53 5 (.force 59 43 (.force 42 8 (.force 2 62 (.force 34 50 (.force 38 46 (.force 36 39 (.force 48 24 (.fork 63 0 58))))))))),
    (0x800000000, .force 19 28 (.fork 23 20 31))]
    [19, 23, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a641800_800002408a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a641800_800002480a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a641800_820002400a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a641800_200800002400a088,
     True.intro⟩

public theorem win_2002641800_400040014008088 : Winning 26 0x2002641800 0x400040014008088 :=
  nodePacked 10 0 false
    [(0x8800c808080311, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0xfb77fb17e1936066, .force 8 9 (.force 38 51 (.fork 4 0 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002641800_200000002400a088 : Winning 26 0x2002641800 0x200000002400a088 :=
  nodePacked 45 0 false
    [(0xcdb3cd95c9930577, .force 28 19 (.force 60 44 (.force 51 38 (.force 57 54 (.fork 41 9 33))))),
    (0x200020200000200, .force 28 19 (.force 20 23 (.force 24 16 (.force 36 48 (.fork 38 39 51))))),
    (0x104c104810084000, .force 41 33 (.force 9 57 (.force 8 10 (.force 0 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002642800_2002000024008088 : Winning 26 0x2002642800 0x2002000024008088 :=
  nodePacked 42 0 false
    [(0xd5ddfbdfd99b5055, .force 8 59 (.force 9 10 (.fork 5 1 53))),
    (0x200000000000002, .force 53 5 (.force 59 8 (.force 27 43 (.force 23 20 (.fork 19 28 31))))),
    (0x800000000000720, .force 19 28 (.force 16 17 (.force 32 47 (.fork 0 48 63))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004624100_4044000042001011,
     True.intro⟩

public theorem win_2002648001_18040004020408 : Winning 26 0x2002648001 0x18040004020408 :=
  nodePacked 58 1 false
    [(0x7bc67bcf60007bc6, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.fork 53 5 48))))),
    (0x20801089010030, .force 13 49 (.force 20 23 (.force 12 14 (.force 60 40 (.fork 28 19 44))))),
    (0x8000000010900000, .force 5 53 (.force 13 49 (.force 12 14 (.force 4 8 (.force 6 7 (.fork 38 54 55)))))),
    (0x1000000000000, .force 49 13 (.force 53 5 (.force 57 61 (.force 20 23 (.force 60 40 (.force 45 30 (.fork 41 9 33)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_1026008221000_8000020700000b,
     True.intro⟩

public theorem win_2002648001_180400040a0008 : Winning 26 0x2002648001 0x180400040a0008 :=
  nodePacked 35 1 false
    [(0xfbc7fbd7f9917bd6, .fork 5 10 53),
    (0x20000000000020, .force 13 49 (.force 20 23 (.force 60 40 (.force 45 30 (.force 61 29 (.fork 41 1 33)))))),
    (0x400000000000000, .force 10 5 (.force 13 49 (.force 20 23 (.force 60 40 (.force 45 30 (.force 61 29 (.fork 41 1 33)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802648001_180400040a0408,
     True.intro⟩

end TicTacToe.Qubic
