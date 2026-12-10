module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20940a_4084004220 : Winning 27 0x20940a 0x4084004220 :=
  nodePacked 50 0 false
    [(0x40000000005, .force 7 11 (.force 41 61 (.force 22 60 (.force 37 52 (.force 33 45 (.force 48 18 (.fork 49 17 51))))))),
    (0xffbf1bf7b0f29d0, .force 41 61 (.force 22 60 (.force 23 20 (.force 0 2 (.fork 63 42 43))))),
    (0xc000080000900000, .force 2 0 (.force 18 34 (.force 33 48 (.force 41 61 (.force 60 22 (.fork 45 30 37)))))),
    (0x3000020000400000, .force 0 2 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 49 33 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940a_6004004220 : Winning 27 0x20940a 0x6004004220 :=
  nodePacked 50 0 false
    [(0x40000000005, .force 7 11 (.force 41 61 (.force 60 22 (.force 30 45 (.force 28 44 (.force 29 31 (.force 17 25 (.force 49 33 (.force 51 48 (.force 19 35 (.force 16 18 (.force 24 20 (.force 39 27 (.force 23 55 (.fork 63 43 46))))))))))))))),
    (0xffbf10ffb0f29d0, .force 41 61 (.force 22 60 (.force 23 20 (.force 0 2 (.fork 63 42 43))))),
    (0x70000a0000d00000, .force 0 2 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.fork 49 33 48))))))),
    (0x8000000000000000, .force 2 0 (.force 18 34 (.force 7 11 (.force 48 33 (.force 51 49 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 41 60 61)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_224681000_1101000090040008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_224681000_1011000090040008,
     True.intro⟩

public theorem win_20940a_20084000221 : Winning 27 0x20940a 0x20084000221 :=
  nodePacked 25 2 false
    [(0xfefddddd09dd01d4, .force 17 29 (.force 49 33 (.fork 13 14 37))),
    (0x102202250006000, .force 11 7 (.force 29 17 (.force 63 46 (.force 43 23 (.force 27 59 (.fork 51 38 39)))))),
    (0x20020000, .force 11 7 (.force 51 38 (.force 27 39 (.force 43 59 (.force 23 63 (.force 22 20 (.fork 19 28 35)))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609281_2012002068,
     True.intro⟩

public theorem win_20940a_20084000224 : Winning 27 0x20940a 0x20084000224 :=
  nodePacked 25 0 false
    [(0xfefddddd09dd01d1, .force 17 29 (.force 49 33 (.fork 13 14 37))),
    (0x2202250006000, .force 38 51 (.force 4 55 (.force 0 8 (.force 29 17 (.fork 63 42 46))))),
    (0x100000020020000, .force 11 7 (.force 51 38 (.force 27 39 (.force 59 43 (.force 42 8 (.fork 63 0 55))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609281_2012002860,
     True.intro⟩

public theorem win_20940a_4000084004220 : Winning 27 0x20940a 0x4000084004220 :=
  nodePacked 38 0 false
    [(0x80000000000115, .force 41 61 (.force 44 35 (.fork 60 22 28))),
    (0xff7bffbf7bdf28c0, .force 4 55 (.fork 0 2 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940a_4002004004220 : Winning 27 0x20940a 0x4002004004220 :=
  nodePacked 38 0 false
    [(0x80000000000115, .force 41 61 (.force 35 44 (.fork 51 19 25))),
    (0xff7bff9ffbdf28c0, .force 4 55 (.fork 0 2 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940a_421002000000220 : Winning 27 0x20940a 0x421002000000220 :=
  nodePacked 63 0 false
    [(0x40000000005, .force 23 43 (.force 22 20 (.fork 41 60 61))),
    (0x7bdefbdfffdf69d0, .fork 0 2 42)]
    [] (by decide +kernel)
    True.intro

public theorem win_20940a_2000000084000221 : Winning 27 0x20940a 0x2000000084000221 :=
  nodePacked 38 2 false
    [(0xdff5ff9959dd09d4, .force 13 14 (.force 25 51 (.force 49 37 (.fork 17 29 33)))),
    (0x2002620026000, .force 7 11 (.force 55 4 (.force 39 23 (.fork 51 25 27)))),
    (0x8000002000000, .force 14 13 (.force 7 11 (.force 6 2 (.force 22 54 (.force 55 4 (.fork 23 20 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940a_2000000084000224 : Winning 27 0x20940a 0x2000000084000224 :=
  nodePacked 25 0 false
    [(0xdffddfdd09dd09d1, .force 17 29 (.force 49 33 (.fork 13 14 37))),
    (0x2202250006000, .force 29 17 (.force 38 51 (.force 4 55 (.force 63 46 (.fork 0 8 42))))),
    (0x20020000, .force 13 14 (.force 7 11 (.force 37 49 (.force 38 51 (.force 39 36 (.fork 55 4 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940a_80000020000002a4 : Winning 27 0x20940a 0x80000020000002a4 :=
  nodePacked 4 0 false
    [(0x767ed17ef1f6941, .force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28)))),
    (0x88008000800000, .force 0 8 (.force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x2000120810000000, .force 0 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 42 58 (.force 34 46 (.fork 51 17 25))))))),
    (0x4000000000, .force 0 8 (.force 13 14 (.force 61 41 (.force 45 29 (.force 60 30 (.force 20 40 (.force 22 23 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))))),
    (0x5800000000000000, .force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20941a_80000020004002a4,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20941a_8002002000002160,
     True.intro⟩

public theorem win_20940a_8000022000000224 : Winning 27 0x20940a 0x8000022000000224 :=
  nodePacked 25 0 false
    [(0x2001520020001, .force 7 11 (.force 51 38 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 19 28 35)))))),
    (0x7ff5dd00ddd569d0, .force 17 29 (.force 33 49 (.force 51 38 (.force 35 19 (.fork 34 0 32))))),
    (0x800080000, .force 13 14 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))))),
    (0xc000000000, .force 11 7 (.force 17 29 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 27 24 (.force 59 43 (.fork 42 8 58))))))))),
    (0x8000000000000, .force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 26 27 (.force 42 58 (.force 16 31 (.force 0 32 (.fork 8 4 59)))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609281_100000e000000860,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609281_1000007000000860,
     True.intro⟩

public theorem win_20940a_8021002000000220 : Winning 27 0x20940a 0x8021002000000220 :=
  nodePacked 58 0 false
    [(0x6045, .force 26 42 (.force 41 61 (.fork 11 7 56))),
    (0x7bdcffdffddf0990, .force 14 13 (.fork 2 0 6)),
    (0x2000002000000, .force 2 0 (.fork 14 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940a_8420002000000220 : Winning 27 0x20940a 0x8420002000000220 :=
  nodePacked 48 0 false
    [(0x6045, .force 24 36 (.force 61 41 (.force 33 18 (.force 17 49 (.force 25 29 (.force 27 26 (.fork 51 38 39))))))),
    (0x7bdeffdfffdf0990, .force 2 0 (.fork 14 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_20940a_9000002000000224 : Winning 27 0x20940a 0x9000002000000224 :=
  nodePacked 51 0 false
    [(0xff5ed97ed9749d1, .force 35 19 (.force 38 25 (.fork 41 44 61))),
    (0x2120810402000, .force 7 11 (.force 39 27 (.force 55 23 (.fork 38 4 25)))),
    (0x4000000000080000, .force 61 41 (.force 25 38 (.force 29 17 (.fork 13 14 45)))),
    (0x2000000, .force 19 35 (.force 7 11 (.force 39 27 (.force 55 23 (.force 4 38 (.force 0 8 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))),
    (0x4000000000, .force 19 35 (.force 7 11 (.force 13 14 (.force 39 27 (.force 23 55 (.force 22 20 (.force 25 28 (.force 29 17 (.fork 61 41 45)))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2016a00008_80e0080180000,
     True.intro⟩

public theorem win_20940a_a000002000000224 : Winning 27 0x20940a 0xa000002000000224 :=
  nodePacked 22 0 false
    [(0x4dffcd950d9069d1, .force 60 41 (.force 28 44 (.force 25 19 (.force 29 17 (.fork 30 31 45))))),
    (0x2003202e0070000, .force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 19 35 (.fork 25 28 38)))))),
    (0x810080000, .force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 38 25 (.force 54 6 (.fork 60 41 57))))))),
    (0x4002000000, .force 7 11 (.force 13 14 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.force 60 41 (.force 57 54 (.force 45 30 (.force 44 28 (.fork 47 43 46)))))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_609205_d000004000000442,
     True.intro⟩

public theorem win_20940a_c000002000000224 : Winning 27 0x20940a 0xc000002000000224 :=
  nodePacked 22 0 false
    [(0xffffddfff9f69d1, .fork 41 60 61),
    (0x20000000000, .force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 19 35 (.fork 25 28 38)))))),
    (0x1000000000000000, .force 61 41 (.force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 19 35 (.fork 25 28 38))))))),
    (0x2000000000000000, .force 60 41 (.force 28 44 (.force 25 19 (.force 29 17 (.fork 30 31 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209488_20002800000860 : Winning 27 0x209488 0x20002800000860 :=
  nodePacked 63 0 false
    [(0x400840084010001, .force 23 43 (.force 39 55 (.force 29 46 (.force 25 17 (.fork 51 27 38))))),
    (0x7bdf7bd77bde6316, .force 42 0 (.force 26 58 (.fork 31 16 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_209488_20102000000860 : Winning 27 0x209488 0x20102000000860 :=
  nodePacked 63 0 false
    [(0x7707675f77576317, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))),
    (0x8d8888088880000, .force 14 13 (.force 42 0 (.force 26 58 (.force 46 29 (.fork 38 34 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2094c0_10003000400030 : Winning 27 0x2094c0 0x10003000400030 :=
  nodePacked 20 0 false
    [(0xffefff0fff8f6107, .fork 3 9 11),
    (0xa08, .fork 14 2 13)]
    [38, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22a608_2022202000022,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22a608_2202202000022,
     True.intro⟩

public theorem win_2094c0_10003000500020 : Winning 27 0x2094c0 0x10003000500020 :=
  nodePacked 4 0 false
    [(0xffefff0fff8f6107, .fork 3 9 11),
    (0x8000000a08, .force 38 55 (.fork 14 2 13))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2094d0_10007000500020,
     True.intro⟩

public theorem win_2094c0_10007000400020 : Winning 27 0x2094c0 0x10007000400020 :=
  nodePacked 39 0 false
    [(0xffefff0fff8f6107, .fork 3 9 11),
    (0xa08, .fork 14 2 13)]
    [4, 20] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200806a_2000222000202200,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20200806a_2000222020200200,
     True.intro⟩

public theorem win_2094c0_1000b000400020 : Winning 27 0x2094c0 0x1000b000400020 :=
  nodePacked 38 0 false
    [(0xffefff0fff8f0b0b, .fork 14 2 13),
    (0x106004, .force 4 55 (.fork 3 9 11))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym42 (by decide +kernel) (by decide +kernel) win_2042a0009_12d50000,
     True.intro⟩

public theorem win_211049_8000004080008210 : Winning 27 0x211049 0x8000004080008210 :=
  nodePacked 47 1 false
    [(0x6, .force 48 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))),
    (0xfff68bf6e8e6da0, .force 1 2 (.force 41 61 (.force 60 22 (.force 28 44 (.fork 20 24 40))))),
    (0x7000170011500000, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_211089_1001011100010 : Winning 27 0x211089 0x1001011100010 :=
  nodePacked 52 1 false
    [(0x3000022000400006, .force 15 11 (.force 63 42 (.fork 31 26 47))),
    (0xcfeefdcfee8eef60, .force 1 2 (.force 41 61 (.fork 22 37 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220829_8100020024001000 : Winning 27 0x220829 0x8100020024001000 :=
  nodePacked 46 1 false
    [(0x7effbdffdbdd6356, .fork 15 7 10),
    (0x8480, .force 1 2 (.force 13 9 (.force 49 33 (.fork 37 25 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22100b_8088004000000014 : Winning 27 0x22100b 0x8088004000000014 :=
  nodePacked 59 5 false
    [(0x2400000000046e0, .force 25 29 (.force 42 8 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x5537fdbfdd9da900, .force 25 29 (.force 9 6 (.fork 41 57 61))),
    (0x2000020022400000, .force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 15 37 (.force 13 14 (.fork 5 9 10)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221109_8040002004012 : Winning 27 0x221109 0x8040002004012 :=
  nodePacked 48 2 false
    [(0xfff6fbfcfdd0aee4, .force 18 33 (.fork 16 19 32)),
    (0x100010000, .force 24 36 (.force 9 6 (.force 10 11 (.force 5 15 (.force 37 53 (.force 40 56 (.force 33 18 (.force 41 45 (.fork 60 20 22))))))))),
    (0x2000c0000, .force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222409_2022202000002 : Winning 27 0x222409 0x2022202000002 :=
  nodePacked 45 2 false
    [(0xfdfdddddfddd0004, .force 15 5 (.force 12 14 (.force 8 4 (.fork 9 6 11)))),
    (0x59d0, .force 15 5 (.force 60 30 (.force 61 29 (.fork 63 42 62)))),
    (0x8020, .force 29 61 (.force 63 42 (.force 12 46 (.force 8 4 (.fork 9 6 11)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_222009042_2000222000202020,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_222009042_2020222000202000,
     True.intro⟩

public theorem win_222409_2042002000102 : Winning 27 0x222409 0x2042002000102 :=
  nodePacked 59 2 false
    [(0xf7f5330af5dd5254, .force 15 5 (.force 51 34 (.force 27 39 (.fork 11 7 43)))),
    (0x8020, .force 51 34 (.force 19 35 (.force 63 55 (.force 23 43 (.force 31 27 (.fork 16 18 26)))))),
    (0x89008000880, .force 15 5 (.force 51 34 (.force 19 35 (.force 16 18 (.force 63 55 (.fork 31 26 47)))))),
    (0x8404400000000, .force 15 5 (.force 11 7 (.force 43 27 (.force 23 63 (.force 22 20 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 16 19 31)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206818800_8401080008040008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206818800_8021080008040008,
     True.intro⟩

public theorem win_222409_2042002008002 : Winning 27 0x222409 0x2042002008002 :=
  nodePacked 26 2 false
    [(0x77f57bd279d05af4, .force 16 31 (.force 19 18 (.fork 51 34 35))),
    (0x40000, .force 31 16 (.force 51 34 (.force 19 35 (.force 23 27 (.force 22 20 (.force 41 60 (.force 11 56 (.force 8 9 (.force 4 12 (.force 63 43 (.fork 55 38 59))))))))))),
    (0x8000000080000000, .force 51 34 (.force 19 35 (.force 18 16 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000c00000000, .force 16 31 (.force 18 19 (.fork 48 32 33)))]
    [8, 16, 19, 32, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2444209_4024004001804,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2444209_4024004081004,
     moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_3481841_100024014010108),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2444209_4024804001004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2444209_4124004001004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2444209_104024004001004,
     True.intro⟩

public theorem win_222409_2042102000002 : Winning 27 0x222409 0x2042102000002 :=
  nodePacked 47 2 false
    [(0xf7fd7bdefddd0004, .force 15 5 (.force 12 14 (.force 9 6 (.fork 11 7 8)))),
    (0x5ad0, .force 51 34 (.force 35 19 (.force 15 5 (.fork 39 27 43)))),
    (0x8020, .force 51 34 (.force 35 19 (.force 43 39 (.force 23 63 (.force 22 20 (.force 41 60 (.force 38 44 (.force 6 54 (.force 12 9 (.fork 4 8 55))))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10c008128_800842002002800,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10c008128_802842002000800,
     True.intro⟩

public theorem win_222409_2202202000002 : Winning 27 0x222409 0x2202202000002 :=
  nodePacked 41 2 false
    [(0x6ffdd0ddfd8ddbf4, .force 42 63 (.force 40 43 (.fork 60 20 22))),
    (0x90000d0000500000, .force 15 5 (.force 12 14 (.force 8 4 (.fork 9 6 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222409_2842002000002 : Winning 27 0x222409 0x2842002000002 :=
  nodePacked 32 2 false
    [(0xf7f47bd0fdd8daf4, .force 48 16 (.force 33 18 (.fork 34 35 51))),
    (0x9000e00050000, .force 15 5 (.force 12 14 (.force 8 4 (.fork 9 6 11))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100222409_2842002000102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100222409_802842002000002,
     True.intro⟩

public theorem win_222409_802042002000002 : Winning 27 0x222409 0x802042002000002 :=
  nodePacked 8 2 false
    [(0xf7fd7bdefdddc0a4, .force 12 4 (.fork 9 6 11)),
    (0x1a50, .force 51 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 15 5 (.fork 27 23 39))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222509_802042102000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222509_802842002000002,
     True.intro⟩

public theorem win_223009_b000200040002 : Winning 27 0x223009 0xb000200040002 :=
  nodePacked 50 2 false
    [(0x7ff0bbfdddd9cff4, .force 29 25 (.fork 63 42 46)),
    (0x8000440022000000, .force 14 15 (.force 4 8 (.fork 38 26 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_223028_8000402008201 : Winning 27 0x223028 0x8000402008201 :=
  nodePacked 41 1 false
    [(0x2000000020000002, .force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xdfd7dd59d5dd4dd4, .force 37 53 (.force 61 1 (.fork 45 29 33))),
    (0x20002200000000, .force 60 22 (.force 61 1 (.force 29 45 (.fork 63 46 62)))),
    (0x200000000000, .force 1 61 (.force 33 49 (.force 53 37 (.force 48 18 (.force 63 58 (.force 23 43 (.fork 22 20 60)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000405038_4004084208080,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000405038_4004004218080,
     True.intro⟩

public theorem win_223028_800040a008001 : Winning 27 0x223028 0x800040a008001 :=
  nodePacked 39 1 false
    [(0x242, .force 37 53 (.force 38 36 (.force 55 4 (.force 23 7 (.force 63 43 (.force 29 46 (.force 45 61 (.force 41 33 (.fork 22 20 60))))))))),
    (0xfff7ff7bf0dd4d94, .fork 9 1 6)]
    [24, 26] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_203008a01_1001044041008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_203008a01_1001004441008,
     True.intro⟩

public theorem win_223028_8008402008001 : Winning 27 0x223028 0x8008402008001 :=
  nodePacked 27 1 false
    [(0x2, .force 6 9 (.force 7 4 (.force 37 53 (.force 22 52 (.force 41 60 (.force 45 33 (.force 29 61 (.force 63 46 (.fork 23 20 43))))))))),
    (0xfff7ff7bf5dd4d94, .fork 9 1 6),
    (0x40, .force 37 53 (.force 1 9 (.force 41 61 (.fork 33 45 49))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_144c041_1001204001408,
     True.intro⟩

public theorem win_224007_4000440440000008 : Winning 27 0x224007 0x4000440440000008 :=
  nodePacked 38 4 false
    [(0x80000000001110, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0xbf77bbbb9dddaee0, .force 4 55 (.force 12 8 (.fork 25 29 51))),
    (0x8000022000000, .force 4 55 (.force 10 6 (.force 15 5 (.fork 12 8 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228209_2022200000042 : Winning 27 0x228209 0x2022200000042 :=
  nodePacked 45 2 false
    [(0xfffdddddfddd5004, .force 10 5 (.fork 11 7 8)),
    (0xdb0, .force 63 42 (.force 47 31 (.force 46 44 (.fork 29 12 25)))),
    (0x2000, .force 25 29 (.force 10 5 (.fork 11 7 8)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_222009028_2000222000202400,
     True.intro⟩

public theorem win_228209_2220200000042 : Winning 27 0x228209 0x2220200000042 :=
  nodePacked 37 2 false
    [(0xffddddddffdd7994, .fork 5 10 53),
    (0x20000000000420, .force 42 63 (.force 32 47 (.fork 48 16 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_228209_8000020020001082 : Winning 27 0x228209 0x8000020020001082 :=
  nodePacked 46 2 false
    [(0x7adeb9dcdbd06154, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.fork 16 19 32))))),
    (0x521042000000c20, .force 51 34 (.force 27 39 (.force 19 35 (.force 16 18 (.fork 31 23 26))))),
    (0x4010000, .force 5 10 (.force 37 53 (.force 51 34 (.force 39 27 (.force 36 38 (.force 35 19 (.force 47 43 (.force 44 45 (.fork 32 40 42))))))))),
    (0x2000c0000, .force 5 10 (.force 37 53 (.force 34 51 (.force 48 26 (.force 32 16 (.fork 42 38 47)))))),
    (0x100000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.force 19 16 (.fork 51 34 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228608_2002202000022 : Winning 27 0x228608 0x2002202000022 :=
  nodePacked 13 0 false
    [(0xfffdddddfddd0995, .fork 12 6 14),
    (0x5040, .fork 11 7 8)]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22a608_2022202000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22a608_2202202000022,
     True.intro⟩

public theorem win_228608_2022200000022 : Winning 27 0x228608 0x2022200000022 :=
  nodePacked 45 0 false
    [(0xfffdddddfddd5055, .fork 11 7 8),
    (0x980, .force 29 25 (.force 13 61 (.fork 12 6 14))),
    (0x2000, .force 25 29 (.fork 11 7 8))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_205820009_12750000,
     True.intro⟩

public theorem win_228608_2202200000022 : Winning 27 0x228608 0x2202200000022 :=
  nodePacked 41 0 false
    [(0xfdfddddddddd79d5, .fork 25 29 57),
    (0x200000020000000, .fork 11 7 8)]
    [25] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_205220009_12d50000,
     True.intro⟩

public theorem win_229009_8007002000002 : Winning 27 0x229009 0x8007002000002 :=
  nodePacked 39 2 false
    [(0x7f75f30ffd5d4774, .force 7 11 (.force 23 55 (.fork 63 42 43))),
    (0x80000000000880, .force 63 42 (.force 47 31 (.fork 43 23 35))),
    (0x80020c0000800000, .force 13 14 (.force 7 11 (.force 6 9 (.fork 5 4 10))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_203009009_1222004000900,
     True.intro⟩

public theorem win_229009_800d002000002 : Winning 27 0x229009 0x800d002000002 :=
  nodePacked 37 2 false
    [(0xffd7ff0ffddd6bd4, .fork 5 10 53),
    (0x20000000000420, .force 26 48 (.force 31 16 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_229028_888000400000041 : Winning 27 0x229028 0x888000400000041 :=
  nodePacked 63 1 false
    [(0x7777bffbdddd6f96, .fork 29 25 46),
    (0x400022000000, .force 31 47 (.force 26 16 (.fork 37 48 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_229028_1008000400100041 : Winning 27 0x229028 0x1008000400100041 :=
  nodePacked 40 1 false
    [(0x2000220022006606, .force 7 11 (.force 37 53 (.force 26 48 (.force 16 31 (.force 18 19 (.fork 22 30 52)))))),
    (0xcdb7dcfbddcd0990, .force 13 14 (.force 1 9 (.force 29 25 (.fork 61 41 45))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200c09041_8401080000040408,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200c09041_8021080000040408,
     True.intro⟩

public theorem win_229028_1008000400100201 : Winning 27 0x229028 0x1008000400100201 :=
  nodePacked 40 1 false
    [(0xed95fedbddcd0dd6, .force 13 14 (.force 25 29 (.fork 37 49 53))),
    (0x22006000, .force 37 53 (.force 48 26 (.force 33 18 (.force 1 49 (.fork 41 45 61))))),
    (0x22002000000000, .force 7 11 (.force 4 6 (.force 29 25 (.force 63 46 (.force 23 43 (.fork 55 38 39))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200c09041_8401080000040028,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_200c09041_8021080000040028,
     True.intro⟩

public theorem win_229028_1008010400000041 : Winning 27 0x229028 0x1008010400000041 :=
  nodePacked 20 1 false
    [(0xed87fedbff0d6716, .force 7 11 (.force 22 23 (.fork 37 52 53))),
    (0x30002000c00880, .force 13 14 (.force 1 9 (.force 29 25 (.fork 61 41 45))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_329028_1048010400000041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_329028_1048010400000201,
     True.intro⟩

public theorem win_229028_1008010400000201 : Winning 27 0x229028 0x1008010400000201 :=
  nodePacked 20 1 false
    [(0xed95fedbddcd0dd6, .force 13 14 (.force 25 29 (.fork 37 49 53))),
    (0x22002022006000, .force 7 11 (.force 4 6 (.force 23 22 (.fork 55 38 39))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_329028_1048010400000201,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_329028_1048010400000041,
     True.intro⟩

public theorem win_229028_1048000400000041 : Winning 27 0x229028 0x1048000400000041 :=
  nodePacked 57 1 false
    [(0x20022006202, .force 7 11 (.force 37 53 (.force 26 48 (.force 16 31 (.force 18 19 (.fork 22 30 52)))))),
    (0xedb7fcbbdd8d0d94, .force 25 29 (.force 9 41 (.fork 13 1 14)))]
    [20, 22, 38, 40] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10628000c_4000842080400080,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10628000c_4000842080408000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10628000c_c000842080400000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10628000c_4010842080400000,
     True.intro⟩

public theorem win_229028_1048000400000201 : Winning 27 0x229028 0x1048000400000201 :=
  nodePacked 57 1 false
    [(0xed95fedbddcd0dd6, .force 25 29 (.force 13 14 (.fork 37 49 53))),
    (0x22006000, .force 37 53 (.force 48 26 (.force 33 18 (.force 1 49 (.fork 41 45 61))))),
    (0x22002000000000, .force 29 25 (.force 7 11 (.force 4 6 (.force 63 46 (.force 23 43 (.fork 55 38 39))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10628000c_4000842000410080,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10628000c_4010842000410000,
     True.intro⟩

public theorem win_229028_1208000400000041 : Winning 27 0x229028 0x1208000400000041 :=
  nodePacked 54 1 false
    [(0xcd95fedbddcd0f96, .force 25 29 (.force 37 53 (.fork 13 14 49))),
    (0x22006000, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 49 61))))),
    (0x2022002000000000, .force 7 11 (.force 29 25 (.force 63 46 (.force 23 43 (.force 31 47 (.force 16 26 (.fork 19 18 27)))))))]
    [20, 40] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_106280088_10842000410004,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_106280088_4010842000410000,
     True.intro⟩

public theorem win_229028_1208000400000201 : Winning 27 0x229028 0x1208000400000201 :=
  nodePacked 54 1 false
    [(0xed95fedbddcd0dd6, .force 25 29 (.force 13 14 (.fork 37 49 53))),
    (0x2000020006000, .force 53 37 (.force 7 11 (.force 4 6 (.fork 55 38 52)))),
    (0x20002000000000, .force 7 11 (.force 6 4 (.force 14 13 (.force 38 22 (.force 26 50 (.force 31 16 (.force 63 47 (.fork 29 25 46))))))))]
    [20, 25, 40] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_106280088_10842080400004,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_106280088_10842080408000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_106280088_4010842080400000,
     True.intro⟩

public theorem win_229028_8008044400000001 : Winning 27 0x229028 0x8008044400000001 :=
  nodePacked 46 1 false
    [(0x7777bbbbffdd6506, .force 7 11 (.fork 6 4 9)),
    (0xad0, .force 13 14 (.force 25 29 (.fork 37 49 53)))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_244001409_1101222000008000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_244001409_1011222000008000,
     True.intro⟩

public theorem win_229028_8008440400000001 : Winning 27 0x229028 0x8008440400000001 :=
  nodePacked 38 1 false
    [(0x6252, .force 37 53 (.force 36 39 (.fork 48 24 26))),
    (0x7f77bbbbffdd0d84, .force 55 4 (.force 9 6 (.fork 13 1 14)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000449041_1011220200000008,
     True.intro⟩

public theorem win_229028_8088000400000041 : Winning 27 0x229028 0x8088000400000041 :=
  nodePacked 59 1 false
    [(0x2000220022006606, .force 37 53 (.force 48 26 (.force 24 36 (.force 18 33 (.force 16 19 (.force 20 28 (.force 22 23 (.fork 7 11 52)))))))),
    (0x5777ddfbdddd0990, .force 29 25 (.force 13 14 (.force 61 45 (.fork 1 9 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229028_8088040400000001 : Winning 27 0x229028 0x8088040400000001 :=
  nodePacked 59 1 false
    [(0x7777bbbbffdd6506, .force 6 9 (.fork 7 4 11)),
    (0xad0, .force 25 29 (.force 13 14 (.fork 37 49 53)))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_282608800_1101222004000000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_282608800_111222004000000,
     True.intro⟩

public theorem win_229028_8808000400000041 : Winning 27 0x229028 0x8808000400000041 :=
  nodePacked 55 1 false
    [(0x7757f70bf75d6706, .force 7 11 (.force 38 4 (.force 39 23 (.fork 37 36 53)))),
    (0x2008f008800890, .force 29 25 (.force 13 14 (.force 61 45 (.fork 1 9 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229028_8808040400000001 : Winning 27 0x229028 0x8808040400000001 :=
  nodePacked 55 1 false
    [(0x6352, .force 25 29 (.force 7 11 (.force 23 39 (.force 22 20 (.fork 37 52 53))))),
    (0x7777fbbbfddd0c84, .force 38 4 (.force 13 14 (.fork 9 1 6)))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280088_1010222000408000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_206280088_1011222000400000,
     True.intro⟩

public theorem win_229081_2278 : Winning 27 0x229081 0x2278 :=
  nodePacked 1 2 false
    [(0x7fffbbffdddd4d04, .force 63 42 (.fork 29 25 46)),
    (0x8000440022000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 26 37 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229408_8008044400000001 : Winning 27 0x229408 0x8008044400000001 :=
  nodePacked 46 1 false
    [(0x7777bbbbffdd6036, .force 11 7 (.fork 9 6 8)),
    (0xbc0, .force 14 13 (.force 30 62 (.force 60 45 (.force 28 44 (.fork 29 25 31)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_244001029_1101222000008000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_244001029_1011222000008000,
     True.intro⟩

end TicTacToe.Qubic
