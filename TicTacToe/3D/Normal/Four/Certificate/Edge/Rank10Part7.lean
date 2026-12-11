module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20c26410012_80002400e1109 : Winning 23 0x20c26410012 0x80002400e1109 :=
  nodePacked 48 2 false
    [(0xdff6fdf11990eca4, .fork 21 31 61),
    (0x2000000080200040, .force 9 57 (.force 13 5 (.fork 37 15 49)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c26410012_80002400e1309,
     True.intro⟩

public theorem win_20c26440012_80000400b1309 : Winning 23 0x20c26440012 0x80000400b1309 :=
  nodePacked 6 2 false
    [(0xffb7edb099b0e0a4, .force 32 33 (.fork 38 44 54)),
    (0x40104200000400, .force 11 56 (.force 21 61 (.force 20 23 (.force 52 36 (.fork 7 5 37)))))]
    [11, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26440052_80000400b1b09,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c26440052_80001400b1309,
     True.intro⟩

public theorem win_20c26440012_80001400b1109 : Winning 23 0x20c26440012 0x80001400b1109 :=
  nodePacked 48 2 false
    [(0xdf76edb29990eca4, .force 21 61 (.fork 38 44 55)),
    (0x2080104000200040, .force 9 57 (.force 13 5 (.fork 37 15 49)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c26440012_80001400b1309,
     True.intro⟩

public theorem win_21816c40001_1b000040190018 : Winning 23 0x21816c40001 0x1b000040190018 :=
  nodePacked 50 1 false
    [(0xeee0eda7a922bfe6, .fork 38 14 44),
    (0x1000104000004000, .force 56 11 (.force 57 9 (.force 59 58 (.force 2 34 (.fork 42 8 62)))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_101481a620002_10800002109011d,
     True.intro⟩

public theorem win_21816c40001_1d000040190018 : Winning 23 0x21816c40001 0x1d000040190018 :=
  nodePacked 49 1 false
    [(0xeee0ed07a922dfe6, .force 38 44 (.fork 37 13 39)),
    (0x100010e000002000, .force 56 11 (.force 57 9 (.force 59 58 (.force 8 42 (.fork 24 27 40)))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_101481a620004_10800002109011b,
     True.intro⟩

public theorem win_21816c40001_119000040190018 : Winning 23 0x21816c40001 0x119000040190018 :=
  nodePacked 60 1 false
    [(0xeee0eda7a922efe6, .fork 44 12 38),
    (0x1000, .force 44 38 (.force 40 32 (.force 42 43 (.force 62 2 (.fork 63 21 61))))),
    (0x4000000000, .force 44 12 (.force 40 32 (.force 42 43 (.force 62 2 (.fork 63 21 61)))))]
    [44, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_101481a621000_108100021090119,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_101481a621000_10800002109011d,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_101481a621000_10800002109011b,
     True.intro⟩

public theorem win_21a0a210041_b0000010e1208 : Winning 23 0x21a0a210041 0xb0000010e1208 :=
  nodePacked 50 1 false
    [(0xfff0eda570d0adb6, .force 26 31 (.fork 38 14 44)),
    (0x104084004000, .force 42 63 (.force 43 40 (.fork 59 8 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_21a0a210041_d0000010e1208 : Winning 23 0x21a0a210041 0xd0000010e1208 :=
  nodePacked 49 1 false
    [(0xfff0ddc1f4d0cdb2, .fork 37 13 45),
    (0x202000002004, .force 34 32 (.force 42 63 (.fork 38 44 46)))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_28403202838_800000802d741,
     True.intro⟩

public theorem win_22802e41800_800002c18a088 : Winning 23 0x22802e41800 0x800002c18a088 :=
  nodePacked 39 0 false
    [(0xfff70515d1034777, .force 45 33 (.force 47 43 (.fork 44 38 46))),
    (0xf84200000000, .force 61 1 (.force 9 57 (.force 8 10 (.force 0 4 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22802e41800_800802418a088 : Winning 23 0x22802e41800 0x800802418a088 :=
  nodePacked 27 0 false
    [(0xf1f7d155d1034077, .force 45 33 (.force 59 43 (.force 8 42 (.fork 9 10 57)))),
    (0x600000000000700, .force 43 59 (.force 42 40 (.force 32 47 (.fork 33 34 45)))),
    (0xc0200000000, .force 9 57 (.force 38 44 (.force 4 55 (.fork 8 0 10)))),
    (0x800200000000000, .force 61 1 (.force 9 57 (.force 8 10 (.force 38 44 (.fork 4 0 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22806468001_b000040290888 : Winning 23 0x22806468001 0xb000040290888 :=
  nodePacked 50 1 false
    [(0xfff0ed97b9903776, .fork 38 14 44),
    (0x104000004000, .force 33 45 (.fork 34 2 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_22806468001_b200040290808 : Winning 23 0x22806468001 0xb200040290808 :=
  nodePacked 50 1 false
    [(0xfff0cd97b99037f6, .fork 38 14 44),
    (0x104000004000, .force 2 34 (.force 10 5 (.fork 42 58 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22806600142_2108044400081208 : Winning 23 0x22806600142 0x2108044400081208 :=
  nodePacked 46 0 false
    [(0xdef59991d995ccb5, .force 17 29 (.fork 33 45 49)),
    (0x2200220002000, .force 7 52 (.fork 5 4 53))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_61806602840_210800e008081208,
     True.intro⟩

public theorem win_22806600142_2108444000081208 : Winning 23 0x22806600142 0x2108444000081208 :=
  nodePacked 34 0 false
    [(0x5ef79990d997ecb5, .fork 33 32 45),
    (0x8000200300000000, .force 29 17 (.force 5 53 (.fork 7 4 52)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c06600142_2108444020081208,
     True.intro⟩

public theorem win_2280a608012_20080000040822e8 : Winning 23 0x2280a608012 0x20080000040822e8 :=
  nodePacked 12 0 false
    [(0xdf77cd97d1974d05, .fork 38 44 55),
    (0x20000000, .force 45 33 (.fork 38 44 55)),
    (0x80304000000000, .force 29 17 (.force 0 8 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c06600102_2108444000081208 : Winning 23 0x22c06600102 0x2108444000081208 :=
  nodePacked 6 0 false
    [(0x5ef79990d997ecb5, .fork 33 32 45),
    (0x8000200300000000, .force 29 17 (.force 5 53 (.fork 7 4 52)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c06600142_2108444020081208,
     True.intro⟩

public theorem win_22c06600102_2108444020081008 : Winning 23 0x22c06600102 0x2108444020081008 :=
  nodePacked 63 0 false
    [(0x5cd0b993d997cc95, .force 13 49 (.fork 9 5 57)),
    (0x222000000002020, .force 45 33 (.force 31 16 (.fork 15 47 48))),
    (0x5000000000040, .force 9 57 (.fork 5 13 53))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_1026082600484_843004001480000b,
     True.intro⟩

public theorem win_22c26000052_82000000a1b09 : Winning 23 0x22c26000052 0x82000000a1b09 :=
  nodePacked 10 2 false
    [(0xdf77cd93d9d0e004, .force 7 5 (.force 21 61 (.fork 38 44 55))),
    (0x20801040002000a0, .force 15 48 (.force 2 14 (.force 42 58 (.fork 32 33 47))))]
    [16, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c26000452_82000000b1b09,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c26000452_82000000e1b09,
     True.intro⟩

public theorem win_22c26000052_82000000b1309 : Winning 23 0x22c26000052 0x82000000b1309 :=
  nodePacked 18 2 false
    [(0xdfd7ddd0d9d06004, .force 32 33 (.force 5 7 (.fork 21 53 61))),
    (0x20200002002084a0, .force 11 56 (.force 50 2 (.fork 38 14 44))),
    (0x100000000, .force 48 15 (.force 21 61 (.fork 5 7 53)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c26040052_82000000b1b09,
     True.intro⟩

public theorem win_22c26000052_82000000e1309 : Winning 23 0x22c26000052 0x82000000e1309 :=
  nodePacked 16 2 false
    [(0xdff7ddd059d0e0a4, .force 33 32 (.fork 21 31 61)),
    (0x2000000080200400, .force 11 56 (.force 38 44 (.force 22 54 (.fork 7 5 52)))),
    (0x300000000, .force 48 15 (.fork 21 31 61))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c26010052_82000000e1b09,
     True.intro⟩

public theorem win_22c26010012_82000000e1309 : Winning 23 0x22c26010012 0x82000000e1309 :=
  nodePacked 6 2 false
    [(0xdff7ddd059d0e0a4, .force 33 32 (.fork 21 31 61)),
    (0x2000000080200400, .force 11 56 (.force 38 44 (.force 22 54 (.fork 7 5 52)))),
    (0x300000000, .force 48 15 (.fork 21 31 61))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c26010052_82000000e1b09,
     True.intro⟩

public theorem win_22c26040012_82000000b1309 : Winning 23 0x22c26040012 0x82000000b1309 :=
  nodePacked 6 2 false
    [(0xdfd7ddd0d9d06004, .force 32 33 (.force 5 7 (.fork 21 53 61))),
    (0x20200002002084a0, .force 11 56 (.force 50 2 (.fork 38 14 44))),
    (0x100000000, .force 48 15 (.force 21 61 (.fork 5 7 53)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c26040052_82000000b1b09,
     True.intro⟩

public theorem win_24002608164_4010201000109b : Winning 23 0x24002608164 0x4010201000109b :=
  nodePacked 60 9 false
    [(0xa7bfe99fed9f6e00, .fork 42 59 62),
    (0x4800040000000000, .force 9 57 (.fork 10 11 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004621034_8000200204e441 : Winning 23 0x24004621034 0x8000200204e441 :=
  nodePacked 49 1 false
    [(0x2000000200000002, .force 44 35 (.fork 60 3 28)),
    (0xdf7dfd9df9990b88, .fork 1 33 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_24004623480_3002002018071 : Winning 23 0x24004623480 0x3002002018071 :=
  nodePacked 32 1 false
    [(0xeff0ed96e99c4b06, .force 44 35 (.fork 60 3 28)),
    (0x1008100810000008, .force 50 14 (.force 42 58 (.force 2 62 (.fork 18 30 34))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24104623480_7002002018071,
     True.intro⟩

public theorem win_24004623480_7002002008071 : Winning 23 0x24004623480 0x7002002008071 :=
  nodePacked 51 1 false
    [(0x7ff07d9f39904b0e, .force 16 31 (.fork 18 19 30)),
    (0x80008000c00c0000, .force 44 35 (.fork 60 3 28))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_102c104628004_808c842480040001,
     True.intro⟩

public theorem win_240062a8024_80028b000080b : Winning 23 0x240062a8024 0x80028b000080b :=
  nodePacked 30 4 false
    [(0xfff7fd97099077d0, .fork 18 16 22),
    (0x450000, .force 14 50 (.force 6 10 (.fork 4 7 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24007b04040_9004000028411208 : Winning 23 0x24007b04040 0x9004000028411208 :=
  nodePacked 46 0 false
    [(0x2000000000002023, .force 62 30 (.force 42 34 (.fork 10 2 58))),
    (0x400040410040404, .force 44 35 (.force 4 55 (.force 5 7 (.force 45 47 (.fork 37 33 53))))),
    (0x4bfba9bbc00a8990, .force 61 1 (.force 42 34 (.fork 10 2 58)))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2420de00202_2009000882141048,
     True.intro⟩

public theorem win_24007b04040_9004100008411208 : Winning 23 0x24007b04040 0x9004100008411208 :=
  nodePacked 28 0 false
    [(0x202ad0fc00ea507, .force 11 56 (.force 4 55 (.force 5 7 (.force 37 53 (.fork 36 39 52))))),
    (0x99800b0000008b0, .force 10 2 (.force 29 17 (.force 30 31 (.force 42 58 (.fork 46 34 62))))),
    (0x61400000000000, .force 29 17 (.force 10 2 (.force 56 11 (.force 8 40 (.fork 42 58 59))))),
    (0x4400000000000000, .force 61 1 (.force 4 55 (.force 5 7 (.force 36 52 (.fork 37 39 53)))))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2400de80202_2009000882141048,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2400de80202_200d000882101048,
     True.intro⟩

public theorem win_24007b04040_b004000008411208 : Winning 23 0x24007b04040 0xb004000008411208 :=
  nodePacked 62 0 false
    [(0xbfb89bba00a29b3, .force 46 30 (.force 42 34 (.fork 10 2 58))),
    (0x400240050048404, .force 44 35 (.force 4 55 (.force 36 52 (.force 40 32 (.fork 56 8 11))))),
    (0x400400000000, .force 29 17 (.force 4 55 (.force 36 52 (.force 5 7 (.fork 37 39 53)))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym45 (by decide +kernel) (by decide +kernel) win_2d204e02002_208100200014d808,
     True.intro⟩

public theorem win_2400c708120_1000102080885011 : Winning 23 0x2400c708120 0x1000102080885011 :=
  nodePacked 28 1 false
    [(0xefffed9f60062ece, .fork 24 16 25),
    (0x3010000, .force 11 56 (.force 9 10 (.fork 1 13 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2400de80002_2009000882101048 : Winning 23 0x2400de80002 0x2009000882101048 :=
  nodePacked 9 0 false
    [(0x4040f0b57003e0a5, .force 4 55 (.force 11 56 (.force 10 8 (.force 42 58 (.fork 43 40 59))))),
    (0x19900d0000000d10, .force 5 13 (.force 18 30 (.force 17 16 (.force 37 53 (.fork 33 45 49))))),
    (0x8600000200000000, .force 18 30 (.force 5 13 (.force 55 4 (.force 7 39 (.fork 37 52 53))))),
    (0x22000000000000, .force 50 14 (.force 11 56 (.force 10 8 (.force 43 59 (.fork 42 40 58)))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400de80202_2009000882141048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400de80202_200d000882101048,
     True.intro⟩

public theorem win_2400de80002_2009000882141008 : Winning 23 0x2400de80002 0x2009000882141008 :=
  nodePacked 33 0 false
    [(0xdf62dd0550030d25, .force 50 14 (.force 37 45 (.force 39 36 (.fork 7 52 55)))),
    (0x20b02000a290, .force 6 54 (.force 11 56 (.force 43 59 (.force 42 40 (.force 2 62 (.fork 10 14 58)))))),
    (0x94000000004000, .force 49 17 (.force 37 45 (.force 36 39 (.force 56 11 (.force 40 8 (.force 32 44 (.fork 42 43 47)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2420de80002_2009000882141048,
     True.intro⟩

public theorem win_2400de80002_200d000882101008 : Winning 23 0x2400de80002 0x200d000882101008 :=
  nodePacked 49 0 false
    [(0x89b0fdb03000efb5, .force 6 54 (.force 17 33 (.fork 18 16 30))),
    (0x5640000140050000, .force 33 17 (.force 55 4 (.force 7 39 (.fork 37 45 52)))),
    (0x600020000, .force 18 30 (.force 55 4 (.force 7 39 (.force 52 37 (.fork 54 6 53)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2d004e02082_208100200014d808,
     True.intro⟩

public theorem win_2400e220414_8004002108880b : Winning 23 0x2400e220414 0x8004002108880b :=
  nodePacked 7 5 false
    [(0x100800000020, .force 51 12 (.fork 14 6 50)),
    (0x40, .force 50 14 (.force 18 34 (.force 22 30 (.force 20 23 (.fork 52 36 37))))),
    (0xff7fe9b7d0d53300, .force 35 44 (.fork 6 5 14)),
    (0x4000, .force 5 6 (.force 37 53 (.force 52 22 (.fork 36 20 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2400e220490_8004002108880b : Winning 23 0x2400e220490 0x8004002108880b :=
  nodePacked 2 5 false
    [(0x100800000020, .force 51 12 (.fork 14 6 50)),
    (0x40, .force 50 14 (.force 18 34 (.force 22 30 (.force 20 23 (.fork 52 36 37))))),
    (0xff7fe9b7d0d53300, .force 35 44 (.fork 6 5 14)),
    (0x4000, .force 5 6 (.force 37 53 (.force 52 22 (.fork 36 20 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24018039801_10000000e6240018 : Winning 23 0x24018039801 0x10000000e6240018 :=
  nodePacked 22 1 false
    [(0xeff6fd39019867e6, .fork 51 34 39),
    (0x8008600000000, .force 48 32 (.fork 24 20 36))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24018439801_10010000e6240018,
     True.intro⟩

public theorem win_24048039801_10000000b6280018 : Winning 23 0x24048039801 0x10000000b6280018 :=
  nodePacked 22 1 false
    [(0xeff7fd3b019467e6, .fork 51 34 39),
    (0x8008400000000, .force 35 44 (.force 10 5 (.force 14 13 (.fork 6 2 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24104621480_100200201a071 : Winning 23 0x24104621480 0x100200201a071 :=
  nodePacked 49 1 false
    [(0xdffcfd9cf99c4b0c, .fork 1 33 61),
    (0x2000000200000000, .force 44 35 (.fork 60 3 28))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1024404682120_a002002071013,
     True.intro⟩

public theorem win_24104621480_3002002018071 : Winning 23 0x24104621480 0x3002002018071 :=
  nodePacked 13 1 false
    [(0xeff0ed96e99c4b06, .force 44 35 (.fork 60 3 28)),
    (0x1008100810000008, .force 50 14 (.force 42 58 (.force 2 62 (.fork 18 30 34))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24104623480_7002002018071,
     True.intro⟩

public theorem win_2420de00002_2009000082141048 : Winning 23 0x2420de00002 0x2009000082141048 :=
  nodePacked 9 0 false
    [(0xdfd2dd9550030991, .force 50 14 (.force 37 45 (.fork 5 13 53))),
    (0x400000000c404, .force 49 17 (.force 37 45 (.fork 5 13 53))),
    (0x20202020082020, .force 35 44 (.force 11 56 (.force 10 8 (.force 34 32 (.fork 42 46 58)))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2420de00202_2009000882141048,
     True.intro⟩

public theorem win_2420de00002_2009000882141008 : Winning 23 0x2420de00002 0x2009000882141008 :=
  nodePacked 19 0 false
    [(0xdf62dd0550030d25, .force 50 14 (.force 37 45 (.force 39 36 (.fork 7 52 55)))),
    (0x20b02000a290, .force 6 54 (.force 11 56 (.force 43 59 (.force 42 40 (.force 2 62 (.fork 10 14 58)))))),
    (0x94000000004000, .force 49 17 (.force 37 45 (.force 36 39 (.force 56 11 (.force 40 8 (.force 32 44 (.fork 42 43 47)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2420de80002_2009000882141048,
     True.intro⟩

public theorem win_24243308080_1011003004440018 : Winning 23 0x24243308080 0x1011003004440018 :=
  nodePacked 56 0 false
    [(0xceecfd8d98897f65, .force 17 29 (.fork 1 49 61)),
    (0x2002000020020002, .force 8 40 (.force 57 9 (.fork 59 42 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24434c00a00_8104780000001048 : Winning 23 0x24434c00a00 0x8104780000001048 :=
  nodePacked 47 0 false
    [(0x7cfb05bbc937e5b7, .fork 25 19 57),
    (0x200000002080000, .fork 30 18 31)]
    [] (by decide +kernel)
    True.intro

public theorem win_24434c00a00_8104d80000001048 : Winning 23 0x24434c00a00 0x8104d80000001048 :=
  nodePacked 45 0 false
    [(0x7cfb0533493765b7, .fork 25 19 57),
    (0x200000002088000, .force 31 30 (.fork 21 16 20))]
    [31, 35, 39] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2a524240c00_21080008080b8021,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2a524240c00_21080000880b8021,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2a524240c00_21080000088b8021,
     True.intro⟩

public theorem win_26000348148_444012b3 : Winning 23 0x26000348148 0x444012b3 :=
  nodePacked 13 2 false
    [(0xfffedd9dbb8b4c04, .fork 33 45 48),
    (0x1200200000000, .force 35 44 (.force 51 19 (.fork 39 27 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000348148_444030b3 : Winning 23 0x26000348148 0x444030b3 :=
  nodePacked 9 2 false
    [(0xfffedd9dbb8b4c04, .fork 33 45 48),
    (0x1200200000000, .force 35 44 (.force 51 19 (.fork 39 27 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000348182_2000000044401079 : Winning 23 0x26000348182 0x2000000044401079 :=
  nodePacked 9 2 false
    [(0xddfddd9d99894c04, .force 33 45 (.force 25 57 (.fork 49 13 17))),
    (0x202200222002000, .force 11 10 (.force 39 36 (.force 27 51 (.force 43 59 (.fork 35 44 47))))),
    (0x20000, .force 45 33 (.force 36 39 (.force 44 35 (.force 32 40 (.fork 47 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000348182_2000000144411031 : Winning 23 0x26000348182 0x2000000144411031 :=
  nodePacked 48 2 false
    [(0xdffefd9cbb8a6644, .fork 3 11 33),
    (0x200000808, .force 39 36 (.force 51 27 (.force 49 50 (.force 25 13 (.force 9 57 (.force 55 23 (.fork 59 42 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000348182_2001000144401031 : Winning 23 0x26000348182 0x2001000144401031 :=
  nodePacked 16 2 false
    [(0xdffcdd0c9b804e4c, .force 36 39 (.force 33 45 (.fork 17 19 49))),
    (0x2209200002000, .force 24 28 (.force 19 17 (.force 3 11 (.fork 35 44 51)))),
    (0x200a0000, .force 11 3 (.force 9 10 (.force 25 57 (.force 35 44 (.force 42 59 (.force 40 43 (.fork 24 28 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000348308_444030b3 : Winning 23 0x26000348308 0x444030b3 :=
  nodePacked 6 2 false
    [(0xfffedd9dbb8b4c04, .fork 33 45 48),
    (0x1200200000000, .force 35 44 (.force 51 19 (.fork 39 27 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2600034a108_444012b3 : Winning 23 0x2600034a108 0x444012b3 :=
  nodePacked 6 2 false
    [(0xfffedd9dbb8b4c04, .fork 33 45 48),
    (0x1200200000000, .force 35 44 (.force 51 19 (.fork 39 27 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000621824_2020004200809b : Winning 23 0x26000621824 0x2020004200809b :=
  nodePacked 60 6 false
    [(0xefdfcd97ad9d6740, .fork 44 28 35),
    (0x100810000000, .force 26 56 (.force 14 50 (.fork 6 10 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000621824_102020000200809b : Winning 23 0x26000621824 0x102020000200809b :=
  nodePacked 30 6 false
    [(0xeedfdc9fb9896740, .fork 26 18 56),
    (0x100010004040000, .force 20 23 (.force 6 54 (.force 14 10 (.fork 62 42 46))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2600a304128_2800800042b013,
     True.intro⟩

public theorem win_26000628214_8080000700202b : Winning 23 0x26000628214 0x8080000700202b :=
  nodePacked 27 6 false
    [(0xff777d0ff09d5dc0, .fork 39 36 51),
    (0x8009000000000, .force 6 54 (.force 10 14 (.force 11 8 (.force 42 62 (.fork 43 40 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000628214_8080000e00202b : Winning 23 0x26000628214 0x8080000e00202b :=
  nodePacked 24 6 false
    [(0xff6f7d0ff00d5d40, .force 52 7 (.fork 20 23 36)),
    (0x9000900080, .force 6 54 (.force 10 14 (.force 8 11 (.force 40 56 (.fork 42 43 62))))),
    (0x10000000000000, .force 20 23 (.force 28 16 (.force 44 35 (.force 12 60 (.fork 36 39 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000629204_10000700203b : Winning 23 0x26000629204 0x10000700203b :=
  nodePacked 27 6 false
    [(0xffe7ed0ff08d4d40, .force 7 52 (.fork 39 36 51)),
    (0x18009000100080, .force 6 54 (.force 10 14 (.force 11 8 (.force 42 62 (.fork 43 40 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000629204_10000e00203b : Winning 23 0x26000629204 0x10000e00203b :=
  nodePacked 24 6 false
    [(0xffeeed0ff09d4d40, .force 7 52 (.fork 36 39 48)),
    (0x11009000000080, .force 6 54 (.force 10 14 (.force 8 11 (.force 40 56 (.fork 42 43 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26004348082_2081008200410029 : Winning 23 0x26004348082 0x2081008200410029 :=
  nodePacked 32 2 false
    [(0x4400400004444, .force 44 35 (.force 40 36 (.fork 42 43 47))),
    (0xdf7a3918fb8a3b10, .force 50 14 (.force 34 2 (.fork 42 46 47))),
    (0x40000000000, .force 14 50 (.force 12 13 (.force 44 35 (.force 40 36 (.force 56 11 (.force 24 8 (.fork 25 27 51))))))),
    (0x800000000000, .force 11 56 (.force 50 14 (.force 34 2 (.force 42 46 (.force 10 58 (.force 8 9 (.force 43 40 (.fork 59 25 27))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_260064002a1_21010001020980a : Winning 23 0x260064002a1 0x21010001020980a :=
  nodePacked 60 2 false
    [(0xcd8ded9de99d4504, .force 13 49 (.fork 6 4 54)),
    (0x10, .force 14 50 (.force 6 54 (.force 2 10 (.force 30 18 (.fork 62 42 46))))),
    (0x2062000200022040, .force 14 50 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 30 18 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26006468001_d000040212888 : Winning 23 0x26006468001 0xd000040212888 :=
  nodePacked 49 1 false
    [(0x2, .force 35 44 (.force 33 45 (.force 32 34 (.force 39 36 (.fork 47 42 43))))),
    (0xfff0dd9d08805774, .force 19 28 (.fork 33 1 45)),
    (0x2002b1180000, .force 35 44 (.force 10 5 (.force 42 58 (.force 43 40 (.fork 39 36 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_260083c0208_2b7410080 : Winning 23 0x260083c0208 0x2b7410080 :=
  nodePacked 30 0 false
    [(0xfff7ed950082fd77, .fork 35 44 51),
    (0x8100800000000, .force 5 53 (.fork 1 13 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_260083c0208_2d7410080 : Winning 23 0x260083c0208 0x2d7410080 :=
  nodePacked 29 0 false
    [(0xfff7ed950082fd77, .fork 35 44 51),
    (0x8100800000000, .force 1 61 (.fork 5 13 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_260083c0208_1000097410081 : Winning 23 0x260083c0208 0x1000097410081 :=
  nodePacked 32 1 false
    [(0xff6efd0e0002fd66, .force 36 39 (.fork 4 52 55)),
    (0x90009000800010, .force 12 6 (.force 5 53 (.fork 1 13 61)))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261083c0208_10000b7410081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_261083c0208_10000d7410081,
     True.intro⟩

end TicTacToe.Qubic
