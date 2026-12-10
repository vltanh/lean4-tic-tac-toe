module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_209081_10020000400028 : Winning 28 0x209081 0x10020000400028 :=
  nodePacked 60 1 false
    [(0xfef99ff9b9b0f56, .force 13 14 (.force 45 30 (.force 29 61 (.fork 63 42 46)))),
    (0xe000640064046000, .force 44 28 (.force 40 20 (.force 36 32 (.force 8 4 (.fork 24 48 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_80000004000418 : Winning 28 0x209081 0x80000004000418 :=
  nodePacked 60 1 false
    [(0xb7f9bff9bdf0b66, .force 14 13 (.force 30 45 (.force 46 62 (.fork 63 29 42)))),
    (0x6000600060006000, .force 28 44 (.force 20 40 (.force 22 23 (.force 16 24 (.force 52 37 (.fork 48 32 56)))))),
    (0x400000000000000, .force 42 63 (.force 14 13 (.force 30 45 (.force 62 46 (.force 22 2 (.fork 20 23 40)))))),
    (0x8000000000000000, .force 20 40 (.force 30 45 (.force 28 44 (.force 29 31 (.force 25 17 (.fork 22 19 23))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_1011004000000420,
     True.intro⟩

public theorem win_209081_80002020000820 : Winning 28 0x209081 0x80002020000820 :=
  nodePacked 41 1 false
    [(0x200000000000000e, .force 8 4 (.force 13 14 (.force 42 63 (.force 25 59 (.force 51 38 (.force 57 9 (.force 60 54 (.fork 40 20 43)))))))),
    (0x4777f0dfd70f6750, .force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.fork 1 2 61))))),
    (0x1008090008d00000, .force 8 4 (.force 1 61 (.force 3 2 (.force 9 6 (.force 25 57 (.fork 42 59 63)))))),
    (0x8800040000000000, .force 1 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_80022004000800 : Winning 28 0x209081 0x80022004000800 :=
  nodePacked 56 1 false
    [(0xfe7fddddfbdf600e, .force 4 8 (.fork 5 6 10)),
    (0x110, .force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))),
    (0x660, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_242601000_1101400000040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_242601000_1011400000040008,
     True.intro⟩

public theorem win_209081_80022200000400 : Winning 28 0x209081 0x80022200000400 :=
  nodePacked 45 1 false
    [(0xff7fddddffdf6006, .force 4 8 (.force 6 5 (.fork 3 9 11))),
    (0xb78, .force 63 42 (.force 47 31 (.fork 46 29 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_80022200000800 : Winning 28 0x209081 0x80022200000800 :=
  nodePacked 45 1 false
    [(0xfe7fddddfbdf600e, .force 4 8 (.fork 5 6 10)),
    (0x770, .force 13 14 (.force 29 61 (.fork 63 42 46)))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001809_800222000400080,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001809_810222000000080,
     True.intro⟩

public theorem win_209081_80040004000018 : Winning 28 0x209081 0x80040004000018 :=
  nodePacked 60 1 false
    [(0x6b0ff0dffb0f6b46, .force 20 40 (.force 22 23 (.force 37 52 (.fork 5 10 53)))),
    (0x700b2000d00020, .force 14 13 (.force 28 44 (.force 30 45 (.force 29 31 (.fork 46 62 63))))),
    (0x400000000000000, .force 10 5 (.force 44 28 (.force 13 14 (.force 45 30 (.force 29 61 (.fork 46 47 63)))))),
    (0x8000000000000000, .force 45 30 (.force 13 14 (.force 61 29 (.force 1 41 (.fork 5 9 10)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_1011004000000420,
     True.intro⟩

public theorem win_209081_80222000000400 : Winning 28 0x209081 0x80222000000400 :=
  nodePacked 33 1 false
    [(0xff7fddddffdf6006, .force 4 8 (.force 6 5 (.fork 3 9 11))),
    (0xb78, .force 14 13 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 26 50 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_80222000000800 : Winning 28 0x209081 0x80222000000800 :=
  nodePacked 33 1 false
    [(0xfe7fddddfbdf600e, .force 4 8 (.fork 5 6 10)),
    (0x770, .force 14 13 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 26 50 (.fork 31 16 47)))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_80222004000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_180222000000800,
     True.intro⟩

public theorem win_209081_100002004000820 : Winning 28 0x209081 0x100002004000820 :=
  nodePacked 41 1 false
    [(0xa000040000000002, .force 4 8 (.force 13 14 (.force 38 55 (.force 44 35 (.force 60 28 (.force 22 3 (.fork 20 23 40))))))),
    (0x5efb999fdbdf075c, .force 13 14 (.force 61 1 (.force 29 45 (.fork 63 42 46)))),
    (0x4604020006000, .force 1 61 (.force 3 2 (.force 60 22 (.force 42 63 (.fork 40 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_100022000000820 : Winning 28 0x209081 0x100022000000820 :=
  nodePacked 26 1 false
    [(0x7eff59dd7bde675e, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 4 8 (.force 38 55 (.fork 14 13 50)))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2401809_10222000000280,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2401809_10022200000280,
     True.intro⟩

public theorem win_209081_100022200000020 : Winning 28 0x209081 0x100022200000020 :=
  nodePacked 45 1 false
    [(0x4efe99dddf9b0756, .force 11 3 (.force 13 14 (.force 29 61 (.fork 63 42 46)))),
    (0x2001000020446008, .force 63 42 (.force 47 31 (.force 44 46 (.fork 60 28 30)))),
    (0x9000440000000000, .force 13 14 (.force 29 61 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001809_10222000000280,
     True.intro⟩

public theorem win_209081_100222000000020 : Winning 28 0x209081 0x100222000000020 :=
  nodePacked 33 1 false
    [(0x7677c8157257664e, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x88008889880010, .force 13 14 (.force 63 42 (.force 29 46 (.force 17 25 (.force 1 49 (.fork 3 2 11)))))),
    (0x800000000000100, .force 14 13 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 26 50 (.fork 31 16 47))))))),
    (0x100004000000, .force 11 3 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0x14000000000, .force 8 4 (.force 13 14 (.force 42 63 (.force 25 59 (.force 17 29 (.force 1 49 (.fork 3 2 11))))))),
    (0x40000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 17 29 (.force 1 49 (.fork 3 2 11))))))),
    (0x8000000000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 51 25 (.force 17 34 (.force 1 49 (.fork 3 2 11)))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209081_100222000000820,
     True.intro⟩

public theorem win_209081_180022000000800 : Winning 28 0x209081 0x180022000000800 :=
  nodePacked 26 1 false
    [(0x7e7f59dd7bde677e, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 5 10 (.fork 4 6 8))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2401809_810222000000080,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2401809_810022200000080,
     True.intro⟩

public theorem win_209081_800082000000820 : Winning 28 0x209081 0x800082000000820 :=
  nodePacked 27 1 false
    [(0x7777f71ff75f6646, .force 39 51 (.force 55 23 (.fork 4 8 38))),
    (0x8080000000800118, .force 51 39 (.force 17 34 (.fork 25 29 38))),
    (0x800c000000000, .force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.force 14 13 (.fork 30 60 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_1000002000400028 : Winning 28 0x209081 0x1000002000400028 :=
  nodePacked 41 1 false
    [(0x2000600020006002, .force 4 8 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x4fff99dfdf9f0f54, .force 13 14 (.force 61 1 (.force 29 45 (.fork 63 42 46)))),
    (0x8000040000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 61 1 (.force 29 45 (.fork 25 17 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_1000006000000018 : Winning 28 0x209081 0x1000006000000018 :=
  nodePacked 22 1 false
    [(0x4002000002006666, .force 23 20 (.force 39 55 (.force 27 51 (.force 63 42 (.fork 31 19 47))))),
    (0x2ffdfb0ffd9f0900, .force 10 5 (.force 14 13 (.force 2 6 (.fork 42 62 63)))),
    (0x40000000000, .force 5 10 (.force 13 14 (.force 1 9 (.force 23 20 (.force 39 55 (.force 27 51 (.force 19 31 (.force 25 28 (.force 29 17 (.fork 61 41 45)))))))))),
    (0x8000000000000000, .force 23 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 29 25 (.force 13 14 (.force 61 45 (.force 5 10 (.fork 1 9 41)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609018_800000e000000081,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609018_8000007000000081,
     True.intro⟩

public theorem win_209081_1000006000000820 : Winning 28 0x209081 0x1000006000000820 :=
  nodePacked 39 1 false
    [(0x6f7f33137f5f6756, .force 23 55 (.force 63 42 (.force 47 31 (.fork 43 3 35)))),
    (0x80800880800008, .force 51 27 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0x8000480400000000, .force 14 13 (.force 4 8 (.force 23 55 (.force 20 22 (.force 36 52 (.force 48 24 (.force 16 32 (.force 31 26 (.fork 27 19 51))))))))),
    (0x40000000000, .force 14 13 (.force 4 8 (.force 23 55 (.force 27 51 (.force 31 19 (.force 26 16 (.force 20 22 (.force 36 52 (.fork 24 25 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_1000022000000028 : Winning 28 0x209081 0x1000022000000028 :=
  nodePacked 22 1 false
    [(0xef7fdd1dff0f6e46, .force 4 8 (.force 23 20 (.fork 55 38 39))),
    (0x8000c000900110, .force 14 13 (.force 63 42 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 31 16 47))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609018_8000044400000041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609018_8000444000000041,
     True.intro⟩

public theorem win_209081_1000024000000018 : Winning 28 0x209081 0x1000024000000018 :=
  nodePacked 22 1 false
    [(0xefcfed97ff9f6b46, .force 5 10 (.fork 37 52 53)),
    (0x420, .force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 52)))),
    (0x30002000000000, .force 10 5 (.force 14 13 (.force 2 6 (.fork 42 62 63))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609018_8000042100000081,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609018_8000842000000081,
     True.intro⟩

public theorem win_209081_1000024000000408 : Winning 28 0x209081 0x1000024000000408 :=
  nodePacked 22 1 false
    [(0xeeceed97ff9f6006, .force 4 8 (.force 37 52 (.fork 5 6 53))),
    (0x131002000000b70, .force 23 20 (.force 39 55 (.force 27 51 (.force 63 42 (.fork 31 19 47)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609018_8000042100000201,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609018_8000842000000201,
     True.intro⟩

public theorem win_209081_8000002000010028 : Winning 28 0x209081 0x8000002000010028 :=
  nodePacked 23 1 false
    [(0x7f7fff1fff5e6e46, .force 4 8 (.fork 55 38 39)),
    (0x4000000110, .force 20 22 (.force 39 55 (.force 60 40 (.force 30 45 (.force 28 44 (.force 31 29 (.fork 27 19 51))))))),
    (0x8000000000, .force 4 8 (.force 14 13 (.force 20 22 (.force 38 55 (.force 26 50 (.force 36 52 (.force 24 48 (.fork 25 27 51)))))))),
    (0x80000000000000, .force 4 8 (.force 13 14 (.force 20 22 (.force 36 52 (.force 24 48 (.force 60 40 (.force 45 30 (.force 29 61 (.force 25 17 (.force 51 38 (.fork 27 26 39)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_8000002004000028 : Winning 28 0x209081 0x8000002004000028 :=
  nodePacked 23 1 false
    [(0x7f73ff1bd15d2f56, .force 39 55 (.force 51 27 (.force 25 38 (.fork 17 29 34)))),
    (0x8c00c42a024000, .force 4 8 (.force 20 22 (.force 36 52 (.force 24 48 (.force 60 40 (.fork 28 16 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_8000002004000820 : Winning 28 0x209081 0x8000002004000820 :=
  nodePacked 41 1 false
    [(0x2000000002000002, .force 4 8 (.force 13 14 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x5777dd9fd9dd004c, .force 4 8 (.force 13 14 (.force 38 55 (.force 61 1 (.force 29 45 (.fork 25 17 51)))))),
    (0x200020026510, .force 1 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x888004000000200, .force 8 4 (.force 1 61 (.force 14 13 (.force 3 2 (.force 60 22 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_8000002008000028 : Winning 28 0x209081 0x8000002008000028 :=
  nodePacked 23 1 false
    [(0x7f7fff1ff75f6e46, .force 4 8 (.fork 55 38 39)),
    (0x8000c000000110, .force 20 22 (.force 60 40 (.force 30 45 (.force 28 44 (.force 31 29 (.fork 16 24 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_8000002080000028 : Winning 28 0x209081 0x8000002080000028 :=
  nodePacked 23 1 false
    [(0x7f77ff1b555d6f56, .force 39 55 (.force 51 27 (.force 17 34 (.fork 25 29 38)))),
    (0x8800c42a020000, .force 4 8 (.force 20 22 (.force 36 52 (.force 48 24 (.force 32 16 (.fork 40 44 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_8000012000000028 : Winning 28 0x209081 0x8000012000000028 :=
  nodePacked 23 1 false
    [(0x7f7ffe0fff5f6e46, .force 55 39 (.fork 4 8 38)),
    (0x1000000110, .force 39 55 (.force 51 27 (.force 17 34 (.fork 25 29 38)))),
    (0x4000000000, .force 4 8 (.force 14 13 (.force 20 22 (.force 39 55 (.force 36 52 (.force 24 48 (.force 16 28 (.force 26 31 (.fork 27 25 51))))))))),
    (0x80008000000000, .force 4 8 (.force 14 13 (.force 20 22 (.force 36 52 (.force 24 48 (.force 16 28 (.force 26 31 (.force 25 27 (.fork 38 50 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209081_8000022004000020 : Winning 28 0x209081 0x8000022004000020 :=
  nodePacked 60 1 false
    [(0x6efe48cceace664e, .force 44 28 (.force 40 20 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x51200100110, .force 45 30 (.force 13 14 (.force 28 44 (.force 29 61 (.force 25 17 (.force 38 51 (.force 22 19 (.force 6 54 (.fork 3 9 11))))))))),
    (0x101900111010000, .force 11 3 (.force 20 40 (.force 23 22 (.force 55 39 (.fork 4 8 38)))))]
    [11, 45] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_1048000004000088,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2002608040_1008000004080088,
     True.intro⟩

public theorem win_209081_8001002000000028 : Winning 28 0x209081 0x8001002000000028 :=
  nodePacked 23 1 false
    [(0x7b5eff1dff5b6e46, .force 4 8 (.fork 55 38 39)),
    (0x8000c000000110, .force 20 22 (.force 60 40 (.force 30 45 (.force 28 44 (.force 31 29 (.fork 16 24 26))))))]
    [18, 33, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_509018_1008004000020041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_509018_1008004400000041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_509018_1048004000000041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_509018_1208004000000041,
     True.intro⟩

public theorem win_209090_2000402022 : Winning 28 0x209090 0x2000402022 :=
  nodePacked 9 0 false
    [(0xfffdffdffd9f4505, .fork 3 6 11),
    (0x848, .force 0 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25)))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209290_2002402022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209290_2002000402022,
     True.intro⟩

public theorem win_209090_2000402220 : Winning 28 0x209090 0x2000402220 :=
  nodePacked 1 0 false
    [(0xd0d, .force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 45 30 (.force 46 47 (.force 29 63 (.fork 25 17 51)))))))),
    (0xfffdffdffd9f4040, .force 0 8 (.fork 3 2 11))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209092_2002402220,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209092_2002000402220,
     True.intro⟩

public theorem win_209090_2002402020 : Winning 28 0x209090 0x2002402020 :=
  nodePacked 49 0 false
    [(0x1, .force 55 38 (.force 39 23 (.force 51 27 (.force 63 59 (.force 48 50 (.force 53 58 (.force 54 52 (.fork 57 60 61)))))))),
    (0x7735fb1f60174c0c, .force 55 38 (.force 39 23 (.force 51 27 (.force 0 8 (.fork 63 42 59))))),
    (0x40004000000040, .force 3 11 (.force 0 8 (.force 1 2 (.force 17 33 (.force 51 34 (.force 39 27 (.force 23 55 (.fork 63 42 43)))))))),
    (0x100, .force 55 38 (.force 39 23 (.force 51 27 (.force 63 59 (.force 42 0 (.force 31 47 (.force 48 50 (.force 26 16 (.fork 58 10 53))))))))),
    (0x88008008800000, .force 3 11 (.force 9 6 (.force 0 8 (.force 1 2 (.force 33 17 (.force 61 41 (.force 53 57 (.force 48 18 (.fork 63 42 58))))))))),
    (0x8000000085000000, .force 55 38 (.force 39 23 (.force 3 11 (.force 0 8 (.force 1 2 (.force 17 33 (.fork 51 27 34))))))),
    (0x40000000000, .force 55 38 (.force 39 23 (.force 51 27 (.force 63 59 (.force 8 0 (.force 48 50 (.force 53 58 (.force 54 52 (.fork 57 60 61))))))))),
    (0x800000000000000, .force 3 11 (.force 55 38 (.force 39 23 (.force 0 8 (.force 42 63 (.force 1 2 (.force 17 33 (.fork 51 27 34))))))))]
    [1, 9, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_204400441_100040004100c,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_204400441_500000004100c,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_204400441_100100004100c,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_204400441_100000104100c,
     True.intro⟩

public theorem win_209090_2002000402020 : Winning 28 0x209090 0x2002000402020 :=
  nodePacked 25 0 false
    [(0xff75ff9ffd9f4d4d, .fork 38 51 55),
    (0x88004000000000, .force 0 8 (.force 29 17 (.fork 63 42 46)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605005_800040040000d0,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_605005_80004004000070,
     True.intro⟩

public theorem win_2090a0_10022000400008 : Winning 28 0x2090a0 0x10022000400008 :=
  nodePacked 60 0 false
    [(0x200000551, .force 45 30 (.force 13 14 (.force 29 61 (.force 46 63 (.fork 44 28 47))))),
    (0xefefddddff9f6a06, .force 0 10 (.fork 4 6 8))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_519001_1002084200020,
     True.intro⟩

public theorem win_2090a0_1010002000400008 : Winning 28 0x2090a0 0x1010002000400008 :=
  nodePacked 41 0 false
    [(0x551, .force 13 14 (.fork 1 9 61)),
    (0xeeeefddfff9f6a06, .force 0 10 (.fork 4 6 8))]
    [48, 56] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_200022100a_8044402000001,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_200022100a_8404402000001,
     True.intro⟩

public theorem win_209408_80004000000211 : Winning 28 0x209408 0x80004000000211 :=
  nodePacked 26 1 false
    [(0x73567b9e7bde69e6, .force 31 16 (.force 47 63 (.force 42 58 (.fork 37 32 48)))),
    (0x8c29842180010000, .force 11 7 (.force 13 14 (.force 41 56 (.force 61 1 (.force 45 29 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8000000000000125 : Winning 28 0x209408 0x8000000000000125 :=
  nodePacked 22 1 false
    [(0xc000c000902ad2, .force 60 41 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 28 29 44))))),
    (0x7f3fff3fff0f4000, .force 7 11 (.force 6 9 (.force 38 54 (.force 55 4 (.fork 23 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8000000000000145 : Winning 28 0x209408 0x8000000000000145 :=
  nodePacked 37 1 false
    [(0x6eeedddfbb9b6232, .force 7 11 (.force 22 52 (.force 60 41 (.force 30 45 (.fork 26 18 48))))),
    (0x1110220040440880, .force 13 14 (.force 25 49 (.force 38 51 (.force 48 26 (.fork 36 24 39))))),
    (0x1000004000000, .force 13 14 (.force 7 11 (.force 22 52 (.force 25 49 (.force 28 19 (.fork 60 41 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8000040000000043 : Winning 28 0x209408 0x8000040000000043 :=
  nodePacked 37 2 false
    [(0x6eeed9ddfb9b6334, .force 48 26 (.force 7 11 (.force 33 18 (.force 22 52 (.fork 41 45 60))))),
    (0x1110220200440880, .force 14 13 (.force 26 48 (.force 38 50 (.force 39 36 (.fork 51 25 27))))),
    (0x1000004000000, .force 7 11 (.force 13 14 (.force 25 49 (.force 22 52 (.force 19 28 (.fork 51 35 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8000040000000051 : Winning 28 0x209408 0x8000040000000051 :=
  nodePacked 37 1 false
    [(0x6eeed9cdfb8b6326, .force 7 11 (.force 22 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))),
    (0x1110001204540880, .force 5 53 (.force 13 14 (.force 1 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x1220000000000, .force 7 11 (.force 13 14 (.force 22 52 (.force 25 49 (.force 19 28 (.fork 51 35 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8000040000000061 : Winning 28 0x209408 0x8000040000000061 :=
  nodePacked 26 1 false
    [(0x6aced9debb9a6316, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x1530220140450800, .force 14 13 (.force 38 50 (.force 51 25 (.force 39 27 (.fork 37 36 48))))),
    (0x1002000000000, .force 7 11 (.force 14 13 (.force 38 50 (.force 55 4 (.force 39 23 (.fork 51 25 27))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408049_8004000001222,
     True.intro⟩

public theorem win_209408_80000400000000c1 : Winning 28 0x209408 0x80000400000000c1 :=
  nodePacked 26 1 false
    [(0x77f0fb0ff1df0a06, .force 14 13 (.force 38 50 (.force 51 25 (.force 39 27 (.fork 37 36 48))))),
    (0x80e00000a006100, .force 48 37 (.force 18 33 (.force 22 30 (.force 20 23 (.force 24 36 (.fork 16 28 31)))))),
    (0x1001000000000, .force 14 13 (.force 38 50 (.force 51 25 (.force 19 35 (.force 27 39 (.fork 31 16 23)))))),
    (0x2000000000, .force 14 13 (.force 16 31 (.force 38 50 (.force 25 51 (.force 17 29 (.force 19 18 (.force 24 27 (.fork 28 20 22)))))))),
    (0xc000000000, .force 16 31 (.force 48 37 (.force 18 33 (.force 17 19 (.force 25 29 (.fork 24 27 36))))))]
    [4, 5] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2408049_8004000001d00,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408049_8004000001222,
     True.intro⟩

public theorem win_209408_8000040000000141 : Winning 28 0x209408 0x8000040000000141 :=
  nodePacked 25 1 false
    [(0x7ef0fa0ff8df0ab6, .force 13 14 (.force 37 49 (.force 48 26 (.force 36 24 (.fork 38 39 51))))),
    (0x107003004006000, .force 51 38 (.force 19 35 (.force 22 28 (.force 23 20 (.fork 27 31 39))))),
    (0x801c001000000, .force 13 14 (.force 11 7 (.force 17 29 (.force 49 37 (.force 1 33 (.force 41 61 (.fork 9 5 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8000040000000241 : Winning 28 0x209408 0x8000040000000241 :=
  nodePacked 38 1 false
    [(0x7f77fb3ff55f6126, .force 7 11 (.force 55 4 (.force 39 23 (.fork 51 25 27)))),
    (0x80008000800890, .force 14 13 (.force 26 50 (.force 48 37 (.force 24 36 (.fork 25 27 51))))),
    (0x800000a000000, .force 14 13 (.force 7 11 (.force 26 50 (.force 55 4 (.force 39 23 (.fork 37 36 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8000040000000281 : Winning 28 0x209408 0x8000040000000281 :=
  nodePacked 60 1 false
    [(0x6000600060006002, .force 28 44 (.force 22 41 (.force 25 19 (.force 20 23 (.force 24 16 (.force 27 26 (.fork 51 38 39))))))),
    (0xfff99ff0f9f0974, .force 13 14 (.force 45 30 (.force 61 29 (.fork 41 1 22)))),
    (0x20090400000, .force 13 14 (.force 45 30 (.force 29 61 (.force 25 17 (.force 51 38 (.force 27 39 (.force 26 24 (.fork 37 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8000040000000841 : Winning 28 0x209408 0x8000040000000841 :=
  nodePacked 37 1 false
    [(0x7fb0bb1bf09f03b6, .force 13 14 (.force 25 49 (.force 51 38 (.force 27 39 (.fork 26 24 48))))),
    (0x2000002006000, .force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.force 20 23 (.force 52 7 (.fork 36 4 24))))))),
    (0x4d40c40d400000, .force 53 5 (.force 13 14 (.force 49 25 (.force 61 57 (.force 41 1 (.fork 45 29 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8000040000000a01 : Winning 28 0x209408 0x8000040000000a01 :=
  nodePacked 60 1 false
    [(0x6000200060006006, .force 28 44 (.force 22 41 (.force 25 19 (.force 20 23 (.force 24 16 (.force 48 36 (.fork 26 27 37))))))),
    (0xfffd9ff9f9f01f0, .force 13 14 (.force 41 22 (.force 61 1 (.fork 45 29 30)))),
    (0x20000400000, .force 13 14 (.force 45 30 (.force 29 61 (.force 25 17 (.force 51 38 (.force 27 39 (.force 26 24 (.fork 37 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8000040000400005 : Winning 28 0x209408 0x8000040000400005 :=
  nodePacked 62 1 false
    [(0x3feffbdfff9f6032, .force 11 7 (.fork 9 6 8)),
    (0x40, .force 11 7 (.force 9 8 (.force 13 14 (.force 5 1 (.force 37 53 (.force 25 49 (.force 48 26 (.force 38 51 (.fork 36 24 39))))))))),
    (0x980, .force 9 6 (.force 13 14 (.force 5 1 (.force 37 53 (.force 25 49 (.force 48 26 (.force 38 51 (.fork 36 24 39)))))))),
    (0x10002000000000, .force 9 6 (.fork 11 7 8))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_202618000_1002014040008,
     True.intro⟩

public theorem win_209408_8000040100010001 : Winning 28 0x209408 0x8000040100010001 :=
  nodePacked 48 1 false
    [(0xcee08ce8cce6026, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2)),
    (0x800000000040, .force 37 26 (.force 13 14 (.force 25 49 (.force 36 24 (.fork 38 39 51))))),
    (0x200, .force 37 26 (.force 7 11 (.force 22 52 (.force 33 18 (.fork 41 45 60)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2086400001_8021040000200020,
     True.intro⟩

public theorem win_209408_8000040400020001 : Winning 28 0x209408 0x8000040400020001 :=
  nodePacked 51 1 false
    [(0x7ff7bbbbffdd09b2, .force 6 9 (.fork 14 2 13)),
    (0x400000006244, .force 38 25 (.force 7 11 (.force 55 4 (.fork 39 23 27))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2004681000_b004002002000,
     True.intro⟩

public theorem win_209408_8000042000000041 : Winning 28 0x209408 0x8000042000000041 :=
  nodePacked 26 1 false
    [(0x7000000000006002, .force 11 7 (.force 9 8 (.force 41 56 (.force 25 57 (.force 51 38 (.fork 27 24 39)))))),
    (0xeef79defb9f0004, .force 13 14 (.force 11 7 (.force 41 56 (.force 1 61 (.fork 9 5 8))))),
    (0x110020000400bb0, .force 16 31 (.force 14 13 (.force 38 50 (.force 25 51 (.force 17 29 (.force 24 27 (.force 48 36 (.fork 18 19 33))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408049_8124000001020,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2408049_8024800001020,
     True.intro⟩

public theorem win_209408_8000042100000001 : Winning 28 0x209408 0x8000042100000001 :=
  nodePacked 47 1 false
    [(0xcee08ce8cce6026, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2))]
    [6, 9, 16, 48] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104001029_1842000008040,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104001029_1842000008040,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104001029_1842080008000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104001029_8001842000008000,
     True.intro⟩

public theorem win_209408_8000044000000041 : Winning 28 0x209408 0x8000044000000041 :=
  nodePacked 22 1 false
    [(0x6804000002106bb2, .force 60 41 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 28 29 44))))),
    (0x7fbb8bbf98f0004, .force 11 7 (.force 9 8 (.force 13 14 (.force 41 60 (.fork 1 5 61))))),
    (0x10004000000, .force 7 11 (.force 14 13 (.force 20 23 (.force 52 37 (.force 36 4 (.force 48 24 (.fork 60 41 56))))))),
    (0x20000000000, .force 7 11 (.force 13 14 (.force 23 20 (.force 39 55 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 27 31 51)))))))),
    (0x1000000000000000, .force 7 11 (.force 37 52 (.force 53 5 (.force 13 14 (.force 25 49 (.force 19 28 (.force 51 35 (.force 27 39 (.fork 23 20 31)))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609201_1000022200000028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609201_1000222000000028,
     True.intro⟩

public theorem win_209408_8000044400000001 : Winning 28 0x209408 0x8000044400000001 :=
  nodePacked 46 1 false
    [(0x7ff7bbbbffdd6036, .force 11 7 (.fork 9 6 8)),
    (0xbc0, .force 14 13 (.force 30 62 (.force 60 45 (.force 22 41 (.force 26 18 (.force 31 16 (.fork 28 29 44)))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204001029_1222040008000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204001029_1001222000008000,
     True.intro⟩

public theorem win_209408_80000d0000000001 : Winning 28 0x209408 0x80000d0000000001 :=
  nodePacked 41 1 false
    [(0x6ffff0ffffcf6036, .force 11 7 (.fork 9 6 8)),
    (0x100bc0, .force 60 22 (.force 45 30 (.force 61 1 (.fork 13 14 29))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401409_1001000044048000,
     True.intro⟩

public theorem win_209408_80000e0000000001 : Winning 28 0x209408 0x80000e0000000001 :=
  nodePacked 40 1 false
    [(0x7ffff0ffffdf09b2, .force 14 13 (.fork 6 2 9)),
    (0x6044, .force 11 7 (.force 8 9 (.force 24 56 (.force 48 36 (.force 26 37 (.force 16 31 (.force 20 28 (.force 22 23 (.fork 18 30 33)))))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200409201_1000222000000028,
     True.intro⟩

public theorem win_209408_8000840100000001 : Winning 28 0x209408 0x8000840100000001 :=
  nodePacked 37 1 false
    [(0xcee08ce8cce6026, .force 11 7 (.fork 9 6 8)),
    (0x7310731073100990, .force 14 13 (.fork 6 9 2)),
    (0x10040, .force 48 26 (.force 13 14 (.force 36 24 (.force 38 39 (.fork 25 49 51))))),
    (0x200, .force 48 26 (.force 7 11 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000201409_8001000084018000,
     True.intro⟩

public theorem win_209408_8000842000000001 : Winning 28 0x209408 0x8000842000000001 :=
  nodePacked 32 1 false
    [(0xcef08ce8ccf09a2, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106014, .force 9 6 (.fork 11 8 7))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100209408_8000842000000041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100209408_8000842000000041,
     True.intro⟩

public theorem win_209408_8001040000000041 : Winning 28 0x209408 0x8001040000000041 :=
  nodePacked 25 1 false
    [(0x2002000006bb2, .force 51 38 (.force 19 35 (.force 22 28 (.force 23 20 (.fork 27 31 39))))),
    (0x7bdcfbdefdde0004, .force 13 14 (.force 11 7 (.force 9 8 (.force 5 1 (.fork 37 49 53)))))]
    [16, 32, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609201_1008020000080408,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609201_1008020800000408,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609201_1048020000000408,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609201_1208020000000408,
     True.intro⟩

public theorem win_209408_8001040000010001 : Winning 28 0x209408 0x8001040000010001 :=
  nodePacked 32 1 false
    [(0x8ce88ee8cce09a2, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106014, .force 9 6 (.fork 11 8 7))]
    [6, 9, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100209408_8001040000010041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100209408_8001040000010041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100209408_8021040000010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100209408_8401040000010001,
     True.intro⟩

public theorem win_209408_8001040100000001 : Winning 28 0x209408 0x8001040100000001 :=
  nodePacked 16 1 false
    [(0x8ce08ce8cce09a2, .force 6 9 (.fork 14 2 13)),
    (0x7310731073106014, .force 9 6 (.fork 11 8 7)),
    (0x40, .force 13 14 (.force 26 31 (.force 11 7 (.force 41 56 (.force 1 61 (.fork 9 5 8)))))),
    (0x200, .force 7 11 (.force 26 31 (.force 14 13 (.force 38 50 (.force 4 55 (.fork 6 5 2))))))]
    [37, 47, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219408_8001042100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219408_8001840100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219408_8021040100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_219408_8401040100000001,
     True.intro⟩

public theorem win_209408_8020040000000041 : Winning 28 0x209408 0x8020040000000041 :=
  nodePacked 48 1 false
    [(0x6fced9ddbb9b6336, .force 7 11 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 22 52 60))))),
    (0x1010220240440880, .force 13 14 (.force 36 24 (.force 37 26 (.force 38 39 (.fork 25 49 51))))),
    (0x4000000, .force 24 36 (.force 13 14 (.force 11 7 (.force 8 9 (.force 56 40 (.force 60 52 (.force 45 30 (.force 61 29 (.fork 41 1 22))))))))),
    (0x2000000000, .force 18 33 (.force 24 36 (.force 11 7 (.force 8 9 (.force 56 40 (.force 41 26 (.fork 60 22 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209408_8021040000000001 : Winning 28 0x209408 0x8021040000000001 :=
  nodePacked 58 1 false
    [(0x8ce88ee8cce09a2, .force 14 13 (.fork 6 2 9)),
    (0x7310731073106014, .force 11 7 (.fork 9 8 6))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_102618000_1842004080000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_102618000_1842004080000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_102618000_1842004000400,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_102618000_401842004000000,
     True.intro⟩

public theorem win_209408_8800040000000041 : Winning 28 0x209408 0x8800040000000041 :=
  nodePacked 25 1 false
    [(0xa2002000006bb2, .force 51 38 (.force 19 35 (.force 22 28 (.force 23 20 (.fork 27 31 39))))),
    (0x7755fbdffddf0004, .force 13 14 (.force 11 7 (.force 9 8 (.force 5 1 (.fork 37 49 53)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609201_b000020000000408,
     True.intro⟩

end TicTacToe.Qubic
