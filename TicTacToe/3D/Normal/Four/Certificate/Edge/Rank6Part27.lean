module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002600060_20004020000019 : Winning 27 0x2002600060 0x20004020000019 :=
  nodePacked 42 1 false
    [(0x2, .force 2 62 (.force 19 28 (.force 23 20 (.force 31 27 (.force 47 32 (.force 15 63 (.fork 26 16 48))))))),
    (0x95ddfb9ddd9d9080, .force 8 59 (.force 13 49 (.force 9 1 (.force 2 62 (.fork 10 11 14))))),
    (0x6a02000200026e00, .force 19 28 (.force 23 20 (.force 31 27 (.force 47 32 (.force 15 63 (.fork 26 16 48))))))]
    [2, 8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004600060_4000204000008b,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004600060_40002040000889,
     True.intro⟩

public theorem win_2002600082_12020000808008 : Winning 27 0x2002600082 0x12020000808008 :=
  nodePacked 63 0 false
    [(0x20040000000021, .force 29 17 (.force 28 19 (.force 31 30 (.force 12 46 (.force 60 44 (.force 16 26 (.force 24 20 (.force 36 48 (.fork 38 39 51))))))))),
    (0x5d05f09ffd1f6e04, .force 0 42 (.force 5 53 (.force 4 6 (.force 12 8 (.fork 38 51 55))))),
    (0x22c8094000001150, .force 19 28 (.force 53 5 (.force 17 29 (.force 48 58 (.force 16 18 (.fork 0 32 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600090_30004000028008 : Winning 27 0x2002600090 0x30004000028008 :=
  nodePacked 60 0 false
    [(0x1, .force 13 49 (.force 28 19 (.force 12 44 (.force 20 23 (.force 16 24 (.force 31 26 (.force 29 30 (.force 63 46 (.fork 61 45 62))))))))),
    (0x6e0fe69fec056e66, .force 20 23 (.force 0 40 (.force 12 8 (.fork 28 19 44)))),
    (0x100010081100, .force 13 49 (.force 20 23 (.force 0 40 (.force 63 42 (.force 61 62 (.force 45 29 (.fork 41 1 33))))))),
    (0x10000900000, .force 28 19 (.force 12 44 (.force 0 8 (.force 63 42 (.force 61 62 (.force 13 49 (.fork 29 45 46))))))),
    (0x8100080001000000, .force 28 19 (.force 12 44 (.force 0 8 (.fork 20 23 40))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2082681000_28000015100008,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_2082681000_28000014110008,
     True.intro⟩

public theorem win_2002600090_30004020008008 : Winning 27 0x2002600090 0x30004020008008 :=
  nodePacked 0 1 false
    [(0x770fbb9fdd9f0c26, .force 8 12 (.fork 42 59 63)),
    (0x8800440000006240, .force 12 8 (.force 28 19 (.force 60 44 (.fork 20 23 40)))),
    (0x1100, .force 6 5 (.force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.force 32 48 (.fork 42 47 63)))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600091_70004020008008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600091_b0004020008008,
     True.intro⟩

public theorem win_2002600090_70004000008008 : Winning 27 0x2002600090 0x70004000008008 :=
  nodePacked 55 0 false
    [(0xff0fff1ffd0f7f67, .fork 23 20 39),
    (0x8000900000, .force 29 17 (.force 13 49 (.force 61 45 (.force 5 6 (.fork 1 9 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600090_b0004000008008 : Winning 27 0x2002600090 0xb0004000008008 :=
  nodePacked 54 0 false
    [(0xff07ff1f40007f67, .force 23 20 (.force 17 29 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x800809d9d0000, .force 5 6 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x20000000, .force 20 23 (.force 5 6 (.force 13 49 (.force 9 1 (.force 57 41 (.force 60 51 (.force 0 40 (.force 8 12 (.fork 42 59 63)))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_201a610000_1000000084881020,
     True.intro⟩

public theorem win_20026000c0_10004004008028 : Winning 27 0x20026000c0 0x10004004008028 :=
  nodePacked 0 1 false
    [(0x7763bb0bd90d3f06, .force 17 29 (.force 23 20 (.force 51 34 (.force 55 39 (.fork 63 42 59))))),
    (0x888009400100010, .force 17 29 (.force 19 28 (.force 16 18 (.force 42 63 (.fork 32 47 48))))),
    (0x400020020000, .force 20 23 (.force 28 19 (.force 16 24 (.force 32 48 (.fork 42 47 63))))),
    (0x8000040000800000, .force 17 29 (.force 19 28 (.force 16 18 (.force 34 51 (.force 32 48 (.force 33 35 (.fork 49 1 13)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000c1_1000400400c028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20026000c1_14004004008028,
     True.intro⟩

public theorem win_2002600108_80010e0000800000 : Winning 27 0x2002600108 0x80010e0000800000 :=
  nodePacked 40 0 false
    [(0x6ecef0df6006f6d7, .force 53 5 (.force 24 56 (.force 28 19 (.force 16 20 (.fork 26 27 31))))),
    (0x111000009d190820, .force 17 29 (.force 49 13 (.force 1 33 (.force 0 2 (.force 12 4 (.fork 51 34 38))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2402601004_8021444020000000,
     True.intro⟩

public theorem win_2002600108_80210a0000800000 : Winning 27 0x2002600108 0x80210a0000800000 :=
  nodePacked 58 0 false
    [(0x7346f1dff11f7077, .force 42 59 (.force 10 26 (.force 11 9 (.fork 7 15 52)))),
    (0x890000004008e80, .force 17 29 (.force 19 28 (.force 51 35 (.force 0 34 (.fork 12 4 38))))),
    (0x8000008000000, .force 7 52 (.force 11 15 (.force 10 9 (.fork 42 26 59))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_14804608000_1000222040100001,
     True.intro⟩

public theorem win_2002600140_8004000021011 : Winning 27 0x2002600140 0x8004000021011 :=
  nodePacked 34 1 false
    [(0x3033bb9bb9990aaa, .force 42 59 (.force 2 62 (.force 10 14 (.force 26 58 (.fork 18 30 50))))),
    (0x4544000044040004, .force 49 13 (.force 53 5 (.force 42 59 (.force 32 47 (.force 33 35 (.force 41 45 (.fork 57 9 61))))))),
    (0x20040000000e400, .force 19 28 (.force 23 20 (.force 27 31 (.force 42 59 (.force 2 62 (.force 18 50 (.fork 26 24 30))))))),
    (0x8880040000000000, .force 5 53 (.force 20 23 (.force 13 49 (.force 1 9 (.force 28 19 (.force 16 24 (.force 31 26 (.force 29 30 (.fork 61 41 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600208_2080000000800e0 : Winning 27 0x2002600208 0x2080000000800e0 :=
  nodePacked 4 0 false
    [(0xed67fd0f7507fd07, .force 60 41 (.force 20 23 (.force 36 52 (.fork 38 39 55)))),
    (0x9002d088900000, .force 17 29 (.force 49 13 (.force 1 33 (.force 0 2 (.force 8 12 (.fork 42 59 63))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600218_12080000000800e0,
     True.intro⟩

public theorem win_2002600208_1000020000100043 : Winning 27 0x2002600208 0x1000020000100043 :=
  nodePacked 40 2 false
    [(0xeee4ec85e8840524, .force 13 49 (.force 7 52 (.force 15 11 (.force 19 28 (.force 51 35 (.fork 12 14 38)))))),
    (0x11000100400c890, .force 5 53 (.force 17 29 (.force 19 28 (.force 49 13 (.force 51 35 (.force 48 50 (.fork 18 16 33))))))),
    (0xa104a100b3000, .force 5 53 (.force 7 52 (.force 11 15 (.force 8 10 (.force 59 42 (.force 27 43 (.fork 24 26 56))))))),
    (0x1000001000000, .force 5 53 (.force 17 29 (.force 19 28 (.force 16 18 (.force 31 26 (.force 23 27 (.force 63 43 (.force 15 47 (.fork 7 11 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600208_1208000000080060 : Winning 27 0x2002600208 0x1208000000080060 :=
  nodePacked 54 0 false
    [(0xed07ff0f7507fd07, .force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 53)))),
    (0xa000d088900010, .force 7 52 (.force 49 13 (.force 15 11 (.force 48 26 (.force 33 18 (.fork 17 1 29)))))),
    (0x10000000000000, .force 49 13 (.force 23 20 (.force 17 29 (.force 1 33 (.force 63 43 (.fork 0 2 42))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2242600008_10002000000e8080,
     True.intro⟩

public theorem win_2002600208_1208000800080040 : Winning 27 0x2002600208 0x1208000800080040 :=
  nodePacked 54 0 false
    [(0xed07ffd7fd97fd07, .force 52 7 (.fork 53 5 55)),
    (0xb00000000000b0, .force 49 13 (.force 23 20 (.force 17 29 (.force 1 33 (.force 63 43 (.fork 0 2 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600280_10020000108028 : Winning 27 0x2002600280 0x10020000108028 :=
  nodePacked 0 1 false
    [(0x7fee31cc0d006d46, .force 17 29 (.force 19 28 (.force 16 18 (.force 42 63 (.fork 32 47 48))))),
    (0x1000, .force 13 49 (.force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.force 39 23 (.fork 38 4 36))))))),
    (0x18003d00d0000, .force 13 49 (.force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.force 39 23 (.fork 38 4 12))))))),
    (0x20020000, .force 42 63 (.force 2 62 (.force 8 59 (.force 10 11 (.force 6 14 (.force 38 54 (.fork 4 12 55))))))),
    (0x80004c0000800000, .force 17 29 (.force 19 28 (.force 16 18 (.force 31 26 (.force 48 32 (.force 49 13 (.fork 51 34 50)))))))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600281_10020000108038,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600281_10021000108028,
     True.intro⟩

public theorem win_2002600404_421040004001000 : Winning 27 0x2002600404 0x421040004001000 :=
  nodePacked 63 0 false
    [(0x6a0afb8ff89f0b0b, .force 7 52 (.force 6 14 (.force 4 5 (.fork 38 54 55)))),
    (0x1000000000000010, .force 23 20 (.force 3 43 (.force 0 1 (.force 15 5 (.fork 7 11 52))))),
    (0x1d400400000e0e0, .force 23 20 (.force 3 43 (.force 1 0 (.fork 41 60 61))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20c06201000_8401444020000000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20c06201000_8021444020000000,
     True.intro⟩

public theorem win_2002600404_8420040004001000 : Winning 27 0x2002600404 0x8420040004001000 :=
  nodePacked 48 0 false
    [(0x7b0afb9fd99d0b0b, .force 29 17 (.force 6 14 (.force 7 52 (.force 4 5 (.fork 38 54 55))))),
    (0xd400400002e0f0, .force 20 23 (.force 28 19 (.force 16 24 (.force 0 32 (.force 3 1 (.fork 60 40 41))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402601004_8021444020000000,
     True.intro⟩

public theorem win_2002600440_44000018021 : Winning 27 0x2002600440 0x44000018021 :=
  nodePacked 48 1 false
    [(0xeeeea993ed906116, .force 52 7 (.force 28 19 (.force 60 56 (.force 12 44 (.fork 3 9 41))))),
    (0x8, .force 17 29 (.force 19 28 (.force 49 13 (.force 1 33 (.force 51 50 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 52 7 56))))))))),
    (0x1110000000000880, .force 17 29 (.force 19 28 (.force 49 13 (.force 51 50 (.force 3 35 (.fork 33 1 18)))))),
    (0x100810001200, .force 2 14 (.force 13 49 (.force 52 7 (.force 29 17 (.force 45 61 (.force 60 56 (.fork 41 3 33))))))),
    (0x60000, .force 52 7 (.force 60 56 (.force 3 41 (.force 12 9 (.fork 28 19 44))))),
    (0x80000, .force 2 14 (.force 17 29 (.force 52 7 (.force 60 56 (.force 3 41 (.force 33 18 (.fork 49 1 13))))))),
    (0x20000000000, .force 2 14 (.force 20 23 (.force 52 7 (.force 36 4 (.force 12 24 (.force 28 19 (.fork 60 44 56)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402641000_8040004020411,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402641000_408040004020011,
     True.intro⟩

public theorem win_2002600440_44000028021 : Winning 27 0x2002600440 0x44000028021 :=
  nodePacked 51 1 false
    [(0xedf7a993ed950886, .force 19 28 (.force 3 35 (.force 9 12 (.fork 41 57 60)))),
    (0x810080010, .force 49 13 (.force 48 50 (.force 52 7 (.force 60 56 (.force 57 54 (.fork 41 3 9)))))),
    (0x200120000007300, .force 7 52 (.force 19 28 (.force 23 20 (.force 55 39 (.force 63 59 (.fork 3 35 43)))))),
    (0x1000000000000000, .force 19 28 (.force 3 35 (.force 49 13 (.force 48 50 (.force 20 23 (.force 52 7 (.force 36 4 (.fork 12 9 24))))))))]
    [3, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402648000_8040004020029,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402648000_8040004020421,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402648000_408040004020021,
     True.intro⟩

public theorem win_2002600440_44000808021 : Winning 27 0x2002600440 0x44000808021 :=
  nodePacked 46 1 false
    [(0xa, .force 17 29 (.force 19 28 (.force 18 16 (.force 30 26 (.fork 14 2 62))))),
    (0x4000000044054004, .force 29 17 (.force 12 63 (.force 3 9 (.force 60 41 (.fork 28 19 44))))),
    (0xbfffbb9f09123b90, .force 14 2 (.force 30 62 (.force 28 19 (.force 31 29 (.fork 26 16 18))))),
    (0x90080000, .force 13 49 (.force 14 2 (.force 7 52 (.force 29 17 (.force 61 45 (.force 63 12 (.fork 62 30 60)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600600_60040101048,
     True.intro⟩

public theorem win_2002600440_44010008021 : Winning 27 0x2002600440 0x44010008021 :=
  nodePacked 41 1 false
    [(0xedffb99bed9f6996, .force 9 57 (.fork 3 12 60)),
    (0x1200000000001208, .force 13 49 (.force 45 33 (.fork 29 17 61)))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2606600000_8070000020081,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2606600000_80e0000020081,
     True.intro⟩

public theorem win_2002600440_44020008021 : Winning 27 0x2002600440 0x44020008021 :=
  nodePacked 12 1 false
    [(0xefffa993cd976996, .force 28 19 (.force 60 44 (.fork 3 9 41))),
    (0x8, .force 13 49 (.force 20 23 (.force 28 19 (.force 24 16 (.force 48 36 (.force 60 44 (.fork 52 7 56))))))),
    (0x1000120800000200, .force 20 23 (.force 52 7 (.force 36 4 (.force 24 48 (.fork 28 16 19))))),
    (0x10080000, .force 13 49 (.force 3 9 (.force 20 23 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 60 41 56)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600608_70000808021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600608_e0000808021,
     True.intro⟩

public theorem win_2002600440_44080008021 : Winning 27 0x2002600440 0x44080008021 :=
  nodePacked 46 1 false
    [(0x2, .force 29 17 (.force 23 20 (.force 63 12 (.force 14 2 (.force 3 43 (.force 62 30 (.fork 60 41 61))))))),
    (0x40000000540d4004, .force 13 49 (.force 29 17 (.force 23 20 (.force 45 61 (.force 63 12 (.force 3 43 (.fork 41 33 60))))))),
    (0x8, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.force 14 2 (.force 63 12 (.fork 62 30 60))))))),
    (0x3fff3b9f09903b90, .force 14 2 (.force 17 29 (.force 30 62 (.force 18 26 (.fork 19 16 28))))),
    (0x20020000, .force 14 2 (.force 20 23 (.force 30 62 (.force 26 18 (.force 24 27 (.force 19 28 (.force 52 7 (.force 36 4 (.force 12 48 (.force 3 9 (.force 41 60 (.force 45 33 (.force 56 11 (.force 40 8 (.fork 44 32 47)))))))))))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600600_160010001048,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600600_1000060010001048,
     True.intro⟩

public theorem win_2002600440_44400008021 : Winning 27 0x2002600440 0x44400008021 :=
  nodePacked 46 1 false
    [(0x400400004000400e, .force 17 29 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0xbff3bb9b0d913b90, .force 14 2 (.force 28 19 (.force 30 62 (.fork 29 17 31)))),
    (0x40000, .force 28 19 (.force 20 23 (.force 16 24 (.force 31 26 (.fork 29 17 30))))),
    (0x80000, .force 14 2 (.force 17 29 (.force 52 7 (.force 49 13 (.force 1 33 (.force 61 41 (.force 57 53 (.force 62 30 (.force 60 63 (.force 48 56 (.fork 51 50 54))))))))))),
    (0x20000000, .force 13 49 (.force 14 2 (.force 28 19 (.force 20 23 (.force 24 16 (.force 30 62 (.fork 26 18 27))))))),
    (0x8000080000000, .force 17 29 (.force 14 2 (.force 30 62 (.force 18 26 (.fork 19 16 28)))))]
    [17, 28] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600600_e0000801048,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004600600_e0000011048,
     True.intro⟩

public theorem win_2002600440_444000008021 : Winning 27 0x2002600440 0x444000008021 :=
  nodePacked 34 1 false
    [(0x7ffabb9a0c802b9a, .force 17 29 (.force 19 28 (.force 18 16 (.fork 2 14 50)))),
    (0x8005000100045004, .force 20 23 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0x20020000, .force 2 14 (.force 7 52 (.force 19 28 (.force 23 20 (.force 31 27 (.force 18 50 (.fork 26 16 30))))))),
    (0x81100000, .force 2 14 (.force 13 49 (.force 19 28 (.force 29 17 (.force 45 61 (.force 33 41 (.force 35 32 (.force 3 51 (.fork 18 48 50))))))))),
    (0x40000000, .force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))]
    [16, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402600440_444000018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402600440_444000088021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402600440_444010008021,
     True.intro⟩

public theorem win_2002600802_10002000400b000 : Winning 27 0x2002600802 0x10002000400b000 :=
  nodePacked 14 0 false
    [(0xee46fd0ff10f070d, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x800010, .force 17 29 (.force 19 28 (.force 18 16 (.force 33 49 (.force 3 48 (.force 0 2 (.fork 51 34 35))))))),
    (0xb900d0000000e0, .force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.force 42 8 (.force 2 62 (.fork 0 3 63))))))),
    (0x1000000008100000, .force 52 7 (.force 53 5 (.force 54 55 (.force 6 38 (.force 2 10 (.force 0 3 (.fork 42 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_400400c088 : Winning 27 0x2002600810 0x400400c088 :=
  nodePacked 50 0 false
    [(0xddd9dd9fd99d0505, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2222220020000262, .force 20 23 (.force 36 52 (.force 28 19 (.force 24 16 (.force 12 48 (.force 0 8 (.fork 60 40 44))))))),
    (0x21000, .force 13 49 (.force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.force 8 42 (.force 5 53 (.fork 9 1 10))))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2802614000_e004004080008,
     True.intro⟩

public theorem win_2002600810_401000808a : Winning 27 0x2002600810 0x401000808a :=
  nodePacked 0 2 false
    [(0x77ff739f6d1f6664, .force 42 63 (.fork 8 12 59)),
    (0x1100, .force 5 53 (.force 13 49 (.force 20 23 (.force 60 40 (.force 63 42 (.force 61 62 (.fork 29 17 45))))))),
    (0x88008c0080800000, .force 8 12 (.force 9 10 (.force 53 5 (.force 57 41 (.fork 49 13 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_40100080a8 : Winning 27 0x2002600810 0x40100080a8 :=
  nodePacked 0 1 false
    [(0x77ff739f6d1f6646, .force 42 63 (.fork 8 12 59)),
    (0x1100, .force 13 49 (.force 20 23 (.force 29 17 (.force 60 40 (.force 61 45 (.fork 63 42 62)))))),
    (0x88008c0080800000, .force 8 12 (.force 9 10 (.force 13 49 (.force 29 17 (.force 41 57 (.fork 45 33 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_401000a088 : Winning 27 0x2002600810 0x401000a088 :=
  nodePacked 12 0 false
    [(0x101, .force 29 17 (.force 20 23 (.force 63 46 (.force 36 52 (.force 48 24 (.fork 53 5 58)))))),
    (0x7fffbb9fcd9d4666, .force 0 8 (.force 29 17 (.fork 63 42 46))),
    (0x8000400020020000, .force 5 53 (.force 8 0 (.force 9 10 (.force 41 57 (.force 26 56 (.force 27 24 (.fork 59 42 43))))))),
    (0x40000000000, .force 53 5 (.force 20 23 (.force 36 52 (.force 48 24 (.force 63 58 (.fork 29 17 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_4010028088 : Winning 27 0x2002600810 0x4010028088 :=
  nodePacked 8 0 false
    [(0x8800040000001001, .force 5 53 (.force 9 10 (.fork 13 1 49))),
    (0x77fffb9fed9d6666, .force 42 59 (.fork 0 12 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_2004010008088 : Winning 27 0x2002600810 0x2004010008088 :=
  nodePacked 8 0 false
    [(0x8800040000000001, .force 5 53 (.force 9 10 (.force 1 13 (.fork 41 57 61)))),
    (0x77fdfb9fed9f6666, .force 42 59 (.fork 0 12 63)),
    (0x1000, .force 23 20 (.force 59 42 (.force 27 43 (.force 31 19 (.fork 26 16 24)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_4004004008088 : Winning 27 0x2002600810 0x4004004008088 :=
  nodePacked 14 0 false
    [(0xcfd0dd9d999d1545, .force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x20000002, .force 20 23 (.force 28 19 (.force 24 16 (.force 36 52 (.force 12 48 (.force 0 8 (.fork 60 40 44))))))),
    (0x3023220200002220, .force 28 19 (.force 29 17 (.force 30 31 (.force 62 46 (.force 42 2 (.force 8 59 (.fork 0 12 63))))))),
    (0x8000040020000, .force 49 13 (.force 53 5 (.force 57 61 (.force 9 41 (.force 8 10 (.force 0 12 (.fork 42 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_1000004040008088 : Winning 27 0x2002600810 0x1000004040008088 :=
  nodePacked 45 0 false
    [(0xcffddf9f9d9d5767, .force 29 17 (.fork 13 49 61)),
    (0x2002000020022000, .force 28 19 (.force 20 23 (.force 41 33 (.force 26 56 (.fork 24 16 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_1000020040008088 : Winning 27 0x2002600810 0x1000020040008088 :=
  nodePacked 45 0 false
    [(0xcffddddf9d9d5767, .force 29 17 (.fork 13 49 61)),
    (0x2002000020022000, .force 20 23 (.force 36 52 (.fork 38 39 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_1000204000008088 : Winning 27 0x2002600810 0x1000204000008088 :=
  nodePacked 30 0 false
    [(0xefffdf9f0d957767, .force 29 17 (.fork 28 19 31)),
    (0xb00a0000, .force 5 53 (.force 13 49 (.force 26 18 (.force 41 56 (.fork 1 9 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_1000220000008088 : Winning 27 0x2002600810 0x1000220000008088 :=
  nodePacked 30 0 false
    [(0xefffdddf0d957767, .force 29 17 (.fork 28 19 31)),
    (0xb00a0000, .force 20 23 (.force 36 52 (.fork 38 39 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600810_2000004010008088 : Winning 27 0x2002600810 0x2000004010008088 :=
  nodePacked 8 0 false
    [(0x8800040000001001, .force 5 53 (.force 9 10 (.fork 13 1 49))),
    (0x57fffb9fed9f6666, .force 42 59 (.fork 0 12 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600820_2000000000808b : Winning 27 0x2002600820 0x2000000000808b :=
  nodePacked 2 4 false
    [(0x48000c0008001110, .force 29 17 (.force 28 19 (.force 31 30 (.force 16 26 (.fork 20 23 24))))),
    (0xb7dff3df65076640, .force 42 62 (.force 59 8 (.force 19 28 (.force 27 43 (.fork 23 20 31))))),
    (0x90980000, .force 17 29 (.force 42 62 (.force 8 59 (.force 9 10 (.force 41 57 (.force 56 26 (.fork 40 24 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600820_2000000000808d : Winning 27 0x2002600820 0x2000000000808d :=
  nodePacked 1 4 false
    [(0xffddffdffd9f5550, .fork 13 9 49),
    (0x2000000002200, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600820_20000020008089 : Winning 27 0x2002600820 0x20000020008089 :=
  nodePacked 1 2 false
    [(0xffddffdfdd9f5554, .fork 13 9 49),
    (0x2200, .force 20 23 (.force 28 19 (.force 16 24 (.force 41 61 (.force 45 33 (.fork 26 31 56)))))),
    (0x2000000000000, .force 9 13 (.fork 41 57 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_400000808b : Winning 27 0x2002600840 0x400000808b :=
  nodePacked 2 4 false
    [(0xb7fffb9ffd9f3010, .force 42 62 (.force 8 59 (.fork 10 9 14))),
    (0x20, .force 10 14 (.force 42 62 (.fork 8 9 59))),
    (0x4800040000004700, .force 5 53 (.force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_400000808d : Winning 27 0x2002600840 0x400000808d :=
  nodePacked 1 4 false
    [(0xffddff9ffd9f5510, .force 5 53 (.fork 13 9 49)),
    (0x22000000002200, .force 19 28 (.force 23 20 (.force 27 31 (.force 41 61 (.fork 26 24 56)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600842_40000080ad,
     True.intro⟩

public theorem win_2002600840_40000080a9 : Winning 27 0x2002600840 0x40000080a9 :=
  nodePacked 10 1 false
    [(0x2, .force 2 14 (.force 42 62 (.fork 8 9 59))),
    (0xb7fffb9ffd9f1010, .force 8 9 (.force 42 59 (.fork 2 14 62))),
    (0x4800040000006300, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600c40_40000080ad,
     True.intro⟩

public theorem win_2002600840_400400a088 : Winning 27 0x2002600840 0x400400a088 :=
  nodePacked 14 0 false
    [(0x3ff73b9301101333, .force 28 19 (.force 29 17 (.force 30 31 (.force 62 46 (.fork 2 10 42))))),
    (0x400, .force 19 28 (.force 23 20 (.force 27 31 (.force 29 17 (.force 59 43 (.force 42 8 (.force 62 2 (.force 46 30 (.fork 63 0 12))))))))),
    (0xc008800860070000, .force 5 53 (.force 10 2 (.force 8 9 (.force 23 20 (.force 59 42 (.force 27 43 (.fork 19 28 31))))))),
    (0x10080000, .force 2 10 (.force 42 62 (.force 0 63 (.force 59 8 (.force 43 27 (.force 40 41 (.fork 20 23 60))))))),
    (0x400408800000, .force 2 10 (.force 17 29 (.force 19 28 (.force 16 18 (.force 42 62 (.force 32 47 (.fork 0 48 63))))))),
    (0x80000000, .force 2 10 (.force 5 53 (.force 17 29 (.force 42 62 (.force 0 63 (.force 47 32 (.force 34 51 (.force 18 50 (.fork 19 16 28))))))))),
    (0x40000000000, .force 10 2 (.force 23 20 (.force 9 8 (.force 28 19 (.force 29 17 (.force 30 31 (.force 46 62 (.force 53 5 (.force 57 41 (.force 49 61 (.force 63 12 (.force 48 58 (.force 51 50 (.force 54 60 (.fork 55 52 59)))))))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002604840_400400a08c,
     True.intro⟩

public theorem win_2002600840_400400c088 : Winning 27 0x2002600840 0x400400c088 :=
  nodePacked 50 0 false
    [(0xddd9dd9fd99d1515, .force 13 49 (.force 5 53 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2222220000000222, .force 17 29 (.force 19 28 (.force 18 16 (.force 2 34 (.force 42 62 (.force 59 8 (.force 27 43 (.fork 23 20 31)))))))),
    (0x20000, .force 13 49 (.force 19 28 (.force 5 53 (.force 23 20 (.force 27 31 (.force 59 43 (.force 8 42 (.fork 9 1 10)))))))),
    (0x20000000, .force 19 28 (.force 5 53 (.force 23 20 (.force 13 49 (.force 9 1 (.force 8 10 (.force 57 41 (.force 59 42 (.force 58 56 (.fork 27 31 43))))))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2802644000_e004004080008,
     True.intro⟩

public theorem win_2002600840_401000808a : Winning 27 0x2002600840 0x401000808a :=
  nodePacked 42 0 false
    [(0xb7fffb9fed9f3031, .force 2 62 (.force 8 59 (.fork 10 9 14))),
    (0x4000000000004604, .force 0 63 (.force 59 8 (.force 20 23 (.force 43 27 (.fork 40 41 60))))),
    (0x800000000000100, .force 2 62 (.force 10 14 (.force 53 5 (.force 63 0 (.fork 58 26 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_40100080a8 : Winning 27 0x2002600840 0x40100080a8 :=
  nodePacked 10 0 false
    [(0xb7fffb9fed9f1011, .force 8 9 (.force 42 59 (.fork 2 14 62))),
    (0x302, .force 29 17 (.force 2 14 (.force 42 62 (.force 26 58 (.force 27 24 (.force 43 59 (.fork 41 40 56))))))),
    (0x4800040000004004, .force 29 17 (.force 9 8 (.force 41 57 (.force 13 49 (.fork 61 1 45))))),
    (0x2000, .force 9 8 (.force 14 2 (.force 29 17 (.force 41 57 (.force 26 56 (.force 30 18 (.force 46 62 (.force 63 12 (.fork 42 0 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_401000a088 : Winning 27 0x2002600840 0x401000a088 :=
  nodePacked 12 0 false
    [(0x37f7bb9b8d9d0012, .force 29 17 (.force 63 46 (.force 42 0 (.force 2 62 (.force 8 59 (.fork 10 9 14)))))),
    (0x4008000000004004, .force 29 17 (.force 20 23 (.force 63 46 (.force 53 5 (.force 48 58 (.force 36 24 (.force 4 52 (.fork 0 8 42)))))))),
    (0x800000040000100, .force 29 17 (.force 53 5 (.force 63 46 (.force 58 48 (.force 42 0 (.force 10 26 (.fork 2 14 62))))))),
    (0x600, .force 5 53 (.force 23 20 (.force 29 17 (.force 63 46 (.force 42 0 (.force 59 8 (.force 27 43 (.force 31 19 (.fork 26 16 24)))))))))]
    [0, 5, 17, 29, 34, 42, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002601840_401000a089,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002601840_401000a0a8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002601840_401002a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002601840_403000a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002601840_441000a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002601840_4401000a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002601840_40401000a088,
     moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e01840_800000401010a088),
     True.intro⟩

public theorem win_2002600840_4010028088 : Winning 27 0x2002600840 0x4010028088 :=
  nodePacked 42 0 false
    [(0xb7fffb9fed9d3033, .force 2 62 (.force 8 59 (.fork 10 9 14))),
    (0x4000000000004604, .force 0 63 (.force 59 8 (.force 20 23 (.force 43 27 (.fork 40 41 60))))),
    (0x800000000000100, .force 2 62 (.force 10 14 (.force 53 5 (.force 63 0 (.fork 58 26 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_4020008089 : Winning 27 0x2002600840 0x4020008089 :=
  nodePacked 2 1 false
    [(0x2206000004006602, .force 5 53 (.force 19 28 (.force 42 62 (.force 59 8 (.force 27 43 (.fork 23 20 31)))))),
    (0xddd9ff9fd99f1010, .force 5 53 (.force 10 14 (.force 13 49 (.fork 9 1 8)))),
    (0x20000000000120, .force 10 14 (.force 13 49 (.force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.fork 26 16 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_4200048088 : Winning 27 0x2002600840 0x4200048088 :=
  nodePacked 48 0 false
    [(0xdddcdd9ddd905515, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2222220000002222, .force 20 23 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30))))),
    (0x200b0000, .force 49 13 (.force 51 50 (.force 23 20 (.force 53 5 (.force 63 58 (.force 59 55 (.fork 42 0 8)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_24010008088 : Winning 27 0x2002600840 0x24010008088 :=
  nodePacked 27 0 false
    [(0xfff7ed9760067737, .force 23 20 (.force 31 19 (.fork 26 16 24))),
    (0x8000085990000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.fork 59 42 43)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600840_24810008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600840_124010008088,
     True.intro⟩

public theorem win_2002600840_404400008088 : Winning 27 0x2002600840 0x404400008088 :=
  nodePacked 42 0 false
    [(0xf7ffb39b65077637, .force 19 28 (.force 59 8 (.force 27 43 (.fork 23 20 31)))),
    (0x800080098980100, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_1004000048088 : Winning 27 0x2002600840 0x1004000048088 :=
  nodePacked 33 0 false
    [(0xfffcff9ddd995735, .force 17 29 (.fork 49 1 13)),
    (0x2000020022002, .force 19 28 (.force 23 20 (.force 31 27 (.force 41 45 (.fork 26 16 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_1004200008088 : Winning 27 0x2002600840 0x1004200008088 :=
  nodePacked 18 0 false
    [(0xfffeff9dcd907737, .force 17 29 (.fork 19 16 28)),
    (0x300b0000, .force 5 53 (.force 26 30 (.force 41 56 (.force 1 61 (.fork 9 13 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_2004004008088 : Winning 27 0x2002600840 0x2004004008088 :=
  nodePacked 14 0 false
    [(0x2220020000002321, .force 28 19 (.force 29 17 (.force 30 31 (.force 62 46 (.fork 2 10 42))))),
    (0x2, .force 2 10 (.force 5 53 (.force 19 28 (.force 23 20 (.force 27 31 (.force 42 62 (.fork 59 8 43))))))),
    (0xddddfd9ff99f1010, .force 5 53 (.force 10 2 (.force 9 8 (.force 1 13 (.fork 41 57 61))))),
    (0x400, .force 19 28 (.force 23 20 (.force 27 31 (.force 29 17 (.force 59 43 (.force 42 8 (.force 62 2 (.force 46 30 (.fork 63 0 12)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002604840_200400400808c,
     True.intro⟩

public theorem win_2002600840_2004010008088 : Winning 27 0x2002600840 0x2004010008088 :=
  nodePacked 42 0 false
    [(0xb7fdfb9fed9f3033, .force 2 62 (.force 8 59 (.fork 10 9 14))),
    (0x4000000000004604, .force 0 63 (.force 59 8 (.force 20 23 (.force 43 27 (.fork 40 41 60))))),
    (0x800000000000100, .force 2 62 (.force 10 14 (.force 53 5 (.force 63 0 (.fork 58 26 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_4004004008088 : Winning 27 0x2002600840 0x4004004008088 :=
  nodePacked 14 0 false
    [(0x22000000002323, .force 28 19 (.force 29 17 (.force 30 31 (.force 62 46 (.fork 2 10 42))))),
    (0x400040404, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0xffd9ff9bf99b1010, .force 5 53 (.force 10 2 (.force 9 8 (.fork 13 1 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_20004010008088 : Winning 27 0x2002600840 0x20004010008088 :=
  nodePacked 42 0 false
    [(0xb7dffb9fed9f3033, .force 2 62 (.force 8 59 (.fork 10 9 14))),
    (0x4000000000004604, .force 0 63 (.force 59 8 (.force 20 23 (.force 43 27 (.fork 40 41 60))))),
    (0x800000000000100, .force 13 49 (.force 29 17 (.force 63 0 (.force 61 45 (.fork 62 2 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_40000200048088 : Winning 27 0x2002600840 0x40000200048088 :=
  nodePacked 48 0 false
    [(0xdd0cdddddd995515, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x2232220000002222, .force 20 23 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30))))),
    (0x80000020020000, .force 53 5 (.force 23 20 (.force 63 58 (.force 0 42 (.force 16 32 (.force 19 28 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_41000000048088 : Winning 27 0x2002600840 0x41000000048088 :=
  nodePacked 33 0 false
    [(0xffbcffdddd995735, .force 17 29 (.fork 49 1 13)),
    (0x2000020022002, .force 19 28 (.force 23 20 (.force 31 27 (.force 41 45 (.fork 26 16 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_2000004010008088 : Winning 27 0x2002600840 0x2000004010008088 :=
  nodePacked 42 0 false
    [(0xd5ddfb9fed9f5015, .force 5 53 (.force 8 59 (.force 9 10 (.fork 13 1 49)))),
    (0x222000000002622, .force 0 63 (.force 59 8 (.force 20 23 (.force 43 27 (.fork 40 41 60))))),
    (0x800000000000100, .force 2 62 (.force 10 14 (.force 53 5 (.force 63 0 (.fork 58 26 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600840_4044000000008088 : Winning 27 0x2002600840 0x4044000000008088 :=
  nodePacked 58 0 false
    [(0x2223220200047423, .force 28 19 (.force 20 23 (.force 16 24 (.force 29 17 (.fork 31 26 30))))),
    (0x9998dddddd990314, .force 53 5 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 61 41 57))))),
    (0x20020000, .force 53 5 (.force 63 48 (.force 42 0 (.force 10 26 (.fork 8 9 59)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
