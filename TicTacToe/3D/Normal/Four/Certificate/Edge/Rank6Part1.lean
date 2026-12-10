module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_93009_12002012400000 : Winning 27 0x93009 0x12002012400000 :=
  nodePacked 7 1 false
    [(0xffedffdfedb60776, .fork 15 11 14),
    (0xc800, .force 51 35 (.fork 17 18 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_99009_1000006440010 : Winning 27 0x99009 0x1000006440010 :=
  nodePacked 30 1 false
    [(0xeffeceffa0a26fe6, .force 60 45 (.force 20 40 (.fork 28 24 44))),
    (0x1000310010100000, .force 2 1 (.force 10 5 (.fork 6 9 14)))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_6600160_400004d011,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_6600160_400004b011,
     True.intro⟩

public theorem win_99009_1000042440010 : Winning 27 0x99009 0x1000042440010 :=
  nodePacked 26 1 false
    [(0x6666, .force 51 35 (.force 27 39 (.fork 31 21 23))),
    (0xfffeffffb9b20980, .force 2 1 (.force 10 5 (.fork 6 9 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_99009_1000802400014 : Winning 27 0x99009 0x1000802400014 :=
  nodePacked 63 1 false
    [(0x3ffe737779966fe2, .force 31 47 (.fork 21 26 42)),
    (0x4200000, .force 31 47 (.fork 23 27 43)),
    (0x4000888080000000, .force 42 21 (.force 46 29 (.force 17 18 (.fork 34 38 51))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006600440_41040008041008,
     True.intro⟩

public theorem win_b9008_9000002240001 : Winning 27 0xb9008 0x9000002240001 :=
  nodePacked 63 1 false
    [(0x7ff077ff75506ff6, .force 31 47 (.fork 23 27 43)),
    (0x880008800000, .force 14 13 (.force 6 9 (.force 2 10 (.force 46 29 (.force 62 30 (.force 22 42 (.fork 60 41 61)))))))]
    [31, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002600e00_60004008128,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002600e00_e0004008108,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2002600e00_70004008108,
     True.intro⟩

public theorem win_121089_4000e08010 : Winning 27 0x121089 0x4000e08010 :=
  nodePacked 55 1 false
    [(0x400a442404000006, .force 60 40 (.force 28 44 (.force 16 24 (.force 18 19 (.fork 48 32 33))))),
    (0xbf34bb91fb006f20, .force 1 2 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x41000a000d0000, .force 6 9 (.force 2 1 (.force 14 10 (.force 51 34 (.force 63 59 (.force 60 40 (.force 46 29 (.fork 62 30 61))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204620084_100000205000b,
     True.intro⟩

public theorem win_121089_80000000e08010 : Winning 27 0x121089 0x80000000e08010 :=
  nodePacked 38 1 false
    [(0xff77ffbbfd0d6f66, .fork 51 25 34),
    (0x8000402000000, .force 60 40 (.force 28 44 (.force 16 24 (.force 18 19 (.fork 48 32 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188019_4800e00040 : Winning 27 0x188019 0x4800e00040 :=
  nodePacked 54 1 false
    [(0xff0fed17ff076006, .force 10 5 (.force 11 7 (.fork 8 9 12))),
    (0xb000a000001fa0, .force 60 40 (.force 30 45 (.force 51 57 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102640024_802100000001000b,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_102640024_42100000001000b,
     True.intro⟩

public theorem win_188019_40000800e00040 : Winning 27 0x188019 0x40000800e00040 :=
  nodePacked 38 1 false
    [(0xff9fff97ff076006, .force 10 5 (.force 8 12 (.fork 11 7 9))),
    (0x20002000001ea0, .force 52 36 (.force 60 40 (.force 48 56 (.force 18 33 (.fork 16 17 32))))),
    (0x100, .force 36 52 (.force 37 39 (.force 48 26 (.force 18 33 (.fork 16 17 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_189009_8000040000e00004 : Winning 27 0x189009 0x8000040000e00004 :=
  nodePacked 62 1 false
    [(0x3ffffbffff076002, .force 6 9 (.force 7 11 (.fork 4 5 8))),
    (0xff0, .force 14 13 (.force 30 46 (.fork 60 40 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200079_82780 : Winning 27 0x200079 0x82780 :=
  nodePacked 11 1 false
    [(0x3040228020400006, .force 55 38 (.force 63 42 (.force 59 51 (.fork 43 23 27)))),
    (0xcf3fdd3fdf17d000, .force 1 2 (.force 38 55 (.force 41 61 (.fork 22 54 60)))),
    (0x80004000800000, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200079_80000002780 : Winning 27 0x200079 0x80000002780 :=
  nodePacked 11 1 false
    [(0xe000200020000006, .force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))),
    (0xf3fd5bfdf9fd000, .force 1 2 (.force 41 61 (.force 22 60 (.fork 38 54 55)))),
    (0x10c0024000400000, .force 1 2 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200529_d00040002008000 : Winning 27 0x200529 0xd00040002008000 :=
  nodePacked 57 1 false
    [(0xf0fffbfffddf6086, .force 12 4 (.fork 9 6 11)),
    (0x1a50, .force 1 2 (.force 53 37 (.fork 61 41 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200529_e00040002008000 : Winning 27 0x200529 0xe00040002008000 :=
  nodePacked 56 1 false
    [(0xf0fff9fffddf6086, .force 12 4 (.fork 9 6 11)),
    (0x20000001050, .force 9 11 (.fork 1 2 13)),
    (0x800, .force 2 1 (.force 6 14 (.fork 12 4 9)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2160a1000_8000d00410001,
     True.intro⟩

public theorem win_20101d_2000c00182 : Winning 27 0x20101d 0x2000c00182 :=
  nodePacked 52 5 false
    [(0x77653b18dd1dee60, .force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))),
    (0xa008220020000, .force 55 38 (.force 36 20 (.force 48 24 (.force 63 42 (.fork 53 54 58))))),
    (0x8000044002000000, .force 36 20 (.force 48 24 (.force 18 33 (.force 56 60 (.force 34 50 (.force 17 51 (.fork 16 19 32))))))),
    (0x800c00500000000, .force 20 36 (.force 9 6 (.force 40 60 (.force 42 63 (.force 41 43 (.force 25 57 (.fork 38 51 55)))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202e20001_100042014000c,
     True.intro⟩

public theorem win_20101d_10000000c00182 : Winning 27 0x20101d 0x10000000c00182 :=
  nodePacked 37 5 false
    [(0x2000000000e660, .force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))),
    (0xff4fff5fff1f0800, .force 6 9 (.force 10 14 (.fork 5 15 53))),
    (0x8000000000, .force 55 38 (.force 5 53 (.force 6 9 (.fork 10 14 15))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200020101d_90000000c00182,
     True.intro⟩

public theorem win_20101d_80000000c00182 : Winning 27 0x20101d 0x80000000c00182 :=
  nodePacked 39 5 false
    [(0x2000000400e420, .force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 36 37 52)))))))))),
    (0x1800188090040, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 5 53 (.force 15 10 (.fork 13 14 49)))))))),
    (0x200, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 37 36 (.force 5 53 (.force 10 15 (.force 14 6 (.force 50 26 (.force 18 34 (.force 13 49 (.force 33 48 (.fork 45 41 61))))))))))))),
    (0x73467b5e73160800, .force 6 9 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))),
    (0x8c08040000000000, .force 6 9 (.force 10 14 (.force 5 15 (.force 37 53 (.force 36 38 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))))]
    [37, 52] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200b011_2020000224102,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200b011_2002000000224102,
     True.intro⟩

public theorem win_20102b_1000002008444 : Winning 27 0x20102b 0x1000002008444 :=
  nodePacked 14 4 false
    [(0xee90df99df2890, .force 61 41 (.force 63 42 (.force 62 60 (.fork 46 29 30)))),
    (0x800000004000300, .force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc710690060000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28))))),
    (0x3000020000000000, .force 4 8 (.force 9 13 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 32 33 (.fork 37 47 53))))))))),
    (0x40000000000, .force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 7 (.fork 4 8 36)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201839_1002000408700,
     True.intro⟩

public theorem win_20102b_100000200c044 : Winning 27 0x20102b 0x100000200c044 :=
  nodePacked 10 4 false
    [(0x4002b10, .force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xfffeffdff9df0080, .force 8 4 (.fork 9 11 13))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20142b_100200200c044,
     True.intro⟩

public theorem win_20102b_1002002008044 : Winning 27 0x20102b 0x1002002008044 :=
  nodePacked 26 4 false
    [(0x112000000000910, .force 13 9 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xceecfddff9df0080, .force 8 4 (.force 41 61 (.force 11 56 (.fork 9 10 13)))),
    (0x3000020000000200, .force 31 16 (.force 63 42 (.force 29 46 (.force 30 28 (.force 22 18 (.fork 23 20 43))))))]
    [10, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240804d_8004004001222,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240804d_8004004005022,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_240804d_8004004003022,
     True.intro⟩

public theorem win_20104b_2004008224 : Winning 27 0x20104b 0x2004008224 :=
  nodePacked 48 4 false
    [(0xfff4ffd0bb906d90, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0xa000f404f0000, .force 41 61 (.force 24 36 (.force 8 4 (.force 40 56 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20104b_7000000224 : Winning 27 0x20104b 0x7000000224 :=
  nodePacked 39 4 false
    [(0xffff00fff8fed90, .force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))),
    (0x1000010000100000, .force 41 61 (.force 63 42 (.force 23 43 (.force 7 55 (.force 15 11 (.force 27 51 (.fork 31 19 47))))))),
    (0x60000a0000400000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))))),
    (0x40000000000, .force 41 61 (.force 22 60 (.force 23 20 (.force 7 55 (.force 15 11 (.force 27 51 (.force 31 19 (.fork 63 43 47))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202009121_8222000000610,
     True.intro⟩

public theorem win_20104b_e000000224 : Winning 27 0x20104b 0xe000000224 :=
  nodePacked 36 4 false
    [(0xffff10fff0fed90, .force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))),
    (0xf0000e0000d00000, .force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20104b_1002004000224 : Winning 27 0x20104b 0x1002004000224 :=
  nodePacked 15 4 false
    [(0xc0004000000d10, .force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))),
    (0xcf3efd9ffb9f6080, .force 4 8 (.force 38 55 (.force 41 61 (.fork 22 54 60)))),
    (0x3000020000400000, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201099_2000400322 : Winning 27 0x201099 0x2000400322 :=
  nodePacked 13 2 false
    [(0xffffffdfff9f0044, .fork 15 11 14),
    (0x400, .force 11 15 (.force 63 42 (.force 23 43 (.fork 55 38 39)))),
    (0xc000, .force 63 42 (.force 23 43 (.fork 55 38 39)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20308b_2002004074,
     True.intro⟩

public theorem win_2010e1_4000408118 : Winning 27 0x2010e1 0x4000408118 :=
  nodePacked 41 1 false
    [(0x2002000020020002, .force 37 53 (.force 45 33 (.force 42 63 (.force 47 32 (.force 44 46 (.force 60 28 (.fork 40 20 43))))))),
    (0x5ddd99bfdd9d4c04, .force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 63 42 46))))),
    (0x2000200, .force 37 53 (.force 45 33 (.force 61 1 (.force 29 13 (.fork 63 42 46))))),
    (0x200000002000, .force 61 1 (.force 53 37 (.force 57 49 (.force 25 9 (.force 63 42 (.fork 29 17 46)))))),
    (0x8200440000000000, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000404449_40040004009006,
     True.intro⟩

public theorem win_20140b_8021000000000224 : Winning 27 0x20140b 0x8021000000000224 :=
  nodePacked 58 4 false
    [(0x9dcf0fffb8fe9d0, .force 41 61 (.force 60 22 (.force 40 20 (.fork 42 26 43)))),
    (0x72020b0000500000, .force 8 4 (.force 42 26 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x40004000000, .force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201429_1002000008b00 : Winning 27 0x201429 0x1002000008b00 :=
  nodePacked 26 1 false
    [(0x7bfefbdffbdf60d6, .fork 42 58 63),
    (0x8400040000000000, .force 2 1 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201829_200000204c4 : Winning 27 0x201829 0x200000204c4 :=
  nodePacked 14 1 false
    [(0x7fde79defbdc0312, .force 15 13 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x2180210001a000, .force 63 42 (.force 43 23 (.force 59 27 (.force 4 8 (.fork 55 38 51))))),
    (0x8000040004000000, .force 4 8 (.force 13 15 (.force 37 53 (.force 38 55 (.fork 25 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201829_1002000008700 : Winning 27 0x201829 0x1002000008700 :=
  nodePacked 26 1 false
    [(0x2100020000004046, .force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.fork 27 24 59))))),
    (0xdefefddffbdf2090, .force 1 2 (.fork 41 56 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_201829_8000020000000492 : Winning 27 0x201829 0x8000020000000492 :=
  nodePacked 48 2 false
    [(0x7ff6dd90ddd0e344, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 51 34 38))))),
    (0x200f200f0000, .force 24 36 (.force 37 53 (.force 26 15 (.force 25 27 (.force 49 13 (.fork 51 38 50)))))),
    (0x8006002000000, .force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.force 26 31 (.fork 18 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201829_8000020000008092 : Winning 27 0x201829 0x8000020000008092 :=
  nodePacked 48 2 false
    [(0x7ff65d905dd06744, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 51 34 38))))),
    (0x100010000, .force 18 33 (.force 6 9 (.force 37 53 (.force 36 24 (.force 38 39 (.force 22 54 (.force 26 30 (.force 50 14 (.fork 51 25 49))))))))),
    (0x8206e220e0000, .force 16 32 (.force 24 36 (.force 20 28 (.force 9 6 (.force 8 10 (.fork 40 56 60))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200a610001_8040005120400,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200a610001_408040005120000,
     True.intro⟩

public theorem win_201831_8000000000800708 : Winning 27 0x201831 0x8000000000800708 :=
  nodePacked 43 1 false
    [(0x7306f30ff55f60c6, .force 37 53 (.force 38 55 (.force 39 36 (.force 27 59 (.fork 51 15 25))))),
    (0x80804000a008000, .force 37 53 (.force 7 6 (.force 52 22 (.force 36 20 (.fork 38 39 55))))),
    (0x471003000000000, .force 38 55 (.force 51 25 (.force 34 17 (.force 27 59 (.force 42 46 (.force 39 15 (.force 41 40 (.fork 35 44 47)))))))),
    (0x80008000000000, .force 37 53 (.force 7 6 (.force 52 22 (.force 36 20 (.force 48 24 (.force 16 32 (.fork 26 15 31)))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400d402_1004000042228,
     True.intro⟩

public theorem win_201831_8000004000000708 : Winning 27 0x201831 0x8000004000000708 :=
  nodePacked 48 1 false
    [(0x7fdef79e7b5e60c6, .force 37 53 (.force 16 32 (.fork 26 15 31))),
    (0x20002084008000, .force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))),
    (0x100010000, .force 37 53 (.force 36 24 (.force 7 6 (.fork 52 20 22))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_226203000_8002124000020002,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_226203000_8002024800020002,
     True.intro⟩

public theorem win_201831_8000080000000708 : Winning 27 0x201831 0x8000080000000708 :=
  nodePacked 23 1 false
    [(0x7f7ff73fff5fe006, .force 55 38 (.fork 7 6 39)),
    (0x8000c0000000c0, .force 20 22 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201831_8020000000000708 : Winning 27 0x201831 0x8020000000000708 :=
  nodePacked 48 1 false
    [(0x6fcee6eeee4ee0c6, .force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))),
    (0x100010000, .force 7 6 (.force 55 38 (.force 23 39 (.force 36 24 (.fork 20 22 52))))),
    (0x1010111011100000, .force 16 32 (.force 26 31 (.force 15 37 (.force 14 13 (.fork 38 50 55)))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_226203000_2124000024002,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_226203000_2024800024002,
     True.intro⟩

public theorem win_201861_4000408700 : Winning 27 0x201861 0x4000408700 :=
  nodePacked 48 1 false
    [(0x33debb9bf99f609a, .force 63 42 (.fork 53 37 58)),
    (0xcc20442406000004, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 7 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201889_100024000008042 : Winning 27 0x201889 0x100024000008042 :=
  nodePacked 22 2 false
    [(0x7effe1b7ff0f6734, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 19 28 35)))))),
    (0x80000c0000000000, .force 4 8 (.force 20 23 (.fork 52 36 37)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601889_100024800008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601889_100124000008042,
     True.intro⟩

public theorem win_201a09_22002002060 : Winning 27 0x201a09 0x22002002060 :=
  nodePacked 49 1 false
    [(0xfffdddddfddfc006, .fork 8 4 10),
    (0x10, .force 7 15 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.fork 1 2 33))))))),
    (0x480, .force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 43 23 27))))),
    (0x100, .force 42 63 (.force 7 15 (.force 2 1 (.force 22 62 (.force 23 20 (.force 55 39 (.force 38 4 (.force 34 46 (.force 51 17 (.fork 50 18 48))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_20a680001_b000010050008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_20a680001_d000010050008,
     True.intro⟩

public theorem win_201a09_22202000060 : Winning 27 0x201a09 0x22202000060 :=
  nodePacked 45 1 false
    [(0xfffdddddfddfc006, .fork 8 4 10),
    (0x10, .force 7 15 (.force 2 1 (.force 63 42 (.force 46 29 (.force 47 44 (.force 43 23 (.force 59 27 (.force 35 39 (.fork 51 19 55))))))))),
    (0x480, .force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 43 23 27))))),
    (0x100, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.fork 15 7 30))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2020090a1_222000200602,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2020090a1_2000222000200600,
     True.intro⟩

public theorem win_201a09_222002000060 : Winning 27 0x201a09 0x222002000060 :=
  nodePacked 33 1 false
    [(0xfffdddddfddfc006, .fork 8 4 10),
    (0x110, .force 7 15 (.force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))),
    (0x480, .force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 43 23 27)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201a09_222002002060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201a09_2222002000060,
     True.intro⟩

public theorem win_201a09_2022002000060 : Winning 27 0x201a09 0x2022002000060 :=
  nodePacked 13 1 false
    [(0xfffdddddfddf0506, .fork 15 7 14),
    (0x10, .force 7 15 (.force 2 1 (.force 10 8 (.force 42 63 (.force 22 62 (.force 20 23 (.force 26 58 (.force 60 40 (.force 28 44 (.fork 16 24 31)))))))))),
    (0xc080, .force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 43 23 27)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203a09_2022202000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203a09_2222002000060,
     True.intro⟩

public theorem win_203809_100022004008002 : Winning 27 0x203809 0x100022004008002 :=
  nodePacked 48 2 false
    [(0xfefefdddbb9b40a4, .force 33 18 (.force 9 6 (.fork 8 4 10))),
    (0x40440750, .force 63 42 (.force 58 53 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55)))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200a640001_b008004028000,
     True.intro⟩

public theorem win_203809_101020004008002 : Winning 27 0x203809 0x101020004008002 :=
  nodePacked 37 2 false
    [(0xeeeefddffbdf40a4, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 25 49 (.force 17 29 (.fork 51 34 38)))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000203809_111020004008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000203809_1101020004008002,
     True.intro⟩

public theorem win_20801b_2002003024 : Winning 27 0x20801b 0x2002003024 :=
  nodePacked 49 6 false
    [(0xff5c19fcd0f4fc0, .force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))),
    (0xf0003a0030d00000, .force 7 11 (.force 33 17 (.force 48 18 (.force 16 32 (.force 26 31 (.force 50 51 (.fork 38 14 55))))))),
    (0x8040000000000, .force 38 55 (.force 7 11 (.force 33 17 (.force 48 18 (.force 41 61 (.force 35 44 (.fork 32 16 34)))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206320001_1001000020450008,
     True.intro⟩

public theorem win_20801b_6002001024 : Winning 27 0x20801b 0x6002001024 :=
  nodePacked 51 6 false
    [(0x7775f31ff05f4740, .force 39 27 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x888008000d800880, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x40000000000, .force 39 27 (.force 7 11 (.force 23 55 (.force 22 20 (.fork 41 60 61)))))]
    [13, 39, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002e00048_800c000109080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002e00048_800400010b080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002e00048_8004008109080,
     True.intro⟩

public theorem win_20801b_2002000003024 : Winning 27 0x20801b 0x2002000003024 :=
  nodePacked 25 6 false
    [(0xffd70defd0f4fc0, .force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))),
    (0x50008b0100d00000, .force 17 29 (.force 34 51 (.force 38 55 (.fork 42 46 63)))),
    (0xa000040000000000, .force 7 11 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20801b_2002002001024 : Winning 27 0x20801b 0x2002002001024 :=
  nodePacked 13 6 false
    [(0xd7d999f0ddf4dc0, .force 38 55 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62))))),
    (0x3200620070000200, .force 11 7 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51))))),
    (0x40080000000, .force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 55 38 39))))),
    (0xc080000000000000, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60)))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209093_10022000400128,
     True.intro⟩

public theorem win_20801b_8000002020001024 : Winning 27 0x20801b 0x8000002020001024 :=
  nodePacked 46 6 false
    [(0xf6f909bdf8f4f40, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 38 34 55))))),
    (0x1010290000102080, .force 38 55 (.force 34 42 (.force 51 17 (.force 35 19 (.fork 41 44 61))))),
    (0x6000060000400000, .force 7 11 (.force 55 38 (.force 39 23 (.force 51 27 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))),
    (0x80004400000000, .force 11 7 (.force 41 61 (.force 56 26 (.force 60 22 (.force 52 48 (.fork 20 36 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20801b_8000402000001024 : Winning 27 0x20801b 0x8000402000001024 :=
  nodePacked 29 6 false
    [(0x7f75bb1bd55d4740, .force 7 11 (.force 55 38 (.force 39 23 (.force 17 25 (.fork 51 27 34))))),
    (0x2048008802880, .force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 17 25 34))))),
    (0x88004402020000, .force 41 61 (.force 60 22 (.force 20 40 (.force 30 45 (.force 28 31 (.force 16 24 (.force 48 32 (.fork 52 36 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20801d_4000040002400102 : Winning 27 0x20801d 0x4000040002400102 :=
  nodePacked 59 5 false
    [(0x660, .force 11 7 (.force 43 27 (.force 63 23 (.fork 55 38 51)))),
    (0x880, .force 10 5 (.force 14 6 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0xb7fffbffed977000, .force 7 11 (.fork 5 6 10))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_247208000_1001008041208,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_247208000_1001008041048,
     True.intro⟩

public theorem win_20801d_4000040002480002 : Winning 27 0x20801d 0x4000040002480002 :=
  nodePacked 28 5 false
    [(0x20, .force 55 38 (.force 7 11 (.force 23 39 (.force 63 43 (.force 47 31 (.force 59 51 (.force 12 8 (.force 46 29 (.fork 44 45 60))))))))),
    (0x8000000000008c0, .force 8 12 (.force 5 10 (.force 37 53 (.force 26 48 (.force 16 31 (.force 20 24 (.force 36 52 (.fork 38 39 55)))))))),
    (0xb7fffbffed977200, .force 7 11 (.fork 5 6 10)),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289103_800040012400014,
     True.intro⟩

public theorem win_20801d_4000040012400002 : Winning 27 0x20801d 0x4000040012400002 :=
  nodePacked 19 5 false
    [(0x800000000000ce0, .force 8 12 (.force 38 55 (.force 51 35 (.force 17 34 (.force 16 18 (.force 26 31 (.fork 48 32 37))))))),
    (0xb7fffbffed977200, .force 7 11 (.fork 5 6 10))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28801d_4000040012400102,
     True.intro⟩

public theorem win_20804b_2002003024 : Winning 27 0x20804b 0x2002003024 :=
  nodePacked 49 4 false
    [(0xff5909fdd8f4f90, .force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))),
    (0x70006b0020100000, .force 33 17 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0x8000040000400000, .force 17 33 (.force 7 11 (.force 51 34 (.force 50 48 (.force 39 27 (.force 55 23 (.force 38 4 (.force 26 14 (.force 16 31 (.fork 19 18 35))))))))))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_216220001_1001000020450008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_216220001_1020020450008,
     True.intro⟩

public theorem win_20804b_2002000003024 : Winning 27 0x20804b 0x2002000003024 :=
  nodePacked 25 4 false
    [(0x8da5d9dbdd9d4d10, .force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.fork 17 29 34))))),
    (0x2258200420020280, .force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 31 27 47))))),
    (0x5000060000400000, .force 17 29 (.force 51 34 (.force 19 35 (.force 27 39 (.force 26 24 (.fork 16 18 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208069_4002001414 : Winning 27 0x208069 0x4002001414 :=
  nodePacked 51 1 false
    [(0x7bd63b9ed9de6b82, .force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26)))),
    (0x421c02120010000, .force 7 11 (.force 39 27 (.force 23 55 (.fork 63 42 43)))),
    (0x8000040004000000, .force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208069_4002001484 : Winning 27 0x208069 0x4002001484 :=
  nodePacked 51 1 false
    [(0x7bd63b9ed9de6b12, .force 42 63 (.force 37 53 (.force 32 47 (.fork 48 16 26)))),
    (0x421400124010000, .force 19 35 (.force 27 39 (.force 23 31 (.fork 63 42 43)))),
    (0x2000000000, .force 39 27 (.force 35 19 (.force 43 47 (.fork 63 23 42)))),
    (0x8000840000000000, .force 34 17 (.force 37 53 (.force 35 19 (.force 33 32 (.fork 48 18 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208069_7000000414 : Winning 27 0x208069 0x7000000414 :=
  nodePacked 39 1 false
    [(0x7f6ff30fff4f7002, .force 7 11 (.force 23 55 (.fork 63 42 43))),
    (0x80000000000b80, .force 63 42 (.force 47 31 (.fork 43 23 35))),
    (0x80000c0000800000, .force 9 12 (.force 1 13 (.force 41 61 (.force 25 57 (.force 51 27 (.fork 17 29 34))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001229_222020002050,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202001229_2000222000002050,
     True.intro⟩

public theorem win_208069_e000000414 : Winning 27 0x208069 0xe000000414 :=
  nodePacked 36 1 false
    [(0x7bfa7b0e70de2082, .force 12 9 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0x40580018d014900, .force 9 12 (.force 1 13 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))),
    (0x2001200, .force 63 42 (.force 11 7 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47))))))),
    (0x40000000000, .force 9 12 (.force 1 13 (.force 11 7 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 18 30 (.fork 48 32 33))))))))),
    (0x8000000000000000, .force 12 9 (.force 13 14 (.force 11 7 (.force 48 24 (.force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.fork 41 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208069_24800000414 : Winning 27 0x208069 0x24800000414 :=
  nodePacked 44 1 false
    [(0x7bde69977bde7b82, .force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))),
    (0x421802084010000, .force 12 9 (.force 60 28 (.force 20 40 (.force 23 22 (.fork 63 42 43))))),
    (0x8000040000000000, .force 12 9 (.force 37 53 (.force 60 28 (.force 40 20 (.force 36 32 (.fork 48 24 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208069_24800000484 : Winning 27 0x208069 0x24800000484 :=
  nodePacked 44 1 false
    [(0x7bde69977bde7b12, .force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))),
    (0x21000000010000, .force 63 42 (.force 47 31 (.force 46 45 (.fork 12 9 29)))),
    (0x8400842084000000, .force 12 9 (.force 8 4 (.force 60 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208069_124000000414 : Winning 27 0x208069 0x124000000414 :=
  nodePacked 35 1 false
    [(0x3bff21337b1f7b82, .force 63 42 (.force 43 23 (.fork 47 31 39))),
    (0xc000c88080c00000, .force 37 53 (.force 48 26 (.force 32 16 (.fork 33 18 34)))),
    (0x400040404000000, .force 51 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208069_124000000484 : Winning 27 0x208069 0x124000000484 :=
  nodePacked 35 1 false
    [(0x3bff20337b1f7b12, .force 63 42 (.force 47 31 (.fork 43 23 39))),
    (0x4400010404400000, .force 51 19 (.force 39 27 (.force 43 47 (.fork 63 23 42)))),
    (0x8000cc8080800000, .force 37 53 (.force 51 19 (.force 34 17 (.force 32 33 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080b8_2002001841 : Winning 27 0x2080b8 0x2002001841 :=
  nodePacked 23 1 false
    [(0xff75ff1ffd5f4706, .fork 55 38 39),
    (0x8008000000000, .force 38 55 (.force 22 20 (.force 63 43 (.force 47 31 (.force 60 41 (.force 45 30 (.force 46 44 (.force 62 61 (.fork 42 2 34))))))))),
    (0x80000000000000, .force 22 20 (.force 63 43 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45))))))]
    [13, 38, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5010d1_400400c128,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5010d1_6004008128,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5010d1_4004004008128,
     True.intro⟩

end TicTacToe.Qubic
