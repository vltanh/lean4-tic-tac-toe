module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21428000d_40001570002 : Winning 25 0x21428000d 0x40001570002 :=
  nodePacked 15 4 false
    [(0xffdefbddea807bd0, .force 5 10 (.fork 37 48 53)),
    (0x21002000000420, .force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216200089_1010222000418000 : Winning 25 0x216200089 0x1010222000418000 :=
  nodePacked 30 1 false
    [(0xefeedddd09907f76, .force 48 18 (.fork 29 17 31)),
    (0xa00e0000, .force 27 24 (.force 63 42 (.force 43 23 (.force 59 11 (.force 51 55 (.force 12 38 (.force 4 8 (.fork 6 5 9))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_256200089_1011222000418000,
     True.intro⟩

public theorem win_216200089_1011222000410000 : Winning 25 0x216200089 0x1011222000410000 :=
  nodePacked 56 1 false
    [(0x2002000060022006, .force 15 11 (.force 10 5 (.fork 42 58 63))),
    (0xceecdddd899c5f70, .force 17 29 (.fork 1 2 49))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_100c001424009_800200e04b000,
     True.intro⟩

public theorem win_216208088_8222000430800 : Winning 25 0x216208088 0x8222000430800 :=
  nodePacked 0 1 false
    [(0x7bf7d9dde9907356, .force 10 5 (.fork 42 58 63)),
    (0x80420, .force 18 48 (.force 2 1 (.force 50 34 (.force 38 14 (.force 55 4 (.force 23 39 (.fork 63 42 43))))))),
    (0x8400040000000000, .force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216208089_8222000470800,
     True.intro⟩

public theorem win_216281001_1001000001470008 : Winning 25 0x216281001 0x1001000001470008 :=
  nodePacked 41 1 false
    [(0x66fef9fde8906666, .force 56 11 (.force 8 4 (.fork 42 59 63))),
    (0x8800040000008990, .force 57 9 (.force 61 1 (.force 53 49 (.fork 37 5 45))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5014680009_d000003151000,
     True.intro⟩

public theorem win_216620800_10000200d8009 : Winning 25 0x216620800 0x10000200d8009 :=
  nodePacked 32 1 false
    [(0xdef0fdf4c99073d4, .force 1 49 (.fork 41 56 61)),
    (0x108020000000000, .force 35 34 (.force 27 24 (.force 43 59 (.force 47 39 (.force 37 42 (.fork 49 1 13)))))),
    (0x2006000000000000, .force 24 27 (.force 56 41 (.force 8 40 (.force 42 59 (.fork 10 9 58)))))]
    [1, 5, 10, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620800_10000200d800b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620800_10000200d8029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620800_10000200d8409,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_316620800_10008200d8009,
     True.intro⟩

public theorem win_216620800_10001200d8008 : Winning 25 0x216620800 0x10001200d8008 :=
  nodePacked 0 1 false
    [(0x2106020400000006, .force 27 24 (.force 59 43 (.fork 42 8 63))),
    (0xdef0fdf8c99077f0, .force 51 34 (.force 1 49 (.fork 41 56 61)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216620801_90001200d8008,
     True.intro⟩

public theorem win_216620800_10008200d8008 : Winning 25 0x216620800 0x10008200d8008 :=
  nodePacked 51 0 false
    [(0x2102020100000002, .force 0 34 (.force 63 42 (.force 59 55 (.fork 27 24 43)))),
    (0xdef4fdf4c99077f4, .force 1 49 (.fork 41 56 61))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000486640100_80001400b1009,
     True.intro⟩

public theorem win_216620800_90000200d8008 : Winning 25 0x216620800 0x90000200d8008 :=
  nodePacked 35 0 false
    [(0xcee0fd70c19077f1, .force 32 34 (.force 41 56 (.fork 1 49 61))),
    (0x3010008400000006, .force 27 24 (.force 59 43 (.force 42 8 (.force 56 41 (.fork 58 10 57))))),
    (0x104020000000000, .force 49 1 (.force 27 24 (.force 37 13 (.force 43 59 (.force 47 39 (.fork 32 34 42))))))]
    [27, 32, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_586640100_90000410b1001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_586640100_90008400b1001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_586640100_d0000400b1001,
     True.intro⟩

public theorem win_217280001_1000008471008 : Winning 25 0x217280001 0x1000008471008 :=
  nodePacked 41 1 false
    [(0x76fef0fde0906436, .force 56 11 (.force 8 40 (.fork 42 59 63))),
    (0x89000d00000089c0, .force 9 57 (.force 1 61 (.force 13 5 (.fork 37 45 49))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_50146c0001_1000043111048,
     True.intro⟩

public theorem win_222009029_2000222000402480 : Winning 25 0x222009029 0x2000222000402480 :=
  nodePacked 52 1 false
    [(0x5fef99dddd9d4b56, .force 21 17 (.fork 63 42 46)),
    (0x8000440000020000, .force 4 8 (.force 36 20 (.fork 48 18 24))),
    (0x200000, .force 1 2 (.force 51 38 (.fork 17 34 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009029_2010222000002480 : Winning 25 0x222009029 0x2010222000002480 :=
  nodePacked 22 1 false
    [(0x5fef99dddd9d4b56, .force 21 17 (.fork 63 42 46)),
    (0x8000440000220000, .force 1 2 (.force 38 51 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22200902a_a000222000202001 : Winning 25 0x22200902a 0xa000222000202001 :=
  nodePacked 42 2 false
    [(0xfffd9dddddf4504, .force 6 9 (.fork 7 4 11)),
    (0xad0, .force 48 18 (.force 49 17 (.fork 51 38 50)))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_50048010a9_1011002000708010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_50048010a9_111002000708010,
     True.intro⟩

public theorem win_222009062_2022222000202000 : Winning 25 0x222009062 0x2022222000202000 :=
  nodePacked 57 0 false
    [(0x591, .force 3 9 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0xdddddddddddf4a0c, .force 0 10 (.fork 4 7 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_222109003_2001222000202020 : Winning 25 0x222109003 0x2001222000202020 :=
  nodePacked 53 2 false
    [(0xdfd4dd99ddcd4fdc, .force 17 49 (.fork 51 34 38)),
    (0xa004400020000, .force 3 2 (.force 63 46 (.force 43 23 (.force 11 7 (.force 59 27 (.fork 8 4 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222408068_2000222000202280 : Winning 25 0x222408068 0x2000222000202280 :=
  nodePacked 1 0 false
    [(0x405, .force 28 19 (.force 18 48 (.fork 30 26 31))),
    (0xdfffdddddd9f5910, .fork 0 2 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_222409042_2000222000202028 : Winning 25 0x222409042 0x2000222000202028 :=
  nodePacked 53 0 false
    [(0xdf97dd9ddd9f4f95, .fork 38 51 54),
    (0x48004000000000, .force 63 46 (.force 47 31 (.force 17 49 (.force 19 28 (.force 48 58 (.force 18 16 (.force 26 30 (.fork 24 27 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222409042_2020222000202008 : Winning 25 0x222409042 0x2020222000202008 :=
  nodePacked 5 0 false
    [(0xdd95dd9ddd9f4f95, .fork 38 51 54),
    (0x248004000000000, .force 49 17 (.force 0 10 (.fork 4 7 8)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222409062_2022222000202008,
     True.intro⟩

public theorem win_223009003_2001222000202020 : Winning 25 0x223009003 0x2001222000202020 :=
  nodePacked 53 2 false
    [(0xdfd4dd99dcdd4fdc, .force 17 49 (.fork 51 34 38)),
    (0xa004400020000, .force 27 26 (.force 3 2 (.force 11 7 (.force 59 43 (.fork 8 4 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2240800a9_10002002662000 : Winning 25 0x2240800a9 0x10002002662000 :=
  nodePacked 49 1 false
    [(0xffedffddd9015356, .fork 15 10 11),
    (0x8c00, .force 6 4 (.force 2 1 (.force 51 35 (.force 12 9 (.force 63 46 (.force 23 43 (.fork 55 39 59)))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10008886200a0_800800009840d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10008886200a0_800800009840b,
     True.intro⟩

public theorem win_2240800a9_10002002760000 : Winning 25 0x2240800a9 0x10002002760000 :=
  nodePacked 23 1 false
    [(0xffedffcdd9015346, .fork 15 10 11),
    (0x1000008c00, .force 4 6 (.force 63 43 (.fork 12 8 46)))]
    [4, 13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248800a9_10002002760010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248800a9_10002002762000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248800a9_12002002760000,
     True.intro⟩

public theorem win_2240800a9_10002002e60000 : Winning 25 0x2240800a9 0x10002002e60000 :=
  nodePacked 20 1 false
    [(0xffedffddd9015356, .fork 15 10 11),
    (0x8c00, .force 6 4 (.force 9 12 (.fork 1 2 13)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2241800a9_10002002e62000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2241800a9_12002002e60000,
     True.intro⟩

public theorem win_2240800a9_12002002660000 : Winning 25 0x2240800a9 0x12002002660000 :=
  nodePacked 13 1 false
    [(0xffedffddd9015356, .fork 15 10 11),
    (0x8c00, .fork 1 2 9)]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240820a9_12002002760000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240820a9_12002002e60000,
     True.intro⟩

public theorem win_224082029_2002002660080 : Winning 25 0x224082029 0x2002002660080 :=
  nodePacked 52 1 false
    [(0x202, .force 15 10 (.force 12 14 (.force 63 46 (.force 23 43 (.fork 31 27 47))))),
    (0x4, .force 9 1 (.force 15 10 (.fork 12 6 14))),
    (0xffedffddd901dd50, .fork 1 2 9)]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_10044084040a2_c00800008840d,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_10044084040a2_c00880000840d,
     True.intro⟩

public theorem win_224082029_2002002760000 : Winning 25 0x224082029 0x2002002760000 :=
  nodePacked 23 1 false
    [(0x206, .force 15 10 (.force 63 43 (.fork 12 14 46))),
    (0xffedffddd901dd50, .fork 1 2 9)]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224882029_2002002760080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224882029_12002002760000,
     True.intro⟩

public theorem win_224082029_2002002e60000 : Winning 25 0x224082029 0x2002002e60000 :=
  nodePacked 20 1 false
    [(0x206, .force 15 10 (.force 60 40 (.fork 45 30 61))),
    (0xffedffddd901dd50, .fork 1 2 9)]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224182029_2002002e60080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224182029_12002002e60000,
     True.intro⟩

public theorem win_224082029_12002002660000 : Winning 25 0x224082029 0x12002002660000 :=
  nodePacked 7 1 false
    [(0xffedffddd9015356, .fork 15 10 11),
    (0x8c00, .fork 1 2 9)]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240820a9_12002002760000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2240820a9_12002002e60000,
     True.intro⟩

public theorem win_224180019_4002e60040 : Winning 25 0x224180019 0x4002e60040 :=
  nodePacked 54 1 false
    [(0xedb7ecb5d901ffa6, .force 51 35 (.fork 60 40 57)),
    (0x8000800000000, .force 12 8 (.force 36 52 (.force 48 24 (.force 40 60 (.fork 32 16 44))))),
    (0x1200130000000000, .force 12 8 (.force 52 36 (.force 55 53 (.force 63 46 (.fork 51 35 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224180019_40004002e60000 : Winning 25 0x224180019 0x40004002e60000 :=
  nodePacked 6 1 false
    [(0xffbfffbdd901eca6, .fork 12 8 9),
    (0x1300, .force 51 35 (.force 2 1 (.force 10 14 (.fork 5 7 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224180029_2002e60080 : Winning 25 0x224180029 0x2002e60080 :=
  nodePacked 52 1 false
    [(0xee64fe50d800de56, .force 60 40 (.force 48 56 (.force 32 16 (.fork 35 34 51)))),
    (0x100, .force 36 4 (.force 40 60 (.force 32 44 (.fork 35 34 51)))),
    (0x1109010d01010000, .force 4 36 (.force 12 8 (.force 9 6 (.fork 1 2 13))))]
    [13, 39, 49, 55] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620484_800800009802b,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620484_800000009a02b,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620484_800000809802b,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620484_800000009822b,
     True.intro⟩

public theorem win_224180029_2002e62000 : Winning 25 0x224180029 0x2002e62000 :=
  nodePacked 49 1 false
    [(0x200d024800004006, .force 15 10 (.force 7 11 (.force 60 40 (.force 30 45 (.force 28 31 (.force 12 44 (.fork 6 4 9))))))),
    (0xdfe0fd95d9011b10, .force 2 1 (.force 51 35 (.force 50 48 (.force 10 15 (.fork 14 6 38))))),
    (0x8440, .force 60 40 (.force 51 35 (.force 48 50 (.force 52 56 (.force 36 4 (.force 16 32 (.fork 24 12 28)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620084_800800009802b,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620084_800800009840b,
     True.intro⟩

public theorem win_224180029_2002002e60000 : Winning 25 0x224180029 0x2002002e60000 :=
  nodePacked 13 1 false
    [(0x206, .force 15 10 (.force 60 40 (.fork 45 30 61))),
    (0xffedffddd901dd50, .fork 1 2 9)]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224182029_2002002e60080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224182029_12002002e60000,
     True.intro⟩

public theorem win_224180029_10002002e60000 : Winning 25 0x224180029 0x10002002e60000 :=
  nodePacked 7 1 false
    [(0xffedffddd9015356, .fork 15 10 11),
    (0x8c00, .force 6 4 (.force 9 12 (.fork 1 2 13)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2241800a9_10002002e62000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2241800a9_12002002e60000,
     True.intro⟩

public theorem win_224880019_80004002660040 : Winning 25 0x224880019 0x80004002660040 :=
  nodePacked 54 1 false
    [(0x773fb3bdd911eea6, .force 12 8 (.fork 63 43 46)),
    (0x1100, .force 51 35 (.force 27 31 (.force 15 39 (.force 43 63 (.fork 11 7 59))))),
    (0x88004c0000000000, .force 31 27 (.force 28 30 (.force 51 35 (.force 60 57 (.fork 12 8 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224880019_c0004002660000 : Winning 25 0x224880019 0xc0004002660000 :=
  nodePacked 6 1 false
    [(0xff0fffbdd911eca6, .fork 12 8 9),
    (0x1300, .force 51 35 (.force 2 1 (.force 10 14 (.fork 5 7 15))))]
    [52, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880059_d0004002660000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880059_e0004002660000,
     True.intro⟩

public theorem win_224880029_2002660480 : Winning 25 0x224880029 0x2002660480 :=
  nodePacked 52 1 false
    [(0x8000080000000202, .force 35 51 (.force 31 27 (.force 32 34 (.force 48 16 (.force 28 30 (.force 60 56 (.force 40 20 (.fork 44 12 36)))))))),
    (0x40404000005044, .force 27 31 (.force 43 63 (.force 11 59 (.force 56 41 (.force 48 60 (.force 32 16 (.fork 35 34 51))))))),
    (0x7fadb79dd9118910, .force 63 43 (.force 12 46 (.force 9 6 (.fork 1 2 13))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620482_18008000098029,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620482_18000008098029,
     True.intro⟩

public theorem win_224880029_2002662400 : Winning 25 0x224880029 0x2002662400 :=
  nodePacked 49 1 false
    [(0x77edb3ddd911c006, .force 63 43 (.force 12 46 (.force 4 8 (.fork 6 7 9)))),
    (0x440000001350, .force 27 31 (.force 51 35 (.force 15 39 (.force 43 63 (.fork 11 7 59))))),
    (0x800, .force 27 31 (.force 51 35 (.force 39 15 (.force 63 43 (.fork 55 7 59))))),
    (0x8800080000000000, .force 51 35 (.force 48 50 (.force 16 32 (.force 31 27 (.force 28 30 (.force 24 20 (.force 12 36 (.force 6 9 (.fork 4 7 8)))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620082_18008000098029,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620082_18008000098409,
     True.intro⟩

public theorem win_224880029_2002760080 : Winning 25 0x224880029 0x2002760080 :=
  nodePacked 52 1 false
    [(0xffe5ff5551015b56, .force 51 35 (.force 15 10 (.fork 27 31 39))),
    (0x8008888008400, .force 63 43 (.force 12 46 (.force 9 6 (.fork 1 2 13))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620482_800800009802d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000880620482_800000809802d,
     True.intro⟩

public theorem win_224880029_2002762000 : Winning 25 0x224880029 0x2002762000 :=
  nodePacked 49 1 false
    [(0xffe5ff5551015b56, .force 51 35 (.force 15 10 (.fork 27 31 39))),
    (0x8008888008400, .force 63 43 (.force 12 46 (.force 4 8 (.fork 6 7 9))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620082_800800009802d,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000888620082_800800009840d,
     True.intro⟩

public theorem win_224880029_2002002660400 : Winning 25 0x224880029 0x2002002660400 :=
  nodePacked 13 1 false
    [(0x206, .force 31 27 (.force 63 43 (.force 12 46 (.fork 15 14 47)))),
    (0xffedffddd911d950, .fork 1 2 9)]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224882029_2002002660480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224882029_12002002660400,
     True.intro⟩

public theorem win_224880029_2002002760000 : Winning 25 0x224880029 0x2002002760000 :=
  nodePacked 13 1 false
    [(0x206, .force 15 10 (.force 63 43 (.fork 12 14 46))),
    (0xffedffddd901dd50, .fork 1 2 9)]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224882029_2002002760080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224882029_12002002760000,
     True.intro⟩

public theorem win_224880029_10002002660400 : Winning 25 0x224880029 0x10002002660400 :=
  nodePacked 7 1 false
    [(0x77ed77dd51115356, .force 11 15 (.force 27 31 (.fork 43 59 63))),
    (0x8800880088008800, .force 6 4 (.force 9 12 (.fork 1 2 13)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248800a9_10002002662400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248800a9_12002002660400,
     True.intro⟩

public theorem win_224880029_10002002760000 : Winning 25 0x224880029 0x10002002760000 :=
  nodePacked 7 1 false
    [(0xffedffcdd9015346, .fork 15 10 11),
    (0x1000008c00, .force 4 6 (.force 63 43 (.fork 12 8 46)))]
    [4, 13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248800a9_10002002760010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248800a9_10002002762000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2248800a9_12002002760000,
     True.intro⟩

public theorem win_224880049_40004002660010 : Winning 25 0x224880049 0x40004002660010 :=
  nodePacked 55 1 false
    [(0x7f37b7bdd911eda6, .force 63 43 (.fork 12 9 46)),
    (0x8000480000001200, .force 51 35 (.force 39 7 (.fork 27 15 31))),
    (0x8000000000000, .force 12 9 (.fork 63 43 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_224880049_c0004002660000 : Winning 25 0x224880049 0xc0004002660000 :=
  nodePacked 4 1 false
    [(0xff0fffbdd911eca6, .fork 12 8 9),
    (0x1300, .force 51 35 (.force 2 1 (.force 10 14 (.fork 5 7 15))))]
    [52, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880059_d0004002660000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224880059_e0004002660000,
     True.intro⟩

public theorem win_224881009_84002660010 : Winning 25 0x224881009 0x84002660010 :=
  nodePacked 55 1 false
    [(0x7737b3b1d911efa6, .force 63 46 (.fork 51 35 59)),
    (0x8048440400000000, .force 6 9 (.force 7 39 (.force 2 1 (.force 14 10 (.fork 15 11 13))))),
    (0x800000000, .force 39 7 (.force 63 46 (.force 27 31 (.fork 51 15 59)))),
    (0x800000000000000, .force 39 7 (.force 63 46 (.force 27 31 (.fork 51 15 35))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004880620202_2008000000091059,
     True.intro⟩

public theorem win_224881009_84002660040 : Winning 25 0x224881009 0x84002660040 :=
  nodePacked 54 1 false
    [(0xe537e5b50111e7a6, .force 31 27 (.force 28 30 (.force 60 44 (.fork 51 35 57)))),
    (0x1200000050000800, .force 63 46 (.force 27 31 (.force 51 35 (.force 39 15 (.fork 55 7 59))))),
    (0x80020088000000, .force 4 8 (.force 35 51 (.force 32 34 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))),
    (0x8100800000000, .force 31 27 (.force 30 28 (.force 46 63 (.force 14 62 (.force 15 13 (.force 37 48 (.fork 45 41 60))))))),
    (0x800000000000000, .force 51 35 (.force 63 46 (.force 60 57 (.force 61 62 (.force 13 45 (.force 27 31 (.fork 15 14 39)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004880620102_2008000000091059,
     True.intro⟩

public theorem win_224881009_8004002660010 : Winning 25 0x224881009 0x8004002660010 :=
  nodePacked 55 1 false
    [(0x7f37b7bdd911efa6, .fork 63 43 46),
    (0x8040480000000000, .force 6 9 (.force 2 1 (.force 14 10 (.force 7 39 (.fork 15 11 13)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004880620202_8000002091059,
     True.intro⟩

public theorem win_224881009_8004002660040 : Winning 25 0x224881009 0x8004002660040 :=
  nodePacked 54 1 false
    [(0x7f37b7bdd911efa6, .fork 63 43 46),
    (0x8080480000000000, .force 4 8 (.force 31 27 (.force 28 30 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1004880620102_8000002091059,
     True.intro⟩

public theorem win_226001122_2022222000202000 : Winning 25 0x226001122 0x2022222000202000 :=
  nodePacked 57 0 false
    [(0xd0ddd0ddd0dfcedd, .force 24 27 (.force 56 40 (.fork 59 42 58))),
    (0xd000d0009000000, .force 0 4 (.force 10 15 (.force 9 11 (.fork 3 2 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226001422_2022222000202000 : Winning 25 0x226001422 0x2022222000202000 :=
  nodePacked 57 0 false
    [(0x59d09999d9dfcbdd, .force 42 58 (.force 38 51 (.fork 46 34 63))),
    (0x840d444400000000, .force 0 15 (.force 4 8 (.force 3 2 (.fork 6 7 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22600820a_2022222000002800 : Winning 25 0x22600820a 0x2022222000002800 :=
  nodePacked 57 0 false
    [(0xddd5dd1dd0df4595, .force 27 24 (.force 12 6 (.fork 51 38 39))),
    (0x800c009001060, .force 21 17 (.force 16 31 (.force 0 2 (.fork 48 18 32))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2020bc8008_d7410080,
     True.intro⟩

public theorem win_22600820a_2202222000002800 : Winning 25 0x22600820a 0x2202222000002800 :=
  nodePacked 53 0 false
    [(0x59dc9dddd9fb45b5, .force 48 18 (.force 12 6 (.fork 63 46 58))),
    (0x8401400000041040, .force 17 21 (.force 27 24 (.force 0 2 (.fork 51 34 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226008822_2022222000202000 : Winning 25 0x226008822 0x2022222000202000 :=
  nodePacked 57 0 false
    [(0x8c00040000000701, .force 3 7 (.force 27 24 (.force 51 39 (.force 19 35 (.force 22 28 (.fork 18 30 48)))))),
    (0x51ddd9ddd9df50dc, .force 10 0 (.force 8 9 (.fork 42 58 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_226008c02_2000222001202020 : Winning 25 0x226008c02 0x2000222001202020 :=
  nodePacked 53 0 false
    [(0xd3dfd9ddd8df50dd, .force 42 58 (.fork 8 9 59)),
    (0xc00040000000300, .force 3 7 (.force 17 49 (.force 18 48 (.force 22 30 (.fork 19 16 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226008c02_2000222008202020 : Winning 25 0x226008c02 0x2000222008202020 :=
  nodePacked 53 0 false
    [(0xd3dfd9ddd1df50dd, .force 42 58 (.fork 8 9 59)),
    (0xc00040000000300, .force 3 7 (.force 17 49 (.force 18 48 (.force 22 30 (.fork 19 16 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226809008_2000222080202800 : Winning 25 0x226809008 0x2000222080202800 :=
  nodePacked 1 0 false
    [(0x5fdf95dd595f47d5, .fork 63 43 46),
    (0x8000480000000000, .force 48 18 (.fork 24 27 36))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22680900a_2000222080202820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22680900a_2020222080202800,
     True.intro⟩

public theorem win_226e10000_8001000090160008 : Winning 25 0x226e10000 0x8001000090160008 :=
  nodePacked 41 0 false
    [(0x5bde5ddd49085ff5, .force 45 37 (.fork 61 1 13)),
    (0x2000202000002002, .force 11 56 (.force 9 57 (.force 8 10 (.force 59 42 (.fork 27 24 43)))))]
    [15, 47, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2227680000_1001000098061008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2227680000_1100098061008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2227680000_1000098061208,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2227680000_1000098061048,
     True.intro⟩

public theorem win_232011009_8000d000e0004 : Winning 25 0x232011009 0x8000d000e0004 :=
  nodePacked 50 1 false
    [(0xeff3eef0cce0eff2, .force 20 24 (.fork 60 40 44)),
    (0x1000110001100000, .force 8 4 (.force 42 59 (.fork 63 21 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_236001022_2022222000202000 : Winning 25 0x236001022 0x2022222000202000 :=
  nodePacked 57 0 false
    [(0xdddddddd0993cfdd, .force 30 31 (.fork 22 18 19)),
    (0xc04c0000, .force 60 44 (.fork 51 38 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_244200099_1011222000408000 : Winning 25 0x244200099 0x1011222000408000 :=
  nodePacked 56 1 false
    [(0xeeeeddddbb9f6c06, .force 12 8 (.fork 6 5 9)),
    (0x1360, .force 31 16 (.force 1 2 (.force 17 49 (.fork 29 25 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_244200099_1101222000408000 : Winning 25 0x244200099 0x1101222000408000 :=
  nodePacked 52 1 false
    [(0xeeeeddddbb9f6c06, .force 6 5 (.fork 12 8 9)),
    (0x1360, .force 38 55 (.force 14 50 (.force 46 62 (.fork 42 34 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_244301009_1011222000008002 : Winning 25 0x244301009 0x1011222000008002 :=
  nodePacked 56 2 false
    [(0xeeeeddddbb0b6ff4, .fork 22 18 23),
    (0x840000, .force 31 16 (.force 29 28 (.fork 63 42 46)))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100c001204029_800200e01b000,
     True.intro⟩

public theorem win_244301009_1101222000008002 : Winning 25 0x244301009 0x1101222000008002 :=
  nodePacked 52 2 false
    [(0xeeeeddddbb0b6ff4, .fork 22 18 23),
    (0xc40000, .fork 4 8 36)]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
