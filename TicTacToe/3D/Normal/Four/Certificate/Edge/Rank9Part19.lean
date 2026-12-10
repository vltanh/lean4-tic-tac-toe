module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1002842601800_1110124014004000 : Winning 24 0x1002842601800 0x1110124014004000 :=
  nodePacked 50 0 false
    [(0xeee0ed97a99f87ff, .fork 49 13 51),
    (0xa000000002000, .force 29 17 (.force 53 5 (.fork 63 46 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002842601800_1114124014000000 : Winning 24 0x1002842601800 0x1114124014000000 :=
  nodePacked 14 0 false
    [(0xeee8ed97a99f07ff, .fork 13 15 49),
    (0x200000000a000, .force 29 17 (.fork 46 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_100288a420008_808a888000048000 : Winning 24 0x100288a420008 0x808a888000048000 :=
  nodePacked 59 0 false
    [(0x7774775755017ff7, .force 23 19 (.fork 21 20 29)),
    (0x20b80000, .force 7 52 (.force 41 60 (.force 57 9 (.force 26 24 (.fork 56 11 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100288a420008_808a888200008000 : Winning 24 0x100288a420008 0x808a888200008000 :=
  nodePacked 59 0 false
    [(0x7774775555057ff7, .force 23 19 (.fork 21 20 29)),
    (0x20b80000, .force 7 52 (.force 41 60 (.force 57 9 (.force 26 24 (.fork 56 11 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100288a420008_880a888000048000 : Winning 24 0x100288a420008 0x880a888000048000 :=
  nodePacked 55 0 false
    [(0x7774775765317ff7, .fork 19 23 28),
    (0x10880000, .force 26 24 (.fork 21 16 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_100288a420008_880a888200008000 : Winning 24 0x100288a420008 0x880a888200008000 :=
  nodePacked 55 0 false
    [(0x7774775565357ff7, .fork 19 23 28),
    (0x10880000, .force 26 24 (.fork 21 16 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002980620800_80002080d8088 : Winning 24 0x1002980620800 0x80002080d8088 :=
  nodePacked 39 0 false
    [(0xfff6735477907777, .fork 47 42 43),
    (0x8c0000000000, .force 36 38 (.force 12 24 (.force 44 40 (.force 28 60 (.fork 29 25 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002980620800_80082000d8088 : Winning 24 0x1002980620800 0x80082000d8088 :=
  nodePacked 27 0 false
    [(0xf776735455107677, .force 25 29 (.force 42 47 (.fork 59 8 43))),
    (0x880080022000100, .force 23 20 (.force 42 47 (.force 53 5 (.fork 63 0 58)))),
    (0x840000000000, .force 25 29 (.force 13 49 (.force 26 24 (.force 5 53 (.force 9 1 (.fork 41 56 57))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002988620800_80082008d8088,
     True.intro⟩

public theorem win_100400080a489_400040704860 : Winning 24 0x100400080a489 0x400040704860 :=
  nodePacked 62 1 false
    [(0xbf5ebf0fbb0b1316, .force 39 55 (.fork 37 26 36)),
    (0x80009004000000, .force 18 33 (.force 2 1 (.force 63 43 (.force 50 34 (.fork 58 53 54))))),
    (0x20000000000000, .force 37 26 (.force 18 33 (.fork 39 36 55)))]
    [18, 37] (by decide +kernel)
    ⟨moveForcesPacked 26 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_101401a621002_10800002109011d),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_101401a620002_10800002109010d,
     True.intro⟩

public theorem win_100400080a489_402000704860 : Winning 24 0x100400080a489 0x402000704860 :=
  nodePacked 53 1 false
    [(0x3bdeb79fbf0f1316, .fork 63 43 58),
    (0x8400080000000000, .force 2 1 (.force 18 33 (.force 16 32 (.force 34 50 (.fork 17 19 51)))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_100481a620002_10800002109010d,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_100481a620002_10801002109000d,
     True.intro⟩

public theorem win_100400080a489_4000400000704860 : Winning 24 0x100400080a489 0x4000400000704860 :=
  nodePacked 30 1 false
    [(0xbf5ebb0fbb0f1312, .force 39 55 (.fork 37 26 36)),
    (0x80049004000000, .force 2 1 (.force 18 33 (.force 16 32 (.force 17 19 (.fork 34 50 51))))),
    (0x20000000000000, .force 37 26 (.fork 39 36 55))]
    [2, 37] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_100401a620102_10001002119000d,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_100401a620102_10801002109000d,
     True.intro⟩

public theorem win_1004001289088_8008003000420841 : Winning 24 0x1004001289088 0x8008003000420841 :=
  nodePacked 34 1 false
    [(0x7670fd89f8910732, .force 14 13 (.force 50 26 (.fork 18 2 33))),
    (0x100020200040004, .force 14 13 (.force 26 50 (.force 31 16 (.fork 27 23 25)))),
    (0x806000002006000, .force 55 4 (.force 42 46 (.force 33 18 (.force 35 32 (.force 39 23 (.force 43 47 (.fork 41 40 44))))))),
    (0x4000000, .force 14 13 (.force 18 33 (.force 2 50 (.force 46 42 (.force 30 62 (.force 55 4 (.force 23 39 (.force 31 27 (.force 28 29 (.fork 60 44 45))))))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004401289088_8088003000420841,
     True.intro⟩

public theorem win_1004001289088_8008003400400841 : Winning 24 0x1004001289088 0x8008003400400841 :=
  nodePacked 17 1 false
    [(0x7776ff89fe906736, .fork 18 16 33),
    (0x800000200050000, .force 55 4 (.force 23 39 (.force 25 29 (.fork 27 26 31))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10040012a9088_8088003400400841,
     True.intro⟩

public theorem win_1004001289088_8088003000400841 : Winning 24 0x1004001289088 0x8088003000400841 :=
  nodePacked 59 1 false
    [(0x7770ff8978900736, .force 14 13 (.force 26 50 (.force 16 31 (.fork 18 17 33)))),
    (0x6000004006000, .force 18 33 (.force 17 16 (.force 25 29 (.force 8 42 (.force 56 40 (.force 60 52 (.force 44 28 (.force 41 35 (.fork 57 9 58))))))))),
    (0x280050000, .force 14 13 (.force 26 50 (.force 25 27 (.force 8 42 (.force 56 40 (.force 60 52 (.force 44 28 (.force 57 58 (.fork 41 9 35)))))))))]
    [17, 25, 34] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1024808721000_1002102007800011,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1024808721000_1008102007800011,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1024808721000_1000102007802011,
     True.intro⟩

public theorem win_10040043010a2_1018e0d : Winning 24 0x10040043010a2 0x1018e0d :=
  nodePacked 8 4 false
    [(0x40000000c00050, .force 14 50 (.force 25 51 (.force 17 29 (.force 37 53 (.fork 49 13 33))))),
    (0xffbeffbffa0e6000, .force 6 4 (.fork 22 23 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040043010a2_1000018e0d : Winning 24 0x10040043010a2 0x1000018e0d :=
  nodePacked 8 4 false
    [(0x40000000c00050, .force 14 50 (.force 25 51 (.force 17 29 (.force 37 53 (.fork 49 13 33))))),
    (0xffbeffaffb0e6000, .force 6 4 (.fork 22 23 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040043012a0_1018d0b : Winning 24 0x10040043012a0 0x1018d0b :=
  nodePacked 2 4 false
    [(0x80000000000050, .force 37 53 (.fork 22 23 52)),
    (0xfe7efebfface6000, .fork 4 6 55)]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10040043012a4_10001018d0b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10040043012a4_100000001018d0b,
     True.intro⟩

public theorem win_10040043012a0_1000018d0b : Winning 24 0x10040043012a0 0x1000018d0b :=
  nodePacked 2 4 false
    [(0x80000000000050, .force 37 53 (.fork 22 23 52)),
    (0xff7effaffbce6000, .fork 4 6 55)]
    [] (by decide +kernel)
    True.intro

public theorem win_10040043012a0_10001018d09 : Winning 24 0x10040043012a0 0x10001018d09 :=
  nodePacked 56 1 false
    [(0x80000000000054, .force 1 13 (.force 52 60 (.fork 37 22 53))),
    (0xfe7efebfface6000, .fork 4 6 55)]
    [1] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1021814320008_1000110700001013,
     True.intro⟩

public theorem win_10040043012a0_100000001018d09 : Winning 24 0x10040043012a0 0x100000001018d09 :=
  nodePacked 40 1 false
    [(0x80000000000054, .force 1 13 (.force 22 23 (.fork 37 52 53))),
    (0xfe7efebfface6000, .fork 4 6 55)]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10140043012a0_100000001018d0b,
     True.intro⟩

public theorem win_1004004301822_101c48d : Winning 24 0x1004004301822 0x101c48d :=
  nodePacked 6 4 false
    [(0xffbeffbffa0e2310, .fork 22 23 54),
    (0x40000000c00000, .fork 41 56 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301822_100001c48d : Winning 24 0x1004004301822 0x100001c48d :=
  nodePacked 6 4 false
    [(0xffbeffaffb0e2310, .fork 22 23 54),
    (0x40000000c00000, .fork 41 56 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301c02_10180bd : Winning 24 0x1004004301c02 0x10180bd :=
  nodePacked 6 8 false
    [(0xdefefdbfface6300, .fork 41 56 61),
    (0x2100020000000000, .fork 22 23 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301c02_10000180bd : Winning 24 0x1004004301c02 0x10000180bd :=
  nodePacked 6 8 false
    [(0xdefefdaffbce6300, .fork 41 56 61),
    (0x2100020000000000, .fork 22 23 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301c04_10182ab : Winning 24 0x1004004301c04 0x10182ab :=
  nodePacked 13 4 false
    [(0xfbbefbbffa0e0110, .force 6 14 (.force 42 58 (.fork 22 23 54))),
    (0x400040000404040, .force 4 55 (.force 52 36 (.fork 56 41 60))),
    (0x800000, .force 6 14 (.force 42 58 (.fork 22 54 62))),
    (0x40000000000000, .force 6 14 (.force 42 58 (.fork 22 23 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301c04_10000182ab : Winning 24 0x1004004301c04 0x10000182ab :=
  nodePacked 13 4 false
    [(0x4000000000010, .force 6 14 (.fork 22 23 54)),
    (0x4040, .force 4 55 (.force 42 58 (.fork 22 23 62))),
    (0xfffaffaffbce0100, .fork 14 6 50)]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301c40_10180bd : Winning 24 0x1004004301c40 0x10180bd :=
  nodePacked 1 8 false
    [(0xdefefdbfface6300, .fork 41 56 61),
    (0x2100020000000000, .fork 22 23 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004301c40_10000180bd : Winning 24 0x1004004301c40 0x10000180bd :=
  nodePacked 1 8 false
    [(0xdefefdaffbce6300, .fork 41 56 61),
    (0x2100020000000000, .fork 22 23 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_1004005289002_8308880000d : Winning 24 0x1004005289002 0x8308880000d :=
  nodePacked 63 4 false
    [(0x77faf78f725707f0, .fork 14 13 50),
    (0x4000000006000, .force 29 46 (.fork 25 17 51))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1024006805028_200c000020702202,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1024006805028_200c200000702202,
     True.intro⟩

public theorem win_1004005289002_800000308880000d : Winning 24 0x1004005289002 0x800000308880000d :=
  nodePacked 43 4 false
    [(0x7ffaf78f72570ff0, .fork 14 13 50),
    (0x4000000006000, .force 41 61 (.force 56 11 (.fork 40 8 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004005289004_8308880000b : Winning 24 0x1004005289004 0x8308880000b :=
  nodePacked 63 4 false
    [(0x77faf78f725707f0, .fork 14 13 50),
    (0x4000000006000, .force 29 46 (.fork 25 17 51))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym23 (by decide +kernel) (by decide +kernel) win_1016002403408_400a4e0000004044,
     transportedSparse sym23 (by decide +kernel) (by decide +kernel) win_1016002403408_400a0e0040004044,
     True.intro⟩

public theorem win_1004005289004_800000308880000b : Winning 24 0x1004005289004 0x800000308880000b :=
  nodePacked 43 4 false
    [(0x7ffaf78f72570ff0, .fork 14 13 50),
    (0x4000000006000, .force 25 51 (.force 17 29 (.force 18 16 (.fork 22 28 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004005a09002_800308808000d : Winning 24 0x1004005a09002 0x800308808000d :=
  nodePacked 35 4 false
    [(0xfff2ff8372550ff0, .fork 14 13 50),
    (0x4000000006000, .fork 41 44 61)]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004805a09002_80030880a000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004805a09002_800348808000d,
     True.intro⟩

public theorem win_1004005a09004_800308808000b : Winning 24 0x1004005a09004 0x800308808000b :=
  nodePacked 35 4 false
    [(0xfff2ff8372550ff0, .fork 14 13 50),
    (0x4000000006000, .force 20 22 (.force 28 16 (.fork 44 41 60)))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004805a09004_80030880a000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004805a09004_800348808000b,
     True.intro⟩

public theorem win_100400700d002_e003208022000 : Winning 24 0x100400700d002 0xe003208022000 :=
  nodePacked 41 0 false
    [(0xcff0cd8080b10ff4, .force 44 35 (.force 60 28 (.force 30 45 (.fork 22 3 18)))),
    (0x30003009704c0008, .force 57 9 (.force 56 11 (.force 59 58 (.fork 8 40 42))))]
    [0, 34] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100700240b004_e008405044001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100700240b004_e008405064000,
     True.intro⟩

public theorem win_100400700d200_c023008002440 : Winning 24 0x100400700d200 0xc023008002440 :=
  nodePacked 29 0 false
    [(0x40400220111, .force 46 63 (.force 30 62 (.force 28 31 (.fork 60 44 45)))),
    (0x7f729989d0dd08ae, .force 63 46 (.force 21 17 (.force 4 55 (.fork 0 8 42)))),
    (0x8080400000000000, .force 21 17 (.force 16 31 (.force 0 32 (.force 8 4 (.force 20 28 (.fork 40 56 60))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100402700d200_c023208002440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100402700d200_c223008002440,
     True.intro⟩

public theorem win_1004008407050_42002007008088 : Winning 24 0x1004008407050 0x42002007008088 :=
  nodePacked 11 0 false
    [(0x707, .force 55 21 (.force 59 43 (.force 63 51 (.force 29 46 (.force 61 45 (.force 60 62 (.force 56 52 (.fork 58 53 57)))))))),
    (0xffbcff9ff0bf0020, .force 8 0 (.fork 10 2 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004014120809_40aec8000 : Winning 24 0x1004014120809 0x40aec8000 :=
  nodePacked 31 1 false
    [(0xfff2ff3a600007f6, .force 50 14 (.fork 16 24 32)),
    (0x4000101017000, .force 2 1 (.force 60 40 (.fork 56 41 52)))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1004020601684_1200000200a03b,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1004020601684_1000200200a03b,
     True.intro⟩

public theorem win_1004014120809_482ec8000 : Winning 24 0x1004014120809 0x482ec8000 :=
  nodePacked 27 1 false
    [(0x7ffa7fba600007f6, .force 50 14 (.fork 16 24 32)),
    (0x4000101017000, .force 2 1 (.force 60 40 (.fork 56 41 52)))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100401c120809_800482ec8000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100401c120809_8000000482ec8000,
     True.intro⟩

public theorem win_100401a620100_10000002109001b : Winning 24 0x100401a620100 0x10000002109001b :=
  nodePacked 2 5 false
    [(0xb6f6fbb7c494fee0, .fork 42 59 62),
    (0x4800040800000000, .force 51 12 (.force 6 54 (.force 50 49 (.fork 14 10 26))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100401a620104_10800002109001b,
     True.intro⟩

public theorem win_100401a620100_10000002109001d : Winning 24 0x100401a620100 0x10000002109001d :=
  nodePacked 1 5 false
    [(0xfef0ffb5c494eee0, .force 49 33 (.fork 51 12 50)),
    (0x6000200001000, .force 41 61 (.force 59 42 (.force 11 43 (.fork 9 10 57)))),
    (0x800000000, .force 51 12 (.fork 49 33 50))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100401a620102_10800002109001d,
     True.intro⟩

public theorem win_100401a620100_10001002109000b : Winning 24 0x100401a620100 0x10001002109000b :=
  nodePacked 2 4 false
    [(0xa6f6fab7c484fef0, .fork 42 59 62),
    (0x4800040800000000, .force 51 12 (.force 6 54 (.force 14 10 (.fork 50 26 49)))),
    (0x1000000000000000, .force 20 23 (.fork 42 59 62))]
    [20, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100401a620104_10001002119000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100401a620104_10801002109000b,
     True.intro⟩

public theorem win_100401a620100_10001002109000d : Winning 24 0x100401a620100 0x10001002109000d :=
  nodePacked 1 4 false
    [(0xeef0feb5c484eef0, .force 49 33 (.fork 51 12 50)),
    (0x1006000200001000, .force 20 23 (.force 4 55 (.force 6 54 (.force 7 5 (.fork 52 36 37))))),
    (0x800000000, .force 51 12 (.fork 49 33 50))]
    [20, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100401a620102_10001002119000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100401a620102_10801002109000d,
     True.intro⟩

public theorem win_100401a620100_100010021190009 : Winning 24 0x100401a620100 0x100010021190009 :=
  nodePacked 60 1 false
    [(0xeef6eeb7c484eef0, .fork 12 44 51),
    (0x1000, .force 6 54 (.force 42 59 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x100800000000, .force 51 12 (.fork 54 6 57))]
    [1, 2, 51] (by decide +kernel)
    ⟨transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_100800060d821_804440008024d0,
     transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_100800060d821_800444008024d0,
     transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_100800060d821_800440048024d0,
     True.intro⟩

public theorem win_100401a620100_108000021090019 : Winning 24 0x100401a620100 0x108000021090019 :=
  nodePacked 35 1 false
    [(0x2002322200002220, .force 6 54 (.force 20 23 (.force 42 59 (.force 2 62 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0xdcf4cd95c494dcc0, .force 41 44 (.force 1 61 (.force 49 33 (.force 13 37 (.fork 9 5 57))))),
    (0x200000000000000, .force 41 44 (.force 1 61 (.force 49 33 (.force 59 42 (.force 43 11 (.force 39 47 (.fork 37 13 36)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100481a620100_10800002109001b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100481a620100_10800002109001d,
     True.intro⟩

public theorem win_100401a620100_108010021090009 : Winning 24 0x100401a620100 0x108010021090009 :=
  nodePacked 35 1 false
    [(0xe4b6e0a6c484f0f0, .force 41 44 (.force 9 57 (.force 59 42 (.fork 11 10 43)))),
    (0x1000000000000200, .force 20 23 (.force 4 55 (.force 52 36 (.force 7 37 (.fork 6 5 54))))),
    (0xa001e1100000c00, .force 54 6 (.force 55 4 (.force 52 53 (.force 7 37 (.fork 23 20 39))))),
    (0x40000000000000, .force 41 44 (.force 59 42 (.force 11 43 (.fork 9 10 57))))]
    [1, 2, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100481a620100_10801002109000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100481a620100_10801002109000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100481a620100_108010021190009,
     True.intro⟩

public theorem win_1004024e02200_800000200214104a : Winning 24 0x1004024e02200 0x800000200214104a :=
  nodePacked 42 0 false
    [(0x80018001, .force 2 62 (.force 4 55 (.force 10 58 (.force 11 8 (.force 41 56 (.force 44 35 (.force 46 34 (.fork 45 47 61)))))))),
    (0x7ff03b9859080db0, .force 16 31 (.force 0 32 (.force 34 46 (.force 51 17 (.fork 50 14 49))))),
    (0xe000000024000, .force 10 58 (.force 11 8 (.force 16 31 (.force 34 46 (.force 41 56 (.force 35 44 (.fork 32 0 33))))))),
    (0xc00700000000, .force 31 16 (.force 2 62 (.force 10 58 (.force 11 8 (.force 56 41 (.force 45 61 (.force 60 52 (.fork 30 15 28))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044024e02200_800000200214104e,
     True.intro⟩

public theorem win_1004302029001_8073020010200 : Winning 24 0x1004302029001 0x8073020010200 :=
  nodePacked 43 1 false
    [(0x2000000000002, .force 3 18 (.force 35 34 (.force 47 39 (.fork 63 23 31)))),
    (0x4000c, .force 4 8 (.force 35 34 (.force 39 47 (.force 55 21 (.force 7 23 (.fork 5 6 10)))))),
    (0xfff4f08cddf86df0, .force 1 49 (.fork 3 2 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004302029001_80e3020010200 : Winning 24 0x1004302029001 0x80e3020010200 :=
  nodePacked 40 1 false
    [(0x200000004000e, .force 8 4 (.force 56 24 (.fork 60 20 52))),
    (0xfff4f08cddf86df0, .force 1 49 (.fork 3 2 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004302029001_8273000010200 : Winning 24 0x1004302029001 0x8273000010200 :=
  nodePacked 43 1 false
    [(0x200000004000e, .force 21 29 (.fork 4 8 55)),
    (0xfff4d08cfdf86df0, .force 1 49 (.fork 3 2 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004302029001_82e3000010200 : Winning 24 0x1004302029001 0x82e3000010200 :=
  nodePacked 40 1 false
    [(0x200000004000e, .force 21 29 (.fork 4 8 55)),
    (0xfff4d08cfdf86df0, .force 1 49 (.fork 3 2 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004402119001_8000105e40040 : Winning 24 0x1004402119001 0x8000105e40040 :=
  nodePacked 30 1 false
    [(0xeff6debab80a6fbe, .fork 60 40 45),
    (0x1000210000000000, .force 42 46 (.fork 8 4 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004402119001_8000145e00040 : Winning 24 0x1004402119001 0x8000145e00040 :=
  nodePacked 18 1 false
    [(0x400020000000e, .force 42 46 (.fork 8 4 59)),
    (0xfff2ffb8b80a6fb0, .force 2 50 (.fork 3 1 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004402819001_8000105740040 : Winning 24 0x1004402819001 0x8000105740040 :=
  nodePacked 30 1 false
    [(0xf7f6bbbab80a6eae, .force 42 46 (.fork 8 4 59)),
    (0x800440000000110, .force 13 14 (.force 60 45 (.force 44 28 (.force 41 35 (.force 9 57 (.fork 5 1 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004402819001_8000145700040 : Winning 24 0x1004402819001 0x8000145700040 :=
  nodePacked 18 1 false
    [(0x400020000000e, .force 42 46 (.fork 8 4 59)),
    (0xfff2ffb8b80a6fb0, .force 2 50 (.fork 3 1 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004408403009_400000704c044 : Winning 24 0x1004408403009 0x400000704c044 :=
  nodePacked 10 1 false
    [(0xeff2cdb3b0b10bb2, .force 41 60 (.force 35 44 (.fork 51 17 19))),
    (0x10083208400a0000, .force 4 8 (.force 21 55 (.fork 42 46 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004426c00001_80004c0000241048 : Winning 24 0x1004426c00001 0x80004c0000241048 :=
  nodePacked 9 1 false
    [(0x7ffeb0bb4013edb6, .force 27 24 (.fork 19 28 31)),
    (0x10099080000, .force 41 57 (.force 50 14 (.fork 51 17 49)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004426c00201_80004e0000241048,
     True.intro⟩

public theorem win_1004426c00001_80004d0000241008 : Winning 24 0x1004426c00001 0x80004d0000241008 :=
  nodePacked 41 1 false
    [(0x7ebeb0bb4013eeb6, .force 6 54 (.force 27 24 (.fork 19 28 31))),
    (0x140000099080140, .force 9 57 (.force 50 14 (.fork 51 17 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004426c00001_80004e0000241008 : Winning 24 0x1004426c00001 0x80004e0000241008 :=
  nodePacked 40 1 false
    [(0x5ffeb0bb4013edb4, .force 27 24 (.fork 19 28 31)),
    (0x99080200, .force 6 54 (.force 50 14 (.fork 51 17 49)))]
    [1, 6, 61] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_100524a600001_110822a004108000,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_100524a600001_104822a004108000,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_100524a600001_100822a004108800,
     True.intro⟩

public theorem win_1004426c00200_8000480000241049 : Winning 24 0x1004426c00200 0x8000480000241049 :=
  nodePacked 42 1 false
    [(0xc00000000000c02, .force 2 62 (.force 27 24 (.fork 19 28 31))),
    (0x10, .force 8 59 (.fork 10 11 58)),
    (0x73feb3bbd91be0a0, .force 10 58 (.fork 8 11 59))]
    [2, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044426c00200_800048000024104d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044426c00200_8000480000241149,
     True.intro⟩

public theorem win_1004426c00200_80004c0000241048 : Winning 24 0x1004426c00200 0x80004c0000241048 :=
  nodePacked 0 1 false
    [(0x7ffeb0bb4013edb6, .force 27 24 (.fork 19 28 31)),
    (0x10099080000, .force 41 57 (.force 50 14 (.fork 51 17 49)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004426c00201_80004e0000241048,
     True.intro⟩

public theorem win_100442c600020_800a000078041 : Winning 24 0x100442c600020 0x800a000078041 :=
  nodePacked 19 1 false
    [(0xfff6ff1bc0907f9e, .fork 25 24 28),
    (0x13000000, .fork 23 20 31)]
    [] (by decide +kernel)
    True.intro

public theorem win_1004442019001_8000105740040 : Winning 24 0x1004442019001 0x8000105740040 :=
  nodePacked 23 1 false
    [(0xf7f6bbbab80a6eae, .force 42 46 (.fork 8 4 59)),
    (0x800440000000110, .force 13 14 (.force 60 45 (.force 44 28 (.force 41 35 (.force 9 57 (.fork 5 1 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004442019001_8000105e40040 : Winning 24 0x1004442019001 0x8000105e40040 :=
  nodePacked 20 1 false
    [(0xeff6debab80a6fbe, .fork 60 40 45),
    (0x1000210000000000, .force 42 46 (.fork 8 4 59))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
