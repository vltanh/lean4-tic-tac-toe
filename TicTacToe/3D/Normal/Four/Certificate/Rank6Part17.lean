module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200301009_1000222000008002 : Winning 27 0x200301009 0x1000222000008002 :=
  nodePacked 30 2 false
    [(0x6ffe50dcbb0f6ff4, .force 63 42 (.fork 23 22 43)),
    (0x80008d0104c00000, .force 48 18 (.force 4 8 (.fork 36 24 52)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240301009_1001222000008002,
     True.intro⟩

public theorem win_200301009_1000222040000002 : Winning 27 0x200301009 0x1000222040000002 :=
  nodePacked 15 2 false
    [(0x6fff50dcbf0f6ff4, .force 63 42 (.fork 23 22 43)),
    (0x80008d0100c00000, .force 4 8 (.force 5 10 (.fork 6 7 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200381001_b000800040008 : Winning 27 0x200381001 0xb000800040008 :=
  nodePacked 50 1 false
    [(0x6ff0e6f5ed03eff6, .force 22 23 (.force 60 40 (.fork 28 25 44))),
    (0x8000000000c00000, .force 60 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 38 14 (.fork 4 8 55)))))),
    (0x1000190012000000, .force 4 8 (.force 38 55 (.force 26 14 (.force 31 16 (.fork 23 22 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200381001_d000800040008 : Winning 27 0x200381001 0xd000800040008 :=
  nodePacked 49 1 false
    [(0x8000440022020002, .force 60 40 (.force 28 44 (.force 16 24 (.force 23 22 (.fork 31 26 27))))),
    (0x7ff0bbf1ddc1eff0, .force 17 1 (.force 29 25 (.fork 63 42 46)))]
    [2, 34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200612201_222222002000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200612201_2202222002000000,
     True.intro⟩

public theorem win_200400c09_24004004044 : Winning 27 0x200400c09 0x24004004044 :=
  nodePacked 50 1 false
    [(0xfffbedb5fbbf3312, .fork 15 5 7),
    (0x80a0, .force 48 18 (.force 51 49 (.force 35 19 (.fork 34 17 32))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_300202409_2042002020102,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_300202409_802042002020002,
     True.intro⟩

public theorem win_200400c09_4020004004044 : Winning 27 0x200400c09 0x4020004004044 :=
  nodePacked 38 1 false
    [(0xfffbfdb9fbbb3312, .fork 15 5 7),
    (0x4000000a0, .force 18 48 (.force 8 9 (.force 4 12 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))),
    (0x8000, .force 8 9 (.force 12 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_302200409_2042000022022,
     True.intro⟩

public theorem win_200408029_2000022000000482 : Winning 27 0x200408029 0x2000022000000482 :=
  nodePacked 21 2 false
    [(0x5ffff1ddff0f7b54, .force 23 20 (.fork 63 42 43)),
    (0x80000900000, .force 18 48 (.force 26 30 (.force 31 16 (.fork 63 42 47)))),
    (0x8000040000000000, .force 18 48 (.force 20 23 (.force 26 30 (.force 16 31 (.force 19 17 (.fork 28 24 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408029_2000022000000484 : Winning 27 0x200408029 0x2000022000000484 :=
  nodePacked 21 1 false
    [(0x5ffff1ddff0f3b12, .force 23 20 (.fork 63 42 43)),
    (0x80000900000, .force 18 48 (.force 26 30 (.force 31 16 (.fork 63 42 47)))),
    (0x8000040000000000, .force 18 48 (.force 20 23 (.force 26 30 (.force 16 31 (.force 19 17 (.fork 28 24 25))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200608029_20000220000004c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200608029_2000022000004484,
     True.intro⟩

public theorem win_200408029_2000022000040480 : Winning 27 0x200408029 0x2000022000040480 :=
  nodePacked 21 1 false
    [(0x5ffff1ddff0b7b56, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 1 2 (.force 17 49 (.force 25 29 (.force 19 28 (.fork 51 34 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408049_b000400020002 : Winning 27 0x200408049 0xb000400020002 :=
  nodePacked 50 2 false
    [(0xfff0fff9ffbd7304, .force 7 11 (.fork 5 4 10)),
    (0xcb0, .force 38 54 (.force 14 26 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409041_111000000040028 : Winning 27 0x200409041 0x111000000040028 :=
  nodePacked 60 1 false
    [(0xee06efbdedb36f96, .force 38 54 (.force 28 44 (.fork 25 19 51))),
    (0xe8104012080000, .force 14 13 (.force 30 45 (.force 2 10 (.fork 62 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409041_1011000000040028 : Winning 27 0x200409041 0x1011000000040028 :=
  nodePacked 56 1 false
    [(0x6e06bbb9dd906e86, .force 38 54 (.force 51 25 (.force 34 17 (.force 42 46 (.force 4 8 (.fork 21 55 63)))))),
    (0x8000440020290110, .force 14 13 (.force 38 54 (.force 26 50 (.force 41 11 (.force 35 44 (.force 34 32 (.fork 51 17 25))))))),
    (0xe8004402020000, .force 8 4 (.force 40 24 (.force 14 13 (.force 2 10 (.force 42 62 (.force 41 43 (.force 37 45 (.force 47 32 (.fork 63 21 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409041_1011020000040008 : Winning 27 0x200409041 0x1011020000040008 :=
  nodePacked 56 1 false
    [(0xeeeefdfdffbb0b92, .force 14 13 (.fork 10 2 5)),
    (0x6424, .force 4 8 (.force 38 54 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 21 55 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409041_1101000000040028 : Winning 27 0x200409041 0x1101000000040028 :=
  nodePacked 52 1 false
    [(0xeea6ff0df5bb6f16, .force 37 7 (.force 38 54 (.force 51 25 (.fork 39 27 36)))),
    (0x48006002000080, .force 4 8 (.force 14 13 (.force 2 10 (.force 20 36 (.force 21 23 (.fork 42 62 63)))))),
    (0x9008000000, .force 38 54 (.force 37 7 (.force 13 14 (.fork 25 49 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409041_1101020000040008 : Winning 27 0x200409041 0x1101020000040008 :=
  nodePacked 52 1 false
    [(0xeeeefdfdfbbb0392, .force 14 13 (.fork 10 2 5)),
    (0x6424, .force 38 54 (.force 37 7 (.force 39 36 (.fork 51 25 27))))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800601210_248124002000000,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800601210_1208124002000000,
     True.intro⟩

public theorem win_200409041_8001000000840028 : Winning 27 0x200409041 0x8001000000840028 :=
  nodePacked 43 1 false
    [(0x7b96773070316f96, .force 38 54 (.force 51 25 (.force 39 27 (.force 35 47 (.fork 34 17 32))))),
    (0x808d8d0a0000, .force 14 13 (.force 8 4 (.force 2 10 (.force 38 54 (.force 42 62 (.fork 25 51 59)))))),
    (0x48004002000000, .force 14 13 (.force 2 10 (.force 42 62 (.force 40 41 (.force 60 20 (.force 44 28 (.force 45 30 (.force 47 46 (.fork 32 36 37)))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2048001029_1048208000008040,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2048001029_1048208000008200,
     True.intro⟩

public theorem win_200409041_8001000000840408 : Winning 27 0x200409041 0x8001000000840408 :=
  nodePacked 43 1 false
    [(0x7b967730d5106bb6, .force 38 54 (.force 51 25 (.force 34 17 (.force 35 32 (.fork 39 27 47))))),
    (0x808d282b0000, .force 4 8 (.force 13 14 (.force 7 5 (.force 38 54 (.force 37 52 (.fork 25 49 51)))))),
    (0x48004002000000, .force 4 8 (.force 7 5 (.force 37 52 (.force 45 41 (.force 60 30 (.force 44 28 (.force 40 20 (.force 32 36 (.fork 47 42 46)))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2048001029_1048208000008200,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2048001029_1048208000008040,
     True.intro⟩

public theorem win_200409041_8001080000040028 : Winning 27 0x200409041 0x8001080000040028 :=
  nodePacked 23 1 false
    [(0x7b1ef7bdff0b6e86, .force 4 8 (.force 21 20 (.fork 38 54 55))),
    (0x300110, .force 38 54 (.force 51 25 (.force 39 27 (.force 7 55 (.fork 37 36 52))))),
    (0xc0004000000000, .force 14 13 (.force 2 10 (.force 20 21 (.force 60 40 (.force 30 45 (.fork 62 42 46))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c09041_8021080000040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c09041_8401080000040028,
     True.intro⟩

public theorem win_200409041_8001080000040408 : Winning 27 0x200409041 0x8001080000040408 :=
  nodePacked 23 1 false
    [(0x7bcef7cdff0b6006, .force 4 8 (.force 7 5 (.force 20 21 (.fork 52 36 37)))),
    (0x10003000300bb0, .force 14 13 (.force 38 54 (.force 25 51 (.force 19 28 (.force 27 31 (.fork 26 24 50))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c09041_8021080000040408,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c09041_8401080000040408,
     True.intro⟩

public theorem win_200409041_8021000000040028 : Winning 27 0x200409041 0x8021000000040028 :=
  nodePacked 58 1 false
    [(0x4004040000006606, .force 38 54 (.force 51 25 (.force 34 17 (.force 39 27 (.force 35 32 (.force 37 36 (.fork 41 44 45))))))),
    (0x3b9af39dff1b0990, .force 14 13 (.force 2 10 (.force 54 38 (.fork 62 42 50)))),
    (0x40004000000000, .force 8 4 (.force 14 13 (.force 2 10 (.force 42 62 (.force 59 25 (.force 56 57 (.force 40 24 (.force 60 20 (.force 45 30 (.fork 41 37 43))))))))))]
    [21, 23, 37, 43] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1000802614000_1004124014000000,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1000802614000_104124014000000,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1000802614000_4124014001000,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1000802614000_4124014000800,
     True.intro⟩

public theorem win_200409041_8021000000040408 : Winning 27 0x200409041 0x8021000000040408 :=
  nodePacked 58 1 false
    [(0x6a0ef70dff1b6006, .force 38 54 (.force 4 8 (.force 7 5 (.force 37 52 (.force 55 21 (.fork 39 23 36)))))),
    (0x1100000000000bb0, .force 38 54 (.force 51 25 (.force 34 17 (.force 42 46 (.force 32 35 (.force 39 27 (.fork 37 36 47))))))),
    (0xb000200000, .force 38 54 (.force 4 8 (.force 5 7 (.force 13 14 (.force 51 25 (.force 17 34 (.fork 1 9 49))))))),
    (0x4000000000, .force 13 14 (.force 4 8 (.force 7 5 (.force 37 52 (.force 45 41 (.force 25 49 (.force 60 30 (.fork 28 19 44)))))))),
    (0x10000000000000, .force 14 13 (.force 4 8 (.force 38 54 (.force 55 21 (.force 51 25 (.force 39 27 (.fork 7 5 23))))))),
    (0x80000000000000, .force 4 8 (.force 7 5 (.force 37 52 (.force 54 38 (.force 62 50 (.force 14 13 (.force 30 46 (.fork 45 41 60))))))))]
    [23, 43, 54] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1000802614000_104124004080000,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1000802614000_4124004080800,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1000802614000_4124104080000,
     True.intro⟩

public theorem win_200409041_8401000000040028 : Winning 27 0x200409041 0x8401000000040028 :=
  nodePacked 53 1 false
    [(0x40064404222b6606, .force 4 8 (.force 54 38 (.force 52 55 (.force 37 7 (.force 20 36 (.force 45 41 (.fork 60 30 40))))))),
    (0x3b90b399dd100990, .force 38 54 (.force 14 13 (.force 51 25 (.force 34 17 (.force 2 10 (.fork 42 46 62)))))),
    (0x6000000000, .force 14 13 (.force 2 10 (.force 42 62 (.force 8 4 (.force 25 59 (.force 28 19 (.force 60 44 (.force 20 40 (.force 30 45 (.force 29 31 (.fork 21 17 23))))))))))),
    (0x8000000000000, .force 38 54 (.force 14 13 (.force 2 10 (.force 50 26 (.force 42 62 (.force 34 46 (.force 35 32 (.force 41 44 (.force 45 37 (.force 60 30 (.fork 40 20 43)))))))))))]
    [23, 43, 54] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800601810_100124004004080,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800601810_104124004000080,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800601810_100124004000180,
     True.intro⟩

public theorem win_200409041_8401000000040408 : Winning 27 0x200409041 0x8401000000040408 :=
  nodePacked 53 1 false
    [(0x7b0ef39dfb3b6006, .force 4 8 (.force 7 5 (.force 54 38 (.fork 52 37 55)))),
    (0x2000000bb0, .force 38 54 (.force 13 14 (.force 51 25 (.force 39 27 (.force 34 17 (.force 35 32 (.force 42 46 (.force 43 47 (.fork 41 40 44))))))))),
    (0xd0004000000000, .force 13 14 (.force 4 8 (.force 5 7 (.force 37 21 (.force 49 25 (.fork 1 9 17))))))]
    [23, 26, 42, 43] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800601810_110124004004000,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800601810_1110124004000000,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800601810_111124004000000,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800601810_114124004000000,
     True.intro⟩

public theorem win_200409201_1011020000040008 : Winning 27 0x200409201 0x1011020000040008 :=
  nodePacked 56 1 false
    [(0x6002, .force 10 5 (.fork 8 4 11)),
    (0xeeeefdfdffbb09d4, .force 13 14 (.fork 5 1 10)),
    (0x20, .force 8 4 (.force 14 13 (.force 10 11 (.force 6 2 (.force 38 54 (.force 51 25 (.force 26 50 (.force 34 17 (.fork 42 46 58))))))))),
    (0x400, .force 13 14 (.force 8 4 (.force 1 5 (.force 17 49 (.force 51 34 (.force 25 38 (.force 21 29 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409201_1101020000040008 : Winning 27 0x200409201 0x1101020000040008 :=
  nodePacked 52 1 false
    [(0x6422, .force 37 7 (.force 4 8 (.force 36 20 (.force 38 39 (.force 54 6 (.fork 55 21 53)))))),
    (0xeeeefdfdfbbb01d4, .force 5 10 (.fork 13 1 14))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_1000282600800_100222044008000,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_1000282600800_1100222004008000,
     True.intro⟩

public theorem win_20040c041_1000004041408 : Winning 27 0x20040c041 0x1000004041408 :=
  nodePacked 42 1 false
    [(0xbfbabba9babb2bb2, .force 38 54 (.force 46 34 (.fork 62 2 30))),
    (0x4004000440000004, .force 21 63 (.force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))),
    (0x40404000000000, .force 62 2 (.force 63 21 (.force 60 61 (.force 40 20 (.force 45 30 (.fork 41 37 43))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2008401038_800c400008041,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2008401038_800c000028041,
     True.intro⟩

public theorem win_20040c041_1000005041008 : Winning 27 0x20040c041 0x1000005041008 :=
  nodePacked 36 1 false
    [(0xfffeffedf0bb2b92, .fork 10 2 5),
    (0x424, .force 38 54 (.force 37 39 (.force 45 41 (.force 52 7 (.force 20 4 (.fork 60 30 40))))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120040c041_1000007041008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120040c041_100000d041008,
     True.intro⟩

public theorem win_20040c041_1001004041008 : Winning 27 0x20040c041 0x1001004041008 :=
  nodePacked 24 1 false
    [(0xfffeffedfabb2b92, .fork 10 2 5),
    (0x20, .force 2 10 (.force 42 62 (.force 63 21 (.force 38 54 (.force 34 46 (.force 32 35 (.fork 47 31 37)))))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20140c041_100100404100c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20140c041_1001004041408,
     True.intro⟩

public theorem win_20042c008_9000d00000001 : Winning 27 0x20042c008 0x9000d00000001 :=
  nodePacked 16 1 false
    [(0xeff0ddf0bbb03ff6, .force 18 19 (.force 30 26 (.fork 60 41 45))),
    (0x10042200440c0000, .force 49 1 (.force 7 11 (.force 13 12 (.fork 37 25 52))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20043c008_b000d00000001,
     True.intro⟩

public theorem win_200448009_1022400000084 : Winning 27 0x200448009 0x1022400000084 :=
  nodePacked 21 1 false
    [(0x7ffef1d9ff0b7f72, .force 23 20 (.fork 63 42 43)),
    (0x80000900000, .force 26 30 (.force 31 16 (.fork 63 42 47))),
    (0x8000040000000000, .force 30 26 (.force 60 45 (.fork 20 23 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200448028_1222000000480 : Winning 27 0x200448028 0x1222000000480 :=
  nodePacked 19 0 false
    [(0x2104400020007, .force 25 28 (.force 26 30 (.force 27 24 (.fork 51 35 39)))),
    (0xfff4cd91ffb07b50, .force 51 35 (.force 17 16 (.force 0 34 (.fork 1 2 49)))),
    (0x8000800010000, .force 28 25 (.force 30 26 (.force 31 29 (.force 63 47 (.fork 23 27 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200501081_1002000048808 : Winning 27 0x200501081 0x1002000048808 :=
  nodePacked 26 1 false
    [(0xeffeeecce0a06776, .force 60 40 (.force 28 44 (.force 24 16 (.fork 25 19 27)))),
    (0x100011111b0b0000, .force 4 8 (.force 6 5 (.force 38 54 (.fork 21 23 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200501801_1000004048088 : Winning 27 0x200501801 0x1000004048088 :=
  nodePacked 37 1 false
    [(0x7000278000000002, .force 4 8 (.force 52 36 (.force 21 23 (.force 55 38 (.fork 53 5 54))))),
    (0xf7ed05dfb0b6774, .force 21 23 (.force 41 45 (.force 60 40 (.force 61 1 (.fork 63 42 62))))),
    (0x8080080000a00000, .force 4 8 (.force 36 52 (.force 41 45 (.force 60 40 (.force 44 28 (.fork 38 35 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200501801_1002000048088 : Winning 27 0x200501801 0x1002000048088 :=
  nodePacked 26 1 false
    [(0xeffeeecce0a06776, .force 60 40 (.force 28 44 (.force 24 16 (.fork 25 19 27)))),
    (0x100011111b0b0000, .force 8 4 (.force 10 9 (.force 42 58 (.fork 21 23 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200600211_200222002002000 : Winning 27 0x200600211 0x200222002002000 :=
  nodePacked 49 1 false
    [(0xc00004000002000e, .force 38 55 (.force 6 54 (.force 5 7 (.force 8 12 (.fork 10 11 15))))),
    (0x1dfdd9dddd9ddde0, .force 1 17 (.force 2 3 (.fork 42 62 63)))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200612201_222222002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200612201_2202222002000000,
     True.intro⟩

public theorem win_200600211_202222002000000 : Winning 27 0x200600211 0x202222002000000 :=
  nodePacked 13 1 false
    [(0x22, .force 12 8 (.force 6 3 (.fork 38 54 55))),
    (0xc00004000000000c, .force 5 1 (.force 6 7 (.fork 38 54 55))),
    (0x1dddd9ddfd9fddc0, .force 1 5 (.force 2 3 (.fork 42 62 63)))]
    [53, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200602211_222222002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200602211_2202222002000000,
     True.intro⟩

public theorem win_200600241_200222002002000 : Winning 27 0x200600241 0x200222002002000 :=
  nodePacked 49 1 false
    [(0xc00004000002000e, .force 38 54 (.force 4 55 (.force 5 7 (.force 8 12 (.fork 10 11 15))))),
    (0x1dfdd9dddd9dddb0, .force 1 17 (.force 2 3 (.fork 42 62 63)))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200642201_222222002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200642201_2202222002000000,
     True.intro⟩

public theorem win_200600241_202222002000000 : Winning 27 0x200600241 0x202222002000000 :=
  nodePacked 13 1 false
    [(0xc00040000000b2, .force 23 20 (.force 63 42 (.fork 3 12 43))),
    (0xdd1ddd9dfd9fdd0c, .force 5 1 (.force 4 7 (.fork 38 54 55)))]
    [53, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200602241_222222002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200602241_2202222002000000,
     True.intro⟩

public theorem win_200602048_2222002000200 : Winning 27 0x200602048 0x2222002000200 :=
  nodePacked 57 0 false
    [(0x90000d0000900005, .force 38 54 (.force 4 55 (.force 7 5 (.force 15 11 (.force 14 12 (.force 26 50 (.fork 18 30 48))))))),
    (0x29dcd0ddf90b99b2, .force 48 18 (.force 23 20 (.force 63 43 (.force 42 0 (.force 58 53 (.force 2 62 (.fork 10 14 26))))))),
    (0x4421000004044400, .force 23 20 (.force 63 43 (.force 38 54 (.force 55 4 (.force 7 39 (.force 51 59 (.force 35 19 (.force 42 0 (.fork 34 32 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200608011_222004001800 : Winning 27 0x200608011 0x222004001800 :=
  nodePacked 56 1 false
    [(0xeeeed0cdfb0f67ee, .force 20 23 (.force 60 40 (.fork 52 36 48))),
    (0x10010d1000900000, .force 38 55 (.force 6 54 (.fork 5 7 10))),
    (0x10000000000000, .force 5 10 (.force 6 7 (.fork 38 54 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200608011_1222004000800 : Winning 27 0x200608011 0x1222004000800 :=
  nodePacked 56 1 false
    [(0xeefedcddfa0f66ee, .force 20 23 (.force 40 60 (.fork 8 12 24))),
    (0x1000010001901100, .force 38 55 (.force 6 54 (.fork 5 7 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200608011_100222004001000 : Winning 27 0x200608011 0x100222004001000 :=
  nodePacked 11 1 false
    [(0xfeffddddfb9f6106, .force 7 3 (.fork 5 6 10)),
    (0x88, .force 10 5 (.force 38 55 (.force 6 54 (.force 2 14 (.fork 42 62 63))))),
    (0x660, .force 3 7 (.force 2 1 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200608011_101222004000000 : Winning 27 0x200608011 0x101222004000000 :=
  nodePacked 11 1 false
    [(0xeeeeddddfb9f60ce, .force 10 5 (.fork 8 9 12)),
    (0x1720, .force 3 7 (.force 2 1 (.fork 42 62 63)))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200608811_111222004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200608811_1101222004000000,
     True.intro⟩

public theorem win_200642001_2222002000200 : Winning 27 0x200642001 0x2222002000200 :=
  nodePacked 57 1 false
    [(0xedfcdddc099a5df6, .force 26 30 (.force 16 31 (.fork 48 3 32))),
    (0x1000100000008, .force 20 23 (.force 26 30 (.force 60 40 (.force 51 54 (.force 17 34 (.fork 16 19 31)))))),
    (0x10000000f4018000, .force 23 20 (.force 63 42 (.fork 3 43 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200642001_202222002000000 : Winning 27 0x200642001 0x202222002000000 :=
  nodePacked 9 1 false
    [(0xc00004000000002e, .force 26 30 (.force 16 31 (.force 17 19 (.force 32 48 (.fork 34 35 51))))),
    (0x1dddd9ddfd9bddd0, .force 1 5 (.force 2 3 (.fork 42 62 63)))]
    [53, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200642201_222222002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200642201_2202222002000000,
     True.intro⟩

public theorem win_200642008_2001220060000000 : Winning 27 0x200642008 0x2001220060000000 :=
  nodePacked 15 0 false
    [(0xccccdddd09995555, .force 7 11 (.force 37 52 (.force 49 25 (.force 1 17 (.fork 5 9 53))))),
    (0x12320020020002a2, .force 23 20 (.force 63 43 (.force 31 47 (.force 16 26 (.fork 19 17 27))))),
    (0x100000004020800, .force 12 14 (.force 9 6 (.force 5 1 (.force 23 20 (.force 63 43 (.fork 0 10 42))))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064a008_2001220070000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20064a008_20012200e0000000,
     True.intro⟩

public theorem win_200809041_8001080000040028 : Winning 27 0x200809041 0x8001080000040028 :=
  nodePacked 22 1 false
    [(0x7b1ef7bdff0b6e86, .force 4 8 (.force 21 20 (.fork 38 54 55))),
    (0x300110, .force 38 54 (.force 51 25 (.force 39 27 (.force 7 55 (.fork 37 36 52))))),
    (0xc0004000000000, .force 14 13 (.force 2 10 (.force 20 21 (.force 60 40 (.force 30 45 (.fork 62 42 46))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c09041_8021080000040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c09041_8401080000040028,
     True.intro⟩

public theorem win_200809041_8021080000040008 : Winning 27 0x200809041 0x8021080000040008 :=
  nodePacked 58 1 false
    [(0x7bdef7fdff7b0b92, .force 14 13 (.fork 10 2 5)),
    (0x6404, .force 4 8 (.force 7 5 (.force 39 55 (.force 51 27 (.force 38 25 (.force 37 36 (.fork 22 52 54))))))),
    (0x20, .force 14 13 (.force 10 2 (.force 42 26 (.force 8 4 (.force 25 59 (.force 51 38 (.force 27 39 (.force 19 31 (.force 22 28 (.force 21 20 (.fork 17 29 34)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200809041_8401080000040008 : Winning 27 0x200809041 0x8401080000040008 :=
  nodePacked 53 1 false
    [(0x7bdef7fdff7b0b92, .force 14 13 (.fork 10 2 5)),
    (0x6404, .force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.fork 54 22 52)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2800604810_104124004000080,
     True.intro⟩

public theorem win_200c18008_1000d00020001 : Winning 27 0x200c18008 0x1000d00020001 :=
  nodePacked 51 1 false
    [(0xff76ff70f73c7776, .force 7 11 (.fork 39 27 55)),
    (0x80008008000880, .force 21 20 (.force 31 26 (.fork 63 43 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c18008_9000d00000001 : Winning 27 0x200c18008 0x9000d00000001 :=
  nodePacked 17 1 false
    [(0xeee0ddd0ff3c7776, .force 7 11 (.force 37 52 (.fork 41 45 60))),
    (0x1114222000000880, .force 49 1 (.force 18 19 (.force 26 30 (.fork 21 20 31))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c38008_b000d00000001,
     True.intro⟩

public theorem win_200c28008_9000d00000001 : Winning 27 0x200c28008 0x9000d00000001 :=
  nodePacked 16 1 false
    [(0xeee0ddd0ff3c7776, .force 7 11 (.force 37 52 (.fork 41 45 60))),
    (0x1114222000000880, .force 49 1 (.force 18 19 (.force 26 30 (.fork 21 20 31))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c38008_b000d00000001,
     True.intro⟩

public theorem win_20100800b_1001004001804 : Winning 27 0x20100800b 0x1001004001804 :=
  nodePacked 41 4 false
    [(0xeffedd0dbabf67f0, .force 45 37 (.fork 60 22 30)),
    (0x100020e040400000, .force 5 10 (.force 9 13 (.force 17 49 (.force 25 57 (.fork 21 29 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201201009_1000222000008002 : Winning 27 0x201201009 0x1000222000008002 :=
  nodePacked 30 2 false
    [(0xeffeddcdbedb6ff4, .fork 48 18 36),
    (0x40000, .force 48 36 (.force 16 32 (.force 28 20 (.fork 31 26 29)))),
    (0x1000000000, .force 48 18 (.force 16 32 (.force 28 20 (.fork 31 26 29))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241201009_1001222000008002,
     True.intro⟩

public theorem win_201201009_1000222040000002 : Winning 27 0x201201009 0x1000222040000002 :=
  nodePacked 15 2 false
    [(0xeffeddcdbedb6ff4, .fork 48 18 36),
    (0x1001000040000, .force 4 8 (.force 5 10 (.fork 6 7 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201a08001_1001000041048 : Winning 27 0x201a08001 0x1001000041048 :=
  nodePacked 9 1 false
    [(0x2020220020006426, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25)))),
    (0xdfdeddcdde5b0990, .force 5 10 (.force 1 13 (.force 41 61 (.fork 37 45 53)))),
    (0x2000000000, .force 10 5 (.force 8 11 (.force 40 56 (.fork 20 22 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201a08001_1001000041208 : Winning 27 0x201a08001 0x1001000041208 :=
  nodePacked 6 1 false
    [(0xff3effadfe0b6006, .force 5 10 (.force 4 7 (.force 22 20 (.fork 38 54 55)))),
    (0xc0004000500db0, .force 63 42 (.force 31 47 (.force 26 16 (.fork 27 19 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200100b_20400240104 : Winning 27 0x20200100b 0x20400240104 :=
  nodePacked 50 4 false
    [(0xfff0fdb9fdd0eef0, .force 49 17 (.fork 51 38 48)),
    (0x9004000090000, .force 9 6 (.force 13 5 (.fork 49 17 37))),
    (0x2000000020000, .force 9 6 (.force 13 5 (.force 14 15 (.fork 38 26 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200100b_4020000240104 : Winning 27 0x20200100b 0x4020000240104 :=
  nodePacked 34 4 false
    [(0xfff3fdf0fdd1eef0, .force 35 32 (.fork 51 17 19)),
    (0x20000, .force 35 32 (.fork 51 19 38)),
    (0x80000, .force 35 32 (.fork 51 17 38)),
    (0x8000900000000, .force 49 17 (.force 13 37 (.fork 9 5 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001049_200220040008200 : Winning 27 0x202001049 0x200220040008200 :=
  nodePacked 60 1 false
    [(0xedf7ddb0bdf56db6, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x8004d000a0000, .force 8 4 (.force 40 20 (.force 48 18 (.fork 24 36 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001049_1200220000008200 : Winning 27 0x202001049 0x1200220000008200 :=
  nodePacked 30 1 false
    [(0xedf7ddb0bdf56db6, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x4d000a0000, .force 2 1 (.force 8 4 (.force 14 10 (.force 62 46 (.fork 42 22 59)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242001049_1208220000008200,
     True.intro⟩

public theorem win_202001281_10222000400008 : Winning 27 0x202001281 0x10222000400008 :=
  nodePacked 60 1 false
    [(0x4000400000e466, .force 44 28 (.force 8 4 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x110, .force 44 28 (.force 51 38 (.force 34 17 (.force 32 35 (.fork 40 20 36))))),
    (0xefafdd9dfdbf0800, .force 4 8 (.force 5 6 (.force 15 10 (.fork 13 1 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200401a_84004004210000 : Winning 27 0x20200401a 0x84004004210000 :=
  nodePacked 31 0 false
    [(0x1000000000005, .force 49 17 (.force 13 37 (.force 15 12 (.force 5 9 (.fork 7 6 11))))),
    (0xff78ff9979d80ee0, .force 0 2 (.force 12 8 (.force 13 15 (.fork 49 17 37)))),
    (0x2002400068100, .force 2 0 (.force 6 10 (.force 5 7 (.fork 9 12 13)))),
    (0x3000, .force 0 2 (.force 17 49 (.force 18 48 (.force 51 34 (.force 19 35 (.force 27 23 (.force 15 39 (.force 7 11 (.fork 5 6 10)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200401a_84004084200000 : Winning 27 0x20200401a 0x84004084200000 :=
  nodePacked 16 0 false
    [(0xff70ffbd79d0bfe5, .force 17 49 (.fork 18 19 48)),
    (0xb0000000e0000, .force 2 0 (.force 6 10 (.force 9 12 (.fork 5 7 13))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
