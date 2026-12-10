module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_18009_500201000 : Winning 29 0x18009 0x500201000 :=
  nodePacked 22 1 false
    [(0xefeecdd0eb9a6776, .force 7 11 (.force 37 52 (.force 41 60 (.force 48 26 (.fork 33 18 45))))),
    (0x1010300010000880, .force 2 1 (.force 10 5 (.force 42 62 (.force 26 58 (.force 18 30 (.fork 48 33 37)))))),
    (0x2000040000, .force 2 1 (.force 11 7 (.force 42 62 (.force 41 60 (.force 26 56 (.fork 10 5 58)))))),
    (0x1000004000000, .force 2 1 (.force 7 11 (.force 5 10 (.force 4 6 (.force 52 37 (.force 20 36 (.force 24 28 (.fork 60 40 41)))))))),
    (0x20000000000, .force 7 11 (.force 10 5 (.force 37 52 (.force 26 48 (.force 18 30 (.force 42 58 (.fork 2 1 62)))))))]
    [33, 35] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_e00408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_b00408000,
     True.intro⟩

public theorem win_18009_700200000 : Winning 29 0x18009 0x700200000 :=
  nodePacked 35 1 false
    [(0x77777730f7567766, .force 7 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))),
    (0x10, .force 51 19 (.force 39 27 (.force 43 47 (.force 23 63 (.force 5 10 (.force 1 2 (.force 9 13 (.force 6 12 (.fork 7 11 55))))))))),
    (0x800, .force 51 19 (.force 39 27 (.force 43 47 (.force 23 63 (.force 5 10 (.force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 55))))))))),
    (0x888888c008880000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100081009_e00400010,
     True.intro⟩

public theorem win_18009_b00200000 : Winning 29 0x18009 0xb00200000 :=
  nodePacked 34 1 false
    [(0x2, .force 10 5 (.force 11 7 (.force 9 8 (.force 6 12 (.force 17 51 (.force 18 19 (.fork 2 14 50))))))),
    (0xfff3fff0ffd07ff0, .force 17 51 (.force 18 19 (.fork 2 1 50))),
    (0xc0000000e0000, .force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100028009_400000d0002,
     True.intro⟩

public theorem win_18009_d00200000 : Winning 29 0x18009 0xd00200000 :=
  nodePacked 33 1 false
    [(0x2, .force 7 11 (.force 48 18 (.force 37 26 (.force 41 45 (.fork 22 52 60))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 18 48 (.force 17 19 (.fork 1 13 49))))))),
    (0xfffcfff0ffd07ff0, .force 1 2 (.force 18 48 (.fork 17 19 49))),
    (0x30000000e0000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1000240002 : Winning 29 0x18009 0x1000240002 :=
  nodePacked 41 2 false
    [(0xfefefdcefbda7774, .force 11 7 (.force 26 56 (.fork 48 32 37))),
    (0x2000000880, .force 32 48 (.force 60 22 (.force 20 40 (.force 30 45 (.force 28 24 (.force 12 44 (.force 29 31 (.force 46 63 (.fork 14 13 62))))))))),
    (0x101000104000000, .force 11 7 (.force 10 5 (.force 9 8 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1000240800 : Winning 29 0x18009 0x1000240800 :=
  nodePacked 60 1 false
    [(0x20200620004000d6, .force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 5 10 (.force 12 44 (.force 32 48 (.force 14 13 (.fork 46 62 63))))))))),
    (0x620, .force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 22 41 (.force 12 44 (.force 32 48 (.force 14 13 (.fork 46 62 63))))))))),
    (0x8fdf08cebf8a1100, .force 20 40 (.force 30 45 (.force 10 5 (.force 2 1 (.force 14 6 (.force 62 46 (.fork 22 41 42))))))),
    (0x6000, .force 20 40 (.force 28 24 (.force 30 45 (.force 22 41 (.force 25 19 (.force 12 44 (.force 32 48 (.force 6 9 (.fork 38 51 54))))))))),
    (0x10100100000, .force 30 45 (.force 10 5 (.force 2 1 (.force 14 6 (.force 13 12 (.force 62 46 (.fork 22 41 42))))))),
    (0x4000f00040000000, .force 22 41 (.force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.force 7 4 (.force 48 32 (.force 40 20 (.fork 52 37 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1002220000 : Winning 29 0x18009 0x1002220000 :=
  nodePacked 29 1 false
    [(0x80004000103776, .force 48 32 (.force 33 18 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x10000000000080, .force 48 32 (.force 33 18 (.force 5 10 (.force 1 2 (.force 13 9 (.force 45 61 (.fork 37 26 41))))))),
    (0x800, .force 48 32 (.force 26 37 (.force 18 33 (.force 30 22 (.force 28 31 (.force 20 24 (.fork 60 40 45))))))),
    (0xff6fffafddcc4000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1020220000 : Winning 29 0x18009 0x1020220000 :=
  nodePacked 25 1 false
    [(0x2626, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))),
    (0xfffceeced9dc59d0, .force 48 32 (.force 37 26 (.force 13 49 (.force 1 2 (.fork 5 9 10))))),
    (0x3112104000000, .force 5 10 (.force 1 2 (.force 9 13 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1200200020 : Winning 29 0x18009 0x1200200020 :=
  nodePacked 37 1 false
    [(0xfffeffccfbde7fd6, .fork 48 26 32),
    (0x1000004000000, .force 2 1 (.force 7 11 (.force 22 52 (.force 42 62 (.force 47 32 (.force 63 31 (.force 43 23 (.fork 41 40 60)))))))),
    (0x100000000, .force 7 11 (.force 22 52 (.force 60 41 (.force 30 45 (.fork 26 18 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1200200080 : Winning 29 0x18009 0x1200200080 :=
  nodePacked 60 1 false
    [(0x202, .force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 12 44 (.force 32 48 (.force 14 13 (.fork 46 62 63)))))))),
    (0x6464, .force 20 40 (.force 28 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))),
    (0xeefeeeeceece0810, .force 20 40 (.force 28 24 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 12 6 44)))))),
    (0x101000001001100, .force 20 40 (.force 1 2 (.force 5 10 (.force 9 13 (.force 41 22 (.force 57 25 (.force 51 54 (.force 17 34 (.fork 19 18 35))))))))),
    (0x10010100000, .force 22 41 (.force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.force 54 38 (.force 51 57 (.force 17 34 (.fork 19 18 35))))))))),
    (0x100100000000, .force 10 5 (.force 2 1 (.force 6 14 (.force 9 12 (.force 8 11 (.force 41 22 (.force 25 57 (.force 42 59 (.fork 40 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1200200800 : Winning 29 0x18009 0x1200200800 :=
  nodePacked 60 1 false
    [(0x202, .force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 12 44 (.force 32 48 (.force 14 13 (.fork 46 62 63)))))))),
    (0x6464, .force 20 40 (.force 28 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))),
    (0xeefeeeeceece0090, .force 20 40 (.force 28 24 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 12 6 44)))))),
    (0x100010110100100, .force 30 45 (.force 10 5 (.force 2 1 (.force 14 6 (.force 13 12 (.force 62 46 (.fork 22 41 42))))))),
    (0x1100001001000, .force 30 45 (.force 1 2 (.force 5 10 (.force 9 13 (.force 41 22 (.force 57 25 (.force 51 54 (.force 17 34 (.fork 19 18 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_4000280010 : Winning 29 0x18009 0x4000280010 :=
  nodePacked 55 1 false
    [(0x2004000000007746, .force 48 32 (.force 18 33 (.force 26 37 (.force 22 30 (.force 41 60 (.fork 11 7 56)))))),
    (0x20022004000020, .force 7 11 (.force 1 2 (.force 48 32 (.force 39 23 (.force 33 18 (.force 17 49 (.fork 51 27 34))))))),
    (0x880, .force 5 10 (.force 1 2 (.force 48 32 (.force 37 26 (.force 33 18 (.force 49 17 (.fork 13 9 25))))))),
    (0xdf5bfd9ffbd60000, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_4100200002 : Winning 29 0x18009 0x4100200002 :=
  nodePacked 41 2 false
    [(0xee6efd9cbb9a7764, .force 11 7 (.force 26 56 (.force 22 60 (.force 18 30 (.fork 48 33 37))))),
    (0x100000000000880, .force 10 5 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 42 58 (.fork 40 20 43))))))),
    (0x1011000240440000, .force 10 5 (.force 11 7 (.force 26 56 (.force 42 58 (.force 43 40 (.force 59 27 (.fork 8 9 25))))))),
    (0x4000000, .force 10 5 (.force 11 7 (.force 9 8 (.force 25 57 (.force 22 60 (.force 19 28 (.force 17 18 (.fork 51 34 35)))))))),
    (0x2000000000, .force 11 7 (.force 26 56 (.force 22 60 (.force 18 30 (.force 19 17 (.force 25 28 (.force 9 57 (.fork 10 5 8))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_40002010104,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_800040002010004,
     True.intro⟩

public theorem win_18009_4100200004 : Winning 29 0x18009 0x4100200004 :=
  nodePacked 12 1 false
    [(0xffffffbeffde6002, .force 4 8 (.force 5 10 (.fork 6 7 9)))]
    [4, 5, 6, 7, 8, 9, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_4100200804,
     True.intro⟩

public theorem win_18009_4100200010 : Winning 29 0x18009 0x4100200010 :=
  nodePacked 55 1 false
    [(0x2024022004007766, .force 7 11 (.force 39 23 (.force 51 27 (.force 17 34 (.fork 19 18 35))))),
    (0xdf5bfd9efbde0000, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202600040_41000000060008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202600040_41000020040008,
     True.intro⟩

public theorem win_18009_4100200020 : Winning 29 0x18009 0x4100200020 :=
  nodePacked 37 1 false
    [(0xee3edd9cbb0e7706, .force 11 7 (.force 26 48 (.force 41 56 (.force 60 22 (.fork 45 30 33))))),
    (0x1140220040d008c0, .force 48 26 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000, .force 1 2 (.force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48))))))),
    (0x1000200000000, .force 7 11 (.force 22 52 (.force 60 41 (.force 20 40 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 51 34 35))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_40002010500,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_800040002010400,
     True.intro⟩

public theorem win_18009_4100200040 : Winning 29 0x18009 0x4100200040 :=
  nodePacked 22 1 false
    [(0xee6edd9ebb9a7726, .force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45))))),
    (0x11202040000880, .force 60 41 (.force 20 40 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))),
    (0x1100000000040000, .force 2 1 (.force 7 11 (.force 10 5 (.force 37 52 (.force 42 62 (.fork 26 48 58)))))),
    (0x4000000, .force 1 2 (.force 7 11 (.force 37 52 (.force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48))))))),
    (0x20000000000, .force 10 5 (.force 7 11 (.force 37 52 (.force 26 48 (.force 42 58 (.fork 2 1 62))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_28004000a0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_10002800400020,
     True.intro⟩

public theorem win_18009_4100200080 : Winning 29 0x18009 0x4100200080 :=
  nodePacked 37 1 false
    [(0xff72ff90f9d02f60, .force 48 26 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x8000e020a5000, .force 2 1 (.force 10 5 (.force 26 48 (.force 42 58 (.force 22 62 (.force 30 18 (.fork 60 41 45))))))),
    (0x4000000040000, .force 2 1 (.force 10 5 (.force 6 14 (.force 26 48 (.force 9 12 (.force 11 8 (.force 42 58 (.force 41 56 (.fork 22 60 62))))))))),
    (0x1000004000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 49 25 (.force 17 33 (.force 19 18 (.fork 51 34 35)))))))]
    [1, 2, 4, 55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_40002010804,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_40002010802,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_40002010900,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_800040002010800,
     True.intro⟩

public theorem win_18009_4100200200 : Winning 29 0x18009 0x4100200200 :=
  nodePacked 48 1 false
    [(0xc000c020a1006, .force 26 37 (.force 11 7 (.force 41 56 (.force 22 60 (.fork 18 30 33))))),
    (0xff72ffb0fdd06de0, .force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))),
    (0x200040000, .force 26 37 (.force 2 1 (.force 11 7 (.force 41 56 (.force 22 60 (.force 42 62 (.fork 10 5 58)))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004600020_28000010020001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2004600020_28000410000001,
     True.intro⟩

public theorem win_18009_4100200400 : Winning 29 0x18009 0x4100200400 :=
  nodePacked 60 1 false
    [(0xee2edd9cbb0e7326, .force 11 7 (.force 41 22 (.force 26 56 (.force 45 30 (.fork 37 33 48))))),
    (0x140000000900040, .force 30 45 (.force 22 41 (.force 26 18 (.force 37 48 (.fork 7 11 52))))),
    (0x11202240000880, .force 20 40 (.force 28 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))),
    (0x20004400000, .force 20 40 (.force 28 24 (.force 11 7 (.force 45 30 (.force 44 12 (.force 47 46 (.force 63 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_8040000010800008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_8040080010000008,
     True.intro⟩

public theorem win_18009_4100200800 : Winning 29 0x18009 0x4100200800 :=
  nodePacked 60 1 false
    [(0x100000000002, .force 10 5 (.force 41 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 42 58 (.fork 40 20 43))))))),
    (0x424, .force 20 40 (.force 28 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))),
    (0x100011011107340, .force 30 45 (.force 22 41 (.force 26 18 (.force 10 5 (.force 42 58 (.fork 2 1 62)))))),
    (0xee7feeaeeece0080, .force 1 2 (.force 20 40 (.force 28 24 (.force 5 10 (.force 9 13 (.fork 12 6 44))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_8040000001800008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_8040080001000008,
     True.intro⟩

public theorem win_18009_4100201000 : Winning 29 0x18009 0x4100201000 :=
  nodePacked 51 1 false
    [(0xff77edb0ffd06fe6, .force 19 35 (.fork 17 18 34)),
    (0x600060000, .force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 31 35))))),
    (0x80000, .force 27 39 (.force 10 5 (.force 11 7 (.force 8 9 (.force 59 43 (.force 25 42 (.force 24 26 (.force 20 28 (.fork 40 56 60))))))))),
    (0x120800000000, .force 1 2 (.force 17 34 (.force 33 49 (.fork 18 19 48))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_41000004040008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_41000204000008,
     True.intro⟩

public theorem win_18009_4100204000 : Winning 29 0x18009 0x4100204000 :=
  nodePacked 26 1 false
    [(0xee6edd9ebb9a3766, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x1110000040400880, .force 2 1 (.force 48 37 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x1020000040000, .force 1 2 (.force 11 7 (.force 10 5 (.force 8 9 (.force 42 58 (.force 25 59 (.force 24 27 (.force 20 28 (.fork 40 56 60))))))))),
    (0x202000000000, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.force 2 1 (.force 17 19 (.fork 34 50 51)))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_2800402080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_10002800402000,
     True.intro⟩

public theorem win_18009_4400200010 : Winning 29 0x18009 0x4400200010 :=
  nodePacked 55 1 false
    [(0x2000020000007726, .force 7 11 (.force 23 39 (.force 48 32 (.force 63 43 (.force 53 58 (.force 52 54 (.fork 37 22 26))))))),
    (0x24002004000040, .force 7 11 (.force 5 10 (.force 39 23 (.force 51 27 (.force 19 35 (.force 18 17 (.fork 48 32 33))))))),
    (0x80, .force 5 10 (.force 1 2 (.force 13 9 (.force 48 32 (.force 37 26 (.force 49 25 (.fork 33 17 18))))))),
    (0x800, .force 5 10 (.force 2 1 (.force 48 32 (.force 37 26 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.force 23 39 (.force 42 62 (.fork 43 40 63))))))))))),
    (0xdf5bb99bfbde0000, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202600040_1011000000040008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202600040_111000000040008,
     True.intro⟩

public theorem win_18009_8002220000 : Winning 29 0x18009 0x8002220000 :=
  nodePacked 29 1 false
    [(0x80004000003776, .force 48 32 (.force 33 18 (.force 7 11 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))),
    (0x80, .force 48 32 (.force 33 18 (.force 5 10 (.force 1 2 (.force 13 9 (.force 45 61 (.fork 37 26 41))))))),
    (0x800, .force 48 32 (.force 26 37 (.force 18 33 (.force 30 22 (.force 28 31 (.force 20 24 (.fork 60 40 45))))))),
    (0xff7fff3fdddc4000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8020220000 : Winning 29 0x18009 0x8020220000 :=
  nodePacked 25 1 false
    [(0x2626, .force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45)))))),
    (0xfffcff5ed9dc59d0, .force 48 32 (.force 37 26 (.force 13 49 (.force 1 2 (.fork 5 9 10))))),
    (0x3002104000000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_10000240800 : Winning 29 0x18009 0x10000240800 :=
  nodePacked 12 1 false
    [(0x666, .force 8 4 (.force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 25 49 (.fork 38 39 51))))))),
    (0xfffffeffffda0190, .force 5 10 (.force 9 6 (.fork 1 2 13))),
    (0x6000, .force 8 4 (.force 6 9 (.force 48 32 (.force 36 24 (.force 37 26 (.force 38 39 (.force 22 54 (.force 52 7 (.fork 60 41 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_10002220000 : Winning 29 0x18009 0x10002220000 :=
  nodePacked 29 1 false
    [(0x80004000003776, .force 48 32 (.force 33 18 (.force 7 11 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))),
    (0x80, .force 48 32 (.force 33 18 (.force 5 10 (.force 1 2 (.force 13 9 (.force 45 61 (.fork 37 26 41))))))),
    (0x800, .force 5 10 (.force 1 2 (.force 48 32 (.force 26 37 (.force 18 33 (.force 30 22 (.force 45 60 (.fork 13 9 61)))))))),
    (0xff7ffebfdddc4000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_10020220000 : Winning 29 0x18009 0x10020220000 :=
  nodePacked 25 1 false
    [(0x2626, .force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45)))))),
    (0xfffceeced9dc59d0, .force 48 32 (.force 37 26 (.force 13 49 (.force 1 2 (.fork 5 9 10))))),
    (0x3103104000000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_40102000004 : Winning 29 0x18009 0x40102000004 :=
  nodePacked 22 1 false
    [(0xe6ee79dcb9ba7672, .force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37))))),
    (0x11000000000880, .force 60 41 (.force 30 45 (.force 26 18 (.force 21 31 (.fork 20 23 40))))),
    (0x1100020240040000, .force 7 11 (.force 5 10 (.force 37 52 (.force 21 53 (.fork 26 31 48)))))]
    [8, 26, 37, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_20804000802,
     moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281309_20806000052)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_24804000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_120804000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_100020804000002,
     True.intro⟩

public theorem win_18009_40102000020 : Winning 29 0x18009 0x40102000020 :=
  nodePacked 37 1 false
    [(0xe6eed9deb9ba7656, .force 7 11 (.force 26 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x1110220040400880, .force 2 1 (.force 48 26 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x40000, .force 7 11 (.force 22 52 (.force 60 41 (.force 30 45 (.force 26 48 (.force 21 31 (.fork 20 23 40))))))),
    (0x4000000, .force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 1 2 (.force 17 49 (.fork 18 19 48))))))),
    (0x1000000000000, .force 7 11 (.force 22 52 (.force 60 41 (.force 30 45 (.force 26 18 (.force 21 31 (.fork 20 23 40)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_4000210410,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_80004000210400,
     True.intro⟩

public theorem win_18009_40102000040 : Winning 29 0x18009 0x40102000040 :=
  nodePacked 37 1 false
    [(0xf7defbde79de7a96, .force 26 48 (.force 21 31 (.fork 5 10 53))),
    (0x20000080200420, .force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))),
    (0x4000000, .force 1 2 (.force 7 11 (.force 22 52 (.force 41 60 (.force 21 61 (.fork 5 10 53)))))),
    (0x1000000000000, .force 2 1 (.force 5 10 (.force 7 11 (.force 22 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_4000210210,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_80004000210200,
     True.intro⟩

public theorem win_18009_40102000080 : Winning 29 0x18009 0x40102000080 :=
  nodePacked 37 1 false
    [(0xf7defbde79de7a56, .force 5 10 (.force 26 48 (.fork 21 31 53))),
    (0x20000080200020, .force 48 26 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x400, .force 1 2 (.force 26 48 (.force 21 31 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x1000000000000, .force 1 2 (.force 5 10 (.force 9 13 (.force 21 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [8, 26, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_4000210810,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_6000210800,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_80004000210800,
     True.intro⟩

public theorem win_18009_40102000100 : Winning 29 0x18009 0x40102000100 :=
  nodePacked 59 1 false
    [(0x4402000004407676, .force 11 7 (.force 27 43 (.force 51 39 (.force 17 34 (.fork 19 18 35))))),
    (0xb3fd7bdef9be0000, .force 1 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [7, 11, 37, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206200400_401000020040008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206200400_401000000060008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206200400_8401000000040008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206200400_421000000040008,
     True.intro⟩

public theorem win_18009_40102000200 : Winning 29 0x18009 0x40102000200 :=
  nodePacked 41 1 false
    [(0x2100000080200006, .force 22 60 (.force 7 11 (.force 37 52 (.force 48 26 (.fork 33 18 45))))),
    (0xd6ff79de79de7470, .force 11 7 (.force 26 56 (.force 21 31 (.fork 1 2 61)))),
    (0x4000880, .force 1 2 (.force 61 21 (.force 60 22 (.force 62 63 (.force 20 40 (.force 30 45 (.force 14 46 (.force 12 13 (.fork 28 24 44)))))))))]
    [8, 37, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_4000210050,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_4004210040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_4080210040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_80004000210040,
     True.intro⟩

public theorem win_18009_40102000400 : Winning 29 0x18009 0x40102000400 :=
  nodePacked 26 1 false
    [(0x2100800080200006, .force 37 48 (.force 7 11 (.force 22 52 (.force 60 41 (.fork 30 18 45))))),
    (0xd6ff79de79de7270, .force 11 7 (.force 21 31 (.force 41 56 (.fork 1 2 61)))),
    (0x880, .force 37 48 (.force 1 2 (.force 21 31 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x20000000000, .force 37 48 (.force 2 1 (.force 7 11 (.force 22 52 (.force 18 30 (.force 17 19 (.fork 34 50 51)))))))]
    [8, 37, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_20804000a00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_24804000200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_100020804000200,
     True.intro⟩

public theorem win_18009_40102000800 : Winning 29 0x18009 0x40102000800 :=
  nodePacked 8 1 false
    [(0xffff7bdefdfe0080, .force 2 1 (.force 10 5 (.force 6 14 (.fork 12 4 9))))]
    [1, 2, 4, 5, 6, 9, 10, 12, 13, 14, 37, 47] (by decide +kernel)
    ⟨moveForcesPacked 12 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1908d_40100404812)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_40102000804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_40102000810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_40102000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_40102000840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_40102000a00,
     moveForcesPacked 12 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1900d_40100404402),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_40102001800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_40102002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_40102004800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_42102000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_840102000800,
     True.intro⟩

public theorem win_18009_40102001000 : Winning 29 0x18009 0x40102001000 :=
  nodePacked 51 1 false
    [(0xf7f77bd0fdf06ef6, .force 19 35 (.fork 17 18 34)),
    (0x600060000, .force 7 11 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63))))),
    (0x800080000, .force 2 1 (.force 10 5 (.force 14 6 (.force 34 17 (.force 50 18 (.force 26 38 (.fork 48 37 49)))))))]
    [8, 37, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1040000044008000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1048000004008000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1240000004008000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1040200004008000,
     True.intro⟩

public theorem win_18009_40102002000 : Winning 29 0x18009 0x40102002000 :=
  nodePacked 37 1 false
    [(0xf7defbde79de5ad6, .force 5 10 (.force 26 48 (.fork 21 31 53))),
    (0x20000004200420, .force 7 11 (.force 1 2 (.force 22 52 (.force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48))))))),
    (0x80000000, .force 1 2 (.force 11 7 (.force 5 10 (.force 21 53 (.force 41 61 (.fork 26 48 56)))))),
    (0x1000000000000, .force 1 2 (.force 11 7 (.force 5 10 (.force 21 53 (.force 41 61 (.fork 26 31 56))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_4000214010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_80004000214000,
     True.intro⟩

public theorem win_18009_40180000002 : Winning 29 0x18009 0x40180000002 :=
  nodePacked 37 2 false
    [(0xeeeed9dc7bba7774, .force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))),
    (0x800, .force 5 10 (.force 53 21 (.force 48 26 (.force 58 63 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.force 6 4 (.force 38 54 (.force 35 44 (.force 36 39 (.fork 12 9 24))))))))))))),
    (0x1101220200040000, .force 5 10 (.force 21 53 (.force 7 11 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 52 20 22))))))),
    (0x400000, .force 10 5 (.force 11 7 (.force 9 8 (.force 26 48 (.force 41 56 (.force 25 57 (.force 13 49 (.fork 12 6 14)))))))),
    (0x10000000000000, .force 5 10 (.force 53 21 (.force 48 26 (.force 58 63 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 11 (.force 6 4 (.force 38 54 (.force 35 44 (.force 36 39 (.fork 12 9 24)))))))))))))]
    [7, 26] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_800000210804,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_802000210004,
     True.intro⟩

public theorem win_18009_40180000004 : Winning 29 0x18009 0x40180000004 :=
  nodePacked 22 1 false
    [(0xeeee59dc7bba7772, .force 7 11 (.force 37 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))),
    (0x10000000000880, .force 5 10 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))),
    (0x1101220200040000, .force 7 11 (.force 5 10 (.force 37 52 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x4000000, .force 11 7 (.force 10 5 (.force 9 8 (.force 41 60 (.force 25 57 (.force 19 28 (.force 17 18 (.fork 51 34 35))))))))]
    [37, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_24810000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_120810000002,
     True.intro⟩

public theorem win_18009_40180000020 : Winning 29 0x18009 0x40180000020 :=
  nodePacked 37 1 false
    [(0xeeeed9de3bba7756, .force 7 11 (.force 26 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x1110220040400880, .force 48 26 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4040000, .force 1 2 (.force 7 11 (.force 22 52 (.force 41 60 (.force 61 21 (.force 33 45 (.force 49 17 (.force 25 13 (.fork 57 9 53)))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1800000210400,
     True.intro⟩

public theorem win_18009_40180000040 : Winning 29 0x18009 0x40180000040 :=
  nodePacked 37 1 false
    [(0xeeeed9dc7bba7736, .force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))),
    (0x1110220000400880, .force 2 1 (.force 48 26 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x204040000, .force 1 2 (.force 7 11 (.force 22 52 (.force 41 60 (.force 21 61 (.fork 5 10 53)))))),
    (0x1000000000000, .force 2 1 (.force 5 10 (.force 7 11 (.force 22 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_40180000080 : Winning 29 0x18009 0x40180000080 :=
  nodePacked 60 1 false
    [(0x10000006, .force 30 45 (.force 22 41 (.force 26 18 (.force 5 10 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))),
    (0xeeff60ce6eee0810, .force 2 1 (.force 10 5 (.force 6 14 (.force 20 40 (.force 28 24 (.fork 12 9 44)))))),
    (0x420, .force 20 40 (.force 28 24 (.force 2 1 (.force 41 22 (.force 45 30 (.force 44 12 (.force 35 38 (.force 51 19 (.force 47 46 (.force 34 17 (.fork 39 27 43))))))))))),
    (0x100191001107340, .force 5 10 (.force 41 22 (.force 45 30 (.force 37 33 (.force 21 53 (.fork 1 2 61)))))),
    (0x20000000000, .force 10 5 (.force 2 1 (.force 6 14 (.force 9 12 (.force 8 11 (.force 40 20 (.force 56 24 (.force 48 52 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))))))]
    [37, 47] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_1048000008000200,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_1240000008000200,
     True.intro⟩

public theorem win_18009_40180000200 : Winning 29 0x18009 0x40180000200 :=
  nodePacked 37 1 false
    [(0xeeeed9d03bbe7576, .force 11 7 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0x1110220840400880, .force 2 1 (.force 48 26 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x604000000, .force 7 11 (.force 22 52 (.force 41 60 (.force 1 2 (.force 21 61 (.fork 5 10 53)))))),
    (0x1000000000000, .force 1 2 (.force 5 10 (.force 21 53 (.force 41 61 (.force 22 60 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_40180000400 : Winning 29 0x18009 0x40180000400 :=
  nodePacked 51 1 false
    [(0x4007404600464046, .force 7 11 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63))))),
    (0xbbf03b987bb03bb0, .force 1 2 (.force 17 34 (.force 33 49 (.fork 18 19 48))))]
    [19, 26, 37, 47, 58] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1040000010000220,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1040000010001200,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1048000010000200,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1240000010000200,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1040100010000200,
     True.intro⟩

public theorem win_18009_40180000800 : Winning 29 0x18009 0x40180000800 :=
  nodePacked 51 1 false
    [(0xfff77bd07ff077f6, .force 19 35 (.fork 17 18 34)),
    (0x600060000, .force 5 10 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63))))))))),
    (0x800080000, .force 2 1 (.force 10 5 (.force 14 6 (.force 34 17 (.force 50 18 (.force 26 38 (.fork 48 37 49)))))))]
    [37, 47] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1048000020000200,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1240000020000200,
     True.intro⟩

public theorem win_18009_40180001000 : Winning 29 0x18009 0x40180001000 :=
  nodePacked 37 1 false
    [(0xeeeed0de3bba6776, .force 7 11 (.force 22 52 (.force 60 41 (.force 30 45 (.fork 26 18 48))))),
    (0x11102b0040400880, .force 2 1 (.force 48 26 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4040000, .force 1 2 (.force 7 11 (.force 22 52 (.force 41 60 (.force 21 61 (.fork 5 10 53)))))),
    (0x1000000000000, .force 2 1 (.force 5 10 (.force 7 11 (.force 22 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_40400200400 : Winning 29 0x18009 0x40400200400 :=
  nodePacked 26 1 false
    [(0xfffebb9afbde7bf6, .fork 48 32 37),
    (0x100000000, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 33 37))))),
    (0x2000000000, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 32 33))))),
    (0x1000000000000, .force 11 7 (.force 41 56 (.force 60 22 (.force 20 40 (.force 24 28 (.force 25 27 (.force 57 9 (.force 51 54 (.force 38 12 (.fork 35 19 44))))))))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_22200400200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_220200400200,
     True.intro⟩

public theorem win_18009_42102000000 : Winning 29 0x18009 0x42102000000 :=
  nodePacked 47 1 false
    [(0x20000000205666, .force 11 7 (.force 63 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))),
    (0xf7cd7bdefd9e0010, .force 2 1 (.force 10 5 (.force 11 7 (.force 6 14 (.fork 9 8 12))))),
    (0x800, .force 63 31 (.force 2 1 (.force 10 5 (.force 14 6 (.force 43 23 (.force 35 39 (.force 19 51 (.force 18 17 (.force 50 34 (.force 38 26 (.force 41 44 (.force 60 22 (.force 30 45 (.fork 62 46 61)))))))))))))),
    (0x10000000400000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [7, 8, 13, 49, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_4004210800,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_4004210010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_4004214000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_4004004210000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_180008009_2842002000000,
     True.intro⟩

public theorem win_18009_42180000000 : Winning 29 0x18009 0x42180000000 :=
  nodePacked 47 1 false
    [(0x400000004000010, .force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0x100, .force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))),
    (0x2000, .force 2 1 (.force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14))))),
    (0xfbff7bde7bfe4000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [1, 2, 5, 6, 7, 9, 10, 11, 12] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_800004210004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_800004210002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_800004210400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_800004210200,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_800004210800,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_800004210040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_800004210020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_800004210080,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_180008009_800004211000,
     True.intro⟩

public theorem win_18009_44400200000 : Winning 29 0x18009 0x44400200000 :=
  nodePacked 46 1 false
    [(0x1266, .force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45)))))),
    (0x80, .force 48 32 (.force 33 18 (.force 37 26 (.force 45 41 (.force 44 47 (.force 30 60 (.force 14 62 (.force 10 5 (.fork 2 1 6))))))))),
    (0x828002002000100, .force 1 2 (.force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))),
    (0x800, .force 2 1 (.force 10 5 (.force 14 6 (.force 30 62 (.force 45 60 (.force 48 32 (.force 33 18 (.fork 37 26 41)))))))),
    (0xf757bb9bfdde2000, .force 10 5 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [4, 10, 14, 55] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100809001_40000700004,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100809001_40000700020,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100809001_40000700080,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100809001_4000040000700000,
     True.intro⟩

public theorem win_18009_80002220000 : Winning 29 0x18009 0x80002220000 :=
  nodePacked 29 1 false
    [(0x880004000003776, .force 48 32 (.force 33 18 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x8000080, .force 5 10 (.force 1 2 (.force 48 32 (.force 33 18 (.force 13 9 (.force 45 61 (.fork 37 26 41))))))),
    (0x800, .force 48 32 (.force 26 37 (.force 18 33 (.force 30 22 (.force 28 31 (.force 20 24 (.fork 60 40 45))))))),
    (0xf77ff7bfd5dc4000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_80020220000 : Winning 29 0x18009 0x80020220000 :=
  nodePacked 25 1 false
    [(0x2626, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))),
    (0xfffcf7ded9dc59d0, .force 1 2 (.force 48 32 (.force 37 26 (.force 13 49 (.fork 5 9 10))))),
    (0x3002104000000, .force 5 10 (.force 1 2 (.force 9 13 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_100002220000 : Winning 29 0x18009 0x100002220000 :=
  nodePacked 29 1 false
    [(0x80004000003776, .force 48 32 (.force 37 26 (.force 33 18 (.force 7 11 (.force 22 52 (.fork 41 45 60)))))),
    (0x80, .force 48 32 (.force 33 18 (.force 5 10 (.force 1 2 (.force 13 9 (.force 45 61 (.fork 37 26 41))))))),
    (0x800, .force 48 32 (.force 26 37 (.force 18 33 (.force 30 22 (.force 28 31 (.force 20 24 (.fork 60 40 45))))))),
    (0xff7fefbfdddc4000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_100020220000 : Winning 29 0x18009 0x100020220000 :=
  nodePacked 25 1 false
    [(0x2626, .force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.force 33 18 (.fork 41 45 60)))))),
    (0xfffceeced9dc59d0, .force 48 32 (.force 37 26 (.force 13 49 (.force 1 2 (.fork 5 9 10))))),
    (0x3013104000000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_404400200000 : Winning 29 0x18009 0x404400200000 :=
  nodePacked 42 1 false
    [(0xfb5ebb9afbde7bc6, .force 10 5 (.force 26 58 (.fork 48 32 37))),
    (0x421002104000420, .force 2 1 (.force 11 7 (.force 22 62 (.force 41 60 (.force 43 40 (.force 27 59 (.force 39 51 (.force 63 23 (.fork 47 31 35)))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208009_40022020100,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208009_800040022020000,
     True.intro⟩

public theorem win_18009_440400200000 : Winning 29 0x18009 0x440400200000 :=
  nodePacked 38 1 false
    [(0x2f6, .force 48 32 (.force 37 26 (.force 36 39 (.force 12 24 (.force 25 51 (.fork 13 14 49)))))),
    (0x8000000020001900, .force 2 1 (.force 10 5 (.force 14 6 (.force 26 50 (.fork 48 32 37))))),
    (0x400000004002000, .force 10 5 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 1 14))))),
    (0x7bffbbbbdbde4000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100409001_40000b00020,
     True.intro⟩

public theorem win_18009_800002220000 : Winning 29 0x18009 0x800002220000 :=
  nodePacked 29 1 false
    [(0x80004000003776, .force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45)))))),
    (0x80, .force 5 10 (.force 1 2 (.force 13 9 (.force 45 61 (.force 48 32 (.force 33 18 (.fork 37 26 41))))))),
    (0x800, .force 48 32 (.force 37 26 (.force 33 18 (.force 10 5 (.force 2 1 (.force 14 6 (.force 13 12 (.fork 45 41 61)))))))),
    (0xff7f7fbfdddc4000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_800020220000 : Winning 29 0x18009 0x800020220000 :=
  nodePacked 25 1 false
    [(0x2626, .force 48 32 (.force 37 26 (.force 33 18 (.force 7 11 (.force 22 52 (.fork 41 45 60)))))),
    (0xfffc7fded9dc59d0, .force 48 32 (.force 37 26 (.force 13 49 (.force 1 2 (.fork 5 9 10))))),
    (0x3002104000000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_840102000000 : Winning 29 0x18009 0x840102000000 :=
  nodePacked 37 1 false
    [(0xf7de7bde79de7ad6, .force 5 10 (.force 26 48 (.fork 21 31 53))),
    (0x420, .force 7 11 (.force 26 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x21000084200000, .force 2 1 (.force 10 5 (.force 11 7 (.force 6 14 (.fork 9 8 12)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_4080210010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_80004080210000,
     True.intro⟩

public theorem win_18009_840180000000 : Winning 29 0x18009 0x840180000000 :=
  nodePacked 37 1 false
    [(0xeeee59de3bba7776, .force 26 48 (.force 7 11 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x880, .force 2 1 (.force 48 26 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x1111220044440000, .force 2 1 (.force 10 5 (.force 11 7 (.force 6 14 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1000002200002 : Winning 29 0x18009 0x1000002200002 :=
  nodePacked 41 2 false
    [(0x60cef0dfd98c5104, .force 10 5 (.force 11 7 (.force 26 56 (.force 42 58 (.force 40 43 (.fork 60 20 22)))))),
    (0xa100c2000000ef0, .force 60 22 (.force 20 40 (.force 30 45 (.force 28 24 (.force 29 31 (.force 12 44 (.force 46 63 (.fork 14 13 62)))))))),
    (0x8400010000102000, .force 11 7 (.force 22 60 (.force 10 5 (.force 9 8 (.force 6 12 (.force 14 2 (.force 38 54 (.fork 26 50 56)))))))),
    (0x400000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.force 14 2 (.force 26 56 (.force 42 58 (.force 38 50 (.force 34 46 (.force 35 44 (.fork 51 17 19))))))))))),
    (0x4000000, .force 10 5 (.force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 22 60 (.force 42 62 (.force 40 43 (.force 38 54 (.force 44 35 (.force 46 34 (.force 47 45 (.fork 32 36 37))))))))))))),
    (0x120000000000000, .force 5 10 (.force 7 11 (.force 4 6 (.force 60 22 (.force 45 30 (.force 37 33 (.force 20 40 (.force 36 52 (.force 38 39 (.force 44 35 (.fork 12 8 28)))))))))))]
    [17, 29, 60] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_1044400000004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_1444000000004,
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408409_1001044000000024),
     True.intro⟩

public theorem win_18009_1000002200004 : Winning 29 0x18009 0x1000002200004 :=
  nodePacked 60 1 false
    [(0x22120e3200402002, .force 20 40 (.force 30 45 (.force 5 10 (.force 7 11 (.force 6 4 (.force 28 24 (.fork 12 9 44))))))),
    (0xef0, .force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 12 44 (.force 46 63 (.fork 14 13 62))))))),
    (0x4100, .force 20 40 (.force 24 28 (.force 22 41 (.force 7 11 (.force 52 37 (.force 4 36 (.fork 5 6 10))))))),
    (0xccecd0cdd98c1000, .force 20 40 (.force 22 41 (.force 5 10 (.force 7 11 (.force 52 37 (.fork 4 6 36)))))),
    (0x100210004100000, .force 22 41 (.force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.force 54 38 (.force 51 57 (.force 17 34 (.fork 19 18 35)))))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_404000000d,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_404000000b,
     True.intro⟩

end TicTacToe.Qubic
