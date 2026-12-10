module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_209820_100222004000000 : Winning 28 0x209820 0x100222004000000 :=
  nodePacked 33 0 false
    [(0xfeefddddfb9f0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x100000004062ca, .force 0 10 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209820_111020004000000 : Winning 28 0x209820 0x111020004000000 :=
  nodePacked 60 0 false
    [(0xeeeafdbffbdf0515, .force 13 14 (.force 9 1 (.fork 3 6 7))),
    (0x40040000062ca, .force 45 30 (.force 44 28 (.force 46 47 (.force 0 10 (.fork 63 29 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209820_1100020004000008 : Winning 28 0x209820 0x1100020004000008 :=
  nodePacked 22 0 false
    [(0x501, .force 13 14 (.force 37 53 (.force 25 49 (.force 38 51 (.force 4 55 (.fork 7 6 52)))))),
    (0x4004000006206, .force 0 10 (.force 4 8 (.force 37 53 (.fork 7 6 52)))),
    (0xeeeafdbffb9f00d0, .force 13 14 (.force 9 1 (.fork 10 0 8)))]
    [48, 52] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609140_8808040002000001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609140_8880040002000001,
     True.intro⟩

public theorem win_209820_1101020004000000 : Winning 28 0x209820 0x1101020004000000 :=
  nodePacked 52 0 false
    [(0xeeeefdfffbdf0515, .force 3 7 (.force 9 6 (.fork 13 1 14))),
    (0x62c2, .force 53 37 (.force 55 54 (.force 0 10 (.fork 4 8 38))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_180501001_8001842000008000,
     True.intro⟩

public theorem win_209820_1110020004000000 : Winning 28 0x209820 0x1110020004000000 :=
  nodePacked 48 0 false
    [(0x400401, .force 3 7 (.force 37 53 (.force 9 6 (.fork 13 1 14)))),
    (0x4004000006302, .force 0 10 (.force 53 37 (.fork 63 42 58))),
    (0xeeeafdbffb9f00d4, .force 13 14 (.force 9 1 (.fork 10 0 8)))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200c410001_800d002008000,
     True.intro⟩

public theorem win_20a081_7002002000000 : Winning 28 0x20a081 0x7002002000000 :=
  nodePacked 51 1 false
    [(0xfff0ffdffddf0a0a, .force 5 10 (.force 4 6 (.fork 12 8 14))),
    (0x5574, .force 39 27 (.force 55 23 (.fork 63 42 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a081_b002002000000 : Winning 28 0x20a081 0xb002002000000 :=
  nodePacked 50 1 false
    [(0xfff0ffdffddf0a0a, .force 12 14 (.force 5 10 (.fork 4 6 8))),
    (0x424, .force 3 11 (.force 12 14 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 8 38)))))),
    (0x4150, .force 3 11 (.force 1 2 (.fork 5 9 10)))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_242501000_1000222004008000,
     True.intro⟩

public theorem win_20a088_2002002400800 : Winning 28 0x20a088 0x2002002400800 :=
  nodePacked 42 0 false
    [(0x1, .force 12 14 (.force 6 9 (.force 4 5 (.force 38 55 (.force 46 34 (.force 29 63 (.force 45 61 (.force 44 47 (.fork 60 28 30))))))))),
    (0x626, .force 63 0 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x7ffdfbdfed975150, .force 0 63 (.force 1 2 (.fork 5 9 10)))]
    [19, 28, 63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200400001b_80024800200004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200400001b_80124000200004,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200400001b_81024000200004,
     True.intro⟩

public theorem win_210049_2b2 : Winning 28 0x210049 0x2b2 :=
  nodePacked 13 2 false
    [(0x840084200000d404, .force 26 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x7bfe7bde7bde0900, .force 26 31 (.force 42 63 (.force 10 58 (.force 48 32 (.force 14 2 (.fork 15 12 37)))))),
    (0x1000184000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210089_272 : Winning 28 0x210089 0x272 :=
  nodePacked 13 2 false
    [(0xffecffc099805d04, .force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 37 49 (.force 22 52 (.fork 26 15 30))))))),
    (0x8000, .force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 37 49 (.force 22 52 (.fork 26 30 31))))))),
    (0x13003f22560000, .force 15 11 (.force 12 14 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 26))))))),
    (0x80000, .force 15 11 (.force 12 14 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 26 47))))))),
    (0x4000000, .force 15 11 (.force 12 14 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x40000000, .force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 37 49 (.force 22 52 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210089_2072 : Winning 28 0x210089 0x2072 :=
  nodePacked 9 2 false
    [(0xfffeffde7bde5504, .force 15 11 (.force 26 31 (.fork 48 32 37))),
    (0x1002184008800, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 17 29 (.fork 19 18 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210089_1000011101000 : Winning 28 0x210089 0x1000011101000 :=
  nodePacked 36 1 false
    [(0x6ffe6bef6ace6776, .force 15 11 (.force 63 42 (.fork 31 26 47))),
    (0x84008800, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.force 39 55 (.force 37 38 (.fork 22 52 60))))))),
    (0x8000840000000000, .force 1 2 (.force 41 61 (.force 26 31 (.fork 11 15 56))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_622041_2202202000002,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_622041_2022202000002,
     True.intro⟩

public theorem win_210089_1001011100000 : Winning 28 0x210089 0x1001011100000 :=
  nodePacked 12 1 false
    [(0xfefefeefeeceec06, .force 4 8 (.fork 6 5 9)),
    (0x100010000000360, .force 15 11 (.force 63 42 (.fork 31 26 47)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_211089_1001011100010,
     True.intro⟩

public theorem win_210089_80008080880000 : Winning 28 0x210089 0x80008080880000 :=
  nodePacked 27 1 false
    [(0xff5eff5e73567056, .force 15 11 (.force 5 10 (.force 48 32 (.fork 37 26 53)))),
    (0x21002104008f20, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210089_80008088800000 : Winning 28 0x210089 0x80008088800000 :=
  nodePacked 19 1 false
    [(0xff77ff7377507f76, .force 17 18 (.fork 51 34 35)),
    (0x8000, .force 51 35 (.fork 17 18 34)),
    (0x8000c00060000, .force 15 11 (.force 48 32 (.force 5 10 (.fork 37 26 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210089_8088008000800000 : Winning 28 0x210089 0x8088008000800000 :=
  nodePacked 59 1 false
    [(0x7e76, .force 48 32 (.force 18 33 (.force 26 31 (.force 22 30 (.fork 37 15 52))))),
    (0x7777ff7fff5e0100, .force 15 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10408c008_9000000070001,
     True.intro⟩

public theorem win_210089_8880008000800000 : Winning 28 0x210089 0x8880008000800000 :=
  nodePacked 51 1 false
    [(0x7777ff73ff50ff76, .force 17 34 (.fork 19 18 35)),
    (0xc000e0000, .force 48 32 (.force 15 11 (.fork 26 31 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_210098_1000101001001 : Winning 28 0x210098 0x1000101001001 :=
  nodePacked 36 1 false
    [(0xff5eff0efedeef06, .force 5 6 (.force 38 55 (.fork 37 39 53))),
    (0xa000e000000060, .force 20 52 (.force 23 22 (.force 31 26 (.force 15 11 (.fork 63 43 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210098_1001100001001 : Winning 28 0x210098 0x1001100001001 :=
  nodePacked 24 1 false
    [(0xef7eee2eec06ef66, .force 20 28 (.force 23 22 (.fork 55 38 39))),
    (0x1000000012580000, .force 15 11 (.force 31 26 (.force 63 47 (.force 23 43 (.fork 55 38 39))))),
    (0x8000c000800000, .force 28 20 (.force 26 31 (.force 25 27 (.force 19 22 (.fork 17 18 29)))))]
    [40, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_253002_1000700000009,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_253002_1000b00000009,
     True.intro⟩

public theorem win_210209_2072 : Winning 28 0x210209 0x2072 :=
  nodePacked 7 2 false
    [(0xfffeffde7bde5504, .force 15 11 (.force 26 31 (.fork 48 32 37))),
    (0x1002184008800, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 17 29 (.fork 19 18 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210209_7022 : Winning 28 0x210209 0x7022 :=
  nodePacked 15 2 false
    [(0xfffeffde7bde0dd4, .force 26 31 (.fork 48 32 37)),
    (0x1002184000000, .force 11 7 (.force 8 10 (.force 42 63 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210209_b022 : Winning 28 0x210209 0xb022 :=
  nodePacked 14 2 false
    [(0xc00cc0a0a0004, .force 63 42 (.force 26 31 (.force 23 43 (.force 22 20 (.force 48 32 (.fork 18 30 33)))))),
    (0xfff2ff3071d00dd0, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 50 2 (.fork 26 31 38)))))),
    (0x40000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 17 29 (.force 51 34 (.fork 19 28 35)))))))),
    (0x1000384000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 17 29 (.force 51 34 (.fork 19 18 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_8088000110000000 : Winning 28 0x211009 0x8088000110000000 :=
  nodePacked 59 1 false
    [(0x6, .force 26 31 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 42 25 58))))),
    (0x350, .force 26 31 (.force 1 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.fork 5 10 53))))))),
    (0xe4a0, .force 1 2 (.force 8 4 (.force 25 42 (.force 41 61 (.fork 9 6 57))))),
    (0x7777fffeefde0800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211009_8808000110000000 : Winning 28 0x211009 0x8808000110000000 :=
  nodePacked 55 1 false
    [(0x7777ffbeefdeeee6, .fork 4 8 38),
    (0x4000000110, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 26 31 (.fork 15 10 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211081_272 : Winning 28 0x211081 0x272 :=
  nodePacked 13 2 false
    [(0xffeceecce00c4d0c, .force 48 32 (.force 24 36 (.force 20 28 (.force 22 23 (.force 37 52 (.force 25 49 (.fork 26 15 27))))))),
    (0x8000, .force 48 32 (.force 24 36 (.force 20 28 (.force 22 23 (.force 37 52 (.force 25 49 (.fork 26 27 31))))))),
    (0x13113303d20000, .force 15 14 (.force 3 11 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 26 28))))))),
    (0x4000000, .force 15 14 (.force 3 11 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x8000000, .force 48 32 (.force 24 36 (.force 20 28 (.force 22 23 (.force 37 52 (.force 25 49 (.fork 26 15 31))))))),
    (0x10000000, .force 15 14 (.force 3 11 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 26 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211081_2072 : Winning 28 0x211081 0x2072 :=
  nodePacked 9 2 false
    [(0x7bfe7bde7bde4004, .force 26 31 (.force 42 63 (.force 10 58 (.force 48 32 (.force 11 8 (.fork 15 3 37)))))),
    (0x8400842000008d08, .force 26 31 (.force 48 32 (.force 24 36 (.force 25 27 (.force 17 29 (.fork 51 34 38)))))),
    (0x1000184000000, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218003_8000e0008 : Winning 28 0x218003 0x8000e0008 :=
  nodePacked 51 2 false
    [(0xfff6ffd07bd07ff4, .force 48 32 (.fork 26 31 37)),
    (0x2584000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 38 25 (.fork 4 8 55)))))]
    [33, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2006c40008_e02b0000),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002c00048_200040002000b0,
     True.intro⟩

public theorem win_218003_10000000e0008 : Winning 28 0x218003 0x10000000e0008 :=
  nodePacked 33 2 false
    [(0x7ff67bf57bd07ff4, .force 63 42 (.fork 31 26 47)),
    (0x8000840084000000, .force 5 10 (.force 41 61 (.fork 37 45 53)))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200218003_10008000e0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200218003_90000000e0008,
     True.intro⟩

public theorem win_218003_80000000e0008 : Winning 28 0x218003 0x80000000e0008 :=
  nodePacked 35 2 false
    [(0x7ff67bf57bd07ff4, .force 63 42 (.fork 31 26 47)),
    (0x8000840284000000, .force 48 32 (.force 5 10 (.force 13 9 (.force 12 14 (.force 41 61 (.force 38 44 (.fork 4 8 55)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10048100c_9000000070001,
     True.intro⟩

public theorem win_218009_1000007100000 : Winning 28 0x218009 0x1000007100000 :=
  nodePacked 27 1 false
    [(0xfff6ff63f0c06ff6, .force 51 39 (.force 17 34 (.fork 19 18 35))),
    (0x8008c000e0000, .force 11 7 (.force 43 59 (.fork 63 23 42)))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1481009_800000e808000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1481009_800800e800000,
     True.intro⟩

public theorem win_218009_100000e100000 : Winning 28 0x218009 0x100000e100000 :=
  nodePacked 24 1 false
    [(0x2002, .force 7 11 (.force 5 10 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.fork 22 52 60)))))))),
    (0xfffaffbff0ce0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x660, .force 1 2 (.force 11 7 (.force 41 61 (.force 42 63 (.force 40 43 (.force 8 56 (.force 4 12 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))))))),
    (0x4004000001980, .force 1 2 (.force 5 10 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x4000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8000000180880000 : Winning 28 0x218009 0x8000000180880000 :=
  nodePacked 27 1 false
    [(0x7356ee0e77567006, .force 39 51 (.force 7 11 (.force 5 10 (.force 37 53 (.force 38 36 (.fork 4 6 55)))))),
    (0x88811d000000b90, .force 5 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 48 18 26)))))),
    (0x421002000000460, .force 1 2 (.force 41 61 (.force 51 39 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8000000188800000 : Winning 28 0x218009 0x8000000188800000 :=
  nodePacked 19 1 false
    [(0x7ff7fff277507ff6, .force 17 18 (.fork 51 34 35)),
    (0x8000c00060000, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_80000001b0000000 : Winning 28 0x218009 0x80000001b0000000 :=
  nodePacked 30 1 false
    [(0x4fff9cdc0f0e4ff6, .force 60 45 (.force 22 41 (.fork 20 23 40))),
    (0x3000232200d02000, .force 10 5 (.force 11 7 (.force 9 8 (.force 2 1 (.fork 6 12 14)))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1489008_1000000810110001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1489008_1000010810110000,
     True.intro⟩

public theorem win_218009_80000001d0000000 : Winning 28 0x218009 0x80000001d0000000 :=
  nodePacked 29 1 false
    [(0x7ff7fff209907ff6, .force 17 25 (.force 19 18 (.fork 51 34 35))),
    (0x8000c064e0000, .force 5 10 (.force 1 2 (.force 61 41 (.fork 13 9 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_800000b080000000 : Winning 28 0x218009 0x800000b080000000 :=
  nodePacked 38 1 false
    [(0x7f7fff0f7fde7006, .force 7 11 (.force 5 10 (.fork 4 6 55))),
    (0x80000000000ff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_800000e080000000 : Winning 28 0x218009 0x800000e080000000 :=
  nodePacked 36 1 false
    [(0x6, .force 5 10 (.force 7 11 (.force 6 4 (.force 48 32 (.fork 12 9 24))))),
    (0x3ff0, .force 1 2 (.force 32 48 (.force 40 44 (.force 41 61 (.fork 60 20 22))))),
    (0x7fffff0f7fde4000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8000808880000000 : Winning 28 0x218009 0x8000808880000000 :=
  nodePacked 43 1 false
    [(0x7fde77567bde7bd6, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x21002104000420, .force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8000888080000000 : Winning 28 0x218009 0x8000888080000000 :=
  nodePacked 35 1 false
    [(0x7bd677707fd47ff6, .force 32 48 (.force 34 33 (.fork 51 17 19))),
    (0x4290007000a0000, .force 2 1 (.force 11 7 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8001000080002004 : Winning 28 0x218009 0x8001000080002004 :=
  nodePacked 51 1 false
    [(0x7bd6fff37fd05ff2, .force 19 35 (.fork 17 18 34)),
    (0xc000e0000, .force 7 11 (.force 5 10 (.force 6 4 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 37 52 53)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600048_24808100200,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600048_124008100200,
     True.intro⟩

public theorem win_218009_8021000080002000 : Winning 28 0x218009 0x8021000080002000 :=
  nodePacked 58 1 false
    [(0x6, .force 11 7 (.force 10 5 (.force 9 8 (.force 26 42 (.force 41 56 (.force 25 57 (.force 24 27 (.force 28 20 (.fork 22 19 60))))))))),
    (0x5bd0, .force 10 5 (.force 1 2 (.force 42 26 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))),
    (0x420, .force 11 7 (.force 1 2 (.force 41 61 (.force 56 26 (.force 60 22 (.force 57 59 (.force 51 54 (.force 19 35 (.fork 17 18 34))))))))),
    (0x7bdeffff7fde0000, .force 10 5 (.force 11 7 (.force 2 1 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8088008008000000 : Winning 28 0x218009 0x8088008008000000 :=
  nodePacked 59 1 false
    [(0x7776ff5e735e7f76, .force 48 32 (.fork 26 31 37)),
    (0x1002184800000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206208400_2000222020000002,
     True.intro⟩

public theorem win_218009_8401000080002000 : Winning 28 0x218009 0x8401000080002000 :=
  nodePacked 53 1 false
    [(0x7bdeffdf7fde5bd6, .fork 5 10 37),
    (0x420, .force 1 2 (.force 61 41 (.force 49 57 (.force 17 33 (.force 19 18 (.fork 51 34 35)))))),
    (0x2000000000, .force 2 1 (.force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218009_8808008008000000 : Winning 28 0x218009 0x8808008008000000 :=
  nodePacked 55 1 false
    [(0x7776f75e73de77f6, .force 48 32 (.fork 26 31 37)),
    (0x1082184000000, .force 11 7 (.force 10 5 (.force 8 9 (.fork 4 12 38))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202600048_2222020002000,
     True.intro⟩

public theorem win_220029_4d4 : Winning 28 0x220029 0x4d4 :=
  nodePacked 14 1 false
    [(0xddd5ff9bdddd0b02, .force 25 29 (.force 37 53 (.force 13 49 (.force 12 15 (.fork 51 34 38))))),
    (0x222200600000b000, .force 63 42 (.force 23 43 (.force 22 20 (.force 25 29 (.force 19 28 (.fork 51 34 35)))))),
    (0x8000422000000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.fork 33 45 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220029_b202 : Winning 28 0x220029 0xb202 :=
  nodePacked 14 2 false
    [(0xd000f840d0004, .force 25 29 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x7ff029b07bd00dd0, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 38 (.fork 48 32 49)))))),
    (0x8002d64000000000, .force 51 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220029_e202 : Winning 28 0x220029 0xe202 :=
  nodePacked 12 2 false
    [(0xfff7ffbbdddd0dd4, .force 51 34 (.fork 25 29 38)),
    (0x8004422000000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 4 6 8))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220029_8200020002002 : Winning 28 0x220029 0x8200020002002 :=
  nodePacked 61 2 false
    [(0xff7d0ffdf0ddfd4, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 62)))),
    (0xd0000b0000d00000, .force 37 53 (.force 15 10 (.force 48 26 (.force 16 32 (.fork 18 19 33))))),
    (0x40000000000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220029_2008200020000002 : Winning 28 0x220029 0x2008200020000002 :=
  nodePacked 13 2 false
    [(0xdff7dfffdfdd0004, .force 15 10 (.force 7 11 (.force 6 4 (.fork 12 9 14)))),
    (0x5bd0, .force 37 53 (.force 63 42 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220029_8000020004001800 : Winning 28 0x220029 0x8000020004001800 :=
  nodePacked 56 1 false
    [(0x3000000000006, .force 51 34 (.force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 22 20 (.fork 25 28 29))))))),
    (0x7adcbddfd9ddc0d0, .force 1 2 (.force 37 53 (.force 13 9 (.fork 25 29 49)))),
    (0x420002002002700, .force 1 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000000, .force 29 25 (.force 1 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100c08048_1048842000000000,
     True.intro⟩

public theorem win_220029_8000020024001000 : Winning 28 0x220029 0x8000020024001000 :=
  nodePacked 46 1 false
    [(0x2000200000006, .force 37 53 (.force 34 51 (.force 38 42 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 15 10 11))))))),
    (0x7cddbdddd9ddc5d0, .force 1 2 (.force 13 9 (.force 49 33 (.fork 37 25 53)))),
    (0x220002002002200, .force 51 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_18440c000_1048842000000000,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_18440c000_1208842000000000,
     True.intro⟩

public theorem win_220029_8001124000000000 : Winning 28 0x220029 0x8001124000000000 :=
  nodePacked 35 1 false
    [(0x7bd6edb3ffd5ffd6, .fork 51 19 34),
    (0x8000400080000, .force 1 2 (.force 49 33 (.force 13 9 (.fork 25 29 37)))),
    (0x400000000000000, .force 53 37 (.fork 51 19 34))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220829_8100020024001000,
     True.intro⟩

public theorem win_220049_2b2 : Winning 28 0x220049 0x2b2 :=
  nodePacked 13 2 false
    [(0xffb7ffb00d95cd04, .force 25 29 (.force 51 34 (.force 19 35 (.force 22 28 (.fork 38 12 54))))),
    (0x48004fd0081000, .force 29 25 (.force 61 45 (.force 63 42 (.force 23 43 (.force 60 62 (.fork 22 20 41)))))),
    (0x22400000, .force 51 34 (.force 63 42 (.force 23 43 (.force 19 35 (.force 16 18 (.fork 31 26 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220049_7404 : Winning 28 0x220049 0x7404 :=
  nodePacked 15 1 false
    [(0x8800444000000b32, .force 51 34 (.force 19 35 (.force 27 39 (.force 31 23 (.fork 16 18 26))))),
    (0x88000400000080, .force 63 42 (.force 31 47 (.force 23 43 (.force 19 27 (.fork 16 18 26))))),
    (0x7777bbbbffdd0000, .force 7 11 (.force 4 5 (.force 34 51 (.force 38 55 (.fork 42 46 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220049_d404 : Winning 28 0x220049 0xd404 :=
  nodePacked 13 1 false
    [(0x3003b23090002, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 51 34 (.fork 55 4 59)))))),
    (0xfff0ffc0d8d00bb0, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 49 1 (.fork 25 29 37)))))),
    (0xc000404040000, .force 25 29 (.force 37 49 (.force 5 53 (.force 1 9 (.force 7 4 (.force 22 52 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220049_80008000b0 : Winning 28 0x220049 0x80008000b0 :=
  nodePacked 55 1 false
    [(0x7777fb7bff5dff06, .force 51 34 (.fork 63 42 59)),
    (0x8808040400000000, .force 1 2 (.force 41 61 (.force 9 12 (.fork 25 29 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220049_800000008000b0 : Winning 28 0x220049 0x800000008000b0 :=
  nodePacked 39 1 false
    [(0xff77ff3bdd5ded06, .force 51 34 (.force 25 29 (.fork 12 9 38))),
    (0x8004422001200, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220049_800080000000b0 : Winning 28 0x220049 0x800080000000b0 :=
  nodePacked 23 1 false
    [(0x7f7ff37fff5dff06, .fork 63 42 43),
    (0x80000c0000000000, .force 51 34 (.force 25 29 (.fork 12 9 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220089_272 : Winning 28 0x220089 0x272 :=
  nodePacked 13 2 false
    [(0xfff7ffbbdddd0004, .force 15 11 (.force 25 29 (.force 51 34 (.fork 12 14 38)))),
    (0x402200dd00, .force 63 42 (.force 23 43 (.force 55 39 (.fork 51 34 59)))),
    (0x8000400000000, .force 15 11 (.force 12 14 (.force 63 42 (.fork 29 25 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220089_474 : Winning 28 0x220089 0x474 :=
  nodePacked 14 1 false
    [(0xfff3ffbbddd90002, .force 15 11 (.force 25 29 (.force 51 34 (.fork 12 13 38)))),
    (0xc00442204bb00, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 33 49 (.fork 37 45 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220089_2072 : Winning 28 0x220089 0x2072 :=
  nodePacked 9 2 false
    [(0x7777b03bff5ddd04, .force 51 34 (.force 63 42 (.force 23 43 (.fork 55 39 59)))),
    (0x884bc400800000, .force 11 15 (.force 8 10 (.force 42 63 (.fork 25 29 59)))),
    (0x8800040000000000, .force 25 29 (.force 41 57 (.force 22 60 (.force 51 34 (.fork 19 28 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220089_4074 : Winning 28 0x220089 0x4074 :=
  nodePacked 10 1 false
    [(0x2200bb02, .force 63 42 (.force 23 43 (.force 55 39 (.fork 51 34 59)))),
    (0x77fffbffdddd0000, .force 11 15 (.force 8 9 (.force 25 29 (.fork 42 59 63)))),
    (0x8800040000000000, .force 15 11 (.force 51 34 (.force 19 35 (.force 27 39 (.force 31 23 (.fork 16 18 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_2072 : Winning 28 0x220209 0x2072 :=
  nodePacked 7 2 false
    [(0x7777b03bff5ddd04, .force 51 34 (.force 63 42 (.force 23 43 (.fork 55 39 59)))),
    (0x884bc400800000, .force 11 15 (.force 8 10 (.force 42 63 (.fork 25 29 59)))),
    (0x8800040000000000, .force 25 29 (.force 41 57 (.force 22 60 (.force 51 34 (.fork 19 28 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_7022 : Winning 28 0x220209 0x7022 :=
  nodePacked 15 2 false
    [(0x4dffd1ffdd0d0dd4, .force 63 42 (.force 25 29 (.force 41 57 (.force 23 43 (.fork 22 20 60))))),
    (0xb2002e0022d00000, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
