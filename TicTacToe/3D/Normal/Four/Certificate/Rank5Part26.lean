module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_601410_400042104000000 : Winning 28 0x601410 0x400042104000000 :=
  nodePacked 47 0 false
    [(0x4006000000006065, .force 20 23 (.force 36 52 (.force 38 55 (.force 25 51 (.force 28 19 (.fork 24 16 48)))))),
    (0xbb087b9ef99f0b0a, .force 38 55 (.force 6 54 (.force 14 2 (.force 15 13 (.fork 5 0 7))))),
    (0xf0004002000080, .force 8 0 (.force 9 11 (.force 3 6 (.force 23 20 (.force 63 43 (.force 46 29 (.force 44 45 (.fork 60 28 41))))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104405020_20842000200001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104405020_8020842000200000,
     True.intro⟩

public theorem win_601410_400842004000000 : Winning 28 0x601410 0x400842004000000 :=
  nodePacked 32 0 false
    [(0xeaee60ceea0e6bef, .force 20 23 (.force 36 52 (.force 44 40 (.force 28 60 (.fork 24 16 48))))),
    (0x11101b1011910000, .force 0 8 (.force 15 5 (.force 14 13 (.force 6 2 (.fork 38 54 55)))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601410_400842004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601410_401842004000000,
     True.intro⟩

public theorem win_601410_401042004000000 : Winning 28 0x601410 0x401042004000000 :=
  nodePacked 15 0 false
    [(0x121, .force 14 13 (.force 6 2 (.fork 38 54 55))),
    (0x7bde7bdefb9f6ace, .fork 0 5 8)]
    [32, 47, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609280_208024802000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609280_208124002000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609280_248024002000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609280_1208024002000000,
     True.intro⟩

public theorem win_601480_404d : Winning 28 0x601480 0x404d :=
  nodePacked 1 4 false
    [(0xddcdfddddd9d8b10, .force 61 41 (.force 37 52 (.force 53 5 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))),
    (0x2222022000002020, .force 23 20 (.force 55 39 (.force 38 4 (.force 25 51 (.force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))),
    (0x222020000, .force 23 20 (.force 37 52 (.force 39 55 (.force 36 38 (.force 41 61 (.force 48 24 (.force 26 15 (.force 53 5 (.fork 58 42 63)))))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601482_1000000000404d,
     True.intro⟩

public theorem win_601480_404e : Winning 28 0x601480 0x404e :=
  nodePacked 0 4 false
    [(0xffcfffdfff9f2b10, .force 5 15 (.fork 37 52 53)),
    (0x30002000008020, .force 4 8 (.force 23 20 (.fork 55 38 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_602018_623 : Winning 28 0x602018 0x623 :=
  nodePacked 15 2 false
    [(0xffefffcfff0f5044, .force 20 23 (.force 52 36 (.fork 7 11 37))),
    (0x10003000900080, .force 14 12 (.force 38 55 (.force 26 50 (.force 60 41 (.fork 30 18 45))))),
    (0x100, .force 11 7 (.force 14 12 (.force 38 55 (.force 26 50 (.fork 41 56 60)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_605081_74c,
     True.intro⟩

public theorem win_602018_8223 : Winning 28 0x602018 0x8223 :=
  nodePacked 10 2 false
    [(0xed37fdb7ed974984, .force 38 55 (.force 54 6 (.force 60 41 (.force 51 57 (.force 25 12 (.fork 19 28 35)))))),
    (0x1040020000000040, .force 20 23 (.force 52 36 (.force 37 7 (.force 25 49 (.force 19 28 (.force 51 35 (.fork 38 12 55))))))),
    (0x208000812081000, .force 38 55 (.force 6 54 (.force 2 14 (.force 62 42 (.force 23 20 (.force 63 43 (.fork 60 41 61))))))),
    (0x80004000000000, .force 23 20 (.force 60 41 (.force 63 43 (.force 61 62 (.force 29 45 (.force 12 46 (.force 25 17 (.fork 28 19 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602041_20002000222 : Winning 28 0x602041 0x20002000222 :=
  nodePacked 57 2 false
    [(0xedb7ecb7fd0fcd9c, .force 20 23 (.force 54 38 (.fork 60 40 51))),
    (0x4000001000, .force 20 23 (.force 60 40 (.force 51 54 (.force 34 17 (.force 42 63 (.force 2 62 (.force 10 14 (.force 26 58 (.force 50 18 (.force 16 31 (.fork 48 32 49))))))))))),
    (0x1000110800900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 14 15 (.force 42 63 (.fork 2 10 62)))))),
    (0x48000000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 14 10 (.force 12 15 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602041_2002002020002 : Winning 28 0x602041 0x2002002020002 :=
  nodePacked 33 2 false
    [(0xff0dff1dfd1d0a0c, .force 38 54 (.force 4 55 (.force 5 7 (.force 15 10 (.fork 12 8 14))))),
    (0xb00080008011b0, .force 42 63 (.force 2 62 (.force 38 54 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x4000400000c400, .force 20 23 (.force 60 40 (.force 3 41 (.force 48 18 (.force 16 32 (.force 24 28 (.fork 12 9 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602041_2002202000002 : Winning 28 0x602041 0x2002202000002 :=
  nodePacked 17 2 false
    [(0x7fb59999fd9ddfbc, .force 38 54 (.force 42 63 (.fork 34 46 51))),
    (0x48004400000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 14 10 (.force 12 15 (.fork 3 9 41))))))),
    (0x8000440000000000, .force 20 23 (.force 60 40 (.force 51 34 (.fork 54 38 57))))]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_622041_2022202000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_622041_2202202000002,
     True.intro⟩

public theorem win_602041_2002202020000 : Winning 28 0x602041 0x2002202020000 :=
  nodePacked 1 2 false
    [(0x300000000000000c, .force 5 9 (.force 4 7 (.fork 38 54 55))),
    (0xcffdddddfd9ddfb0, .force 3 2 (.fork 41 60 61)),
    (0x200000000000, .force 41 61 (.fork 3 2 60))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602043_2022202020000,
     True.intro⟩

public theorem win_602041_2022002000200 : Winning 28 0x602041 0x2022002000200 :=
  nodePacked 57 1 false
    [(0xedb5cc05fd0fcdbe, .force 20 23 (.force 54 38 (.fork 60 40 51))),
    (0x4000001000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 26 58 (.force 30 18 (.fork 15 5 45)))))))),
    (0x1008119800900000, .force 38 54 (.force 4 55 (.force 12 8 (.force 15 14 (.fork 5 7 10))))),
    (0x40000000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 4 7 (.force 12 8 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_180428008_d000400010001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_180428008_b000400010001,
     True.intro⟩

public theorem win_602041_2022202000000 : Winning 28 0x602041 0x2022202000000 :=
  nodePacked 45 1 false
    [(0xdfdd0dddd0dddbc, .force 20 23 (.force 60 40 (.force 61 29 (.fork 63 42 62)))),
    (0xf0000d0020100000, .force 38 54 (.force 4 55 (.force 5 7 (.force 15 10 (.fork 12 8 14))))),
    (0x800000, .force 38 54 (.force 4 55 (.force 12 8 (.force 15 14 (.fork 5 7 10)))))]
    [1, 9, 17, 57] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001402_2000222000202000,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001402_2000222000200020,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001402_2000222020200000,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001402_2020222000200000,
     True.intro⟩

public theorem win_602041_2202202000000 : Winning 28 0x602041 0x2202202000000 :=
  nodePacked 41 1 false
    [(0xeffddcddfd0ddfb4, .force 20 23 (.fork 60 3 40)),
    (0x1000010000920008, .force 1 61 (.force 5 9 (.force 4 7 (.fork 38 54 55))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004400418_8000d000200080,
     True.intro⟩

public theorem win_602041_2222002000000 : Winning 28 0x602041 0x2222002000000 :=
  nodePacked 33 1 false
    [(0x80002a, .force 42 63 (.force 2 62 (.force 14 10 (.force 12 15 (.force 4 8 (.fork 38 54 55)))))),
    (0xfd0ddd1dfd1fcc04, .force 38 54 (.force 4 55 (.force 5 7 (.force 9 1 (.fork 12 3 8))))),
    (0xf000c000001190, .force 42 63 (.force 2 62 (.force 1 3 (.force 10 14 (.fork 5 9 15)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200283001_b000800040008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200283001_d000800040008,
     True.intro⟩

public theorem win_602041_200000002000222 : Winning 28 0x602041 0x200000002000222 :=
  nodePacked 41 2 false
    [(0xedfffcfffd0fdd94, .force 20 23 (.fork 60 3 40)),
    (0x10000900008, .force 38 54 (.force 4 55 (.force 12 8 (.force 14 15 (.force 42 63 (.fork 2 10 62)))))),
    (0x1000000000000000, .force 20 23 (.force 42 63 (.force 62 2 (.force 54 38 (.force 58 50 (.force 26 10 (.force 16 31 (.force 24 28 (.force 48 32 (.force 12 36 (.fork 15 14 37)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602041_202002002000200 : Winning 28 0x602041 0x202002002000200 :=
  nodePacked 41 1 false
    [(0xcdddfcdffd0fddb6, .force 20 23 (.fork 60 3 40)),
    (0x1020010000900008, .force 61 1 (.force 29 45 (.force 63 42 (.force 12 46 (.force 15 14 (.force 5 10 (.fork 4 7 8)))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004400418_b0004000200020,
     True.intro⟩

public theorem win_602041_202022002000000 : Winning 28 0x602041 0x202022002000000 :=
  nodePacked 9 1 false
    [(0xc00040000200b2, .force 23 20 (.force 63 42 (.fork 3 12 43))),
    (0xdd1ddd9dfd9ddd0c, .force 5 1 (.force 4 7 (.fork 38 54 55)))]
    [33, 45, 53, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602241_202022202000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602241_202222002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602241_222022002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602241_2202022002000000,
     True.intro⟩

public theorem win_602041_222002002000000 : Winning 28 0x602041 0x222002002000000 :=
  nodePacked 61 1 false
    [(0x20000000a, .force 20 23 (.force 60 40 (.fork 63 42 62))),
    (0xcdddfcddfd0ddfb4, .force 41 1 (.force 20 23 (.fork 60 3 40))),
    (0x1000010000920000, .force 1 41 (.force 9 5 (.fork 3 2 12)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_280428008_9000d00000001,
     True.intro⟩

public theorem win_602041_2022002002000000 : Winning 28 0x602041 0x2022002002000000 :=
  nodePacked 57 1 false
    [(0xcd95fe9ffd0fdfbe, .force 20 23 (.force 60 40 (.fork 54 38 51))),
    (0x10000900000, .force 42 63 (.force 62 2 (.force 38 54 (.force 46 34 (.force 14 30 (.force 12 15 (.fork 4 8 55))))))),
    (0x1048004000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 9 5 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602041_2202002002000000 : Winning 28 0x602041 0x2202002002000000 :=
  nodePacked 53 1 false
    [(0xc0000d000010000e, .force 38 54 (.force 4 55 (.force 5 7 (.force 15 10 (.fork 12 8 14))))),
    (0xdddf0dffd0fddb0, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.fork 3 1 41))))),
    (0x800000, .force 38 54 (.force 4 55 (.force 12 8 (.force 15 14 (.fork 5 7 10))))),
    (0x1000000000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 9 5 12)))))]
    [9, 41] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_101280009_1111010001000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_101280009_1001111000001000,
     True.intro⟩

public theorem win_602048_200020222 : Winning 28 0x602048 0x200020222 :=
  nodePacked 49 0 false
    [(0xffb5dd95ed95cd95, .force 38 54 (.force 25 37 (.force 19 28 (.fork 51 12 35)))),
    (0x40206812081000, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x8020000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 37 7 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_2000000020222 : Winning 28 0x602048 0x2000000020222 :=
  nodePacked 33 0 false
    [(0xefecddddfb905515, .force 48 18 (.force 41 60 (.force 37 45 (.force 15 26 (.fork 7 11 52))))),
    (0x112020040d8880, .force 23 20 (.force 60 41 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x1000020000000000, .force 23 20 (.force 38 54 (.force 48 18 (.force 55 4 (.force 7 39 (.force 15 11 (.fork 37 26 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_2000200000222 : Winning 28 0x602048 0x2000200000222 :=
  nodePacked 17 0 false
    [(0xffb5ffb50d95cd95, .force 25 29 (.force 19 28 (.force 38 54 (.fork 51 12 35)))),
    (0x480048f2081000, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_2022002000200 : Winning 28 0x602048 0x2022002000200 :=
  nodePacked 57 0 false
    [(0x80000d0000900001, .force 38 54 (.force 4 55 (.force 7 5 (.force 15 11 (.force 14 12 (.force 26 50 (.force 31 16 (.force 30 18 (.force 45 60 (.fork 29 28 61)))))))))),
    (0xdb5d09dfd0fddb2, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.force 60 61 (.fork 54 38 51)))))),
    (0x7008000000000004, .force 38 54 (.force 23 20 (.force 4 55 (.force 7 5 (.force 15 11 (.force 12 14 (.force 63 43 (.fork 0 8 42)))))))),
    (0x4000000000, .force 23 20 (.force 63 43 (.force 42 0 (.force 2 62 (.force 10 14 (.force 26 58 (.force 31 16 (.force 27 19 (.force 15 47 (.force 7 11 (.fork 39 51 55))))))))))),
    (0x40000000000000, .force 23 20 (.force 63 43 (.force 42 0 (.force 2 62 (.force 14 10 (.force 15 12 (.force 31 47 (.force 27 19 (.force 26 16 (.force 18 30 (.fork 50 34 38)))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_184028008_d000400010001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_184028008_b000400010001,
     True.intro⟩

public theorem win_602048_2022202000000 : Winning 28 0x602048 0x2022202000000 :=
  nodePacked 45 0 false
    [(0xff0ddd9dfd9dcd05, .force 9 12 (.force 38 54 (.force 4 55 (.fork 5 1 7)))),
    (0xf00040000010b0, .force 23 20 (.force 61 29 (.force 63 43 (.force 42 0 (.fork 62 2 60)))))]
    [1, 9, 17] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206008402_2000222000202000,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206008402_2000222000200020,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206008402_2000222020200000,
     True.intro⟩

public theorem win_602048_2222002000000 : Winning 28 0x602048 0x2222002000000 :=
  nodePacked 33 0 false
    [(0xff3ddd9dfd9fcd05, .force 9 12 (.force 38 54 (.force 5 1 (.fork 4 7 55)))),
    (0xc00040000010b2, .force 18 48 (.force 23 20 (.force 26 30 (.force 63 43 (.force 42 0 (.force 2 62 (.fork 10 14 58)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200602048_2222002000200,
     True.intro⟩

public theorem win_602048_222002002000000 : Winning 28 0x602048 0x222002002000000 :=
  nodePacked 61 0 false
    [(0xcdddfddffd9fdfb5, .fork 41 1 60),
    (0x2, .force 23 20 (.force 63 43 (.fork 60 41 62))),
    (0x1000020000000000, .force 9 12 (.force 5 1 (.force 4 7 (.fork 38 54 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602048_2022002002000000 : Winning 28 0x602048 0x2022002002000000 :=
  nodePacked 57 0 false
    [(0xcd95dd9dfd9fdfb7, .force 60 41 (.fork 54 38 51)),
    (0x200200000000, .force 54 38 (.fork 60 41 51)),
    (0x1048024000000000, .force 12 9 (.force 14 15 (.force 2 10 (.force 0 1 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_b22 : Winning 28 0x602088 0xb22 :=
  nodePacked 10 0 false
    [(0xff0fff0fff0fd005, .force 23 20 (.force 52 37 (.force 55 39 (.force 54 53 (.fork 38 4 6))))),
    (0xe000d000900050, .force 37 52 (.force 41 60 (.force 45 33 (.force 29 61 (.fork 25 17 49))))),
    (0x10002000000000, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_e22 : Winning 28 0x602088 0xe22 :=
  nodePacked 8 0 false
    [(0xff0fff1fff0f5004, .force 23 20 (.force 52 37 (.force 55 39 (.force 38 4 (.fork 54 6 53))))),
    (0xe000c000900050, .force 37 52 (.force 41 60 (.force 45 33 (.force 29 61 (.fork 25 17 49))))),
    (0x10002000000000, .force 23 20 (.force 63 43 (.force 55 39 (.force 59 51 (.fork 42 0 25)))))]
    [0, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602188_e23,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602188_8e22,
     True.intro⟩

public theorem win_602088_100100d000 : Winning 28 0x602088 0x100100d000 :=
  nodePacked 48 0 false
    [(0xeeeefdcffe9f0f77, .force 60 41 (.fork 52 37 56)),
    (0x10002000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x1100020000000000, .force 23 20 (.force 63 43 (.force 53 58 (.fork 37 5 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_20002000222 : Winning 28 0x602088 0x20002000222 :=
  nodePacked 57 0 false
    [(0xfd0ffd0ffd0fdd05, .force 23 20 (.force 55 39 (.force 38 4 (.force 54 6 (.fork 52 37 53))))),
    (0x70007000000050, .force 15 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 43 63 (.fork 35 19 47)))))),
    (0x80008000900000, .force 15 11 (.force 12 14 (.force 37 52 (.force 26 48 (.force 31 16 (.force 30 18 (.force 28 29 (.fork 60 44 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_100000100d000 : Winning 28 0x602088 0x100000100d000 :=
  nodePacked 36 0 false
    [(0xffeeffcffa0f0f67, .force 20 23 (.fork 52 4 37)),
    (0x4900010, .force 37 52 (.force 5 53 (.force 1 9 (.fork 41 60 61)))),
    (0x10000000000000, .force 23 20 (.force 60 41 (.force 63 43 (.force 62 61 (.fork 42 0 2)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202001281_10222000400008,
     True.intro⟩

public theorem win_602088_2002002020002 : Winning 28 0x602088 0x2002002020002 :=
  nodePacked 33 0 false
    [(0xeeecddddb9995775, .force 11 15 (.force 41 60 (.force 26 56 (.fork 18 30 48)))),
    (0x111200044048800, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x1000020000000000, .force 15 11 (.force 12 14 (.force 23 20 (.force 55 39 (.force 38 4 (.fork 6 9 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_2002007000000 : Winning 28 0x602088 0x2002007000000 :=
  nodePacked 27 0 false
    [(0xff74ff5760065f77, .force 23 20 (.force 19 31 (.force 51 35 (.fork 39 15 55)))),
    (0x89008890990000, .force 15 11 (.force 41 60 (.force 12 14 (.force 9 6 (.fork 1 5 61)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1444009_100100400b000,
     True.intro⟩

public theorem win_602088_200200b000000 : Winning 28 0x602088 0x200200b000000 :=
  nodePacked 26 0 false
    [(0xeefdfddff09f5777, .force 41 60 (.fork 11 15 56)),
    (0x1100020000008800, .force 23 20 (.force 16 31 (.force 18 30 (.force 19 17 (.force 55 39 (.force 51 35 (.fork 63 43 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_2002202000002 : Winning 28 0x602088 0x2002202000002 :=
  nodePacked 17 0 false
    [(0xf0000d0000900005, .force 15 11 (.force 12 14 (.force 6 9 (.force 4 5 (.fork 38 54 55))))),
    (0xffdd0ddfd0ddf70, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x200000000000, .force 41 60 (.force 15 11 (.force 12 14 (.force 6 9 (.force 4 5 (.fork 38 54 55))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_622088_2022202000002,
     True.intro⟩

public theorem win_602088_7002002000000 : Winning 28 0x602088 0x7002002000000 :=
  nodePacked 51 0 false
    [(0xff70ff5ff50f5777, .force 15 11 (.force 23 20 (.fork 39 27 55))),
    (0x80008008900800, .force 41 60 (.force 1 61 (.force 5 9 (.force 6 4 (.force 38 54 (.fork 35 19 44))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_206001201_1020040440008,
     True.intro⟩

public theorem win_602088_e002002000000 : Winning 28 0x602088 0xe002002000000 :=
  nodePacked 48 0 false
    [(0xecb0dd9db9994775, .force 18 33 (.force 41 60 (.force 26 30 (.fork 11 15 56)))),
    (0x340200244008802, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x1000020000060000, .force 23 20 (.force 55 39 (.force 38 4 (.force 54 6 (.force 63 43 (.fork 53 52 58))))))]
    [12, 38] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202401201_1002044040008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202401201_1000044048008,
     True.intro⟩

public theorem win_602088_200020000000222 : Winning 28 0x602088 0x200020000000222 :=
  nodePacked 25 0 false
    [(0xfdedfddffd9fdd55, .fork 37 49 52),
    (0x12002000000000, .force 19 28 (.force 15 11 (.force 12 14 (.fork 51 35 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_602088_222002002000000 : Winning 28 0x602088 0x222002002000000 :=
  nodePacked 61 0 false
    [(0xcdddfddffd9fdf75, .fork 41 1 60),
    (0x1000000000000002, .force 29 45 (.force 23 20 (.force 15 11 (.force 12 14 (.fork 63 43 46)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20c028008_9000d00000001,
     True.intro⟩

public theorem win_602088_2022002002000000 : Winning 28 0x602088 0x2022002002000000 :=
  nodePacked 57 0 false
    [(0xdd1dff9ffd9f0007, .force 15 11 (.force 12 14 (.force 6 9 (.force 4 5 (.fork 38 54 55))))),
    (0xc000400000df70, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_603008_800000a008040 : Winning 28 0x603008 0x800000a008040 :=
  nodePacked 39 0 false
    [(0x80044000000191, .force 23 20 (.force 63 43 (.force 29 46 (.force 61 45 (.fork 60 41 62))))),
    (0x7777f33ff00f4e26, .force 23 20 (.force 55 7 (.force 4 38 (.force 0 8 (.fork 63 42 43))))),
    (0x800000000900000, .force 41 60 (.force 1 61 (.force 5 9 (.force 0 2 (.force 37 53 (.force 38 36 (.fork 4 8 55))))))),
    (0x8000080000000000, .force 23 20 (.force 41 60 (.force 55 7 (.force 4 38 (.force 0 8 (.fork 1 2 61))))))]
    [24, 26] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208801_1000044040028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208801_1000004440028,
     True.intro⟩

public theorem win_603008_8008002008040 : Winning 28 0x603008 0x8008002008040 :=
  nodePacked 27 0 false
    [(0xedf7ed3701024db7, .force 60 41 (.force 28 44 (.force 23 20 (.force 31 19 (.force 30 29 (.fork 26 16 18)))))),
    (0x200124054050200, .force 23 20 (.force 19 31 (.force 63 43 (.force 29 46 (.force 42 0 (.force 62 2 (.fork 61 45 60))))))),
    (0x8a0180000, .force 41 60 (.force 1 61 (.force 0 2 (.force 9 5 (.force 63 42 (.force 43 23 (.force 11 59 (.fork 8 4 10)))))))),
    (0x800000, .force 41 60 (.force 1 61 (.force 0 2 (.force 5 9 (.force 4 8 (.force 37 53 (.force 55 38 (.force 52 7 (.force 36 20 (.force 48 24 (.fork 33 18 45))))))))))),
    (0x1000000000000000, .force 23 20 (.force 19 31 (.force 63 43 (.force 0 42 (.force 1 2 (.force 29 46 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_605008_888004000000010 : Winning 28 0x605008 0x888004000000010 :=
  nodePacked 63 0 false
    [(0x7777f7bfff0fafe7, .fork 23 20 43),
    (0x80000900000, .force 42 0 (.force 62 2 (.fork 60 41 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_605008_8088004000000010 : Winning 28 0x605008 0x8088004000000010 :=
  nodePacked 59 0 false
    [(0xe45, .force 23 20 (.force 15 13 (.force 60 41 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 28 29 44))))))),
    (0x7240020000000102, .force 6 9 (.force 10 2 (.force 15 13 (.force 5 0 (.force 7 11 (.fork 37 52 53)))))),
    (0x537fdbfff9fa0a0, .force 6 9 (.force 2 10 (.force 41 60 (.fork 1 0 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609010_1002004010001 : Winning 28 0x609010 0x1002004010001 :=
  nodePacked 32 1 false
    [(0xff0eff9efb9e6506, .force 38 55 (.force 6 54 (.force 3 9 (.fork 7 5 11)))),
    (0xa68, .force 20 23 (.force 36 52 (.force 44 40 (.force 38 55 (.force 25 51 (.fork 28 19 60)))))),
    (0x70000000000080, .force 14 13 (.force 38 55 (.force 25 51 (.force 28 19 (.force 60 44 (.force 30 45 (.fork 29 17 31))))))),
    (0x80004000000000, .force 20 23 (.force 36 52 (.force 44 40 (.force 60 28 (.force 3 41 (.force 6 9 (.fork 7 5 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609010_1002006002000 : Winning 28 0x609010 0x1002006002000 :=
  nodePacked 49 0 false
    [(0xff0cff9ff09f4505, .force 38 55 (.force 6 54 (.force 7 5 (.fork 3 9 11)))),
    (0xf0004000000aea, .force 20 23 (.force 0 8 (.force 60 40 (.force 45 30 (.force 44 28 (.force 47 46 (.fork 63 31 42)))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_204401401_1101020000040008,
     transportedSparse sym120 (by decide +kernel) (by decide +kernel) win_204401401_1011020000040008,
     True.intro⟩

public theorem win_609010_1002007000000 : Winning 28 0x609010 0x1002007000000 :=
  nodePacked 27 0 false
    [(0xff70ff1ff00f0f6f, .force 39 51 (.force 55 38 (.fork 23 7 20))),
    (0x8c00c000004080, .force 23 20 (.force 31 19 (.force 63 47 (.fork 0 8 42)))),
    (0x2000000900000, .force 13 14 (.force 0 8 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1609080_800400e004000,
     True.intro⟩

public theorem win_609010_100200d000000 : Winning 28 0x609010 0x100200d000000 :=
  nodePacked 25 0 false
    [(0xff76ff9ff09f6fef, .fork 38 51 55),
    (0x88004000000000, .force 29 17 (.force 63 46 (.fork 0 8 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_609010_100200e000000 : Winning 28 0x609010 0x100200e000000 :=
  nodePacked 24 0 false
    [(0x1002110190990101, .force 13 14 (.force 38 55 (.force 6 54 (.force 7 5 (.fork 3 9 11))))),
    (0xeffceede60064eee, .force 20 23 (.force 28 16 (.force 60 44 (.fork 0 8 40))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1609010_100200e002000,
     True.intro⟩

public theorem win_609010_1042004000400 : Winning 28 0x609010 0x1042004000400 :=
  nodePacked 58 0 false
    [(0xfb0e7b9efb9f6107, .force 38 55 (.force 6 54 (.force 7 5 (.fork 3 9 11)))),
    (0x70000000000ae8, .force 23 20 (.force 38 55 (.force 25 51 (.force 19 28 (.force 31 27 (.force 29 17 (.fork 63 46 47))))))),
    (0x80004000000000, .force 20 23 (.force 0 8 (.force 60 40 (.force 30 45 (.force 28 44 (.force 25 19 (.fork 29 17 31)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10a208008_8401040000010001,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10a208008_8021040000010001,
     True.intro⟩

public theorem win_609010_1042104000000 : Winning 28 0x609010 0x1042104000000 :=
  nodePacked 47 0 false
    [(0xfb0e7b9efb9e6106, .force 38 55 (.force 6 54 (.force 7 5 (.fork 3 9 11)))),
    (0xf0004000010ae8, .force 0 8 (.force 20 23 (.force 60 40 (.force 44 28 (.fork 45 30 46)))))]
    [0, 10, 58] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_629040_8008044400000001,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_629040_8088040400000001,
     transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_629040_8808040400000001,
     True.intro⟩

public theorem win_609010_1802104000000 : Winning 28 0x609010 0x1802104000000 :=
  nodePacked 42 0 false
    [(0x7ffe7bdefb9f6eee, .fork 0 8 63),
    (0x100, .force 14 13 (.force 2 62 (.force 10 6 (.fork 0 5 63)))),
    (0x8000000000000000, .force 14 13 (.force 2 62 (.force 10 6 (.fork 0 5 8))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004405001_8000840100208000,
     True.intro⟩

public theorem win_609010_1842004000000 : Winning 28 0x609010 0x1842004000000 :=
  nodePacked 32 0 false
    [(0xfb0e7b9efb9f6107, .force 38 55 (.force 6 54 (.force 3 9 (.fork 7 5 11)))),
    (0xf0004000000ae8, .force 0 8 (.force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 29 17 (.fork 30 31 45)))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100609010_1842004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100609010_401842004000000,
     True.intro⟩

public theorem win_609010_b002004000000 : Winning 28 0x609010 0xb002004000000 :=
  nodePacked 50 0 false
    [(0x400040000000501, .force 38 55 (.force 6 54 (.force 7 5 (.fork 3 9 11)))),
    (0xfb30fb9ff99f400e, .force 0 8 (.force 5 10 (.force 6 7 (.fork 38 54 55)))),
    (0x40000000000ae0, .force 0 8 (.force 42 63 (.force 2 62 (.force 34 18 (.fork 38 46 55))))),
    (0x80004002000000, .force 13 14 (.force 0 8 (.force 5 10 (.force 6 7 (.fork 9 1 3)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_204401041_1222040008000,
     True.intro⟩

public theorem win_609010_d002004000000 : Winning 28 0x609010 0xd002004000000 :=
  nodePacked 49 0 false
    [(0x2100ff9ffb9f6507, .force 38 55 (.force 6 54 (.force 7 5 (.fork 3 9 11)))),
    (0xde30000000000888, .force 14 13 (.force 0 8 (.force 10 5 (.force 6 2 (.fork 38 54 55))))),
    (0xc0004000000260, .force 14 13 (.force 0 8 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609010_401002004000400 : Winning 28 0x609010 0x401002004000400 :=
  nodePacked 42 0 false
    [(0x3b5cbb9bb99f0beb, .force 14 13 (.force 38 55 (.force 46 34 (.fork 62 2 30)))),
    (0x40a2404442006004, .force 63 0 (.force 23 20 (.force 3 43 (.force 7 11 (.fork 6 5 9)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004405001_8021040000200020,
     True.intro⟩

public theorem win_609010_401042004000000 : Winning 28 0x609010 0x401042004000000 :=
  nodePacked 10 0 false
    [(0x121, .force 14 13 (.force 6 2 (.fork 38 54 55))),
    (0x7bde7bdefb9f6ace, .fork 0 5 8)]
    [32, 47, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609280_208024802000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609280_208124002000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609280_248024002000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609280_1208024002000000,
     True.intro⟩

public theorem win_609010_421002004000000 : Winning 28 0x609010 0x421002004000000 :=
  nodePacked 63 0 false
    [(0x7b56bb9fd99d6bef, .force 29 46 (.force 25 17 (.fork 38 51 55))),
    (0x88404022020400, .force 42 0 (.force 62 2 (.force 60 61 (.force 23 20 (.fork 3 41 43)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2289008_1007005000000,
     True.intro⟩

public theorem win_609010_8000802180000000 : Winning 28 0x609010 0x8000802180000000 :=
  nodePacked 42 0 false
    [(0x101, .force 62 2 (.force 14 13 (.force 38 55 (.fork 46 30 34)))),
    (0x77767b9e7d9e6eee, .force 8 0 (.force 25 59 (.fork 38 51 55))),
    (0x889004002010000, .force 2 62 (.force 0 8 (.force 10 5 (.fork 14 6 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609010_8000842080000000 : Winning 28 0x609010 0x8000842080000000 :=
  nodePacked 32 0 false
    [(0xcc0004006000fe1, .force 20 23 (.force 36 52 (.force 44 40 (.force 28 60 (.fork 24 16 48))))),
    (0x733f7b9e799f600e, .force 0 8 (.force 5 10 (.force 6 7 (.fork 38 54 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609010_8021002004000000 : Winning 28 0x609010 0x8021002004000000 :=
  nodePacked 58 0 false
    [(0x80200840fab, .force 14 13 (.force 38 55 (.force 54 6 (.force 62 50 (.force 46 30 (.fork 42 2 34)))))),
    (0x7bdef7ddfb1b0004, .force 0 8 (.force 5 10 (.force 6 7 (.force 9 3 (.fork 13 1 14))))),
    (0x6040, .force 20 23 (.force 0 8 (.force 10 5 (.force 60 40 (.force 28 44 (.force 25 19 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
