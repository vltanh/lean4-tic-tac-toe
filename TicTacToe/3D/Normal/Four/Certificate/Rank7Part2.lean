module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_781048_1000002810800201 : Winning 26 0x781048 0x1000002810800201 :=
  nodePacked 48 1 false
    [(0xef2eff87ee07eda6, .force 36 24 (.force 4 52 (.fork 38 54 55))),
    (0xd0005001000010, .force 18 33 (.force 26 30 (.fork 16 17 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_7c1008_1000007010800001 : Winning 26 0x7c1008 0x1000007010800001 :=
  nodePacked 39 1 false
    [(0xeff7ff0b2b00eff6, .force 16 17 (.fork 26 30 31)),
    (0xc4030000, .force 6 9 (.force 48 33 (.force 51 35 (.force 15 27 (.force 14 13 (.force 2 10 (.fork 50 34 49))))))),
    (0x8000400000000, .force 26 30 (.fork 16 17 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_7c1008_100000e010800001 : Winning 26 0x7c1008 0x100000e010800001 :=
  nodePacked 36 1 false
    [(0xef7eff0dee03ef76, .fork 48 24 33),
    (0x1000201000000, .force 16 17 (.fork 26 30 31))]
    [7, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_213221008_8222020082001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_213221008_2008222020080001,
     True.intro⟩

public theorem win_7c1008_1008002010820001 : Winning 26 0x7c1008 0x1008002010820001 :=
  nodePacked 34 1 false
    [(0xedb3df9b0b012db2, .force 6 9 (.force 26 30 (.force 50 2 (.fork 38 14 54)))),
    (0x40000e400c004, .force 6 9 (.force 48 33 (.force 36 24 (.force 4 52 (.fork 38 54 55))))),
    (0x240, .force 2 50 (.force 42 62 (.force 48 33 (.force 36 24 (.force 4 52 (.fork 38 46 55)))))),
    (0x204000000000, .force 2 50 (.force 6 9 (.force 14 10 (.force 30 26 (.fork 62 42 46)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200e38001_8021004080140008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200e38001_8401004080140008,
     True.intro⟩

public theorem win_7c1008_1048002010800001 : Winning 26 0x7c1008 0x1048002010800001 :=
  nodePacked 57 1 false
    [(0xedb7dfdb0b006ff6, .force 26 30 (.fork 16 17 31)),
    (0x2004e4008000, .force 17 16 (.force 9 6 (.force 41 25 (.force 1 61 (.fork 33 48 49))))),
    (0x10000, .force 26 30 (.force 9 6 (.force 25 41 (.force 24 27 (.fork 48 33 36)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_10420bc00_1000842002004120,
     True.intro⟩

public theorem win_7c1008_1208002010800001 : Winning 26 0x7c1008 0x1208002010800001 :=
  nodePacked 54 1 false
    [(0xedb7ff9bef01edb6, .fork 6 9 38),
    (0x4000000240, .force 26 30 (.fork 16 17 31)),
    (0x400000000, .force 17 16 (.fork 6 9 38))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10420003d_8842000400482,
     True.intro⟩

public theorem win_108b009_2012404090 : Winning 26 0x108b009 0x2012404090 :=
  nodePacked 52 1 false
    [(0x426, .force 6 9 (.force 48 36 (.force 18 33 (.fork 16 17 32)))),
    (0x240, .force 5 10 (.force 2 1 (.force 48 36 (.force 18 33 (.fork 16 17 32))))),
    (0xffefffdfecb70900, .force 5 10 (.fork 1 2 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_1181089_10002012402010 : Winning 26 0x1181089 0x10002012402010 :=
  nodePacked 49 1 false
    [(0x8000f00020006, .force 9 6 (.force 11 15 (.force 40 60 (.fork 8 10 56)))),
    (0xffe5ffd0eca5cf60, .force 51 35 (.force 17 34 (.fork 1 2 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1181089_12002012400010 : Winning 26 0x1181089 0x12002012400010 :=
  nodePacked 13 1 false
    [(0xffedffdfeca70766, .fork 15 11 14),
    (0xc800, .force 1 2 (.fork 9 5 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_11a1009_72e00000 : Winning 26 0x11a1009 0x72e00000 :=
  nodePacked 31 1 false
    [(0xfff7fff30801eff6, .fork 51 34 35),
    (0x8000c04000000, .force 18 16 (.fork 48 33 36))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2600692_714d,
     True.intro⟩

public theorem win_11a1009_b2e00000 : Winning 26 0x11a1009 0xb2e00000 :=
  nodePacked 30 1 false
    [(0xfff7fff30804eff6, .fork 51 34 35),
    (0x8000c04000000, .force 16 18 (.fork 48 32 36))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2602852_172d,
     True.intro⟩

public theorem win_1281109_40012420014 : Winning 26 0x1281109 0x40012420014 :=
  nodePacked 62 1 false
    [(0xbfe6fbe0ec80eee2, .force 48 36 (.force 35 51 (.force 32 16 (.fork 33 18 34)))),
    (0x19001f00050000, .force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 61 41 (.force 60 63 (.fork 40 20 56))))))),
    (0x100000, .force 56 40 (.force 48 36 (.force 52 60 (.force 35 51 (.force 32 16 (.fork 33 18 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c80a0_7e400000 : Winning 26 0x12c80a0 0x7e400000 :=
  nodePacked 31 0 false
    [(0x8000840000000401, .force 6 4 (.force 3 11 (.force 48 33 (.fork 12 9 36)))),
    (0x7fff7bff00937b5e, .force 63 47 (.fork 0 10 42))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c80a0_de400000 : Winning 26 0x12c80a0 0xde400000 :=
  nodePacked 29 0 false
    [(0x408040c00030401, .force 6 4 (.force 3 11 (.force 48 33 (.fork 12 9 36)))),
    (0xfbf7fbf300907356, .force 17 16 (.force 0 10 (.force 51 34 (.fork 3 11 35)))),
    (0x808, .force 16 17 (.force 0 10 (.force 42 63 (.force 32 48 (.fork 37 47 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12ca020_7e400000 : Winning 26 0x12ca020 0x7e400000 :=
  nodePacked 31 0 false
    [(0x8000840000000401, .force 9 1 (.force 12 14 (.force 48 36 (.fork 3 6 33)))),
    (0x7fff7bff00935bde, .force 63 47 (.fork 0 10 42))]
    [] (by decide +kernel)
    True.intro

public theorem win_12ca020_de400000 : Winning 26 0x12ca020 0xde400000 :=
  nodePacked 29 0 false
    [(0xdfffddff00935ddd, .force 61 45 (.fork 1 9 41)),
    (0x2000220000000202, .force 12 14 (.force 0 10 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1389001_10001012400090 : Winning 26 0x1389001 0x10001012400090 :=
  nodePacked 37 1 false
    [(0xffcfffcfec876b4e, .fork 5 10 53),
    (0x20000000000400, .force 42 63 (.force 32 47 (.fork 48 16 26)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001389001_100010124000b0,
     True.intro⟩

public theorem win_1389001_10003012400010 : Winning 26 0x1389001 0x10003012400010 :=
  nodePacked 7 1 false
    [(0xe2a, .force 13 14 (.force 60 40 (.force 45 30 (.force 29 61 (.fork 63 42 46))))),
    (0x4044, .force 11 3 (.force 10 5 (.force 8 9 (.fork 40 56 60)))),
    (0xffefff0fec870100, .force 13 14 (.force 3 11 (.force 5 10 (.fork 9 1 6))))]
    [13, 38, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1389081_10003012402010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1389081_10007012400010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1389081_1000b012400010,
     True.intro⟩

public theorem win_140850c_80004000e000802 : Winning 26 0x140850c 0x80004000e000802 :=
  nodePacked 43 0 false
    [(0x2000002021, .force 6 14 (.force 60 41 (.force 56 40 (.force 48 52 (.fork 12 9 36))))),
    (0x4657f0df500c50d0, .force 0 5 (.force 23 63 (.force 20 21 (.fork 40 56 60)))),
    (0x200, .force 5 0 (.force 23 63 (.force 21 20 (.force 6 14 (.force 4 7 (.fork 38 54 55)))))),
    (0xb0a80200a0b30000, .force 56 40 (.force 14 6 (.force 12 13 (.fork 0 4 5)))),
    (0x100010000000000, .force 41 60 (.force 14 6 (.force 12 13 (.fork 0 4 5))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1408548_80004000e000820 : Winning 26 0x1408548 0x80004000e000820 :=
  nodePacked 43 0 false
    [(0xf6fff2fff0bf0093, .force 56 40 (.force 14 2 (.fork 12 9 13))),
    (0x100010000006204, .force 41 60 (.force 38 54 (.force 35 44 (.force 47 39 (.fork 63 23 31))))),
    (0x1000, .force 41 60 (.force 2 14 (.force 1 0 (.force 21 61 (.fork 23 20 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1431050_ae280000 : Winning 26 0x1431050 0xae280000 :=
  nodePacked 23 0 false
    [(0x1001140000101, .force 28 20 (.force 60 44 (.fork 3 9 41))),
    (0xfffeffee0014eeae, .force 48 36 (.fork 0 8 32))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c31050_be280000,
     True.intro⟩

public theorem win_1431050_be200000 : Winning 26 0x1431050 0xbe200000 :=
  nodePacked 30 0 false
    [(0x1001100800101, .force 19 18 (.force 3 9 (.force 54 38 (.force 51 35 (.fork 60 41 57))))),
    (0xfffeffee0014eeae, .force 48 36 (.fork 0 8 32))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_20a2838_d741,
     True.intro⟩

public theorem win_1435040_ae280000 : Winning 26 0x1435040 0xae280000 :=
  nodePacked 23 0 false
    [(0xefffedff4004adb7, .force 28 20 (.force 60 44 (.fork 3 9 41))),
    (0x1000120000100208, .force 10 2 (.force 15 13 (.force 48 36 (.fork 0 5 32))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c35040_be280000,
     True.intro⟩

public theorem win_1435040_be200000 : Winning 26 0x1435040 0xbe200000 :=
  nodePacked 30 0 false
    [(0xbfffbbff0014abbb, .force 62 46 (.fork 2 10 42)),
    (0x4000440000800404, .force 19 18 (.force 15 13 (.force 3 9 (.fork 60 41 45))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20a450a_b271,
     True.intro⟩

public theorem win_144c041_1001204001408 : Winning 26 0x144c041 0x1001204001408 :=
  nodePacked 42 1 false
    [(0xbfbebba9babb2bb2, .force 38 54 (.force 62 2 (.fork 46 30 34))),
    (0x4000000040000004, .force 38 54 (.force 34 46 (.force 17 51 (.force 19 16 (.force 25 28 (.fork 21 29 63)))))),
    (0x40404400000000, .force 63 21 (.force 31 47 (.force 62 2 (.force 60 61 (.force 20 40 (.force 28 16 (.fork 30 29 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_148090c_8000c000e000400 : Winning 26 0x148090c 0x8000c000e000400 :=
  nodePacked 58 0 false
    [(0x3, .force 35 51 (.force 41 60 (.force 38 44 (.force 54 6 (.force 50 62 (.force 34 18 (.force 33 32 (.force 37 45 (.fork 7 15 52))))))))),
    (0xe2fff0fff0a7f2f0, .force 0 1 (.force 40 56 (.fork 60 20 41))),
    (0x100010000100000, .force 41 60 (.force 15 7 (.force 0 1 (.force 12 4 (.force 6 9 (.force 38 54 (.fork 35 44 51))))))),
    (0x1000020000000000, .force 40 56 (.force 15 7 (.force 0 1 (.force 12 4 (.force 48 36 (.force 18 33 (.fork 16 17 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1489009_800800e800080 : Winning 26 0x1489009 0x800800e800080 :=
  nodePacked 55 1 false
    [(0x6666, .force 48 36 (.force 18 33 (.fork 16 17 32))),
    (0xff77ff7ff0370910, .force 2 1 (.force 10 5 (.fork 6 9 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1491050_8ea20000 : Winning 26 0x1491050 0x8ea20000 :=
  nodePacked 29 0 false
    [(0x1001100000101, .force 28 20 (.force 60 44 (.fork 3 9 41))),
    (0xfffeffee5014eeae, .force 48 36 (.fork 0 8 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_1495040_8ea20000 : Winning 26 0x1495040 0x8ea20000 :=
  nodePacked 29 0 false
    [(0xefffedff4004adb7, .force 28 20 (.force 60 44 (.fork 3 9 41))),
    (0x1000120010100208, .force 10 2 (.force 15 13 (.force 48 36 (.fork 0 5 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1548005_1001041010201000 : Winning 26 0x1548005 0x1001041010201000 :=
  nodePacked 44 1 false
    [(0xeee2eb6b00896ffa, .force 34 50 (.force 51 17 (.force 26 30 (.fork 27 25 39)))),
    (0x80080aa020000, .force 10 5 (.force 14 6 (.force 50 34 (.fork 26 30 38)))),
    (0x44000000, .force 10 5 (.force 6 14 (.force 3 1 (.force 38 54 (.force 34 50 (.force 51 17 (.fork 35 19 41))))))),
    (0x4000400000000, .force 10 5 (.force 6 14 (.force 3 1 (.force 11 7 (.force 26 30 (.force 38 54 (.fork 41 35 56)))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10c061808_d020400410001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10c061808_b020400410001,
     True.intro⟩

public theorem win_1548005_1011041000201000 : Winning 26 0x1548005 0x1011041000201000 :=
  nodePacked 56 1 false
    [(0xeeeefbefa0826ffa, .force 28 16 (.force 26 30 (.fork 25 19 27))),
    (0x4e090000, .force 8 40 (.force 10 5 (.force 11 9 (.fork 3 1 7))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20a40a802_2008222000201020,
     True.intro⟩

public theorem win_1548005_1101041000201000 : Winning 26 0x1548005 0x1101041000201000 :=
  nodePacked 52 1 false
    [(0x200012200000088a, .force 28 16 (.force 26 30 (.fork 25 19 27))),
    (0xceeee9cfee8b6770, .force 3 1 (.fork 7 11 37))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_204a0208a_8002222002000201,
     True.intro⟩

public theorem win_1608089_8001001020001804 : Winning 26 0x1608089 0x8001001020001804 :=
  nodePacked 46 1 false
    [(0x6bdebcefde0f6772, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 5 10 (.fork 37 52 53))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206809101_8401080000042018,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206809101_8021080000042018,
     True.intro⟩

public theorem win_1608089_8001401000001804 : Winning 26 0x1608089 0x8001401000001804 :=
  nodePacked 29 1 false
    [(0x6bdebcefde0f6772, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 5 10 (.fork 37 52 53))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2624809_104024824100000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2624809_104124024100000,
     True.intro⟩

public theorem win_1608089_8021001000001804 : Winning 26 0x1608089 0x8021001000001804 :=
  nodePacked 58 1 false
    [(0x6bdebcefde0f6772, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 10 5 (.force 26 42 (.force 30 18 (.force 31 16 (.force 25 27 (.fork 28 19 29))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_104e08108_800842002142000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_104e08108_802842002140000,
     True.intro⟩

public theorem win_1608089_8401001000001804 : Winning 26 0x1608089 0x8401001000001804 :=
  nodePacked 53 1 false
    [(0x7bdebfcfde9f6352, .fork 5 10 37),
    (0x2000000420, .force 20 23 (.fork 60 40 41))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_104642009_2842042800100,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_104642009_802842042800000,
     True.intro⟩

public theorem win_1609101_10000400b2000010 : Winning 26 0x1609101 0x10000400b2000010 :=
  nodePacked 30 1 false
    [(0xeffefbcf089b6eee, .force 26 18 (.fork 48 36 37)),
    (0x1003004040000, .force 10 5 (.force 9 11 (.force 6 3 (.fork 14 2 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1609101_10000400d2000010 : Winning 26 0x1609101 0x10000400d2000010 :=
  nodePacked 29 1 false
    [(0xebdefbcf089f6ace, .force 5 10 (.force 37 53 (.fork 48 26 36))),
    (0x420, .force 20 23 (.force 13 14 (.force 56 40 (.force 61 45 (.force 48 36 (.force 26 37 (.fork 41 1 11))))))),
    (0x421003004000000, .force 10 5 (.force 9 11 (.force 6 3 (.fork 14 2 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1619001_800c00e004000 : Winning 26 0x1619001 0x800c00e004000 :=
  nodePacked 50 1 false
    [(0xfff2ff2fe00e2ffe, .force 36 48 (.fork 20 23 28)),
    (0x1000010900000, .force 4 8 (.force 5 10 (.force 37 53 (.fork 7 6 52))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206401a01_111002000048088,
     True.intro⟩

public theorem win_1619001_800d00e000000 : Winning 26 0x1619001 0x800d00e000000 :=
  nodePacked 37 1 false
    [(0xffd3ff0ff09e2bde, .fork 5 10 53),
    (0x24000000000420, .force 14 13 (.fork 20 23 28))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001619001_800d00e004000,
     True.intro⟩

public theorem win_1649008_800c00e004000 : Winning 26 0x1649008 0x800c00e004000 :=
  nodePacked 50 0 false
    [(0xef73ed0f60022f77, .force 20 23 (.force 28 16 (.fork 60 41 44))),
    (0x1080122090990080, .force 36 48 (.force 2 34 (.force 0 1 (.fork 42 62 63))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_204601803_111002000048088,
     True.intro⟩

public theorem win_1649008_800d00e000000 : Winning 26 0x1649008 0x800d00e000000 :=
  nodePacked 37 0 false
    [(0xffe3ff0ff09b2777, .fork 7 11 52),
    (0x14000000000880, .force 14 13 (.force 41 60 (.fork 33 45 48)))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001649008_800d00e004000,
     True.intro⟩

public theorem win_18a1009_b2700000 : Winning 26 0x18a1009 0xb2700000 :=
  nodePacked 30 1 false
    [(0xfff7fff30804eff6, .fork 51 34 35),
    (0x8000c04000000, .force 16 18 (.fork 48 32 36))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2602854_172b,
     True.intro⟩

public theorem win_18a8009_92710000 : Winning 26 0x18a8009 0x92710000 :=
  nodePacked 26 1 false
    [(0xfff7fff308047ff6, .fork 51 34 35),
    (0x8000c00000000, .force 1 2 (.force 33 49 (.fork 48 18 37)))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2602838_d741,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2602838_9745,
     True.intro⟩

public theorem win_18a9008_b2700000 : Winning 26 0x18a9008 0xb2700000 :=
  nodePacked 30 0 false
    [(0xff77ff7700046777, .force 7 11 (.force 51 35 (.fork 39 27 55))),
    (0x8800880c000880, .force 16 18 (.force 14 13 (.force 62 46 (.force 63 43 (.fork 60 45 61)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2602a14_d4e8,
     True.intro⟩

public theorem win_18c1009_7e400000 : Winning 26 0x18c1009 0x7e400000 :=
  nodePacked 31 1 false
    [(0xfffeffed0011eff6, .fork 48 33 36),
    (0x1001200200000, .force 17 16 (.fork 51 34 35))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_26024c4_db18,
     True.intro⟩

public theorem win_18c1009_de400000 : Winning 26 0x18c1009 0xde400000 :=
  nodePacked 29 1 false
    [(0x7fffb7ff0012eff6, .fork 63 43 46),
    (0x8000480000200000, .force 16 17 (.fork 48 32 33))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_26021c4_de28,
     True.intro⟩

public theorem win_18c9008_7e400000 : Winning 26 0x18c9008 0x7e400000 :=
  nodePacked 31 0 false
    [(0x7fff77ff00116ff7, .fork 63 43 47),
    (0x8000880000200000, .force 17 16 (.fork 48 33 36))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_26001e4_721b,
     True.intro⟩

public theorem win_18c9008_de400000 : Winning 26 0x18c9008 0xde400000 :=
  nodePacked 29 0 false
    [(0x7fffb7ff00126ff7, .fork 63 43 46),
    (0x8000480000200000, .force 16 17 (.fork 48 33 36))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_26021c4_163b,
     True.intro⟩

public theorem win_1c11050_8e2a0000 : Winning 26 0x1c11050 0x8e2a0000 :=
  nodePacked 29 0 false
    [(0x7fffb7ff5014eda7, .force 63 46 (.fork 3 9 43)),
    (0x8000480000000208, .force 20 28 (.fork 36 48 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_1c11050_ae280000 : Winning 26 0x1c11050 0xae280000 :=
  nodePacked 17 0 false
    [(0x1001140000101, .force 28 20 (.force 60 44 (.fork 3 9 41))),
    (0xfffeffee0014eeae, .force 48 36 (.fork 0 8 32))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c31050_be280000,
     True.intro⟩

public theorem win_1c15040_8e2a0000 : Winning 26 0x1c15040 0x8e2a0000 :=
  nodePacked 29 0 false
    [(0x7fffb7ff5014adb7, .force 63 46 (.fork 3 9 43)),
    (0x8000480000000208, .force 10 2 (.force 15 13 (.force 48 36 (.fork 0 5 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1c15040_ae280000 : Winning 26 0x1c15040 0xae280000 :=
  nodePacked 17 0 false
    [(0xefffedff4004adb7, .force 28 20 (.force 60 44 (.fork 3 9 41))),
    (0x1000120000100208, .force 10 2 (.force 15 13 (.force 48 36 (.fork 0 5 32))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c35040_be280000,
     True.intro⟩

public theorem win_20a0238_bd01 : Winning 26 0x20a0238 0xbd01 :=
  nodePacked 14 1 false
    [(0xedfffdffedb500c6, .force 41 57 (.fork 22 28 60)),
    (0x1200020010400000, .force 16 18 (.force 21 29 (.force 38 55 (.fork 26 31 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a0238_40b501 : Winning 26 0x20a0238 0x40b501 :=
  nodePacked 14 1 false
    [(0x5f7b9fbf599008c6, .force 21 29 (.force 38 55 (.force 16 18 (.fork 26 31 50)))),
    (0xa004600084050000, .force 35 51 (.force 41 57 (.force 38 44 (.fork 21 29 55)))),
    (0x200000, .force 18 16 (.force 6 7 (.force 35 51 (.force 33 48 (.force 32 34 (.force 41 57 (.force 37 45 (.force 42 47 (.force 40 43 (.fork 44 36 38)))))))))),
    (0x20000000, .force 6 7 (.force 16 18 (.force 35 51 (.force 41 57 (.force 38 44 (.force 26 50 (.fork 21 31 55))))))),
    (0x80004000000000, .force 18 16 (.force 21 29 (.force 37 53 (.force 41 57 (.fork 33 45 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a0328_40b411 : Winning 26 0x20a0328 0x40b411 :=
  nodePacked 14 1 false
    [(0x5ddc9ddcdd9008c6, .force 18 16 (.force 21 29 (.force 37 53 (.force 41 57 (.fork 33 45 48))))),
    (0xa020602320250000, .force 35 51 (.force 41 57 (.force 38 44 (.force 26 50 (.force 56 11 (.fork 24 27 40)))))),
    (0x200020000000000, .force 21 29 (.force 37 53 (.force 42 59 (.force 32 47 (.force 18 16 (.force 33 48 (.fork 35 34 51))))))),
    (0x3000000000000, .force 16 18 (.force 21 29 (.force 26 31 (.force 24 27 (.force 41 57 (.fork 56 11 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a0328_20000000040b401 : Winning 26 0x20a0328 0x20000000040b401 :=
  nodePacked 14 1 false
    [(0xd0d0bbb0f9b008d2, .force 18 16 (.force 42 59 (.force 48 33 (.force 51 35 (.force 50 49 (.force 34 2 (.fork 38 26 46))))))),
    (0x4050004, .force 21 29 (.force 37 53 (.force 42 59 (.force 32 47 (.force 35 51 (.force 33 34 (.force 41 45 (.force 61 1 (.force 44 38 (.fork 40 36 43)))))))))),
    (0x2127404700000000, .force 16 18 (.force 51 35 (.force 59 42 (.force 63 55 (.force 23 43 (.force 31 27 (.fork 21 26 29))))))),
    (0x800000000, .force 16 18 (.force 21 29 (.force 26 31 (.force 27 24 (.force 38 50 (.force 55 4 (.force 59 42 (.force 43 11 (.fork 63 23 51))))))))),
    (0xc00040000000000, .force 16 18 (.force 21 29 (.force 26 31 (.force 35 51 (.force 37 53 (.force 38 50 (.force 41 44 (.force 56 11 (.fork 24 27 40))))))))),
    (0x8000000000000, .force 18 16 (.force 21 29 (.force 37 53 (.force 42 59 (.force 32 47 (.force 33 48 (.force 34 35 (.force 50 2 (.fork 38 26 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a0618_40b121 : Winning 26 0x20a0618 0x40b121 :=
  nodePacked 14 1 false
    [(0x5f7b9fbf599008c6, .force 21 29 (.force 38 55 (.force 16 18 (.fork 26 31 50)))),
    (0x4000084050000, .force 41 57 (.force 21 29 (.force 38 55 (.fork 35 44 51)))),
    (0xa080604020200000, .force 18 16 (.force 48 33 (.force 51 35 (.force 50 49 (.fork 2 6 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a0618_40d121 : Winning 26 0x20a0618 0x40d121 :=
  nodePacked 13 1 false
    [(0x33002204050082, .force 21 29 (.force 38 55 (.force 41 57 (.fork 35 44 51)))),
    (0xffccffddf9900844, .force 49 37 (.force 33 1 (.fork 18 16 48))),
    (0x200000, .force 51 35 (.force 18 16 (.force 48 33 (.fork 49 37 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a0838_b701 : Winning 26 0x20a0838 0xb701 :=
  nodePacked 14 1 false
    [(0xefcfefdfcd950006, .force 7 6 (.force 22 28 (.force 37 52 (.fork 21 29 53)))),
    (0x10301020104000c0, .force 16 18 (.force 21 29 (.force 38 55 (.fork 26 31 50)))),
    (0x20200000, .force 6 7 (.force 22 28 (.force 60 41 (.force 54 38 (.fork 51 35 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a0838_d701 : Winning 26 0x20a0838 0xd701 :=
  nodePacked 13 1 false
    [(0xffddffdfddd50082, .force 37 49 (.fork 21 29 53)),
    (0x22002020200004, .force 6 7 (.force 22 28 (.force 35 51 (.force 38 54 (.fork 41 44 60)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a2838_d741,
     True.intro⟩

public theorem win_20a2128_d415 : Winning 26 0x20a2128 0xd415 :=
  nodePacked 6 1 false
    [(0xffddffdfddd50a82, .force 37 49 (.fork 21 29 53)),
    (0x22002020200000, .force 9 1 (.force 41 57 (.fork 22 28 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a2128_d451 : Winning 26 0x20a2128 0xd451 :=
  nodePacked 2 1 false
    [(0xb7fffbffedb50a82, .force 42 59 (.fork 22 28 62)),
    (0x4800040010400000, .force 1 9 (.fork 49 33 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a2218_40d121 : Winning 26 0x20a2218 0x40d121 :=
  nodePacked 10 1 false
    [(0x33002204050082, .force 21 29 (.force 38 55 (.force 41 57 (.fork 35 44 51)))),
    (0xffccffddf9900844, .force 49 37 (.force 33 1 (.fork 18 16 48))),
    (0x200000, .force 51 35 (.force 18 16 (.force 48 33 (.fork 49 37 50))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
