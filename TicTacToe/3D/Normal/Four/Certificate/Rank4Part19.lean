module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_28009_80000210004 : Winning 29 0x28009 0x80000210004 :=
  nodePacked 26 1 false
    [(0x202e000400040022, .force 11 7 (.force 37 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0xdfd0f5d9fbd87fd0, .force 48 37 (.force 33 18 (.force 49 1 (.fork 51 34 50)))),
    (0x1022200000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 51 34 (.force 27 39 (.force 25 24 (.fork 12 9 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_e0000010000 : Winning 29 0x28009 0xe0000010000 :=
  nodePacked 40 1 false
    [(0x2, .force 7 11 (.force 5 10 (.force 6 4 (.force 51 34 (.force 35 19 (.force 60 20 (.force 54 57 (.force 38 22 (.fork 12 9 25))))))))),
    (0x4, .force 11 7 (.force 10 5 (.force 8 9 (.force 24 56 (.force 20 60 (.force 51 34 (.force 27 39 (.force 25 26 (.fork 12 4 38))))))))),
    (0x800000002005ff0, .force 2 1 (.force 34 51 (.force 18 50 (.force 60 20 (.force 30 45 (.force 26 22 (.fork 48 33 37))))))),
    (0xf7fff0fffdfc2000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_e0000040000 : Winning 29 0x28009 0xe0000040000 :=
  nodePacked 40 1 false
    [(0x2002, .force 51 34 (.force 60 20 (.force 7 11 (.force 5 10 (.force 6 4 (.force 54 57 (.force 38 22 (.fork 12 9 25)))))))),
    (0x4004, .force 11 7 (.force 10 5 (.force 8 9 (.force 24 56 (.force 20 60 (.force 16 28 (.force 48 32 (.fork 12 4 36)))))))),
    (0xdffff0ffffd90010, .force 2 1 (.force 11 7 (.force 10 5 (.force 6 14 (.fork 9 8 12))))),
    (0xee0, .force 1 2 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 60 20 (.force 56 52 (.force 24 8 (.fork 36 12 44))))))))),
    (0x2000000000200100, .force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))),
    (0x1000, .force 1 2 (.force 11 7 (.force 10 5 (.force 8 9 (.force 49 33 (.force 56 24 (.force 60 20 (.force 48 52 (.fork 51 34 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_200004210000 : Winning 29 0x28009 0x200004210000 :=
  nodePacked 31 1 false
    [(0xfff7df7373547ff6, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x8008c08880000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_200080210000 : Winning 29 0x28009 0x200080210000 :=
  nodePacked 26 1 false
    [(0x3002200040006, .force 51 34 (.force 39 27 (.force 7 11 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0xfffcdfdd7bd87ff0, .force 1 2 (.force 33 49 (.fork 48 18 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_800004210000 : Winning 29 0x28009 0x800004210000 :=
  nodePacked 31 1 false
    [(0xfff7777373547ff6, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x8088c08880000, .force 7 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_800080210000 : Winning 29 0x28009 0x800080210000 :=
  nodePacked 26 1 false
    [(0x3002200040006, .force 7 11 (.force 5 10 (.force 6 4 (.force 51 34 (.force 27 39 (.force 25 24 (.fork 12 9 38))))))),
    (0xfffc7fdd7bd87ff0, .force 1 2 (.force 33 49 (.fork 48 18 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1000000700000 : Winning 29 0x28009 0x1000000700000 :=
  nodePacked 23 1 false
    [(0xfff6ff7377057ff6, .force 51 34 (.force 27 39 (.fork 19 31 35))),
    (0x8008c88080000, .force 2 1 (.force 11 7 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1000000e00000 : Winning 29 0x28009 0x1000000e00000 :=
  nodePacked 20 1 false
    [(0xef2, .force 51 34 (.force 19 35 (.force 16 18 (.force 28 24 (.force 60 40 (.force 30 45 (.force 29 31 (.force 12 44 (.force 14 13 (.fork 46 62 63)))))))))),
    (0x2004, .force 10 5 (.force 11 7 (.force 9 8 (.force 51 34 (.force 19 35 (.force 60 40 (.force 57 54 (.force 25 41 (.fork 12 6 38))))))))),
    (0xbffefbffff0d0100, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x4000040000005000, .force 51 34 (.force 19 35 (.force 16 18 (.force 24 28 (.force 10 5 (.force 11 7 (.force 8 9 (.fork 40 56 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1000004210000 : Winning 29 0x28009 0x1000004210000 :=
  nodePacked 31 1 false
    [(0xfff6ff7373547ff6, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x8008c08880000, .force 7 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1000080200800 : Winning 29 0x28009 0x1000080200800 :=
  nodePacked 26 1 false
    [(0xfff67770009077f6, .force 51 34 (.force 19 35 (.force 27 39 (.force 18 16 (.force 22 30 (.fork 25 24 28)))))),
    (0x888b794d0000, .force 2 1 (.force 10 5 (.force 14 6 (.force 38 50 (.force 51 34 (.fork 12 13 25)))))),
    (0x8000402000000, .force 10 5 (.force 42 58 (.force 2 1 (.force 22 62 (.force 30 18 (.fork 60 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1000080210000 : Winning 29 0x28009 0x1000080210000 :=
  nodePacked 26 1 false
    [(0x6666, .force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))),
    (0x1890, .force 2 1 (.force 10 5 (.force 34 51 (.force 50 18 (.fork 14 6 38))))),
    (0xfffeffff7bdc0100, .force 7 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1000084200000 : Winning 29 0x28009 0x1000084200000 :=
  nodePacked 16 1 false
    [(0xfff6fff37bd07ff6, .force 51 34 (.fork 19 18 35)),
    (0x8000c000c0000, .force 2 1 (.force 10 5 (.force 11 7 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1002080000080 : Winning 29 0x28009 0x1002080000080 :=
  nodePacked 22 1 false
    [(0xe1100c0000900006, .force 51 34 (.force 19 35 (.force 18 16 (.force 60 41 (.fork 30 26 45))))),
    (0xeeef1df7f0d7f70, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))),
    (0x1000020000200000, .force 1 2 (.force 5 10 (.force 9 13 (.force 51 34 (.force 19 35 (.force 25 28 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1004000004080 : Winning 29 0x28009 0x1004000004080 :=
  nodePacked 26 1 false
    [(0xff76bb0340442f76, .force 51 34 (.force 27 39 (.force 25 24 (.force 21 29 (.force 31 16 (.fork 19 23 35)))))),
    (0x8840bcbbb91000, .force 2 1 (.force 10 5 (.force 42 58 (.force 22 62 (.force 30 18 (.fork 60 41 45))))))]
    [42] (by decide +kernel)
    ⟨moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002601080_1011004001020000),
     True.intro⟩

public theorem win_28009_1004000200010 : Winning 29 0x28009 0x1004000200010 :=
  nodePacked 55 1 false
    [(0x7776333377557fe6, .force 51 34 (.force 63 59 (.force 31 47 (.force 23 43 (.fork 27 19 39))))),
    (0x8808cc8c88880000, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1004004004000 : Winning 29 0x28009 0x1004004004000 :=
  nodePacked 50 1 false
    [(0x6, .force 7 11 (.force 51 34 (.force 39 27 (.force 35 19 (.force 43 47 (.fork 23 55 63)))))),
    (0xfff2ffbbfbf93ff0, .force 2 1 (.fork 34 18 51)),
    (0x8000400040000, .force 7 11 (.force 5 10 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1006000000080 : Winning 29 0x28009 0x1006000000080 :=
  nodePacked 22 1 false
    [(0xf110090000a00006, .force 5 10 (.force 51 34 (.force 19 35 (.force 18 16 (.force 26 30 (.force 25 28 (.fork 27 24 39))))))),
    (0xeeef00fff1d7f70, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x20000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 23 20 (.force 51 34 (.force 25 29 (.fork 19 28 35))))))),
    (0x40000000000, .force 5 10 (.force 34 51 (.force 1 2 (.force 9 13 (.force 41 60 (.force 21 61 (.fork 25 29 57)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241009_800e000000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241009_8007000000010,
     True.intro⟩

public theorem win_28009_1007000000000 : Winning 29 0x28009 0x1007000000000 :=
  nodePacked 39 1 false
    [(0xfff6ff0bf6fd6ff6, .fork 51 27 34),
    (0x8000408000000, .force 1 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_201001009_800000e008000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_201001009_800800e000000,
     True.intro⟩

public theorem win_28009_100e000000000 : Winning 29 0x28009 0x100e000000000 :=
  nodePacked 36 1 false
    [(0x2, .force 5 10 (.force 7 11 (.force 4 6 (.force 8 12 (.force 20 52 (.force 60 40 (.force 22 41 (.force 21 23 (.force 25 29 (.fork 42 59 63)))))))))),
    (0x2000000000010, .force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8))))),
    (0xfffcff0ffdfd0100, .force 1 2 (.force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))),
    (0x2007000, .force 5 10 (.force 2 1 (.force 7 11 (.force 4 6 (.force 20 52 (.force 60 40 (.force 22 41 (.force 21 23 (.fork 42 62 63)))))))))]
    [2, 5, 6, 7, 9, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109001_1222000000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109001_1222000000020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109001_1222000000200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109001_1222000002000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109001_1222000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109001_1222000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109001_1222000004000,
     True.intro⟩

public theorem win_28009_1202200000000 : Winning 29 0x28009 0x1202200000000 :=
  nodePacked 41 1 false
    [(0x3ff6, .force 22 60 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 42 40 (.fork 63 21 23))))))),
    (0xfffeddddfffd4000, .force 1 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_1222000000000 : Winning 29 0x28009 0x1222000000000 :=
  nodePacked 33 1 false
    [(0x2000000000006, .force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))),
    (0xfffcddddfffd7ff0, .fork 1 2 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_2000004210000 : Winning 29 0x28009 0x2000004210000 :=
  nodePacked 31 1 false
    [(0xfff5ff7373547ff6, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x8008c08880000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_2000080210000 : Winning 29 0x28009 0x2000080210000 :=
  nodePacked 26 1 false
    [(0x6, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0xdff0fdd97bd87ff0, .force 2 1 (.force 34 51 (.force 18 50 (.fork 48 33 37)))),
    (0x200d022600040000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_4000004210000 : Winning 29 0x28009 0x4000004210000 :=
  nodePacked 31 1 false
    [(0x7ff3773373543ff6, .force 63 47 (.force 23 43 (.force 27 19 (.fork 51 34 39)))),
    (0x8008888c08880000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_10000012400080,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_10002012400000,
     True.intro⟩

public theorem win_28009_4000080210000 : Winning 29 0x28009 0x4000080210000 :=
  nodePacked 26 1 false
    [(0x6, .force 11 7 (.force 41 56 (.force 22 60 (.force 48 37 (.fork 18 30 33))))),
    (0xfff8ffd97bd87ff0, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x3002600040000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_5004000004000 : Winning 29 0x28009 0x5004000004000 :=
  nodePacked 26 1 false
    [(0x82000000203ff2, .force 51 34 (.force 19 35 (.force 18 16 (.force 22 30 (.force 25 28 (.fork 27 24 39)))))),
    (0x400040004, .force 11 7 (.force 10 5 (.force 8 9 (.force 42 58 (.force 25 59 (.fork 21 29 63)))))),
    (0xff70ffbbfbd90000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401009_1011002000000080,
     True.intro⟩

public theorem win_28009_8000000210002 : Winning 29 0x28009 0x8000000210002 :=
  nodePacked 41 2 false
    [(0xeca6fddd3b987774, .force 22 60 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37))))),
    (0x300000000000880, .force 10 5 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 42 58 (.fork 40 20 43))))))),
    (0x1051000240440000, .force 11 7 (.force 10 5 (.force 26 56 (.force 42 58 (.force 43 40 (.force 59 27 (.fork 8 9 25)))))))]
    [26, 31, 37] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201009_1024800000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201009_1120800000002,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100400710d001_100c003008212010))))),
     True.intro⟩

public theorem win_28009_8000000210004 : Winning 29 0x28009 0x8000000210004 :=
  nodePacked 26 1 false
    [(0xeee0ddddbb9c7772, .force 11 7 (.force 37 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0x880, .force 10 5 (.force 42 58 (.force 37 48 (.force 47 32 (.force 63 31 (.force 43 23 (.force 41 40 (.force 45 33 (.fork 60 22 30))))))))),
    (0x1100020000400000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 1 13 (.force 33 49 (.fork 48 18 37))))))),
    (0x17200240000000, .force 11 7 (.force 10 5 (.force 42 58 (.force 41 56 (.force 40 43 (.fork 60 20 22))))))]
    [37] (by decide +kernel)
    ⟨moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401209_1020012000050),
     True.intro⟩

public theorem win_28009_8000000210020 : Winning 29 0x28009 0x8000000210020 :=
  nodePacked 37 1 false
    [(0x280000006, .force 26 48 (.force 7 11 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0xfff4ffdd7bd87fd0, .force 1 2 (.force 33 49 (.fork 48 18 26))),
    (0x3000000040000, .force 2 1 (.force 7 11 (.force 22 52 (.force 62 42 (.force 60 41 (.force 61 63 (.force 40 20 (.force 30 45 (.force 14 46 (.force 6 10 (.fork 12 9 13)))))))))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202001009_1024800000200,
     True.intro⟩

public theorem win_28009_8000000210040 : Winning 29 0x28009 0x8000000210040 :=
  nodePacked 26 1 false
    [(0x20000200000026, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0xffd4ffddfbd87f90, .force 48 37 (.force 33 18 (.fork 1 2 49))),
    (0x2002000040000, .force 11 7 (.force 2 1 (.force 41 56 (.force 22 60 (.force 42 62 (.fork 10 5 58)))))),
    (0x1000000000000, .force 2 1 (.force 10 5 (.force 42 58 (.force 22 62 (.force 41 60 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8000000210080 : Winning 29 0x28009 0x8000000210080 :=
  nodePacked 60 1 false
    [(0x6, .force 10 5 (.force 45 30 (.force 41 22 (.force 37 33 (.force 26 48 (.force 42 58 (.fork 40 20 43))))))),
    (0xeff0ddfd3b987f70, .force 30 45 (.force 1 2 (.force 22 41 (.force 33 49 (.fork 18 26 48))))),
    (0x7200240040000, .force 10 5 (.force 2 1 (.force 6 14 (.force 9 12 (.force 8 11 (.force 41 22 (.force 25 57 (.force 42 59 (.fork 40 20 43))))))))),
    (0x20000400000, .force 20 40 (.force 1 2 (.force 5 10 (.force 9 13 (.force 33 49 (.force 48 18 (.force 52 56 (.force 4 36 (.fork 12 6 8)))))))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400004_40008001048,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400004_40008000248,
     True.intro⟩

public theorem win_28009_8000000210200 : Winning 29 0x28009 0x8000000210200 :=
  nodePacked 26 1 false
    [(0x40006, .force 37 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0xfff4ffddfbd87df0, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x3000200000000, .force 11 7 (.force 10 5 (.force 42 58 (.force 41 56 (.force 40 43 (.fork 60 20 22)))))),
    (0x2000000000, .force 11 7 (.force 2 1 (.force 41 56 (.force 22 60 (.force 42 62 (.fork 10 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8000000210400 : Winning 29 0x28009 0x8000000210400 :=
  nodePacked 26 1 false
    [(0x2000000044046, .force 11 7 (.force 41 56 (.force 60 22 (.force 45 30 (.fork 37 33 48))))),
    (0xfff4ffddfbd83bb0, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x2200000000, .force 2 1 (.force 11 7 (.force 41 56 (.force 22 60 (.force 62 42 (.force 18 30 (.force 50 34 (.force 38 14 (.fork 54 6 58))))))))),
    (0x1000000000000, .force 11 7 (.force 1 2 (.force 41 56 (.force 60 22 (.force 20 40 (.force 45 30 (.fork 33 37 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8000000210800 : Winning 29 0x28009 0x8000000210800 :=
  nodePacked 26 1 false
    [(0x40006, .force 10 5 (.force 42 58 (.force 37 48 (.force 47 32 (.force 63 31 (.force 43 23 (.force 41 40 (.force 45 33 (.fork 60 22 30))))))))),
    (0xfff4ffddfbd877f0, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x3000200000000, .force 2 1 (.force 10 5 (.force 6 14 (.force 42 58 (.force 22 62 (.force 30 18 (.fork 60 41 45)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401009_1020012000004,
     True.intro⟩

public theorem win_28009_8000000211000 : Winning 29 0x28009 0x8000000211000 :=
  nodePacked 25 1 false
    [(0x2002, .force 11 7 (.force 10 5 (.force 9 8 (.force 41 57 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 48)))))))),
    (0x2000200004004, .force 10 5 (.force 11 7 (.force 8 9 (.force 42 59 (.force 26 58 (.force 24 27 (.fork 56 40 41))))))),
    (0xfff5ffdd79dc0990, .force 1 2 (.force 5 10 (.force 49 33 (.fork 13 9 37)))),
    (0x660, .force 1 2 (.force 7 11 (.force 49 33 (.force 37 13 (.force 22 52 (.force 26 48 (.force 60 41 (.fork 30 18 45)))))))),
    (0x2000000000, .force 1 2 (.force 5 10 (.force 9 13 (.force 7 11 (.force 33 49 (.force 41 57 (.force 48 18 (.force 60 22 (.force 20 40 (.force 52 56 (.fork 4 6 36)))))))))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_509001_1000000004210008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_509001_1000000080210008,
     True.intro⟩

public theorem win_28009_8000000300002 : Winning 29 0x28009 0x8000000300002 :=
  nodePacked 41 2 false
    [(0xeec6fdddbb097754, .force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))),
    (0x120000040800020, .force 22 60 (.force 7 11 (.force 37 52 (.force 48 26 (.fork 33 18 45))))),
    (0x1011000000040000, .force 11 7 (.force 10 5 (.force 26 56 (.force 42 58 (.force 43 40 (.force 59 27 (.fork 8 9 25))))))),
    (0x4000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 22 60 (.force 38 54 (.force 57 25 (.force 37 52 (.force 36 39 (.force 33 45 (.force 44 35 (.force 32 40 (.fork 48 16 18))))))))))))),
    (0x200000000, .force 22 60 (.force 11 7 (.force 26 56 (.force 18 30 (.force 16 19 (.fork 48 32 37)))))),
    (0x2000000000, .force 22 60 (.force 11 7 (.force 26 56 (.force 18 30 (.force 16 19 (.fork 48 32 33))))))]
    [7, 11, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201009_10a0000000102,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201009_10a0000000012,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201009_10e0000000002,
     True.intro⟩

public theorem win_28009_8000000700000 : Winning 29 0x28009 0x8000000700000 :=
  nodePacked 23 1 false
    [(0x4, .force 11 7 (.force 10 5 (.force 8 9 (.force 43 63 (.force 59 27 (.force 42 25 (.force 26 58 (.fork 41 40 56)))))))),
    (0x900050020037f0, .force 1 2 (.force 33 49 (.force 63 43 (.force 31 47 (.force 19 27 (.fork 18 16 48)))))),
    (0xff67ffaffd0d4000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [1, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_141009_1000000e00004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_141009_1000000e00100,
     True.intro⟩

public theorem win_28009_8000000b00000 : Winning 29 0x28009 0x8000000b00000 :=
  nodePacked 22 1 false
    [(0x6, .force 7 11 (.force 37 52 (.force 48 26 (.force 16 32 (.fork 18 19 33))))),
    (0x7ef0, .force 1 2 (.force 60 41 (.force 30 45 (.force 33 49 (.fork 18 26 48))))),
    (0xfff7ffffff0d0100, .force 1 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8000004210000 : Winning 29 0x28009 0x8000004210000 :=
  nodePacked 31 1 false
    [(0x4000001110, .force 11 7 (.force 1 2 (.force 5 10 (.force 13 9 (.force 63 47 (.force 23 43 (.force 19 27 (.force 49 33 (.force 25 37 (.force 22 28 (.force 60 41 (.force 45 30 (.fork 61 29 62))))))))))))),
    (0x80, .force 1 2 (.force 5 10 (.force 13 9 (.force 14 12 (.force 63 47 (.force 23 43 (.force 19 27 (.force 49 33 (.force 25 37 (.force 22 28 (.force 60 41 (.force 45 30 (.fork 61 29 62))))))))))))),
    (0xffd7ff9f79dc2000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.fork 2 1 14))))),
    (0x20002002004000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 5, 6, 9, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_1000012400100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_1000012400010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_1000012400200,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_1000012400020,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_1000012400400,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_1000012400040,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1081009_1000012400004,
     True.intro⟩

public theorem win_28009_8000080210000 : Winning 29 0x28009 0x8000080210000 :=
  nodePacked 26 1 false
    [(0x6, .force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0xfff4ffdd7bd87ff0, .force 1 2 (.force 33 49 (.fork 48 18 37))),
    (0x3002200040000, .force 7 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8000200201000 : Winning 29 0x28009 0x8000200201000 :=
  nodePacked 42 1 false
    [(0x6011800100010006, .force 11 7 (.force 10 5 (.force 26 58 (.force 41 56 (.force 40 43 (.fork 60 20 22)))))),
    (0x9fe6799cf99c6770, .force 7 11 (.force 2 1 (.force 22 62 (.force 37 52 (.force 32 47 (.fork 48 16 26)))))),
    (0x880, .force 2 1 (.force 22 62 (.force 10 5 (.force 26 58 (.force 30 18 (.fork 60 41 45)))))),
    (0x400000, .force 11 7 (.force 10 5 (.force 8 9 (.force 25 59 (.force 26 58 (.force 24 27 (.fork 56 40 41))))))),
    (0x4000000, .force 2 1 (.force 11 7 (.force 10 5 (.force 22 62 (.force 41 60 (.force 43 40 (.force 59 27 (.fork 8 9 25)))))))),
    (0x2000000000, .force 11 7 (.force 2 1 (.force 22 62 (.force 41 60 (.force 26 56 (.fork 10 5 58)))))),
    (0x20000000000, .force 10 5 (.force 26 58 (.force 37 48 (.force 7 11 (.force 22 52 (.fork 2 1 62))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200401009_1022000028000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200401009_1020004028000,
     True.intro⟩

public theorem win_28009_8048000000002 : Winning 29 0x28009 0x8048000000002 :=
  nodePacked 48 2 false
    [(0xfff6fb7cfff07ff4, .force 18 33 (.fork 16 19 32)),
    (0x100090000, .force 33 18 (.force 7 11 (.force 37 26 (.force 41 45 (.fork 22 52 60))))),
    (0x200040000, .force 26 37 (.force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.force 14 2 (.force 41 56 (.force 22 60 (.fork 38 50 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8048000000004 : Winning 29 0x28009 0x8048000000004 :=
  nodePacked 22 1 false
    [(0xeee6d05fbbb97772, .force 60 41 (.force 7 11 (.force 30 45 (.force 37 52 (.fork 26 18 48))))),
    (0x110000000000880, .force 5 10 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))),
    (0x90044040000, .force 7 11 (.force 37 52 (.force 41 60 (.force 33 45 (.force 1 49 (.force 21 61 (.fork 5 10 53))))))),
    (0x1002000000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 60 (.force 21 61 (.fork 25 29 57)))))))),
    (0x1000220000000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.force 1 13 (.force 33 49 (.force 37 52 (.fork 48 18 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_40000004210000 : Winning 29 0x28009 0x40000004210000 :=
  nodePacked 31 1 false
    [(0xffb7ff7373547ff6, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x8008c08880000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_40000080210000 : Winning 29 0x28009 0x40000080210000 :=
  nodePacked 26 1 false
    [(0x3002200040006, .force 51 34 (.force 39 27 (.force 7 11 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0xffbcffdd7bd87ff0, .force 1 2 (.force 33 49 (.fork 48 18 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_80000000210004 : Winning 29 0x28009 0x80000000210004 :=
  nodePacked 26 1 false
    [(0x202e000400040022, .force 11 7 (.force 37 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0xdf50fd99fbd87fc0, .force 48 37 (.force 33 18 (.force 49 1 (.fork 51 34 50)))),
    (0x200000000, .force 7 11 (.force 37 48 (.force 22 52 (.force 60 41 (.fork 30 18 45))))),
    (0x1022000000000, .force 11 7 (.force 5 10 (.force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))]
    [4, 38] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401009_2000012002010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1401009_2002012000010,
     True.intro⟩

public theorem win_28009_80000200200010 : Winning 29 0x28009 0x80000200200010 :=
  nodePacked 38 1 false
    [(0x7666, .force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 41 44 (.force 60 22 (.fork 40 20 42))))))),
    (0xff73ffb0fdd90980, .force 1 2 (.force 5 10 (.force 9 13 (.force 51 34 (.fork 12 6 25))))),
    (0xc000d02040000, .force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_81004000200000 : Winning 29 0x28009 0x81004000200000 :=
  nodePacked 4 1 false
    [(0xff7effbfffdd7306, .force 5 10 (.fork 7 6 11)),
    (0x460, .force 1 2 (.force 11 7 (.force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0x880, .force 1 2 (.force 5 10 (.force 9 13 (.fork 12 6 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_200000004210000 : Winning 29 0x28009 0x200000004210000 :=
  nodePacked 31 1 false
    [(0xfdf7ff7373547ff6, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x8008c08880000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_200000080210000 : Winning 29 0x28009 0x200000080210000 :=
  nodePacked 26 1 false
    [(0x23002200040026, .force 51 34 (.force 39 27 (.force 7 11 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0xfddcffdd7bd87fd0, .force 1 2 (.force 48 37 (.fork 33 18 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_800000004210000 : Winning 29 0x28009 0x800000004210000 :=
  nodePacked 31 1 false
    [(0xf7f7ff7373547ff6, .force 51 34 (.force 27 39 (.fork 19 23 35))),
    (0x8008c08880000, .force 11 7 (.force 2 1 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_800000080210000 : Winning 29 0x28009 0x800000080210000 :=
  nodePacked 26 1 false
    [(0x3002200040006, .force 7 11 (.force 5 10 (.force 6 4 (.force 51 34 (.force 27 39 (.force 25 24 (.fork 12 9 38))))))),
    (0xf7fcffdd7bd87ff0, .force 1 2 (.force 33 49 (.fork 48 18 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_4008000000200002 : Winning 29 0x28009 0x4008000000200002 :=
  nodePacked 41 2 false
    [(0xaee0ddddbb9d7774, .force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))),
    (0x100000000000880, .force 10 5 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 42 58 (.fork 40 20 43))))))),
    (0x1013200240400000, .force 11 7 (.force 10 5 (.force 26 56 (.force 42 58 (.force 43 40 (.force 59 27 (.fork 8 9 25))))))),
    (0x4002004000000, .force 7 11 (.force 5 10 (.force 4 6 (.force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 18 33 (.fork 16 19 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8000000084010000 : Winning 29 0x28009 0x8000000084010000 :=
  nodePacked 21 1 false
    [(0x6, .force 5 10 (.force 7 11 (.force 6 4 (.force 51 34 (.force 25 29 (.fork 12 9 38)))))),
    (0x5ff0, .force 1 2 (.force 33 49 (.force 41 61 (.force 45 37 (.fork 60 22 30))))),
    (0x7fffffff7bdc2000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28009_8000000084200000 : Winning 29 0x28009 0x8000000084200000 :=
  nodePacked 16 1 false
    [(0x7ffefffc7bd07ff6, .force 48 32 (.fork 18 19 33)),
    (0x10003000c0000, .force 1 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_22200001 : Winning 29 0x28048 0x22200001 :=
  nodePacked 63 1 false
    [(0x7777773f55557726, .force 7 11 (.force 23 43 (.force 39 55 (.force 31 47 (.fork 27 19 51))))),
    (0x80010, .force 11 7 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))),
    (0x80, .force 23 43 (.force 31 47 (.force 19 27 (.force 35 51 (.force 18 16 (.force 48 33 (.force 26 37 (.force 22 30 (.force 38 54 (.fork 41 44 60)))))))))),
    (0x888004000000000, .force 23 43 (.force 11 7 (.force 31 47 (.force 19 27 (.force 18 16 (.force 48 33 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))))))]
    [11, 23, 27, 31, 39, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200109001_1222000000100,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200109001_1222000000020,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200109001_1222000000200,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200109001_1222000002000,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200109001_1222000000040,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200109001_1222000000400,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_200109001_1222000004000,
     True.intro⟩

public theorem win_28048_22200080 : Winning 29 0x28048 0x22200080 :=
  nodePacked 0 1 false
    [(0xffdfffdfdddd0912, .force 10 5 (.force 14 2 (.fork 12 9 13))),
    (0x4, .force 5 10 (.force 9 12 (.force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 13 49))))))),
    (0x20002000007620, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_22200200 : Winning 29 0x28048 0x22200200 :=
  nodePacked 41 0 false
    [(0xeeeedddd999d7537, .force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))),
    (0x111202244000880, .force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 0 34 (.force 2 1 (.fork 10 5 14))))))),
    (0x400000, .force 11 7 (.force 26 56 (.force 37 48 (.force 33 45 (.force 1 49 (.force 0 2 (.force 51 34 (.force 39 27 (.force 38 36 (.fork 35 19 44)))))))))),
    (0x1000000000000000, .force 11 7 (.force 26 56 (.force 48 37 (.force 33 18 (.force 49 1 (.force 51 50 (.force 34 0 (.fork 35 19 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28048_22200800 : Winning 29 0x28048 0x22200800 :=
  nodePacked 0 1 false
    [(0xffffffffdddd6006, .force 5 10 (.force 4 7 (.fork 12 8 9))),
    (0x17b0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28408_22200001 : Winning 29 0x28408 0x22200001 :=
  nodePacked 63 1 false
    [(0x7f77777745157376, .force 7 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))),
    (0x88000000000080, .force 23 43 (.force 31 47 (.force 19 27 (.force 18 16 (.force 48 33 (.force 58 53 (.fork 26 37 42))))))),
    (0x80000, .force 11 7 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))),
    (0x810400000, .force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))]
    [11, 23, 27, 31, 39, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_201008009_100000e000002,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_201008009_100000e000400,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_201008009_100000e000200,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_201008009_100000e000800,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_201008009_100000e000040,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_201008009_100000e000020,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_201008009_100000e000080,
     True.intro⟩

public theorem win_29001_740000 : Winning 29 0x29001 0x740000 :=
  nodePacked 23 1 false
    [(0xff73ff7bb3096a0a, .force 51 34 (.force 39 27 (.force 7 55 (.force 4 8 (.fork 5 6 10))))),
    (0x8c008408000004, .force 5 10 (.force 4 8 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x5f0, .force 51 34 (.force 27 39 (.force 31 19 (.force 63 47 (.force 43 3 (.fork 59 11 55))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_149008_2e20000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_149008_20e20000,
     True.intro⟩

public theorem win_29001_b40000 : Winning 29 0x29001 0xb40000 :=
  nodePacked 22 1 false
    [(0xffb1ff9bfd090b9a, .force 51 34 (.force 38 25 (.force 6 54 (.force 14 13 (.fork 10 2 5))))),
    (0x4e006402000004, .force 5 10 (.force 4 8 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x6460, .force 4 8 (.force 51 34 (.force 25 38 (.force 28 19 (.force 60 44 (.force 41 3 (.fork 57 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_e40000 : Winning 29 0x29001 0xe40000 :=
  nodePacked 20 1 false
    [(0xefeeeeee2a086eee, .force 60 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x110, .force 40 60 (.force 51 34 (.force 38 25 (.force 39 27 (.force 36 37 (.force 32 44 (.fork 48 16 24))))))),
    (0x1011111191010000, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_128009_27200000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_128009_2b200000,
     True.intro⟩

end TicTacToe.Qubic
