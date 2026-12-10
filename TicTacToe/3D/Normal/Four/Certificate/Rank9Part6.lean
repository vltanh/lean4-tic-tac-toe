module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2018619004_100700202b : Winning 24 0x2018619004 0x100700202b :=
  nodePacked 9 4 false
    [(0x98008c009a0090, .force 42 62 (.force 47 32 (.force 63 31 (.force 46 29 (.fork 44 45 60))))),
    (0xff67ff43e0044d40, .force 7 52 (.force 39 51 (.fork 23 20 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201b414001_4004184981000 : Winning 24 0x201b414001 0x4004184981000 :=
  nodePacked 21 1 false
    [(0x3fdb7b9e60062992, .force 5 53 (.force 10 15 (.force 2 6 (.fork 42 62 63)))),
    (0xc00080000000024c, .force 5 53 (.force 15 10 (.force 51 39 (.fork 17 29 34)))),
    (0x20040000008420, .force 17 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201b610001_1004084985000 : Winning 24 0x201b610001 0x1004084985000 :=
  nodePacked 50 1 false
    [(0x3ff2bb9140000ff2, .force 17 29 (.force 34 51 (.force 2 18 (.fork 42 62 63)))),
    (0x800000000000000c, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x4008440e20068000, .force 13 49 (.force 5 53 (.force 1 9 (.force 3 2 (.fork 41 60 61)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1008000207229_800200b008446,
     True.intro⟩

public theorem win_201b610001_5004084981000 : Winning 24 0x201b610001 0x5004084981000 :=
  nodePacked 14 1 false
    [(0x3bd07b9f60062992, .force 5 53 (.force 10 15 (.force 2 6 (.fork 42 62 63)))),
    (0x800000000000000c, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x4428840000008660, .force 49 13 (.force 17 29 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201b614001_7004084981000,
     True.intro⟩

public theorem win_201e620008_1008000861098000 : Winning 24 0x201e620008 0x1008000861098000 :=
  nodePacked 45 0 false
    [(0xedb5ddd580940ff5, .force 49 13 (.fork 33 1 41)),
    (0x2020200007002, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5026e18000_84018000811a1000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5026e18000_80218000811a1000,
     True.intro⟩

public theorem win_201e620008_1048000861090000 : Winning 24 0x201e620008 0x1048000861090000 :=
  nodePacked 57 0 false
    [(0xcd95dfd780945fd7, .force 53 5 (.fork 49 13 61)),
    (0x2020200000002020, .force 15 48 (.fork 7 11 52)),
    (0x2000000000000, .force 7 52 (.fork 15 11 48))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100080200984b_2001240040042a4,
     True.intro⟩

public theorem win_201e620008_1208000861090000 : Winning 24 0x201e620008 0x1208000861090000 :=
  nodePacked 54 0 false
    [(0xed07dfd780947f57, .force 53 5 (.fork 52 7 55)),
    (0xa0200000000020, .force 15 48 (.fork 7 11 52)),
    (0x10000000000080, .force 49 13 (.force 33 1 (.fork 48 15 18)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100080040d219_40124004002960,
     True.intro⟩

public theorem win_2020bc8008_d7410080 : Winning 24 0x2020bc8008 0xd7410080 :=
  nodePacked 27 0 false
    [(0xfff7ff5700027f77, .fork 51 35 39),
    (0x8008800000000, .force 48 33 (.force 63 43 (.fork 53 5 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204840102d_104800d000008042 : Winning 24 0x204840102d 0x104800d000008042 :=
  nodePacked 57 4 false
    [(0x2d07fb0fb79f6f90, .force 21 53 (.fork 42 62 63)),
    (0xa0000000200000, .force 26 18 (.force 25 24 (.force 42 62 (.fork 8 4 59)))),
    (0xc010040000000000, .force 26 18 (.force 25 24 (.force 53 21 (.fork 49 13 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204840102d_120800d000008042 : Winning 24 0x204840102d 0x120800d000008042 :=
  nodePacked 54 4 false
    [(0xed07ff0fb71f6f10, .force 52 7 (.fork 53 21 55)),
    (0xb0000000a00080, .force 18 26 (.force 50 34 (.fork 62 42 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204e610020_200000a18c8001 : Winning 24 0x204e610020 0x200000a18c8001 :=
  nodePacked 63 1 false
    [(0x7006410000106206, .force 7 52 (.force 4 6 (.force 55 38 (.force 59 51 (.force 11 43 (.force 56 41 (.force 42 8 (.fork 58 10 57)))))))),
    (0x999a897100219d8, .force 13 49 (.force 1 9 (.force 61 41 (.force 62 60 (.force 14 46 (.force 50 38 (.force 42 2 (.fork 58 10 54)))))))),
    (0x440140800000400, .force 13 49 (.force 1 9 (.force 61 41 (.force 62 60 (.force 14 46 (.force 38 50 (.force 55 4 (.fork 51 12 59)))))))),
    (0x4000000000, .force 13 49 (.force 1 9 (.force 61 41 (.force 62 60 (.force 7 52 (.force 6 4 (.force 14 46 (.fork 2 10 42)))))))),
    (0x20000000000, .force 7 52 (.force 4 6 (.force 13 49 (.force 9 1 (.force 55 38 (.force 59 51 (.force 11 43 (.fork 8 10 42)))))))),
    (0x200000000000000, .force 7 52 (.force 4 6 (.force 55 38 (.force 59 51 (.force 11 43 (.force 41 56 (.force 61 1 (.fork 60 3 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208040d418_40042123a0 : Winning 24 0x208040d418 0x40042123a0 :=
  nodePacked 1 0 false
    [(0x45, .force 60 41 (.force 30 45 (.fork 28 29 44))),
    (0xffffff9f7b9e0800, .fork 2 0 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_208040d418_10004004212320 : Winning 24 0x208040d418 0x10004004212320 :=
  nodePacked 1 0 false
    [(0x45, .force 60 41 (.force 30 45 (.fork 28 29 44))),
    (0xffefff9f7b9e0880, .fork 2 0 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_2080843409_205710220 : Winning 24 0x2080843409 0x205710220 :=
  nodePacked 28 1 false
    [(0x7fffb7dd0202c9d6, .force 27 19 (.force 29 30 (.fork 63 43 46))),
    (0x8000480068080000, .force 25 49 (.force 14 15 (.fork 2 1 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080843409_214710220 : Winning 24 0x2080843409 0x214710220 :=
  nodePacked 24 1 false
    [(0x77ff77dd620201d6, .force 19 27 (.force 63 43 (.fork 15 14 47))),
    (0x880088000808c800, .force 25 49 (.force 36 48 (.fork 38 39 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081840419_14790060 : Winning 24 0x2081840419 0x14790060 :=
  nodePacked 25 1 false
    [(0xffbeff8d6802ea86, .force 12 8 (.fork 48 33 36)),
    (0x1001200001100, .force 2 1 (.force 34 50 (.force 63 43 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 51 17 27)))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2083840419_4014790060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2083840419_40000014790060,
     True.intro⟩

public theorem win_2081840419_4014710060 : Winning 24 0x2081840419 0x4014710060 :=
  nodePacked 54 1 false
    [(0xffbaff8d6802aa86, .force 12 8 (.fork 48 33 36)),
    (0x1001202001100, .force 19 27 (.force 2 1 (.force 51 35 (.fork 34 17 50))))]
    [14, 19, 50] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880622484_800000809822b,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880622484_800000009826b,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880622484_800800009822b,
     True.intro⟩

public theorem win_2081840419_40000014710060 : Winning 24 0x2081840419 0x40000014710060 :=
  nodePacked 38 1 false
    [(0xffbeff8d6802ea86, .force 12 8 (.fork 48 33 36)),
    (0x1001202001100, .force 19 27 (.force 2 1 (.force 51 35 (.fork 34 17 50))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6018120289_20000082e90060,
     True.intro⟩

public theorem win_2081841409_214790020 : Winning 24 0x2081841409 0x214790020 :=
  nodePacked 25 1 false
    [(0xfff6ff0d6802ebd6, .force 36 48 (.fork 38 39 51)),
    (0x900d000000000, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082605808_8104024824800000 : Winning 24 0x2082605808 0x8104024824800000 :=
  nodePacked 44 0 false
    [(0x6efbed974917a7f7, .fork 28 19 60),
    (0x1000000010080000, .fork 7 15 52)]
    [] (by decide +kernel)
    True.intro

public theorem win_2082849600_45712020 : Winning 24 0x2082849600 0x45712020 :=
  nodePacked 28 0 false
    [(0xfff7ff1f200249df, .force 27 19 (.fork 51 38 39)),
    (0x800c008080000, .force 63 47 (.fork 3 6 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082849600_54712020 : Winning 24 0x2082849600 0x54712020 :=
  nodePacked 24 0 false
    [(0xfff6ff0f280a49df, .force 38 51 (.fork 36 39 48)),
    (0x900d000000000, .force 63 47 (.fork 3 6 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_2082c010b0_801088c000008048 : Winning 24 0x2082c010b0 0x801088c000008048 :=
  nodePacked 35 0 false
    [(0x7fe7771765376f07, .fork 19 27 28),
    (0x10080000, .fork 21 20 53),
    (0x8000000000000, .force 27 19 (.fork 21 20 53))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2882c010b0_801088c008008048,
     True.intro⟩

public theorem win_2083809600_14752020 : Winning 24 0x2083809600 0x14752020 :=
  nodePacked 30 0 false
    [(0xffffffdf28004017, .force 11 8 (.fork 3 6 7)),
    (0x209c8, .force 19 27 (.force 38 51 (.fork 36 39 48)))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20a8448448_172b00a0,
     True.intro⟩

public theorem win_2083809600_54712020 : Winning 24 0x2083809600 0x54712020 :=
  nodePacked 18 0 false
    [(0xfff6ff0f280a49df, .force 38 51 (.fork 36 39 48)),
    (0x900d000000000, .force 63 47 (.fork 3 6 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_2086620c00_201200d8021 : Winning 24 0x2086620c00 0x201200d8021 :=
  nodePacked 48 1 false
    [(0xf3fef9de599070de, .force 42 58 (.fork 8 9 59)),
    (0xc00040000000300, .force 24 27 (.force 12 36 (.force 51 38 (.fork 49 13 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2086620c00_10200200d8021 : Winning 24 0x2086620c00 0x10200200d8021 :=
  nodePacked 32 1 false
    [(0xfbfe79dc599073d6, .fork 42 47 58),
    (0x400840000000000, .force 7 52 (.force 8 9 (.force 23 20 (.force 24 27 (.force 39 55 (.force 36 38 (.fork 40 44 56)))))))]
    [3, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620c00_10200200d8029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620c00_10202200d8021,
     True.intro⟩

public theorem win_2086620c00_1000001200d8021 : Winning 24 0x2086620c00 0x1000001200d8021 :=
  nodePacked 48 1 false
    [(0xf0fefbde599070de, .force 42 58 (.fork 8 9 59)),
    (0xe00040000000300, .force 24 27 (.force 12 36 (.force 51 38 (.fork 49 13 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2086620c00_1010000200d8021 : Winning 24 0x2086620c00 0x1010000200d8021 :=
  nodePacked 32 1 false
    [(0xeaee7bdc599073d6, .fork 42 47 58),
    (0x1400840000000000, .force 52 7 (.force 9 8 (.force 49 13 (.force 33 1 (.fork 41 45 57)))))]
    [3, 33, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620c00_1010000200d8029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620c00_1010002200d8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620c00_1110000200d8021,
     True.intro⟩

public theorem win_2088428448_273100a0 : Winning 24 0x2088428448 0x273100a0 :=
  nodePacked 28 0 false
    [(0xffffffdf408c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 23 19 (.fork 63 43 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088428448_372100a0 : Winning 24 0x2088428448 0x372100a0 :=
  nodePacked 20 0 false
    [(0xffffffdf408c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 23 19 (.fork 63 43 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088508448_172300a0 : Winning 24 0x2088508448 0x172300a0 :=
  nodePacked 29 0 false
    [(0xff77ff5740047b17, .force 19 23 (.fork 51 35 39)),
    (0x88008800800000, .force 14 2 (.fork 12 9 13))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8508448_172b00a0,
     True.intro⟩

public theorem win_2088508448_372100a0 : Winning 24 0x2088508448 0x372100a0 :=
  nodePacked 17 0 false
    [(0xffffffdf408c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 23 19 (.fork 63 43 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_2090840419_d710060 : Winning 24 0x2090840419 0xd710060 :=
  nodePacked 25 1 false
    [(0x4003040200022006, .force 12 8 (.force 29 30 (.fork 63 43 46))),
    (0xbfbcfb9d6008db80, .force 1 2 (.force 49 13 (.fork 33 17 48)))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2092840419_400d710060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2092840419_4000000d710060,
     True.intro⟩

public theorem win_2090840419_4005710060 : Winning 24 0x2090840419 0x4005710060 :=
  nodePacked 54 1 false
    [(0x7fbbb79f000aaa86, .force 29 30 (.force 63 43 (.fork 12 8 46))),
    (0x2001100, .force 27 19 (.force 63 43 (.force 15 47 (.force 7 11 (.fork 39 51 55))))),
    (0x8000480060000000, .force 12 8 (.force 60 44 (.force 51 57 (.fork 19 27 35))))]
    [14, 27, 50] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880620684_800000809a02b,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880620684_800000009e02b,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000880620684_800800009a02b,
     True.intro⟩

public theorem win_2090840419_40000005710060 : Winning 24 0x2090840419 0x40000005710060 :=
  nodePacked 38 1 false
    [(0xed36ff0f62026306, .force 27 19 (.force 39 36 (.force 15 51 (.fork 7 11 55)))),
    (0x1289009000089880, .force 2 1 (.force 29 30 (.force 34 50 (.force 43 63 (.force 42 46 (.force 32 47 (.force 35 33 (.fork 41 40 44))))))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6090120289_2000000be80060,
     True.intro⟩

public theorem win_2090841409_20d710020 : Winning 24 0x2090841409 0x20d710020 :=
  nodePacked 25 1 false
    [(0x7fffb7dd000aebd6, .force 29 30 (.fork 63 43 46)),
    (0x8000480060000000, .force 6 9 (.fork 2 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_2092809600_45712020 : Winning 24 0x2092809600 0x45712020 :=
  nodePacked 18 0 false
    [(0xfff7ff1f200249df, .force 27 19 (.fork 51 38 39)),
    (0x800c008080000, .force 63 47 (.fork 3 6 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_2098408448_273100a0 : Winning 24 0x2098408448 0x273100a0 :=
  nodePacked 17 0 false
    [(0xffffffdf408c0913, .force 14 2 (.fork 12 9 13)),
    (0x7204, .force 23 19 (.fork 63 43 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4809009_8021800002602080 : Winning 24 0x20a4809009 0x8021800002602080 :=
  nodePacked 58 1 false
    [(0x8ce08cf50070846, .force 19 27 (.fork 10 5 42)),
    (0x7310731009184310, .force 28 30 (.fork 10 5 42)),
    (0x40000000420, .force 28 30 (.force 19 27 (.force 60 44 (.force 20 40 (.force 16 24 (.force 17 18 (.fork 51 34 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a4809009_8401800002602080 : Winning 24 0x20a4809009 0x8401800002602080 :=
  nodePacked 53 1 false
    [(0x40c60a0f00070c66, .force 28 30 (.force 27 19 (.force 4 8 (.force 60 44 (.force 20 40 (.force 36 52 (.fork 39 38 51))))))),
    (0x2b10515001104310, .force 19 27 (.force 30 28 (.force 1 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 45 41 60))))))),
    (0x8000008080000, .force 28 30 (.force 8 4 (.force 60 44 (.force 40 20 (.force 56 24 (.force 11 41 (.fork 9 6 10))))))),
    (0x1000000050000000, .force 19 27 (.force 2 1 (.force 51 35 (.force 34 17 (.force 50 18 (.force 14 38 (.fork 6 9 10))))))),
    (0x240000000000, .force 19 27 (.force 28 30 (.force 51 35 (.force 17 34 (.force 16 18 (.force 20 24 (.fork 60 40 44))))))),
    (0x8000000000, .force 28 30 (.force 19 27 (.force 60 44 (.force 20 40 (.force 16 24 (.force 17 18 (.fork 51 34 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a8408448_72b00a0 : Winning 24 0x20a8408448 0x72b00a0 :=
  nodePacked 18 0 false
    [(0xffffffdf40800913, .force 14 2 (.fork 12 9 13)),
    (0x107204, .force 28 30 (.force 41 60 (.fork 33 45 48)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8448448_172b00a0,
     True.intro⟩

public theorem win_20a8408448_172300a0 : Winning 24 0x20a8408448 0x172300a0 :=
  nodePacked 20 0 false
    [(0xff77ff5740047b17, .force 19 23 (.fork 51 35 39)),
    (0x88008800800000, .force 14 2 (.fork 12 9 13))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8508448_172b00a0,
     True.intro⟩

public theorem win_20a8448408_172b0020 : Winning 24 0x20a8448408 0x172b0020 :=
  nodePacked 20 0 false
    [(0xffefffdf40807357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.fork 33 45 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a8508408_172b0020 : Winning 24 0x20a8508408 0x172b0020 :=
  nodePacked 18 0 false
    [(0xffefffdf40807357, .fork 7 11 52),
    (0x10000000000880, .force 41 60 (.fork 33 45 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2102662004_700022001000b : Winning 24 0x2102662004 0x700022001000b :=
  nodePacked 51 4 false
    [(0xbff07bdcdd98dff0, .fork 42 47 62),
    (0x4000840000000000, .force 53 5 (.force 52 7 (.force 54 55 (.fork 38 6 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2103780010_1101010811101 : Winning 24 0x2103780010 0x1101010811101 :=
  nodePacked 60 1 false
    [(0xefceefceec06ee0e, .force 7 52 (.fork 5 6 53)),
    (0x300000000000e0, .force 29 17 (.force 13 49 (.force 61 45 (.fork 41 1 3))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2103780010_1001001010811101 : Winning 24 0x2103780010 0x1001001010811101 :=
  nodePacked 44 1 false
    [(0xef0eef8eec06ee4e, .force 52 7 (.force 55 38 (.fork 53 5 54))),
    (0xe00040000000a0, .force 13 49 (.force 29 17 (.force 47 42 (.fork 45 46 61))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2912660002_b00022009000d,
     True.intro⟩

public theorem win_2103780100_1101010811011 : Winning 24 0x2103780100 0x1101010811011 :=
  nodePacked 60 1 false
    [(0xe7fe6bceec06eeee, .fork 42 47 59),
    (0x800840000000000, .force 56 40 (.force 26 27 (.fork 41 3 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2103780100_1001001010811011 : Winning 24 0x2103780100 0x1001001010811011 :=
  nodePacked 44 1 false
    [(0xe6fe6aceec06eeee, .force 56 40 (.fork 42 47 59)),
    (0x900850000000000, .force 52 7 (.force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2104230209_1270280000042 : Winning 24 0x2104230209 0x1270280000042 :=
  nodePacked 43 2 false
    [(0xfff6d0d07bd0fdb4, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 25 29 (.force 24 27 (.force 23 63 (.fork 20 22 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2104230209_12e0280000042 : Winning 24 0x2104230209 0x12e0280000042 :=
  nodePacked 40 2 false
    [(0xfff6d0d07bd0fdb4, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 20 60 (.force 24 28 (.fork 25 27 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2106648002_9060040012021 : Winning 24 0x2106648002 0x9060040012021 :=
  nodePacked 50 2 false
    [(0x400000004, .force 17 29 (.force 20 23 (.force 38 14 (.force 4 55 (.fork 36 39 52))))),
    (0xdff0d0d009985fd8, .force 17 29 (.force 34 2 (.fork 33 35 49))),
    (0x2002200ab0020000, .force 34 2 (.force 20 23 (.force 38 14 (.force 36 39 (.fork 4 52 55)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006004602824_240e0000049088,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006004602824_24070000049088,
     True.intro⟩

public theorem win_2180409418_1004004214061 : Winning 24 0x2180409418 0x1004004214061 :=
  nodePacked 50 1 false
    [(0x7ffa7b9e7b9e2b86, .fork 47 42 63),
    (0x40000000000, .force 63 47 (.fork 7 11 52)),
    (0x800000000000, .fork 7 11 52),
    (0x8000000000000000, .force 42 47 (.fork 7 11 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_2186620800_10200200d8009 : Winning 24 0x2186620800 0x10200200d8009 :=
  nodePacked 33 1 false
    [(0x4, .force 1 49 (.force 42 47 (.force 8 59 (.fork 10 9 58)))),
    (0xfff8fdd0599053d0, .force 35 34 (.fork 49 1 13)),
    (0x6000400002400, .force 5 53 (.force 27 24 (.force 42 47 (.fork 59 8 43))))]
    [1, 5, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620800_10200200d800b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620800_10200200d8029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620800_10208200d8009,
     True.intro⟩

public theorem win_2186620800_10200200d8021 : Winning 24 0x2186620800 0x10200200d8021 :=
  nodePacked 10 1 false
    [(0xfbfe79dc599073d6, .fork 42 47 58),
    (0x400840000000000, .force 7 52 (.force 8 9 (.force 23 20 (.force 24 27 (.force 39 55 (.force 36 38 (.fork 40 44 56)))))))]
    [3, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620c00_10200200d8029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620c00_10202200d8021,
     True.intro⟩

public theorem win_2186620800_10202200d8001 : Winning 24 0x2186620800 0x10202200d8001 :=
  nodePacked 3 1 false
    [(0xf3fe79dc599070d6, .force 42 47 (.force 8 59 (.fork 10 9 58))),
    (0x400840000000300, .force 27 24 (.force 43 59 (.fork 23 20 63))),
    (0x800000000000400, .force 5 53 (.force 7 52 (.force 6 4 (.force 12 9 (.fork 38 51 54)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620808_10202200d8021,
     True.intro⟩

public theorem win_2186620800_1010000200d8009 : Winning 24 0x2186620800 0x1010000200d8009 :=
  nodePacked 33 1 false
    [(0x2004, .force 1 49 (.fork 41 45 61)),
    (0xeee8ffd0599053d0, .force 35 34 (.fork 49 1 13)),
    (0x4000400000400, .force 5 53 (.fork 49 1 13)),
    (0x1002000000000000, .force 52 7 (.force 27 24 (.force 42 47 (.fork 59 8 43))))]
    [1, 5, 35, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620800_1010000200d800b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620800_1010000200d8029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620800_1010008200d8009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2386620800_1110000200d8009,
     True.intro⟩

public theorem win_2186620800_1010000200d8021 : Winning 24 0x2186620800 0x1010000200d8021 :=
  nodePacked 10 1 false
    [(0xeaee7bdc599073d6, .fork 42 47 58),
    (0x1400840000000000, .force 52 7 (.force 9 8 (.force 49 13 (.force 33 1 (.fork 41 45 57)))))]
    [3, 33, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620c00_1010000200d8029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620c00_1010002200d8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620c00_1110000200d8021,
     True.intro⟩

public theorem win_2186620800_1010002200d8001 : Winning 24 0x2186620800 0x1010002200d8001 :=
  nodePacked 3 1 false
    [(0xb62e020000002202, .force 52 7 (.force 27 24 (.force 42 47 (.fork 59 8 43)))),
    (0x48c0fddc599055d4, .force 5 53 (.force 13 49 (.force 1 9 (.fork 41 60 61)))),
    (0x10000000000000, .force 60 41 (.force 23 20 (.force 43 63 (.fork 27 24 59))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620808_1010002200d8021,
     True.intro⟩

public theorem win_2186620800_1110000200d8001 : Winning 24 0x2186620800 0x1110000200d8001 :=
  nodePacked 60 1 false
    [(0xe6ee72dc509062c6, .force 42 47 (.force 59 8 (.fork 27 24 43))),
    (0x8008d0009000510, .force 5 53 (.force 49 13 (.force 33 1 (.fork 41 3 45)))),
    (0x200001000, .force 3 41 (.force 42 47 (.force 8 59 (.fork 10 9 58))))]
    [3, 5] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1004816e02000_e000088189008,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1004816e02000_e000088181048,
     True.intro⟩

public theorem win_2204409241_1060002042418 : Winning 24 0x2204409241 0x1060002042418 :=
  nodePacked 21 1 false
    [(0xf70ef09df99b4806, .force 52 7 (.force 53 5 (.fork 54 38 55))),
    (0xf00040000000a0, .force 16 31 (.force 20 23 (.force 28 24 (.fork 60 40 44))))]
    [8, 40, 43, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204609241_1060002042518,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204609241_1070002042418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204609241_10e0002042418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2204609241_801060002042418,
     True.intro⟩

public theorem win_2204409241_1060002042508 : Winning 24 0x2204409241 0x1060002042508 :=
  nodePacked 59 1 false
    [(0x7306f00df13b4836, .force 38 54 (.force 39 36 (.force 51 27 (.force 55 63 (.fork 7 23 52))))),
    (0x800080, .force 38 54 (.force 39 36 (.force 51 27 (.force 34 17 (.force 35 32 (.force 63 55 (.fork 47 31 43))))))),
    (0x8428000008000000, .force 7 52 (.force 4 5 (.force 38 54 (.force 55 21 (.fork 39 23 36))))),
    (0x1000000000, .force 7 52 (.force 4 5 (.force 38 54 (.force 14 50 (.force 55 21 (.force 51 63 (.fork 39 23 27))))))),
    (0xc000000000, .force 7 52 (.force 5 4 (.force 21 53 (.force 16 31 (.force 20 23 (.force 28 24 (.fork 60 40 44))))))),
    (0x10000000000000, .force 38 54 (.force 14 50 (.force 39 36 (.force 51 27 (.force 55 63 (.force 4 21 (.fork 7 5 23))))))),
    (0x80000000000000, .force 7 52 (.force 5 4 (.force 21 53 (.force 54 38 (.force 16 31 (.force 20 23 (.force 28 24 (.fork 60 40 44))))))))]
    [40, 43, 54] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2060000509428_1000012022202281,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2060000509428_1000012002222281,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2060000509428_1400012002202281,
     True.intro⟩

public theorem win_2204409241_1070002042408 : Winning 24 0x2204409241 0x1070002042408 :=
  nodePacked 43 1 false
    [(0xe6eef0ddf9bb4806, .force 7 52 (.fork 4 5 8)),
    (0x11100000000000b0, .force 38 54 (.force 39 36 (.force 35 47 (.force 51 27 (.fork 34 17 32))))),
    (0x800000000000000, .force 8 4 (.force 38 54 (.force 39 36 (.force 35 47 (.force 51 27 (.fork 34 17 32))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_6025008249_1021002221822,
     True.intro⟩

end TicTacToe.Qubic
