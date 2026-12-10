module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2006640040_111004048000008 : Winning 26 0x2006640040 0x111004048000008 :=
  nodePacked 60 0 false
    [(0xeeeeff9f0190ffb7, .force 16 31 (.fork 19 17 28)),
    (0xb00b0000, .force 5 53 (.force 4 7 (.force 13 49 (.force 1 9 (.force 61 41 (.force 63 62 (.force 0 42 (.force 12 8 (.fork 15 10 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006740000_8001004050800008 : Winning 26 0x2006740000 0x8001004050800008 :=
  nodePacked 43 0 false
    [(0x4bd0c59589095dd5, .force 29 17 (.force 13 49 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x2002, .force 53 5 (.force 27 24 (.force 59 11 (.force 42 8 (.force 32 47 (.force 2 62 (.force 34 50 (.force 33 35 (.fork 41 40 45))))))))),
    (0x220, .force 49 13 (.force 52 7 (.force 27 24 (.force 11 59 (.force 41 56 (.force 33 45 (.fork 17 1 29))))))),
    (0x1004300a20028000, .force 31 16 (.force 53 5 (.force 49 13 (.force 61 57 (.force 27 24 (.force 11 59 (.fork 41 1 56))))))),
    (0x8020000000000, .force 53 5 (.force 49 13 (.force 57 61 (.force 27 24 (.force 59 11 (.force 58 56 (.fork 42 8 10))))))),
    (0x2402000000000000, .force 53 5 (.force 52 7 (.force 27 24 (.force 11 59 (.force 41 56 (.force 57 9 (.force 40 42 (.force 60 0 (.fork 54 51 55)))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_242e600000_8020011028021,
     True.intro⟩

public theorem win_2006800032_82004000700040 : Winning 26 0x2006800032 0x82004000700040 :=
  nodePacked 54 0 false
    [(0xd00000000d005, .force 27 24 (.force 9 13 (.force 41 57 (.force 11 56 (.force 59 43 (.fork 8 10 42)))))),
    (0xff30ff9ff90f0888, .force 15 48 (.force 13 9 (.force 12 14 (.fork 0 8 10)))),
    (0x2700, .force 27 24 (.force 19 31 (.force 15 48 (.force 51 39 (.force 3 35 (.force 11 7 (.fork 43 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006800052_d0004000700000 : Winning 26 0x2006800052 0xd0004000700000 :=
  nodePacked 53 0 false
    [(0xdd0ddd9dd90dddad, .force 49 13 (.force 33 17 (.force 41 45 (.fork 57 9 61)))),
    (0x2202220220022200, .force 48 15 (.force 24 27 (.force 58 63 (.force 42 10 (.force 12 36 (.fork 8 0 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006800052_e0004000700000 : Winning 26 0x2006800052 0xe0004000700000 :=
  nodePacked 52 0 false
    [(0xff0dff9ff90fdd0d, .force 5 7 (.fork 13 9 49)),
    (0x20000000022a0, .force 48 15 (.force 24 27 (.force 56 60 (.force 12 36 (.fork 8 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006800062_42004000700010 : Winning 26 0x2006800062 0x42004000700010 :=
  nodePacked 55 0 false
    [(0xff20ff0ff00f7f0d, .force 39 7 (.force 15 48 (.fork 27 24 51))),
    (0xc008009000080, .force 9 13 (.force 3 12 (.force 0 2 (.fork 15 10 48)))),
    (0x1000000008000, .force 9 13 (.force 27 24 (.force 19 31 (.force 41 57 (.force 11 56 (.force 8 10 (.fork 59 42 43)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014160004_2ae84000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014160004_a2e84000,
     True.intro⟩

public theorem win_2006a00600_70000088021 : Winning 26 0x2006a00600 0x70000088021 :=
  nodePacked 43 1 false
    [(0xe6fff0dff04770de, .force 27 24 (.fork 11 8 59)),
    (0x1900000000000900, .force 20 22 (.force 3 63 (.force 24 27 (.fork 16 28 31)))),
    (0x9000000, .force 3 63 (.force 6 12 (.force 14 2 (.force 38 50 (.fork 22 20 54)))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5006500420_421002001201004,
     True.intro⟩

public theorem win_2006a00600_e0000088021 : Winning 26 0x2006a00600 0xe0000088021 :=
  nodePacked 40 1 false
    [(0xf6f7f05ff05770de, .force 24 27 (.fork 8 11 56)),
    (0x908008000000900, .force 16 31 (.force 20 22 (.fork 24 27 28))),
    (0x1000000, .force 8 11 (.force 17 29 (.force 22 20 (.force 7 52 (.force 18 30 (.force 39 55 (.force 49 13 (.force 33 1 (.force 3 48 (.force 12 6 (.fork 38 36 51))))))))))),
    (0x8000000, .force 16 31 (.force 20 22 (.force 24 28 (.fork 8 11 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a02002_8002000000121208 : Winning 26 0x2006a02002 0x8002000000121208 :=
  nodePacked 6 0 false
    [(0x7ffdbfdf4040cdb5, .force 31 16 (.fork 27 19 24)),
    (0x99090000, .force 5 53 (.force 4 7 (.force 38 55 (.force 14 50 (.force 10 2 (.fork 15 0 48)))))),
    (0x40000, .force 27 24 (.fork 31 16 19))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006a02042_8002000020121208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006a02042_8002400000121208,
     True.intro⟩

public theorem win_2006a02002_8002000000121240 : Winning 26 0x2006a02002 0x8002000000121240 :=
  nodePacked 3 0 false
    [(0x7ffdbfdf4040cdb5, .force 31 16 (.fork 27 19 24)),
    (0x990d0000, .force 41 61 (.force 11 56 (.fork 15 7 48)))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006a0200a_8002000020121240,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006a0200a_8002400000121240,
     True.intro⟩

public theorem win_2006a02002_8002000020121020 : Winning 26 0x2006a02002 0x8002000020121020 :=
  nodePacked 46 0 false
    [(0x7ffdbfdf4040cfdd, .force 31 16 (.fork 27 19 24)),
    (0x980d0000, .force 15 48 (.force 41 61 (.force 11 56 (.force 3 7 (.force 45 33 (.fork 60 22 30)))))),
    (0x1000000, .force 48 15 (.force 41 61 (.force 45 33 (.force 47 44 (.force 32 42 (.fork 16 0 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a02002_8002000020121200 : Winning 26 0x2006a02002 0x8002000020121200 :=
  nodePacked 46 0 false
    [(0x7ffdbfdf4040cdb5, .force 31 16 (.fork 27 19 24)),
    (0x980d0000, .force 15 48 (.force 41 61 (.force 11 56 (.force 3 7 (.force 0 2 (.fork 5 10 53)))))),
    (0x1000000, .force 48 15 (.force 41 61 (.force 45 33 (.force 47 44 (.force 32 42 (.fork 16 0 31))))))]
    [3, 6] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14042600090_1080000000948021,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14042600090_1080000000940421,
     True.intro⟩

public theorem win_2006a02002_8002400000121020 : Winning 26 0x2006a02002 0x8002400000121020 :=
  nodePacked 29 0 false
    [(0x5ffd9ddfd94dcfdd, .fork 61 41 45),
    (0x2000220000000000, .force 31 16 (.fork 27 19 24))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006a02002_8002400000121200 : Winning 26 0x2006a02002 0x8002400000121200 :=
  nodePacked 29 0 false
    [(0x5ffd9ddfd94dcdb5, .fork 61 41 45),
    (0x2000220000000000, .force 31 16 (.fork 27 19 24))]
    [3, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2024e00090_8010080000121048,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2024e00090_8010080000120248,
     True.intro⟩

public theorem win_2006c0000a_2022020000208800 : Winning 26 0x2006c0000a 0x2022020000208800 :=
  nodePacked 57 0 false
    [(0xddddfddf601777f5, .force 19 28 (.fork 27 24 31)),
    (0x99080000, .force 2 0 (.force 42 62 (.force 59 8 (.fork 58 10 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006c00081_1000800820800c : Winning 26 0x2006c00081 0x1000800820800c :=
  nodePacked 51 1 false
    [(0xffe7ff5ba1107f72, .force 19 28 (.force 17 34 (.fork 18 16 30))),
    (0x4500b0000, .force 49 13 (.force 50 48 (.fork 38 12 14))),
    (0x40000, .force 49 13 (.force 17 34 (.force 50 48 (.force 33 1 (.fork 38 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006c00401_80000d0000200028 : Winning 26 0x2006c00401 0x80000d0000200028 :=
  nodePacked 41 1 false
    [(0x7ffff0df6017fbd6, .force 19 28 (.fork 27 24 31)),
    (0x99080000, .force 9 57 (.fork 11 8 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006c00401_80000e0000200028 : Winning 26 0x2006c00401 0x80000e0000200028 :=
  nodePacked 40 1 false
    [(0x5ffff0df6017fbd4, .force 19 28 (.fork 27 24 31)),
    (0x99080000, .force 30 18 (.force 60 20 (.fork 15 45 48)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426400401_8000444000201030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426400401_8080444000201020,
     True.intro⟩

public theorem win_2006c00820_1000000000188481 : Winning 26 0x2006c00820 0x1000000000188481 :=
  nodePacked 40 1 false
    [(0xeeffdcdfb027725e, .force 56 41 (.fork 24 8 27)),
    (0x200009000100, .force 30 18 (.force 13 49 (.force 41 56 (.fork 9 1 57)))),
    (0x100020000000000, .force 21 53 (.force 17 29 (.force 27 24 (.force 43 59 (.force 3 63 (.force 49 13 (.force 33 1 (.fork 18 30 48))))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404020_800001802a401,
     True.intro⟩

public theorem win_2006c00820_1000000040088481 : Winning 26 0x2006c00820 0x1000000040088481 :=
  nodePacked 45 1 false
    [(0xefdfdedfb907735e, .fork 21 20 53),
    (0x20000000200000, .fork 41 33 56),
    (0x10000000000, .force 20 21 (.fork 41 33 56))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5046202040_1000081045208,
     True.intro⟩

public theorem win_2006c00c00_10000000000880b1 : Winning 26 0x2006c00c00 0x10000000000880b1 :=
  nodePacked 6 1 false
    [(0xc00240000002202, .force 30 18 (.force 38 54 (.fork 14 2 50))),
    (0xe3ffdadfb927500c, .force 8 9 (.fork 42 58 59)),
    (0x10000000000, .force 20 21 (.force 42 58 (.fork 2 14 62)))]
    [8, 20, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c00c40_10000000000881b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c00c40_10000000001880b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c00c40_10000000400880b1,
     True.intro⟩

public theorem win_2006c00c00_10000000000880e1 : Winning 26 0x2006c00c00 0x10000000000880e1 :=
  nodePacked 4 1 false
    [(0xe3ffdbdfb907700e, .force 20 21 (.force 42 58 (.fork 8 9 59))),
    (0x300, .force 27 24 (.force 42 58 (.force 43 59 (.fork 41 40 56)))),
    (0xc00240000200000, .force 30 18 (.force 9 8 (.fork 41 56 57)))]
    [20, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c00c10_10000000001880e1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c00c10_10000000400880e1,
     True.intro⟩

public theorem win_2006c00c00_10000000001880a1 : Winning 26 0x2006c00c00 0x10000000001880a1 :=
  nodePacked 40 1 false
    [(0xeaffd0dfb927730e, .force 42 58 (.fork 41 43 56)),
    (0x1000a0000000000, .force 42 58 (.fork 8 9 59)),
    (0x400240000000000, .force 30 18 (.force 24 27 (.fork 56 8 41)))]
    [4, 6, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404400_800001002a023,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404400_800001002a221,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2426404400_800001802a021,
     True.intro⟩

public theorem win_2006c00c00_10000000400880a1 : Winning 26 0x2006c00c00 0x10000000400880a1 :=
  nodePacked 45 1 false
    [(0xeeffdcddb927730e, .fork 41 33 56),
    (0x100030200000000, .force 20 21 (.force 8 9 (.fork 42 58 59)))]
    [4, 6, 20] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5046202200_100008100504c,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5046202200_1000081005448,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5046202200_1000081045048,
     True.intro⟩

public theorem win_2006c02080_1200000810800c : Winning 26 0x2006c02080 0x1200000810800c :=
  nodePacked 1 0 false
    [(0xdf05dd4fd10d4d01, .force 5 9 (.force 21 53 (.force 61 41 (.fork 29 17 45)))),
    (0xe0000000001260, .force 28 19 (.force 30 18 (.force 29 31 (.force 61 45 (.fork 21 17 41))))),
    (0x8000000020000, .force 39 55 (.force 9 5 (.force 41 57 (.force 61 21 (.fork 45 29 33))))),
    (0x200000, .force 9 5 (.force 28 19 (.force 30 18 (.force 29 31 (.force 39 55 (.force 41 57 (.fork 45 33 61))))))),
    (0x2000220000000000, .force 28 19 (.force 30 18 (.force 31 29 (.force 5 9 (.fork 21 16 53)))))]
    [4, 29, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c02082_1200000810801c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c02082_1200002810800c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c02082_1200100810800c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006c02082_1200800810800c,
     True.intro⟩

public theorem win_2006c20004_4008000410080009 : Winning 26 0x2006c20004 0x4008000410080009 :=
  nodePacked 35 1 false
    [(0xbff7ffd3c905fff2, .fork 21 20 29),
    (0x20300000, .force 15 48 (.force 49 13 (.force 30 18 (.force 33 1 (.fork 45 41 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006c20004_4008000c10000009 : Winning 26 0x2006c20004 0x4008000c10000009 :=
  nodePacked 19 1 false
    [(0xbff7ffd0c905fff2, .fork 21 20 29),
    (0x20300000, .fork 27 24 31)]
    [32, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006ca0004_4008000d10000009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006ca0004_4008000e10000009,
     True.intro⟩

public theorem win_2006c40001_100004828000c : Winning 26 0x2006c40001 0x100004828000c :=
  nodePacked 51 1 false
    [(0xee06ff0fb113ef72, .force 7 52 (.force 39 55 (.fork 38 12 36))),
    (0x1150009000000080, .force 17 34 (.force 12 38 (.force 13 49 (.force 15 14 (.force 10 5 (.force 42 58 (.fork 8 4 59))))))),
    (0x4000001000, .force 17 34 (.force 49 13 (.force 33 1 (.force 7 52 (.force 55 39 (.force 41 45 (.force 56 11 (.force 59 63 (.fork 57 9 58))))))))),
    (0xa0000000000000, .force 17 34 (.force 7 52 (.force 12 38 (.force 4 8 (.force 5 6 (.force 13 49 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006c40001_100004830000c : Winning 26 0x2006c40001 0x100004830000c :=
  nodePacked 51 1 false
    [(0xfff6ffdba100fff2, .force 17 34 (.fork 19 16 28)),
    (0x4100b0000, .force 7 52 (.force 39 55 (.fork 38 12 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006c40080_818000048200008 : Winning 26 0x2006c40080 0x818000048200008 :=
  nodePacked 63 0 false
    [(0x2302d707b1032527, .force 39 55 (.force 38 36 (.force 48 15 (.force 58 53 (.force 54 6 (.fork 50 14 62)))))),
    (0x4e0009000100250, .force 15 48 (.force 47 31 (.force 42 32 (.force 2 62 (.force 13 49 (.force 50 34 (.fork 14 12 38))))))),
    (0x800001000, .force 19 28 (.force 39 55 (.force 38 36 (.force 50 14 (.force 2 34 (.force 62 42 (.fork 54 6 58))))))),
    (0x4000, .force 39 55 (.force 38 36 (.force 54 6 (.force 48 15 (.force 58 53 (.force 62 50 (.fork 42 2 10))))))),
    (0x1001200000008000, .force 39 55 (.force 38 36 (.force 54 6 (.force 50 14 (.force 62 58 (.fork 2 34 42)))))),
    (0x4000000000, .force 15 48 (.force 47 31 (.force 42 32 (.force 10 58 (.force 2 62 (.force 14 6 (.fork 13 12 49))))))),
    (0x4004000000000000, .force 19 28 (.force 39 55 (.force 49 13 (.force 17 16 (.force 33 1 (.force 48 15 (.force 53 58 (.force 57 61 (.fork 41 9 45)))))))))]
    [11, 19, 43] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_7004204048_4008000403023,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_7004204048_4008000401033,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_7004204048_4008000401223,
     True.intro⟩

public theorem win_2006c80004_4008000810020009 : Winning 26 0x2006c80004 0x4008000810020009 :=
  nodePacked 34 1 false
    [(0xbff3ffd3a931fff2, .fork 18 30 50),
    (0x4000040040000, .fork 27 24 31)]
    [] (by decide +kernel)
    True.intro

public theorem win_2006c80004_4008000c10000009 : Winning 26 0x2006c80004 0x4008000c10000009 :=
  nodePacked 17 1 false
    [(0xbff7ffd0c905fff2, .fork 21 20 29),
    (0x20300000, .fork 27 24 31)]
    [32, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006ca0004_4008000d10000009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006ca0004_4008000e10000009,
     True.intro⟩

public theorem win_2006c80080_1800001820000c : Winning 26 0x2006c80080 0x1800001820000c :=
  nodePacked 0 1 false
    [(0xffe6ff5e01107f72, .force 18 30 (.force 16 17 (.fork 48 15 32))),
    (0x8000, .force 39 55 (.force 18 30 (.force 16 17 (.force 32 48 (.force 38 36 (.force 47 42 (.force 35 43 (.force 33 34 (.fork 41 44 45))))))))),
    (0x81e0030000, .force 15 48 (.force 10 5 (.force 42 58 (.force 8 59 (.force 11 9 (.force 12 4 (.fork 13 14 49))))))),
    (0x40000, .force 13 49 (.force 39 55 (.force 38 36 (.force 48 15 (.force 32 16 (.force 47 42 (.force 35 43 (.force 41 44 (.fork 33 34 45))))))))),
    (0x1000000000000, .force 18 30 (.force 17 16 (.force 39 55 (.force 38 36 (.force 14 50 (.force 49 13 (.force 33 1 (.force 41 45 (.force 35 44 (.force 32 34 (.fork 47 42 43)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006e00001_b000010008102000 : Winning 26 0x2006e00001 0xb000010008102000 :=
  nodePacked 62 1 false
    [(0xacededfd10f5bde, .force 15 48 (.fork 5 10 53)),
    (0x531200000008420, .force 29 17 (.force 30 18 (.fork 31 16 28)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_1026080600020_8420808800008040,
     True.intro⟩

public theorem win_2006e00001_d000010008102000 : Winning 26 0x2006e00001 0xd000010008102000 :=
  nodePacked 61 1 false
    [(0xffe7ede710e5ffe, .force 16 31 (.fork 48 15 32)),
    (0x1800180018000, .force 53 5 (.force 57 49 (.fork 41 1 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006e00080_10040010108018 : Winning 26 0x2006e00080 0x10040010108018 :=
  nodePacked 36 0 false
    [(0xff6ffb0fe00f7f67, .force 24 27 (.fork 39 38 55)),
    (0x9000000, .force 16 31 (.fork 39 38 55)),
    (0x8000c000000000, .force 13 49 (.force 29 17 (.force 61 45 (.force 1 41 (.fork 5 9 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006e00080_10040010108028 : Winning 26 0x2006e00080 0x10040010108028 :=
  nodePacked 0 1 false
    [(0xef0eab0a600e0d06, .force 24 27 (.force 39 55 (.force 36 38 (.force 48 12 (.fork 16 31 32))))),
    (0x10e050c009000040, .force 16 31 (.force 48 32 (.force 49 13 (.force 51 50 (.fork 17 29 34))))),
    (0x1000100016200, .force 24 27 (.force 17 29 (.force 39 55 (.force 51 34 (.fork 38 12 36))))),
    (0x1000, .force 16 31 (.force 17 29 (.force 30 18 (.force 48 32 (.force 51 34 (.fork 49 13 50)))))),
    (0x80000000, .force 17 29 (.force 30 18 (.force 39 55 (.force 51 34 (.fork 38 12 36))))),
    (0x400000000, .force 16 31 (.force 24 27 (.force 39 55 (.force 48 32 (.fork 36 12 38)))))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006e00081_10040010108038,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006e00081_10041010108028,
     True.intro⟩

public theorem win_2006e00080_10041010108008 : Winning 26 0x2006e00080 0x10041010108008 :=
  nodePacked 4 0 false
    [(0x7fcf7bcf090e7f07, .force 16 31 (.fork 5 6 53)),
    (0x80208000e0010060, .force 24 27 (.fork 55 38 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_2007280001_1024818010000 : Winning 26 0x2007280001 0x1024818010000 :=
  nodePacked 44 1 false
    [(0x72de600660d67efe, .force 42 63 (.force 32 47 (.force 40 36 (.fork 8 56 59)))),
    (0xd20009180008100, .force 13 49 (.force 29 17 (.force 63 42 (.force 46 12 (.fork 45 47 61))))),
    (0x8d0000000000, .force 5 53 (.force 15 10 (.force 13 49 (.force 12 14 (.force 4 8 (.force 6 7 (.fork 9 1 3))))))),
    (0x8000000000000000, .force 13 49 (.force 29 17 (.force 45 61 (.force 47 46 (.force 42 32 (.force 8 59 (.force 12 4 (.force 15 14 (.fork 5 10 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2007280001_1124018010000 : Winning 26 0x2007280001 0x1124018010000 :=
  nodePacked 35 1 false
    [(0xeff6ed9300d4eff6, .force 17 29 (.fork 51 3 34)),
    (0x4e0020008, .force 5 53 (.force 10 15 (.fork 42 58 63))),
    (0x8000000000000, .force 42 63 (.force 49 13 (.force 32 47 (.force 33 34 (.fork 17 1 29)))))]
    [12, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2807280001_1124018011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2807280001_1001124018010000,
     True.intro⟩

public theorem win_2007680000_44418110000 : Winning 26 0x2007680000 0x44418110000 :=
  nodePacked 46 0 false
    [(0x8008001020020001, .force 30 18 (.force 13 49 (.force 14 62 (.fork 15 12 48)))),
    (0x7ff6bb8bc0846ffe, .force 29 17 (.force 12 63 (.fork 48 15 36))),
    (0x1000000009000, .force 53 5 (.force 49 13 (.force 61 57 (.force 17 29 (.fork 1 33 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2007680000_444018110000 : Winning 26 0x2007680000 0x444018110000 :=
  nodePacked 34 0 false
    [(0x1000000008001, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x7bd6bb9bc0847bde, .force 5 53 (.force 15 48 (.force 0 10 (.fork 17 29 51)))),
    (0x8428000020020420, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2007d00000_8001001018200008 : Winning 26 0x2007d00000 0x8001001018200008 :=
  nodePacked 42 0 false
    [(0x5256e0cce00bf0f5, .force 8 59 (.force 56 40 (.force 11 41 (.fork 10 9 58)))),
    (0x9081b0300000b02, .force 18 30 (.force 2 62 (.force 50 34 (.force 14 38 (.fork 10 6 58))))),
    (0x400, .force 62 2 (.force 47 32 (.force 7 52 (.force 39 55 (.force 43 35 (.force 40 41 (.fork 8 56 59))))))),
    (0x20a0000000000000, .force 58 10 (.force 62 2 (.force 52 7 (.force 54 50 (.force 59 8 (.force 57 56 (.force 51 60 (.fork 38 6 12))))))))]
    [18, 58] (by decide +kernel)
    ⟨transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_24007b00000_8000001028411008,
     transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_24007b00000_8000001008411208,
     True.intro⟩

public theorem win_2008109048_9000000e00280 : Winning 26 0x2008109048 0x9000000e00280 :=
  nodePacked 63 0 false
    [(0xf701d5f070f0d35, .force 31 47 (.force 13 14 (.force 29 46 (.force 45 61 (.fork 30 28 60))))),
    (0x6000000000006002, .force 47 31 (.force 46 29 (.force 45 44 (.force 41 33 (.force 42 32 (.force 40 43 (.fork 60 0 30))))))),
    (0x1000620070000000, .force 47 31 (.force 14 13 (.force 10 2 (.force 42 32 (.force 26 58 (.force 25 24 (.force 8 59 (.fork 0 4 5)))))))),
    (0x80000000, .force 14 13 (.force 46 29 (.force 30 62 (.force 45 60 (.force 47 44 (.force 10 2 (.force 42 32 (.force 38 34 (.fork 26 50 58)))))))))]
    [39, 47, 49, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1000441201009_8008001004470000,
     moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1000441201109_8008001004450012),
     transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1000441201009_8088001004450000,
     transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1000441201009_8808001004450000,
     transportedSparse sym101 (by decide +kernel) (by decide +kernel) win_1000441201009_80080010044d0000,
     True.intro⟩

public theorem win_200810a009_8000e01082 : Winning 26 0x200810a009 0x8000e01082 :=
  nodePacked 55 2 false
    [(0xdf7cfd4ff00f4f74, .force 26 48 (.fork 25 24 49)),
    (0x3001001000000, .force 60 40 (.force 45 30 (.force 61 29 (.force 33 41 (.force 63 62 (.force 31 47 (.force 51 59 (.force 35 19 (.fork 34 17 32))))))))),
    (0x2000000, .force 48 26 (.force 16 32 (.force 60 40 (.force 52 56 (.force 18 33 (.force 54 53 (.force 51 57 (.fork 17 19 34))))))))]
    [26, 41, 61] (by decide +kernel)
    ⟨moveForcesPacked 60 40 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_16804211040_9101180400021),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_16800211040_1101100408021,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_16800211040_1101100400421,
     True.intro⟩

public theorem win_200810a009_20000e01082 : Winning 26 0x200810a009 0x20000e01082 :=
  nodePacked 61 2 false
    [(0xcf7fd05f970f4f74, .force 60 40 (.fork 45 29 30)),
    (0x10802d0060000000, .force 39 51 (.force 25 49 (.fork 26 24 48)))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_6100488220_8808800201048,
     True.intro⟩

public theorem win_200810a009_2000000000e01082 : Winning 26 0x200810a009 0x2000000000e01082 :=
  nodePacked 41 2 false
    [(0xcf7fdc5db70f4f74, .force 60 40 (.fork 45 30 33)),
    (0x1080210240000000, .force 39 51 (.force 26 48 (.fork 25 24 49)))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6020049018_10400044404081,
     True.intro⟩

public theorem win_2008201089_1800d000008010 : Winning 26 0x2008201089 0x1800d000008010 :=
  nodePacked 20 1 false
    [(0xefe7fc0ff70f6f66, .force 22 23 (.fork 60 40 41)),
    (0x1000030000c00000, .force 1 2 (.force 5 53 (.fork 9 6 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200820c009_2000007002022 : Winning 26 0x200820c009 0x2000007002022 :=
  nodePacked 9 2 false
    [(0xeeedfcddf00d1554, .force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))),
    (0x1110030000d00880, .force 39 51 (.force 38 36 (.force 12 6 (.fork 4 8 55))))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200820c209_2000007022022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200820c209_2000207002022,
     True.intro⟩

public theorem win_2008418011_87220020 : Winning 26 0x2008418011 0x87220020 :=
  nodePacked 29 1 false
    [(0xffe7ff0f508c7f4e, .force 52 7 (.force 36 20 (.fork 39 38 51))),
    (0x1800d000100080, .force 12 8 (.force 14 13 (.force 32 48 (.force 42 47 (.force 62 2 (.fork 46 30 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008418011_a7200020 : Winning 26 0x2008418011 0xa7200020 :=
  nodePacked 17 1 false
    [(0xfff7ff5b009c7fce, .fork 51 34 39),
    (0x8008400000000, .force 48 32 (.force 52 7 (.force 20 36 (.fork 60 40 56))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008438011_b7200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008438011_e7200020,
     True.intro⟩

public theorem win_200841a001_10000017100010 : Winning 26 0x200841a001 0x10000017100010 :=
  nodePacked 36 1 false
    [(0xffe7ff0fe0ae5fee, .fork 39 38 51),
    (0x800c000000000, .force 32 48 (.force 5 10 (.force 42 47 (.fork 21 53 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200841a001_10001017100000 : Winning 26 0x200841a001 0x10001017100000 :=
  nodePacked 4 1 false
    [(0xffefffcfe0ae0eee, .fork 12 8 14),
    (0x5100, .force 48 32 (.force 5 10 (.force 6 7 (.force 21 53 (.fork 38 54 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008428011_27210020 : Winning 26 0x2008428011 0x27210020 :=
  nodePacked 31 1 false
    [(0xfff7ff5b408c7fce, .fork 51 34 39),
    (0x8008400000000, .force 23 19 (.force 63 47 (.force 7 52 (.fork 3 11 43))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088428011_27310020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088428011_37210020,
     True.intro⟩

public theorem win_2008428011_a7200020 : Winning 26 0x2008428011 0xa7200020 :=
  nodePacked 16 1 false
    [(0xfff7ff5b009c7fce, .fork 51 34 39),
    (0x8008400000000, .force 48 32 (.force 52 7 (.force 20 36 (.fork 60 40 56))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008438011_b7200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008438011_e7200020,
     True.intro⟩

public theorem win_200a0000c9_800c00040b000 : Winning 26 0x200a0000c9 0x800c00040b000 :=
  nodePacked 14 1 false
    [(0x406, .force 5 4 (.force 21 53 (.force 26 24 (.force 31 16 (.force 23 19 (.fork 63 42 43)))))),
    (0xfff7ff1ff5bf0b30, .fork 2 1 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_200a200089_1800c00000b000 : Winning 26 0x200a200089 0x1800c00000b000 :=
  nodePacked 14 1 false
    [(0x20000000000676, .force 63 42 (.force 23 43 (.force 31 19 (.fork 26 16 24)))),
    (0xffc7ff1ff5df0900, .force 2 1 (.force 6 10 (.fork 5 4 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a240009_80008011b0000 : Winning 26 0x200a240009 0x80008011b0000 :=
  nodePacked 28 1 false
    [(0x2001220200000006, .force 5 53 (.force 15 10 (.force 11 7 (.force 43 59 (.fork 63 23 42))))),
    (0xdff6ddd5e4c0fff0, .force 1 2 (.force 41 61 (.fork 33 45 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a240009_80008110b0000 : Winning 26 0x200a240009 0x80008110b0000 :=
  nodePacked 20 1 false
    [(0x7ff7f3d7e400fff6, .force 23 22 (.fork 63 42 43)),
    (0x80000c0000c00000, .force 1 2 (.force 41 61 (.fork 33 45 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a340001_80000110b0008 : Winning 26 0x200a340001 0x80000110b0008 :=
  nodePacked 35 1 false
    [(0x77777356e440f6f6, .force 42 63 (.force 47 32 (.force 43 39 (.fork 59 8 11)))),
    (0x880848100000900, .force 5 53 (.force 15 10 (.force 22 23 (.fork 26 30 48)))),
    (0x8000080000800000, .force 5 53 (.force 15 10 (.force 60 40 (.force 30 45 (.fork 26 22 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a340001_80008110b0000 : Winning 26 0x200a340001 0x80008110b0000 :=
  nodePacked 3 1 false
    [(0x7ff7f3d7e400fff6, .force 23 22 (.fork 63 42 43)),
    (0x80000c0000c00000, .force 1 2 (.force 41 61 (.fork 33 45 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a401028_800800808000a040 : Winning 26 0x200a401028 0x800800808000a040 :=
  nodePacked 47 0 false
    [(0x7000040100000117, .force 21 53 (.force 24 26 (.force 28 19 (.fork 20 16 23)))),
    (0x7777b5e75bf4e80, .force 42 32 (.force 2 62 (.force 0 1 (.fork 8 4 59))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804248201_b000200080828,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804248201_d000200080828,
     True.intro⟩

public theorem win_200a401028_800800808000a200 : Winning 26 0x200a401028 0x800800808000a200 :=
  nodePacked 47 0 false
    [(0x67776d5f65b74dd7, .force 28 19 (.fork 60 41 44)),
    (0x1000120010080000, .force 7 52 (.force 4 6 (.force 42 32 (.fork 8 0 59))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804248201_b000200080c08,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20804248201_d000200080c08,
     True.intro⟩

public theorem win_200a401028_800880800000a040 : Winning 26 0x200a401028 0x800880800000a040 :=
  nodePacked 31 0 false
    [(0x7777775765374f97, .fork 19 23 28),
    (0x10880000, .force 26 24 (.fork 21 16 53))]
    [35, 43, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a401028_800880880000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a401028_800888800000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a401028_808880800000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208a401028_880880800000a040,
     True.intro⟩

end TicTacToe.Qubic
