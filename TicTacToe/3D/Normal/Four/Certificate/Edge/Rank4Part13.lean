module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1089_100000000408020 : Winning 29 0x1089 0x100000000408020 :=
  nodePacked 51 1 false
    [(0x76b7bbbbdd9d6e06, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x8840444022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_100000000408040 : Winning 29 0x1089 0x100000000408040 :=
  nodePacked 38 1 false
    [(0x76773abb7c9d6e26, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8880c50081200110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x8000400020000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_100000000408100 : Winning 29 0x1089 0x100000000408100 :=
  nodePacked 48 1 false
    [(0xe0004000a0006, .force 18 33 (.force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 4 52 (.fork 6 5 9))))))),
    (0xfef0fef8feb06e70, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 6 9 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 5 52)))))))))),
    (0x200040000, .force 6 9 (.force 4 5 (.force 1 2 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))),
    (0x10100000000, .force 24 36 (.force 1 2 (.force 33 18 (.force 49 17 (.force 9 6 (.force 13 5 (.force 25 37 (.fork 51 38 50))))))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_222004000000008,
     True.intro⟩

public theorem win_1089_100000000408200 : Winning 29 0x1089 0x100000000408200 :=
  nodePacked 51 1 false
    [(0x76b7bbbbdd9d6c26, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x8840444022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_100000004400040 : Winning 29 0x1089 0x100000004400040 :=
  nodePacked 38 1 false
    [(0x7077b9bb999be626, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x8880020000200110, .force 11 15 (.force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))),
    (0x2000000, .force 4 8 (.force 11 15 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28))))))))),
    (0x600440420000000, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x8000000000000, .force 4 8 (.force 11 15 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))))]
    [11, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_100022000000820,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_100222000000020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_100022200000020,
     True.intro⟩

public theorem win_1089_100000004400800 : Winning 29 0x1089 0x100000004400800 :=
  nodePacked 41 1 false
    [(0xfefffdffbbbbe006, .force 6 9 (.fork 4 5 8)),
    (0x770, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25)))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_80044400000010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_80444000000010,
     True.intro⟩

public theorem win_1089_100000004440000 : Winning 29 0x1089 0x100000004440000 :=
  nodePacked 30 1 false
    [(0xfefffdffbbbbe406, .force 6 9 (.fork 4 5 8)),
    (0x110, .force 2 1 (.force 6 9 (.force 10 14 (.fork 15 5 11)))),
    (0x20000000020, .force 11 15 (.force 8 4 (.fork 9 6 10))),
    (0x200, .force 4 8 (.force 5 6 (.fork 15 10 11)))]
    [6, 11] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_80000022200200,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_80000022200010,
     True.intro⟩

public theorem win_1089_100000044400000 : Winning 29 0x1089 0x100000044400000 :=
  nodePacked 18 1 false
    [(0xfefffdffbbbbe406, .force 6 9 (.fork 4 5 8)),
    (0x20000000370, .force 11 15 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.fork 48 32 33))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_28019_800000022200100,
     True.intro⟩

public theorem win_1089_100020000400800 : Winning 29 0x1089 0x100020000400800 :=
  nodePacked 26 1 false
    [(0xfefffcfffabfe006, .force 4 8 (.fork 6 5 9)),
    (0x10001000110, .force 2 1 (.force 6 9 (.force 10 14 (.force 42 58 (.force 21 63 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))))]
    [5, 6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_2000020000400402,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_2000020000400042,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_2000020000400202,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20900c_2000020000400022,
     True.intro⟩

public theorem win_1089_400000000408010 : Winning 29 0x1089 0x400000000408010 :=
  nodePacked 63 1 false
    [(0x6000b00040006426, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x1040064000000240, .force 46 29 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))),
    (0xbbf09bf9f9f0900, .force 1 2 (.force 9 6 (.force 13 5 (.force 29 46 (.force 61 45 (.fork 21 41 42)))))),
    (0x400020200000, .force 6 9 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400000000408020 : Winning 29 0x1089 0x400000000408020 :=
  nodePacked 38 1 false
    [(0x7377bb3fd59d6e46, .force 4 8 (.force 21 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8880008008200110, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0x440020020000, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x2000000, .force 4 8 (.force 6 9 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28))))))))),
    (0x8000000000000, .force 4 8 (.force 9 6 (.force 1 2 (.force 21 55 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400000000408040 : Winning 29 0x1089 0x400000000408040 :=
  nodePacked 38 1 false
    [(0x73777737f51f6e26, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x8880888008a00110, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0x802000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 48 33 (.force 16 32 (.fork 17 19 51))))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400000000408100 : Winning 29 0x1089 0x400000000408100 :=
  nodePacked 63 1 false
    [(0x80000000002c32, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x7b777337f71f4004, .force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.fork 21 38 42))))),
    (0x4000200240, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x88000800000, .force 6 9 (.force 4 5 (.force 21 42 (.force 38 55 (.force 29 46 (.fork 25 17 51)))))),
    (0x8800808000000, .force 6 9 (.force 4 5 (.force 21 42 (.force 55 38 (.fork 23 39 43))))),
    (0x40000000000, .force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_400000000408200 : Winning 29 0x1089 0x400000000408200 :=
  nodePacked 51 1 false
    [(0x73b7bbbbdd9d6c26, .force 17 34 (.force 8 4 (.force 25 38 (.force 21 29 (.fork 42 59 63))))),
    (0x840444022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x8000000400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800000000400012 : Winning 29 0x1089 0x800000000400012 :=
  nodePacked 51 2 false
    [(0x7777777765376764, .force 35 19 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63))))),
    (0x800, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 38 (.force 21 29 (.force 26 31 (.force 27 24 (.force 15 39 (.fork 48 32 37))))))))),
    (0x8000, .force 6 9 (.force 17 34 (.force 19 35 (.force 16 18 (.force 25 38 (.force 21 29 (.force 26 31 (.force 24 27 (.fork 48 32 36))))))))),
    (0x8000800890880000, .force 6 9 (.force 15 11 (.force 13 14 (.force 25 38 (.force 37 49 (.force 27 39 (.fork 26 24 48))))))),
    (0x2000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 32 48 (.force 15 11 (.force 27 39 (.force 31 23 (.force 47 63 (.force 10 5 (.force 42 37 (.fork 26 21 58))))))))))),
    (0x80088008000000, .force 6 9 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.force 14 10 (.fork 15 11 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800000000400042 : Winning 29 0x1089 0x800000000400042 :=
  nodePacked 38 2 false
    [(0xc080440020220114, .force 15 11 (.force 14 13 (.force 26 50 (.force 48 37 (.force 24 36 (.fork 25 27 51)))))),
    (0x3777bbbfdd9dee20, .force 4 8 (.force 21 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x2000000, .force 15 11 (.force 14 13 (.force 26 50 (.force 37 48 (.force 39 36 (.force 55 23 (.fork 4 8 21))))))),
    (0x8000000000000, .force 15 11 (.force 14 13 (.force 26 50 (.force 48 37 (.force 16 32 (.force 21 31 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800000008400800 : Winning 29 0x1089 0x800000008400800 :=
  nodePacked 43 1 false
    [(0xf7fff7fff7bfe006, .force 6 9 (.fork 4 5 8)),
    (0x110, .force 9 6 (.force 63 23 (.force 29 46 (.force 21 42 (.force 25 17 (.force 41 57 (.fork 1 2 61))))))),
    (0x660, .force 63 23 (.force 21 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_800080000400800 : Winning 29 0x1089 0x800080000400800 :=
  nodePacked 27 1 false
    [(0xf7fff7fff7bfe006, .force 6 9 (.fork 4 5 8)),
    (0x100, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 4 15))))]
    [4, 5, 6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2900c_2000200404002,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2900c_2000200400402,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2900c_2000200400042,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2b00c_2000200404202),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2900c_2000200400022,
     True.intro⟩

public theorem win_1089_1000000000408010 : Winning 29 0x1089 0x1000000000408010 :=
  nodePacked 63 1 false
    [(0x677713339d1d6f66, .force 46 29 (.force 42 21 (.force 23 43 (.force 38 34 (.force 55 39 (.fork 51 25 59)))))),
    (0x400420020000, .force 42 21 (.force 6 9 (.force 2 1 (.force 10 14 (.force 23 43 (.force 55 39 (.force 51 59 (.force 25 38 (.force 26 58 (.force 27 24 (.fork 19 31 35))))))))))),
    (0x4002200000, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x880888800800000, .force 9 6 (.force 21 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))),
    (0x40000000000, .force 46 29 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))),
    (0x8000000000000, .force 46 29 (.force 42 21 (.force 6 9 (.force 2 1 (.force 10 14 (.force 58 26 (.force 48 53 (.force 18 33 (.fork 34 38 50)))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_88004000240000,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_8004000240010,
     True.intro⟩

public theorem win_1089_1000000000408020 : Winning 29 0x1089 0x1000000000408020 :=
  nodePacked 21 1 false
    [(0x277fd03fbd1f6e42, .force 4 8 (.force 63 42 (.force 23 43 (.fork 55 38 39)))),
    (0x4800030002000004, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x80088000800110, .force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))),
    (0x8000000000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [30, 42, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1000000040408020,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010c9_1000040000408220),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1000200000408020,
     True.intro⟩

public theorem win_1089_1000000000408040 : Winning 29 0x1089 0x1000000000408040 :=
  nodePacked 38 1 false
    [(0x67775737b51f6e26, .force 4 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x8880888008a00110, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x802000000, .force 4 8 (.force 2 1 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 48 33 (.force 16 32 (.fork 17 19 51)))))))))]
    [30, 45, 51] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1002200000028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_1002000040028,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_8001002000000028,
     True.intro⟩

public theorem win_1089_1000000000408100 : Winning 29 0x1089 0x1000000000408100 :=
  nodePacked 33 1 false
    [(0xeee2dfd0bbb16e70, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x4000000040000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 17 (.force 37 25 (.force 45 41 (.force 29 61 (.force 63 46 (.force 42 21 (.force 23 43 (.force 55 39 (.force 51 59 (.force 32 47 (.fork 35 19 34)))))))))))))),
    (0x111002904080000, .force 1 2 (.force 17 49 (.force 51 34 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57))))))),
    (0x400000000, .force 1 2 (.force 17 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57))))))))),
    (0x8000000000000, .force 48 18 (.force 1 2 (.force 9 6 (.force 36 24 (.force 13 5 (.force 49 17 (.force 37 25 (.force 45 41 (.force 29 61 (.force 63 46 (.force 42 21 (.fork 32 16 47))))))))))))]
    [1, 2, 17, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_8000040000001082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_8000040000001084,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_8000040200001080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_8000440000001080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_28109_8000040020001080,
     True.intro⟩

public theorem win_1089_1000000000408200 : Winning 29 0x1089 0x1000000000408200 :=
  nodePacked 25 1 false
    [(0x67779bbb9d0f6c66, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))),
    (0x8880440020b00110, .force 2 1 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))),
    (0x4400000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 21 63 (.force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))))))),
    (0x8000000000000, .force 8 4 (.force 1 2 (.force 42 59 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 39 55 (.force 37 36 (.force 47 32 (.force 49 13 (.force 33 17 (.fork 45 41 44)))))))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_1000004040028,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_209801_1000204000028,
     True.intro⟩

public theorem win_1089_1000000040408000 : Winning 29 0x1089 0x1000000040408000 :=
  nodePacked 45 1 false
    [(0xefffdfffbbbb6c06, .force 6 9 (.fork 4 5 8)),
    (0x110, .force 9 6 (.force 1 2 (.force 13 5 (.force 61 29 (.force 41 21 (.force 37 33 (.fork 25 49 57)))))))]
    [5, 6, 9, 18, 26] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_29018_8004400000021,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_29018_8004400000041,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_29018_8004400000201,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_29018_8404400000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_29018_8044400000001,
     True.intro⟩

public theorem win_1089_1000004000008010 : Winning 29 0x1089 0x1000004000008010 :=
  nodePacked 63 1 false
    [(0x2, .force 6 9 (.force 23 43 (.force 42 21 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.force 14 10 (.force 62 22 (.fork 46 29 30))))))))))))),
    (0x4, .force 6 9 (.force 23 43 (.force 42 21 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 32 33 (.force 37 47 (.force 52 22 (.force 53 54 (.fork 48 16 58)))))))))))),
    (0x6000060000406660, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0xf3f81b39f1f0900, .force 43 23 (.force 1 2 (.force 9 6 (.force 13 5 (.force 21 42 (.force 61 41 (.fork 29 45 46))))))),
    (0x80180800800000, .force 21 42 (.force 1 2 (.force 41 61 (.force 9 6 (.force 5 13 (.force 25 57 (.fork 29 17 46))))))),
    (0x400020000000, .force 6 9 (.force 2 1 (.force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))))))),
    (0x40000400000000, .force 46 29 (.force 6 9 (.force 2 1 (.force 14 10 (.force 23 43 (.force 42 21 (.force 55 39 (.fork 62 22 30))))))))]
    [21, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_1004000240008,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_80004000240008,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_4000240018,
     True.intro⟩

public theorem win_1089_1000004000008020 : Winning 29 0x1089 0x1000004000008020 :=
  nodePacked 42 1 false
    [(0x67575307b55f6e46, .force 63 21 (.force 23 43 (.force 8 4 (.force 55 39 (.fork 59 25 51))))),
    (0x888000002200110, .force 2 1 (.force 22 62 (.force 37 52 (.force 32 47 (.force 48 16 (.force 33 18 (.force 36 24 (.force 40 44 (.fork 41 43 45))))))))),
    (0x2088b808800000, .force 1 2 (.force 8 4 (.force 9 6 (.force 25 59 (.force 41 57 (.fork 21 61 63)))))),
    (0x8000000000000000, .force 8 4 (.force 9 6 (.force 11 10 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 56 24 26)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_1000200002008400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201809_1000000042008400,
     True.intro⟩

public theorem win_1089_1000004000008100 : Winning 29 0x1089 0x1000004000008100 :=
  nodePacked 22 1 false
    [(0x660e938bbd0f6006, .force 6 9 (.force 5 4 (.force 37 52 (.force 21 53 (.force 63 42 (.fork 23 20 43)))))),
    (0x88804c1400900810, .force 1 2 (.force 9 6 (.force 13 5 (.force 37 52 (.force 25 49 (.force 41 57 (.force 45 33 (.fork 61 21 29)))))))),
    (0x60000002200660, .force 2 1 (.force 37 52 (.force 42 62 (.force 32 47 (.force 48 16 (.force 33 18 (.force 36 24 (.force 40 44 (.fork 41 43 45))))))))),
    (0x111002000000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 42 62 (.force 26 58 (.force 30 18 (.force 63 21 (.force 23 43 (.force 29 46 (.force 31 28 (.force 19 27 (.force 51 35 (.fork 55 39 59)))))))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_8000002020001800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_8000402000001800,
     True.intro⟩

public theorem win_1089_1000004000008200 : Winning 29 0x1089 0x1000004000008200 :=
  nodePacked 63 1 false
    [(0x67775307b55f6c66, .force 42 21 (.force 23 43 (.force 8 4 (.force 55 39 (.fork 59 25 51))))),
    (0x40000200010, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x800080002800100, .force 42 21 (.force 2 1 (.force 22 62 (.force 37 52 (.force 32 47 (.force 48 16 (.force 58 53 (.force 18 33 (.fork 26 10 30))))))))),
    (0x88809808000000, .force 46 29 (.force 4 8 (.force 5 6 (.force 21 42 (.force 37 53 (.force 23 43 (.fork 22 20 52))))))),
    (0x2000000000, .force 21 42 (.force 23 43 (.force 4 8 (.force 39 55 (.force 6 5 (.force 20 22 (.force 36 52 (.force 48 24 (.force 33 18 (.force 32 16 (.force 29 46 (.force 34 35 (.fork 17 25 51)))))))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_80004010200008,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006420000_4010200018,
     True.intro⟩

public theorem win_1089_1000004040008000 : Winning 29 0x1089 0x1000004040008000 :=
  nodePacked 45 1 false
    [(0xefffdfbfbfff6c06, .force 6 9 (.fork 4 5 8)),
    (0x110, .force 9 6 (.force 1 2 (.force 13 5 (.force 29 61 (.force 63 46 (.force 23 43 (.force 42 21 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))))))))]
    [5, 6, 9] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_29018_8000400400021,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_29018_8000400400041,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_29018_8000400400201,
     True.intro⟩

public theorem win_1089_1000200000408000 : Winning 29 0x1089 0x1000200000408000 :=
  nodePacked 30 1 false
    [(0xefffdfffbfbf6c06, .force 6 9 (.fork 4 5 8)),
    (0x10, .force 6 9 (.force 2 1 (.force 14 10 (.force 46 62 (.force 63 29 (.force 23 43 (.force 42 21 (.force 38 34 (.force 55 39 (.fork 51 25 59))))))))))]
    [5, 6, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_8000402000401,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_8000402000201,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_8000402000081,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_8000402000041,
     True.intro⟩

public theorem win_1089_1000204000008000 : Winning 29 0x1089 0x1000204000008000 :=
  nodePacked 30 1 false
    [(0xefffdfbfbfff6c06, .force 6 9 (.fork 4 5 8)),
    (0x10, .force 6 9 (.force 2 1 (.force 14 10 (.force 46 62 (.force 63 29 (.force 23 43 (.force 21 42 (.force 22 20 (.force 26 18 (.force 31 16 (.force 19 27 (.force 55 39 (.fork 51 35 59)))))))))))))]
    [5, 6, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_8020400000401,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_8020400000201,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_8020400000081,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_29108_8020400000041,
     True.intro⟩

public theorem win_1089_2000000000408010 : Winning 29 0x1089 0x2000000000408010 :=
  nodePacked 38 1 false
    [(0x10020040e0006, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0xdff4ff90f9b06f60, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x2000b00010000, .force 6 9 (.force 2 1 (.force 14 10 (.force 50 26 (.force 51 25 (.fork 34 17 18)))))),
    (0x400000000, .force 9 6 (.force 2 1 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 8 59 (.force 11 10 (.fork 56 24 26))))))))))),
    (0x8000000000000, .force 6 9 (.force 2 1 (.force 14 10 (.force 50 26 (.force 18 34 (.force 48 33 (.force 36 24 (.force 39 37 (.force 23 55 (.force 63 43 (.force 46 29 (.force 62 30 (.fork 58 53 54)))))))))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209081_4042000000018,
     True.intro⟩

public theorem win_1089_2000000000408020 : Winning 29 0x1089 0x2000000000408020 :=
  nodePacked 51 1 false
    [(0x5737fbbbdd9d6e06, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0x88c0044022200150, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x20000, .force 4 8 (.force 38 25 (.force 21 55 (.force 2 1 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))),
    (0x400000000, .force 4 8 (.force 38 25 (.force 55 21 (.force 23 39 (.fork 63 43 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_2000000000408040 : Winning 29 0x1089 0x2000000000408040 :=
  nodePacked 48 1 false
    [(0xceaefeaeeeae6e26, .force 24 36 (.force 8 4 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x1110011011100110, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_14000008088,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_14000000888,
     True.intro⟩

public theorem win_1089_2000000000408100 : Winning 29 0x1089 0x2000000000408100 :=
  nodePacked 63 1 false
    [(0x2002, .force 6 9 (.force 21 42 (.force 23 43 (.force 55 39 (.fork 4 5 38))))),
    (0x5f777337f71f4004, .force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.fork 21 38 42))))),
    (0x80000000000c30, .force 46 29 (.force 42 21 (.force 38 34 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 43 23 40))))))),
    (0x4000200240, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x88000800000, .force 21 42 (.force 6 9 (.force 29 46 (.force 4 5 (.force 25 17 (.fork 38 51 55)))))),
    (0x8800808000000, .force 6 9 (.force 4 5 (.force 21 42 (.force 23 43 (.fork 55 38 39))))),
    (0x40000000000, .force 46 29 (.force 6 9 (.force 4 5 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_2000000000408200 : Winning 29 0x1089 0x2000000000408200 :=
  nodePacked 63 1 false
    [(0x177ff03ffd1f6062, .force 4 8 (.force 21 42 (.force 23 43 (.fork 55 38 39)))),
    (0x4000050000000004, .force 4 8 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 51 25 59))))),
    (0x4002200110, .force 46 29 (.force 1 2 (.force 23 43 (.force 55 39 (.force 51 59 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x80088000000c00, .force 46 29 (.force 42 21 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x800020000800000, .force 29 46 (.force 21 42 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_2000000004200002 : Winning 29 0x1089 0x2000000004200002 :=
  nodePacked 41 2 false
    [(0xdffffdff7bdeec04, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 15 11 (.force 13 14 (.force 22 60 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_2000024800000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208109_2000124000000002,
     True.intro⟩

public theorem win_1089_2000024000000002 : Winning 29 0x1089 0x2000024000000002 :=
  nodePacked 21 2 false
    [(0xdfffedb7ffdfec04, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_2000024800000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_2000124000000002,
     True.intro⟩

public theorem win_1089_2080020000000002 : Winning 29 0x1089 0x2080020000000002 :=
  nodePacked 21 2 false
    [(0xdf7ffdffffdfec04, .force 4 8 (.fork 6 5 9)),
    (0x370, .force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089_8000004000008010 : Winning 29 0x1089 0x8000004000008010 :=
  nodePacked 48 1 false
    [(0x2000000000002, .force 36 24 (.force 33 18 (.force 32 16 (.force 35 34 (.force 19 51 (.force 44 40 (.force 28 60 (.force 22 25 (.force 37 52 (.force 45 41 (.fork 47 42 46))))))))))),
    (0x7f707fb07fd86f60, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x8000900000000, .force 36 24 (.force 1 2 (.force 33 18 (.force 49 17 (.force 9 6 (.force 13 5 (.force 37 25 (.force 22 52 (.fork 41 45 60))))))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [2, 16, 17, 18, 21, 31, 33, 34, 47, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_44000808020,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002620200_60020108020),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_44000018020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_44000088020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_44000008021,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_44400008020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_44010008020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_44080008020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_444000008020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_44000008420,
     True.intro⟩

public theorem win_1089_8000004000008020 : Winning 29 0x1089 0x8000004000008020 :=
  nodePacked 22 1 false
    [(0x6eef60877eaf6e46, .force 4 8 (.force 60 41 (.force 20 40 (.fork 52 36 37)))),
    (0x10, .force 2 1 (.force 52 37 (.force 60 41 (.force 20 40 (.force 48 56 (.force 16 32 (.fork 24 28 36))))))),
    (0x100, .force 60 41 (.force 20 40 (.force 52 37 (.force 36 4 (.fork 48 24 56))))),
    (0x110193801100000, .force 2 1 (.force 9 6 (.force 8 4 (.force 11 10 (.force 42 62 (.force 25 59 (.fork 41 57 60))))))),
    (0x1000060000000000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_1000002010001040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_1000102000001040,
     True.intro⟩

public theorem win_1089_8000004000008040 : Winning 29 0x1089 0x8000004000008040 :=
  nodePacked 22 1 false
    [(0x6eef60877eaf6e26, .force 4 8 (.force 60 41 (.force 20 40 (.fork 52 36 37)))),
    (0x110, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 52 37 (.fork 48 24 56)))))),
    (0x110093801100000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 28 19 (.fork 60 41 44)))))),
    (0x1000160000000000, .force 1 2 (.force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_1000002010001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208019_1000102000001020,
     True.intro⟩

public theorem win_1089_8000004000008100 : Winning 29 0x1089 0x8000004000008100 :=
  nodePacked 48 1 false
    [(0x2, .force 18 33 (.force 32 16 (.force 6 9 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 5 52))))))),
    (0xc000f000e0004, .force 6 9 (.force 4 5 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56)))))),
    (0x7ff27fb07ff06e70, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51))))),
    (0x10000, .force 6 9 (.force 4 5 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_20044400008000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600040_20444000008000,
     True.intro⟩

public theorem win_1089_8000004000008200 : Winning 29 0x1089 0x8000004000008200 :=
  nodePacked 60 1 false
    [(0x6dee4c0579af6066, .force 4 8 (.force 22 41 (.force 52 37 (.fork 20 36 40)))),
    (0x10000100110, .force 22 41 (.force 52 37 (.force 48 56 (.force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))),
    (0x21022aa06400c00, .force 44 28 (.force 40 20 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x1001000000000, .force 44 28 (.force 4 8 (.force 5 6 (.force 22 41 (.force 37 52 (.force 20 40 (.fork 21 23 53))))))),
    (0x100000000000, .force 40 20 (.force 8 4 (.force 56 24 (.force 52 48 (.fork 22 37 41)))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_200020082000001,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005600000_20082000201,
     True.intro⟩

public theorem win_1089_8000004080008000 : Winning 29 0x1089 0x8000004080008000 :=
  nodePacked 47 1 false
    [(0x7fff7fbf7fff6c06, .force 6 9 (.fork 4 5 8))]
    [4, 5, 6, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1900a_1000102002001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1900a_1000102000021,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1900a_1000102000201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1900a_1000102004001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1900a_1000102000041,
     True.intro⟩

public theorem win_1089_8000804000008000 : Winning 29 0x1089 0x8000804000008000 :=
  nodePacked 31 1 false
    [(0x7fff7fbf7fff6c06, .force 6 9 (.fork 4 5 8))]
    [4, 5, 6, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_1004100004001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_1004100000401,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_1004100000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_1004100002001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1900c_1004100000201,
     True.intro⟩

public theorem win_1098_8040000400004 : Winning 29 0x1098 0x8040000400004 :=
  nodePacked 62 0 false
    [(0xbff7fbffffbfed03, .fork 6 5 9),
    (0x60, .force 0 8 (.force 15 11 (.force 14 13 (.force 30 46 (.force 60 45 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))))),
    (0x200, .force 5 6 (.force 15 11 (.fork 0 8 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1098_1004004000004000 : Winning 29 0x1098 0x1004004000004000 :=
  nodePacked 26 0 false
    [(0xeffbffbffbffad07, .fork 6 5 9),
    (0x260, .force 15 11 (.force 48 37 (.force 18 33 (.force 22 30 (.force 36 24 (.force 20 52 (.force 21 23 (.force 16 31 (.fork 0 8 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10029_10200200400 : Winning 29 0x10029 0x10200200400 :=
  nodePacked 51 1 false
    [(0xfff7fef0ffd0fbd6, .force 17 34 (.fork 19 18 35)),
    (0x500060000, .force 1 2 (.force 35 19 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63))))))))),
    (0x800080000, .force 1 2 (.force 34 17 (.force 48 32 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 38 54 (.fork 39 27 36)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10029_10200208000 : Winning 29 0x10029 0x10200208000 :=
  nodePacked 51 1 false
    [(0xfff7fef0ffd07fd6, .force 17 34 (.fork 19 18 35)),
    (0x500060000, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35))))))),
    (0x80000, .force 1 2 (.force 48 32 (.force 49 50 (.force 9 13 (.force 12 6 (.force 25 38 (.force 57 41 (.force 53 61 (.force 54 60 (.force 55 52 (.fork 63 58 59))))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 32 48 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 18 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10029_20000000240400 : Winning 29 0x10029 0x20000000240400 :=
  nodePacked 12 1 false
    [(0x6246, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0xffdfffffffda8990, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_10029_20000002220000 : Winning 29 0x10029 0x20000002220000 :=
  nodePacked 29 1 false
    [(0x1356, .force 15 10 (.force 11 7 (.force 48 32 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33))))))),
    (0x8480, .force 1 2 (.force 48 32 (.force 33 18 (.force 13 9 (.force 45 61 (.force 41 37 (.force 60 22 (.force 52 56 (.force 20 40 (.force 36 4 (.fork 24 12 28))))))))))),
    (0x80004000002800, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0xff5fffbfdddc4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10029_20000020220000 : Winning 29 0x10029 0x20000020220000 :=
  nodePacked 25 1 false
    [(0x2000200000003356, .force 15 10 (.force 11 7 (.force 48 32 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33))))))),
    (0xdfdfdfffdddc4080, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x8c00, .force 1 2 (.force 9 13 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10029_20000200200400 : Winning 29 0x10029 0x20000200200400 :=
  nodePacked 12 1 false
    [(0x6246, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0xffdffffdffde8990, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_10029_20002000200004 : Winning 29 0x10029 0x20002000200004 :=
  nodePacked 12 1 false
    [(0x200002000000e642, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0xdfdffddfffde0990, .force 9 6 (.force 13 1 (.fork 15 10 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10089_84200002 : Winning 29 0x10089 0x84200002 :=
  nodePacked 12 2 false
    [(0xdf7ffdbf7bde6104, .force 6 9 (.force 5 4 (.fork 15 10 11))),
    (0x10, .force 9 6 (.force 11 15 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 10 56))))))),
    (0x80004000008e60, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11089_20084200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11089_2000000084200002,
     True.intro⟩

public theorem win_10089_84200004 : Winning 29 0x10089 0x84200004 :=
  nodePacked 60 1 false
    [(0xeeeefdde7b9ef772, .force 48 32 (.force 52 56 (.fork 22 37 41))),
    (0x11022000400800, .force 20 40 (.force 28 24 (.force 12 44 (.force 6 9 (.fork 4 5 8))))),
    (0x100000000, .force 20 40 (.force 22 41 (.force 11 15 (.force 52 37 (.force 48 56 (.force 36 4 (.fork 24 12 28))))))),
    (0x100000000000000, .force 20 40 (.force 22 41 (.force 11 15 (.force 52 37 (.force 48 32 (.force 36 4 (.fork 24 12 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10209_200000002220000 : Winning 29 0x10209 0x200000002220000 :=
  nodePacked 29 1 false
    [(0x200200000a006, .force 12 6 (.force 8 4 (.force 10 11 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x1110, .force 48 32 (.force 33 18 (.force 1 2 (.force 5 13 (.force 15 10 (.force 37 26 (.force 41 45 (.force 7 11 (.fork 22 52 60))))))))),
    (0xc20, .force 2 1 (.force 48 32 (.force 12 6 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))))),
    (0x40, .force 1 2 (.force 5 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0xfdfdffdfdddc4080, .force 1 2 (.force 5 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10209_200000020220000 : Winning 29 0x10209 0x200000020220000 :=
  nodePacked 25 1 false
    [(0x200020000000ac26, .force 12 6 (.force 4 8 (.force 48 32 (.force 24 36 (.force 28 20 (.force 22 19 (.fork 60 41 44))))))),
    (0x1150, .force 48 32 (.force 33 18 (.force 1 2 (.force 13 5 (.force 37 49 (.force 15 26 (.force 7 11 (.force 41 45 (.fork 22 52 60))))))))),
    (0xddffdfffdddc4080, .force 1 2 (.force 5 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_240180 : Winning 29 0x11009 0x240180 :=
  nodePacked 60 1 false
    [(0xeffefeeeeecaee76, .force 20 40 (.force 24 28 (.fork 48 32 36))),
    (0x1011101100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x10000000, .force 9 6 (.force 48 32 (.force 24 36 (.force 41 22 (.force 25 57 (.force 26 27 (.fork 56 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_244100 : Winning 29 0x11009 0x244100 :=
  nodePacked 60 1 false
    [(0xefffeeffeecaaef6, .force 28 44 (.fork 20 24 40)),
    (0x10001100000, .force 22 41 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))),
    (0x100010000000, .force 22 41 (.force 6 9 (.force 48 32 (.force 52 56 (.force 7 37 (.force 5 4 (.fork 15 10 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_284100 : Winning 29 0x11009 0x284100 :=
  nodePacked 60 1 false
    [(0xefffeeffeec6aef6, .force 28 44 (.fork 20 24 40)),
    (0x110011100000, .force 22 41 (.force 9 6 (.force 48 32 (.force 18 33 (.force 26 30 (.force 37 15 (.fork 52 7 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_100200006 : Winning 29 0x11009 0x100200006 :=
  nodePacked 41 4 false
    [(0xafffe8eeee8eeff0, .force 60 22 (.force 20 40 (.fork 28 24 44))),
    (0x5000151011100000, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 17 18 34))))),
    (0x400000, .force 8 4 (.force 9 6 (.force 25 57 (.force 42 59 (.force 40 43 (.force 56 24 (.fork 11 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11009_100200014 : Winning 29 0x11009 0x100200014 :=
  nodePacked 38 1 false
    [(0xfff3ffb0fdd0efe2, .force 51 25 (.force 17 34 (.fork 19 18 35))),
    (0xc000e000e0000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 20 24 40)))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_100401009_60000010014,
     True.intro⟩

end TicTacToe.Qubic
