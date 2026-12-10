module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20e400800_1000222041000000 : Winning 27 0x20e400800 0x1000222041000000 :=
  nodePacked 15 0 false
    [(0xeff7cd5500a66777, .force 3 7 (.force 19 28 (.fork 51 35 39))),
    (0x8008000001088, .force 59 43 (.force 42 8 (.force 10 58 (.force 0 5 (.force 21 63 (.force 23 20 (.fork 31 16 19))))))),
    (0x1008b0190000, .force 3 7 (.force 48 18 (.force 51 39 (.force 50 49 (.fork 38 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210601800_1000004048088 : Winning 27 0x210601800 0x1000004048088 :=
  nodePacked 37 0 false
    [(0xfff4ffd5c9914775, .force 25 19 (.force 17 29 (.fork 49 1 13))),
    (0xa0008220a2002, .force 5 53 (.force 20 23 (.force 60 44 (.force 0 40 (.force 4 8 (.force 36 52 (.fork 38 39 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210601800_1002000048088 : Winning 27 0x210601800 0x1002000048088 :=
  nodePacked 26 0 false
    [(0x7ffe7fdd6a0a6777, .force 16 31 (.fork 20 23 24)),
    (0x8000800081910000, .force 25 19 (.force 17 29 (.force 1 49 (.fork 41 56 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210601800_100222004008000 : Winning 27 0x210601800 0x100222004008000 :=
  nodePacked 48 0 false
    [(0xeefeddcdaa0e67ff, .force 20 23 (.fork 24 16 36)),
    (0x1041910000, .force 60 44 (.force 3 18 (.force 6 9 (.force 38 54 (.fork 25 19 51)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000210601800_1100222004008000,
     True.intro⟩

public theorem win_210601800_101222004000000 : Winning 27 0x210601800 0x101222004000000 :=
  nodePacked 15 0 false
    [(0xeea6dd9de9976537, .force 3 7 (.force 6 9 (.force 25 19 (.fork 38 51 54)))),
    (0x480040000002c8, .force 25 19 (.force 29 17 (.force 31 30 (.fork 63 46 47)))),
    (0x10000002080000, .force 60 44 (.force 20 23 (.force 0 40 (.force 8 4 (.fork 10 5 9)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_210609800_1101222004000000,
     True.intro⟩

public theorem win_214009001_1001000080440008 : Winning 27 0x214009001 0x1001000080440008 :=
  nodePacked 41 1 false
    [(0xeafef0fd6abb6206, .force 56 11 (.force 8 4 (.force 40 24 (.force 10 5 (.fork 42 43 58))))),
    (0x4000d0001000df0, .force 14 13 (.force 38 50 (.force 51 25 (.force 35 44 (.fork 34 17 32)))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2802301008_1000124001400040,
     True.intro⟩

public theorem win_214009001_1001020080040008 : Winning 27 0x214009001 0x1001020080040008 :=
  nodePacked 22 1 false
    [(0xeee6fd3560b06ff6, .force 25 19 (.force 27 24 (.fork 51 38 39))),
    (0x800c80b0b0000, .force 10 5 (.force 14 13 (.force 42 58 (.fork 2 6 62))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214409001_1011020080040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214409001_1101020080040008,
     True.intro⟩

public theorem win_214009001_1011000080040008 : Winning 27 0x214009001 0x1011000080040008 :=
  nodePacked 56 1 false
    [(0xeeeefded6bab6006, .force 8 4 (.force 10 5 (.fork 11 9 41))),
    (0x1000100bd0, .force 14 13 (.force 38 50 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 10 5 58)))))),
    (0x400420, .force 41 11 (.force 8 4 (.force 24 40 (.force 25 27 (.force 59 42 (.fork 57 9 58))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2802301040_40124001400008,
     True.intro⟩

public theorem win_214009001_1101000080040008 : Winning 27 0x214009001 0x1101000080040008 :=
  nodePacked 52 1 false
    [(0xeee2fcad60200ee6, .force 4 8 (.force 20 36 (.force 24 16 (.force 25 27 (.force 14 13 (.fork 38 50 51)))))),
    (0x1100b9b0110, .force 10 5 (.force 42 58 (.force 63 21 (.force 14 13 (.force 38 50 (.fork 46 29 34)))))),
    (0xc004000002000, .force 4 8 (.force 20 36 (.force 24 16 (.force 5 10 (.force 25 27 (.force 7 6 (.fork 22 19 37))))))),
    (0x4000, .force 8 4 (.force 10 5 (.force 42 58 (.force 63 21 (.force 46 29 (.force 38 34 (.fork 25 51 59)))))))]
    [22, 41] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1002008004019_1800c00000b000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1002008004019_1800800200b000,
     True.intro⟩

public theorem win_214010009_8a4c0000 : Winning 27 0x214010009 0x8a4c0000 :=
  nodePacked 23 1 false
    [(0x73def3fc6112f3f6, .force 48 32 (.force 63 43 (.force 58 53 (.fork 42 10 21)))),
    (0x8c20080000200c00, .force 32 48 (.force 1 2 (.force 34 35 (.fork 17 49 51)))),
    (0x100000000, .force 20 24 (.force 40 60 (.force 43 63 (.force 41 42 (.force 11 56 (.force 15 7 (.fork 37 45 48))))))),
    (0x1040000000000, .force 20 24 (.force 60 40 (.force 12 44 (.force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_214020009_1550002 : Winning 27 0x214020009 0x1550002 :=
  nodePacked 63 2 false
    [(0x488c404422001014, .force 42 21 (.force 23 43 (.force 10 58 (.force 15 5 (.force 47 31 (.fork 37 32 48)))))),
    (0x3773bbb9c888efe0, .force 21 42 (.force 25 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x40000200000, .force 23 43 (.force 51 34 (.force 19 35 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_214020009_1750000 : Winning 27 0x214020009 0x1750000 :=
  nodePacked 23 1 false
    [(0x2000000000002, .force 51 34 (.force 19 35 (.force 27 31 (.force 39 15 (.force 63 43 (.fork 55 7 59)))))),
    (0x4, .force 49 1 (.force 51 34 (.force 50 48 (.force 35 19 (.force 38 14 (.force 12 25 (.fork 44 41 60))))))),
    (0xfffdfffdea08fff0, .fork 1 2 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_214020009_1d50000 : Winning 27 0x214020009 0x1d50000 :=
  nodePacked 21 1 false
    [(0x2000000000006, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0xfffdfffdea08fff0, .fork 1 2 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_214020009_2000001550000 : Winning 27 0x214020009 0x2000001550000 :=
  nodePacked 21 1 false
    [(0x77f1bbb9c888eee2, .force 25 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x4000400000004, .force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 25 29 (.fork 8 9 59)))))),
    (0x8808404022001010, .force 1 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 37 45 48))))),
    (0x40000000100, .force 25 29 (.force 51 34 (.force 35 19 (.force 38 12 (.force 4 55 (.force 41 44 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_214201001_222000410080 : Winning 27 0x214201001 0x222000410080 :=
  nodePacked 52 1 false
    [(0xeeeecccdea8eee66, .force 4 8 (.force 36 20 (.force 48 24 (.fork 60 44 56)))),
    (0x118, .force 60 44 (.force 40 20 (.force 48 56 (.force 24 36 (.force 25 27 (.force 29 17 (.fork 63 42 46))))))),
    (0x101111001100000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008404019_4004007001080,
     True.intro⟩

public theorem win_214201001_10222000410000 : Winning 27 0x214201001 0x10222000410000 :=
  nodePacked 7 1 false
    [(0x6707999dc990ee66, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8020040000000008, .force 60 44 (.force 4 8 (.force 5 6 (.force 15 10 (.force 14 13 (.fork 38 50 55)))))),
    (0x8c84040220e0110, .force 42 63 (.force 10 58 (.force 15 5 (.force 3 11 (.force 2 1 (.fork 6 9 14))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201081_1010222000410000,
     True.intro⟩

public theorem win_214201001_1000222000410000 : Winning 27 0x214201001 0x1000222000410000 :=
  nodePacked 3 1 false
    [(0x6bafd99dab9e6006, .force 8 4 (.force 9 6 (.force 10 11 (.fork 42 58 63)))),
    (0x8440044000000f70, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))]
    [7, 15, 30, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201009_1000222000410080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201009_1000222000418000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201009_1000222040410000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201009_1010222000410000,
     True.intro⟩

public theorem win_214201008_1000222000400080 : Winning 27 0x214201008 0x1000222000400080 :=
  nodePacked 52 0 false
    [(0xefeeddcd2a8a6f77, .force 16 31 (.force 48 18 (.fork 24 20 36))),
    (0x80110000, .force 48 18 (.force 24 36 (.force 25 27 (.force 17 29 (.force 49 1 (.fork 51 38 50)))))),
    (0x1001000040000, .force 16 31 (.force 24 20 (.force 25 27 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 51 34 38))))))),
    (0x1000000, .force 16 31 (.force 48 18 (.force 0 32 (.force 2 1 (.force 42 63 (.force 10 58 (.fork 6 9 14)))))))]
    [15, 30] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1004001202088_a00200e008000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1004001202088_200a00e008000,
     True.intro⟩

public theorem win_214201008_1000222000408000 : Winning 27 0x214201008 0x1000222000408000 :=
  nodePacked 30 0 false
    [(0xefefdddd0b9e6f77, .fork 31 16 29),
    (0x80010000, .force 48 18 (.force 24 36 (.force 25 27 (.force 17 29 (.force 49 1 (.fork 51 38 50)))))),
    (0x20000000, .force 16 31 (.force 48 18 (.fork 24 20 36)))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_254201008_1000222000408080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_254201008_1010222000408000,
     True.intro⟩

public theorem win_214201008_1000222040400000 : Winning 27 0x214201008 0x1000222040400000 :=
  nodePacked 15 0 false
    [(0xefeeddcd2a8a6f77, .force 16 31 (.force 48 18 (.fork 24 20 36))),
    (0x11001081150000, .force 7 11 (.force 6 9 (.force 4 5 (.force 38 55 (.fork 14 13 50)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214209008_1000222040400080,
     True.intro⟩

public theorem win_214201008_1010222000400000 : Winning 27 0x214201008 0x1010222000400000 :=
  nodePacked 7 0 false
    [(0xefeeddcd2a8a6f77, .force 48 18 (.force 16 31 (.fork 24 20 36))),
    (0x10c1150000, .force 15 11 (.force 6 9 (.force 4 5 (.force 38 55 (.fork 14 13 50)))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201088_1010222000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201088_1011222000400000,
     True.intro⟩

public theorem win_214201080_10222000410000 : Winning 27 0x214201080 0x10222000410000 :=
  nodePacked 3 0 false
    [(0x600204002000cc05, .force 48 18 (.force 6 9 (.force 4 5 (.force 24 36 (.force 25 27 (.fork 38 51 55)))))),
    (0x200000000000272, .force 60 44 (.force 48 18 (.force 15 11 (.force 14 13 (.force 38 50 (.force 25 51 (.fork 24 27 36))))))),
    (0x9dedd9ddc99e0100, .force 15 11 (.force 14 13 (.force 6 9 (.force 10 2 (.fork 5 0 4))))),
    (0x2002000, .force 9 6 (.force 11 15 (.force 8 10 (.force 48 18 (.force 24 36 (.force 40 56 (.force 60 44 (.fork 0 4 20))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_214201080_10222080400000 : Winning 27 0x214201080 0x10222080400000 :=
  nodePacked 3 0 false
    [(0xfd0bdd9d699f0505, .force 6 9 (.force 4 5 (.force 38 55 (.force 14 50 (.fork 15 11 13))))),
    (0x2e400000000ea62, .force 48 18 (.force 24 36 (.force 25 27 (.force 29 17 (.force 63 46 (.force 0 42 (.fork 16 20 32))))))),
    (0x4002000010, .force 15 11 (.force 44 60 (.force 48 18 (.force 36 24 (.force 32 40 (.force 0 16 (.force 1 2 (.force 10 5 (.fork 42 58 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_214201080_1010222000400000 : Winning 27 0x214201080 0x1010222000400000 :=
  nodePacked 3 0 false
    [(0xefeeddcd2a8a6f77, .force 48 18 (.force 16 31 (.fork 24 20 36))),
    (0x10c1150000, .force 15 11 (.force 6 9 (.force 4 5 (.force 38 55 (.fork 14 13 50)))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201088_1010222000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_214201088_1011222000400000,
     True.intro⟩

public theorem win_214601000_1002000048088 : Winning 27 0x214601000 0x1002000048088 :=
  nodePacked 11 0 false
    [(0x7ffe7fdd6a0a6777, .force 16 31 (.fork 20 23 24)),
    (0x8000800081910000, .force 25 19 (.force 17 29 (.force 1 49 (.fork 41 56 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_214601000_1002000048808 : Winning 27 0x214601000 0x1002000048808 :=
  nodePacked 7 0 false
    [(0x7ffef7dd6a0a6777, .force 20 23 (.fork 16 24 31)),
    (0x8000080081910000, .force 25 19 (.force 17 29 (.force 1 49 (.force 41 61 (.force 51 38 (.force 57 9 (.fork 60 44 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216200001_1000000470008 : Winning 27 0x216200001 0x1000000470008 :=
  nodePacked 19 1 false
    [(0x60fef1ede010e0f6, .force 27 24 (.force 42 63 (.force 58 10 (.force 59 8 (.force 56 57 (.fork 11 41 43)))))),
    (0xd00080000000900, .force 27 24 (.force 31 23 (.force 63 42 (.force 15 47 (.force 29 30 (.force 12 46 (.fork 51 38 39))))))),
    (0x200001000000600, .force 24 27 (.force 42 63 (.force 8 59 (.force 12 4 (.force 60 44 (.fork 40 20 56)))))),
    (0x8000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 60 44 (.force 40 20 (.force 56 24 (.fork 41 11 43)))))))]
    [12, 23, 24, 41, 42, 60, 63] (by decide +kernel)
    ⟨moveForcesPacked 24 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_217280001_1000008471008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216280001_1000000c70008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216280001_1000001470008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216280001_1020000470008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216280001_1040000470008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216280001_1001000000470008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216280001_8001000000470008,
     True.intro⟩

public theorem win_216200001_1020000450008 : Winning 27 0x216200001 0x1020000450008 :=
  nodePacked 60 1 false
    [(0xeff6edb1c998eff6, .force 17 29 (.force 12 44 (.fork 51 34 38))),
    (0x8104c20001000, .force 24 27 (.force 40 20 (.force 8 56 (.fork 42 59 63))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2008601018_800c002808080,
     True.intro⟩

public theorem win_216200001_b000000120002 : Winning 27 0x216200001 0xb000000120002 :=
  nodePacked 50 2 false
    [(0xfff0fffd0980fffc, .force 31 16 (.force 30 29 (.fork 22 18 19))),
    (0xe04d0000, .force 38 14 (.force 4 55 (.force 8 12 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216200001_e000000120002 : Winning 27 0x216200001 0xe000000120002 :=
  nodePacked 48 2 false
    [(0xfff0fffc69ccfffc, .fork 16 31 32),
    (0x180010000, .force 22 19 (.fork 18 3 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_216200001_1001000000450008 : Winning 27 0x216200001 0x1001000000450008 :=
  nodePacked 41 1 false
    [(0x2012000020000002, .force 56 11 (.force 24 27 (.force 8 40 (.fork 42 59 63)))),
    (0xceecfdfdc998fff4, .force 17 29 (.fork 1 49 61))]
    [17, 56] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_200a600018_800c000809080,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_200a600018_800c00000b080,
     True.intro⟩

public theorem win_216200008_1000222000400080 : Winning 27 0x216200008 0x1000222000400080 :=
  nodePacked 52 0 false
    [(0xefefdddd208e7f77, .force 16 31 (.fork 24 20 27)),
    (0x89110000, .force 48 18 (.force 17 29 (.force 49 1 (.force 51 50 (.force 35 19 (.fork 34 0 32))))))]
    [15, 30] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_1000282600800_1100222004008000,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_1000282600800_100222044008000,
     True.intro⟩

public theorem win_216200008_1000222000408000 : Winning 27 0x216200008 0x1000222000408000 :=
  nodePacked 30 0 false
    [(0xefefdddd099d7f77, .fork 29 17 31),
    (0x20020000, .force 16 31 (.fork 24 20 27)),
    (0x80000000, .force 17 29 (.force 18 48 (.force 24 27 (.fork 16 19 20))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_256200008_1000222000408080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_256200008_1010222000408000,
     True.intro⟩

public theorem win_216200008_1000222040400000 : Winning 27 0x216200008 0x1000222040400000 :=
  nodePacked 15 0 false
    [(0xefffdddd208e7777, .force 7 11 (.force 16 31 (.fork 24 20 27))),
    (0x89110800, .force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.fork 42 58 63)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216208008_1000222040400080,
     True.intro⟩

public theorem win_216200008_1010222000400000 : Winning 27 0x216200008 0x1010222000400000 :=
  nodePacked 7 0 false
    [(0xefeedddd208a7f77, .force 48 18 (.force 16 31 (.fork 24 20 27))),
    (0xc9150000, .force 15 11 (.force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.fork 42 58 63))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216200088_1010222000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216200088_1011222000400000,
     True.intro⟩

public theorem win_216200080_10222000400008 : Winning 27 0x216200080 0x10222000400008 :=
  nodePacked 60 0 false
    [(0xefefdddd608eff77, .force 24 27 (.fork 16 20 31)),
    (0x89110000, .force 29 17 (.force 12 44 (.force 38 51 (.force 4 55 (.force 0 8 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216200080_10222000410000 : Winning 27 0x216200080 0x10222000410000 :=
  nodePacked 0 1 false
    [(0x2006004420027002, .force 42 63 (.force 10 58 (.force 15 5 (.force 8 59 (.fork 11 3 9))))),
    (0xcee0dd99c99c8f74, .force 17 29 (.force 49 1 (.force 51 34 (.force 50 48 (.fork 38 12 14))))),
    (0x109000000000000, .force 17 29 (.force 1 49 (.force 3 2 (.force 15 11 (.force 10 5 (.fork 42 58 63))))))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216200081_10222000410008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216200081_1010222000410000,
     True.intro⟩

public theorem win_216200080_10222080400000 : Winning 27 0x216200080 0x10222080400000 :=
  nodePacked 3 0 false
    [(0xeeeeddcd4000ff67, .force 18 48 (.force 24 27 (.force 16 20 (.fork 17 19 29)))),
    (0x11010010099d0010, .force 15 11 (.force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.fork 42 58 63)))))),
    (0x20020000, .force 15 11 (.force 27 24 (.force 51 39 (.force 38 12 (.force 48 18 (.fork 50 14 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216200080_1010222000400000 : Winning 27 0x216200080 0x1010222000400000 :=
  nodePacked 3 0 false
    [(0xefeedddd208a7f77, .force 48 18 (.force 16 31 (.fork 24 20 27))),
    (0xc9150000, .force 15 11 (.force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.fork 42 58 63))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216200088_1010222000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216200088_1011222000400000,
     True.intro⟩

public theorem win_216201000_9000021040008 : Winning 27 0x216201000 0x9000021040008 :=
  nodePacked 49 0 false
    [(0xcdd4ddddc893cdd5, .force 19 22 (.force 37 13 (.force 53 5 (.force 41 45 (.fork 61 1 57))))),
    (0x202, .force 16 31 (.force 60 44 (.force 37 13 (.force 5 53 (.force 45 41 (.force 15 30 (.force 0 10 (.force 8 4 (.fork 42 59 63))))))))),
    (0x20, .force 1 17 (.force 41 61 (.force 9 57 (.force 13 37 (.force 14 15 (.force 38 50 (.fork 44 35 60))))))),
    (0x2000, .force 16 31 (.force 1 17 (.force 41 61 (.force 45 37 (.force 9 57 (.force 11 56 (.force 8 10 (.force 0 4 (.fork 42 59 63))))))))),
    (0x3220220000400000, .force 13 37 (.force 1 17 (.force 5 9 (.force 15 14 (.force 0 10 (.force 8 4 (.fork 42 59 63))))))),
    (0x2000000000, .force 1 17 (.force 41 61 (.force 9 57 (.force 13 5 (.force 14 15 (.force 38 50 (.fork 44 35 60)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2088600011_8088008000108020,
     True.intro⟩

public theorem win_216201000_2022020000020002 : Winning 27 0x216201000 0x2022020000020002 :=
  nodePacked 57 0 false
    [(0xddddfdfd60cceffd, .force 24 27 (.fork 16 20 31)),
    (0x89110000, .force 60 44 (.fork 51 38 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_216201000_2202020000020002 : Winning 27 0x216201000 0x2202020000020002 :=
  nodePacked 53 0 false
    [(0xddddfdfd60cceffd, .force 24 27 (.fork 16 20 31)),
    (0x89110000, .force 37 5 (.force 22 19 (.force 18 30 (.fork 48 3 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216202000_222000031000 : Winning 27 0x216202000 0x222000031000 :=
  nodePacked 42 0 false
    [(0x8000080000000001, .force 22 19 (.force 18 30 (.force 2 62 (.force 23 20 (.force 10 58 (.force 14 6 (.fork 50 34 38))))))),
    (0x6ffed1cca8004ff6, .force 22 19 (.force 18 30 (.force 23 20 (.force 3 48 (.fork 63 0 43))))),
    (0x1001001141d00008, .force 10 58 (.force 8 59 (.force 9 11 (.force 5 1 (.fork 0 15 63))))),
    (0x48000, .force 19 22 (.force 10 58 (.force 59 8 (.force 27 24 (.force 43 11 (.force 23 31 (.fork 63 0 3)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym163 (by decide +kernel) (by decide +kernel) win_6024480004_4000000042224008,
     True.intro⟩

public theorem win_216208000_222000410008 : Winning 27 0x216208000 0x222000410008 :=
  nodePacked 60 0 false
    [(0xefe7cd0de09e6f77, .force 27 24 (.force 51 39 (.fork 12 38 44))),
    (0x100000001000, .force 27 24 (.force 17 29 (.force 51 39 (.force 0 34 (.force 10 5 (.fork 42 58 63)))))),
    (0x800d009000000, .force 29 17 (.force 31 30 (.force 63 47 (.fork 12 44 46))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1000802501001_1208021000080008,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1000802501001_1048021000080008,
     True.intro⟩

public theorem win_216208000_222000410080 : Winning 27 0x216208000 0x222000410080 :=
  nodePacked 52 0 false
    [(0x4f609d0dc01c0f75, .force 17 29 (.force 49 1 (.force 27 24 (.force 51 39 (.force 38 12 (.fork 50 14 48)))))),
    (0x7400000005002, .force 17 29 (.force 27 24 (.force 51 39 (.force 0 34 (.force 10 5 (.fork 42 58 63)))))),
    (0xa000000020022000, .force 27 24 (.force 51 39 (.force 38 12 (.force 50 14 (.force 48 49 (.force 60 56 (.force 55 4 (.fork 54 53 57)))))))),
    (0x8000d009800000, .force 29 17 (.force 31 30 (.force 63 47 (.force 42 0 (.force 8 59 (.force 58 10 (.force 48 53 (.force 60 56 (.fork 12 44 46))))))))),
    (0x8000000000000, .force 29 17 (.force 31 30 (.force 63 47 (.force 46 12 (.force 42 0 (.force 34 38 (.force 8 59 (.force 58 10 (.force 48 53 (.force 24 27 (.fork 56 40 60)))))))))))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1002008024009_800c00004b000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1002008024009_800800204b000,
     True.intro⟩

public theorem win_216208000_8222000410000 : Winning 27 0x216208000 0x8222000410000 :=
  nodePacked 3 0 false
    [(0x8000040000000001, .force 24 27 (.force 17 29 (.force 1 49 (.force 48 18 (.force 12 36 (.force 13 14 (.fork 9 5 6))))))),
    (0x6407000000002426, .force 27 24 (.force 29 17 (.force 31 30 (.force 63 47 (.fork 23 19 43))))),
    (0x1be0d9ddc99c5b50, .force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.fork 42 58 63))))),
    (0x10000020000000, .force 7 11 (.force 24 27 (.force 48 18 (.force 12 36 (.force 6 9 (.force 4 5 (.force 38 55 (.fork 14 13 50))))))))]
    [7, 17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216208008_8222000410080,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216208088_8222000430800),
     True.intro⟩

public theorem win_216208000_10222000410000 : Winning 27 0x216208000 0x10222000410000 :=
  nodePacked 7 0 false
    [(0x20020001, .force 27 24 (.force 3 11 (.force 51 39 (.force 38 12 (.force 50 14 (.fork 48 18 49)))))),
    (0xef67dd5900107f76, .force 27 24 (.force 29 17 (.force 31 30 (.force 39 51 (.fork 23 19 55))))),
    (0x10880084c98c0000, .force 3 11 (.force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.fork 42 58 63))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216208080_10222000410008,
     True.intro⟩

public theorem win_216208000_1000222000410000 : Winning 27 0x216208000 0x1000222000410000 :=
  nodePacked 3 0 false
    [(0xefe7dd5500107f77, .force 29 17 (.force 27 24 (.force 31 30 (.force 19 23 (.fork 51 35 39))))),
    (0x10000020020000, .force 7 11 (.force 27 24 (.force 51 39 (.force 38 12 (.force 50 14 (.fork 48 18 49)))))),
    (0x80088c98c0000, .force 17 29 (.force 1 49 (.force 0 2 (.force 10 5 (.fork 42 58 63)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216208008_1000222000410080,
     True.intro⟩

public theorem win_216220000_10000210c0008 : Winning 27 0x216220000 0x10000210c0008 :=
  nodePacked 12 0 false
    [(0x8804440400000115, .force 1 49 (.force 51 38 (.force 41 61 (.force 57 9 (.fork 60 44 54))))),
    (0x77f2bbb9c8d1eee2, .force 51 38 (.force 0 34 (.force 8 4 (.fork 42 59 63)))),
    (0x4000000000, .force 1 49 (.force 41 61 (.force 45 37 (.force 60 44 (.force 15 30 (.force 13 14 (.fork 9 5 57)))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216221000_90000210c0008,
     True.intro⟩

public theorem win_216280000_1000020450008 : Winning 27 0x216280000 0x1000020450008 :=
  nodePacked 41 0 false
    [(0x2002202000022002, .force 11 56 (.force 9 57 (.force 8 10 (.force 27 24 (.fork 59 42 43))))),
    (0xdffcdddcc990dff4, .force 1 61 (.force 49 17 (.fork 37 13 45)))]
    [0, 32] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2282610000_90000240c0008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2282610000_10008240c0008,
     True.intro⟩

public theorem win_220003009_2222002000200 : Winning 27 0x220003009 0x2222002000200 :=
  nodePacked 57 1 false
    [(0x200c000c042a8006, .force 63 46 (.force 48 18 (.force 8 4 (.force 24 36 (.force 56 40 (.fork 58 53 59)))))),
    (0xddf0ddd0d9d14df0, .force 18 48 (.force 2 1 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x1000100040000, .force 15 14 (.force 5 10 (.force 11 7 (.force 63 46 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220208041_1000001041208 : Winning 27 0x220208041 0x1000001041208 :=
  nodePacked 36 1 false
    [(0xff5eff0dde5b6006, .force 5 10 (.force 4 7 (.force 38 55 (.fork 37 39 53)))),
    (0xa000c000800db0, .force 63 42 (.force 31 47 (.force 30 28 (.force 60 45 (.force 61 62 (.force 1 41 (.fork 17 25 49))))))),
    (0x2000000000, .force 5 10 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 20 23 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220208041_1001000041208 : Winning 27 0x220208041 0x1001000041208 :=
  nodePacked 24 1 false
    [(0x7ffe7bed50d06db6, .force 25 17 (.force 26 27 (.force 63 42 (.fork 31 16 47)))),
    (0x8000840084010000, .force 17 25 (.force 1 49 (.force 41 61 (.force 37 45 (.fork 5 10 53))))),
    (0xa0a0000, .force 63 42 (.force 31 47 (.force 28 30 (.fork 16 20 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220208201_1000001041048 : Winning 27 0x220208201 0x1000001041048 :=
  nodePacked 36 1 false
    [(0x2200222000002002, .force 10 5 (.force 8 11 (.force 25 17 (.fork 42 59 63)))),
    (0xddfeddcddcd04db4, .force 25 17 (.force 41 57 (.force 45 37 (.fork 61 1 13)))),
    (0x20b0000, .force 5 10 (.force 1 13 (.force 41 61 (.fork 37 45 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220208201_1001000041048 : Winning 27 0x220208201 0x1001000041048 :=
  nodePacked 24 1 false
    [(0x2000002026426, .force 63 42 (.force 31 47 (.force 28 30 (.fork 16 20 26)))),
    (0xfffcffeddcd90990, .force 5 10 (.force 1 13 (.fork 17 25 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_221208001_1001000041048 : Winning 27 0x221208001 0x1001000041048 :=
  nodePacked 9 1 false
    [(0x2000002026426, .force 63 42 (.force 31 47 (.force 28 30 (.fork 16 20 26)))),
    (0xfffcffeddcd90990, .force 5 10 (.force 1 13 (.fork 17 25 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_221208001_1001000041208 : Winning 27 0x221208001 0x1001000041208 :=
  nodePacked 6 1 false
    [(0x7ffe7bed50d06db6, .force 25 17 (.force 26 27 (.force 63 42 (.fork 31 16 47)))),
    (0x8000840084010000, .force 17 25 (.force 1 49 (.force 41 61 (.force 37 45 (.fork 5 10 53))))),
    (0xa0a0000, .force 63 42 (.force 31 47 (.force 28 30 (.fork 16 20 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009040_2000222000202000 : Winning 27 0x222009040 0x2000222000202000 :=
  nodePacked 1 0 false
    [(0xd95, .force 3 9 (.force 48 18 (.force 49 17 (.fork 51 38 50)))),
    (0x208, .force 17 49 (.force 51 38 (.force 0 34 (.force 4 8 (.fork 5 7 10))))),
    (0xdfdfdddddddf4000, .force 3 9 (.force 0 2 (.force 4 8 (.fork 5 7 10))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222009042_2000222000202020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222009042_2020222000202000,
     True.intro⟩

public theorem win_222409000_1011000000240008 : Winning 27 0x222409000 0x1011000000240008 :=
  nodePacked 56 0 false
    [(0xcee0dddddd9b0ff7, .force 13 14 (.force 37 49 (.fork 45 41 61))),
    (0x200e022000006000, .force 63 46 (.force 31 47 (.fork 28 19 30))),
    (0x200000000000, .force 28 19 (.force 31 30 (.fork 63 46 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_222409000_1011020000040008 : Winning 27 0x222409000 0x1011020000040008 :=
  nodePacked 56 0 false
    [(0xeeecfddddd990ff5, .force 13 14 (.force 49 37 (.fork 17 1 21))),
    (0x2002000226002, .force 63 46 (.force 31 47 (.fork 28 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_222409000_1101000000240008 : Winning 27 0x222409000 0x1101000000240008 :=
  nodePacked 52 0 false
    [(0xeeecffdddd9b0f77, .force 37 7 (.fork 13 14 49)),
    (0x2002000006080, .force 63 46 (.force 31 47 (.fork 28 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_222409000_1101020000040008 : Winning 27 0x222409000 0x1101020000040008 :=
  nodePacked 52 0 false
    [(0xeeecfdddd9bb0777, .force 37 7 (.fork 13 14 49)),
    (0x2002000006080, .force 63 46 (.force 31 47 (.fork 28 19 30)))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_1000804411200_248124002000000,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_1000804411200_1208124002000000,
     True.intro⟩

public theorem win_232001008_8000d000a0000 : Winning 27 0x232001008 0x8000d000a0000 :=
  nodePacked 0 1 false
    [(0xedf7edf0cdb0edb6, .force 9 6 (.force 41 57 (.fork 60 22 44))),
    (0x1200120000410240, .force 18 48 (.force 8 4 (.force 42 59 (.fork 63 21 46))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_232001009_8000d000e0000,
     True.intro⟩

public theorem win_232018000_8001000000860008 : Winning 27 0x232018000 0x8001000000860008 :=
  nodePacked 43 0 false
    [(0x7bdef7fd00087ff7, .force 31 30 (.force 24 20 (.fork 26 21 27))),
    (0x5100000, .force 30 31 (.force 60 45 (.force 12 44 (.force 51 38 (.force 57 54 (.force 41 9 (.force 27 39 (.force 59 11 (.fork 42 8 40))))))))),
    (0x600000, .force 30 31 (.force 60 45 (.force 12 44 (.force 51 38 (.force 27 39 (.fork 24 20 26)))))),
    (0x8000000, .force 19 22 (.force 20 24 (.force 30 31 (.force 45 60 (.force 41 37 (.force 9 57 (.force 42 40 (.force 8 59 (.force 10 11 (.force 5 0 (.fork 13 1 61))))))))))),
    (0xc0000000, .force 24 20 (.force 22 19 (.force 27 26 (.force 59 11 (.force 42 8 (.force 41 40 (.force 37 45 (.force 47 32 (.fork 39 35 51)))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_614002005_2002002480082,
     transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_614002005_12002002480002,
     True.intro⟩

end TicTacToe.Qubic
