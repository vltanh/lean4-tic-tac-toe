module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20840a_2022002020 : Winning 28 0x20840a 0x2022002020 :=
  nodePacked 49 0 false
    [(0x200000400101, .force 61 41 (.force 33 17 (.force 7 11 (.force 48 18 (.force 51 50 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))))))),
    (0x4, .force 11 7 (.force 9 8 (.force 33 17 (.force 61 41 (.force 53 57 (.force 6 12 (.force 48 18 (.force 63 58 (.force 43 23 (.force 59 27 (.fork 51 50 55))))))))))),
    (0xdfeddfdfdd9f0010, .force 2 0 (.force 11 7 (.force 6 14 (.fork 9 8 12)))),
    (0x10000000005ac0, .force 0 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_214010009_8a4c0000,
     True.intro⟩

public theorem win_20840a_2002022000020 : Winning 28 0x20840a 0x2002022000020 :=
  nodePacked 13 0 false
    [(0xfffdffdfdddf0005, .force 12 14 (.force 9 6 (.fork 11 7 8))),
    (0x5bd0, .force 0 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20840c_22200000030 : Winning 28 0x20840c 0x22200000030 :=
  nodePacked 45 0 false
    [(0x201, .force 30 60 (.force 14 6 (.force 7 11 (.force 46 62 (.force 47 44 (.force 63 31 (.fork 12 13 29))))))),
    (0xffffddddffdf2002, .force 6 14 (.force 9 12 (.fork 11 7 8))),
    (0x4040, .force 7 11 (.force 0 1 (.force 30 60 (.force 42 63 (.force 26 58 (.fork 22 18 62)))))),
    (0x1980, .force 6 14 (.force 30 60 (.force 0 1 (.force 42 63 (.force 26 58 (.fork 22 18 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20840c_222000000030 : Winning 28 0x20840c 0x222000000030 :=
  nodePacked 33 0 false
    [(0xffefddddff9f2003, .force 6 14 (.force 11 7 (.fork 9 8 12))),
    (0x4040, .force 7 11 (.force 0 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))),
    (0x10000000401b80, .force 6 14 (.force 18 48 (.force 34 50 (.force 35 32 (.force 51 19 (.fork 0 1 17))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208448_20002000000824 : Winning 28 0x208448 0x20002000000824 :=
  nodePacked 63 0 false
    [(0x400840084010001, .force 23 43 (.force 22 20 (.force 38 54 (.force 55 4 (.force 39 7 (.fork 51 27 59)))))),
    (0x7bdf7bdf7bde7392, .force 31 47 (.force 42 0 (.fork 26 16 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208448_20002000004820 : Winning 28 0x208448 0x20002000004820 :=
  nodePacked 22 0 false
    [(0xe0020c0000900007, .force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25))))),
    (0xdddf1dfff0f3390, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0x1200020000000000, .force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.fork 42 0 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208488_2020000860 : Winning 28 0x208488 0x2020000860 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))),
    (0x7bff7bdf5bde7316, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 43 23 (.force 42 0 (.force 41 40 (.force 60 22 (.fork 61 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208488_2020400820 : Winning 28 0x208488 0x2020400820 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))),
    (0x7bff7bdf5b9e7356, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 43 23 (.force 42 0 (.force 41 40 (.force 61 1 (.force 58 26 (.force 53 48 (.force 57 49 (.force 59 56 (.fork 25 8 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208488_2200000860 : Winning 28 0x208488 0x2200000860 :=
  nodePacked 41 0 false
    [(0x888098808980001, .force 61 1 (.force 60 22 (.force 63 62 (.force 47 31 (.force 45 30 (.force 46 44 (.fork 29 12 13))))))),
    (0x67777455f7077316, .force 22 60 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63)))))),
    (0x400000, .force 1 61 (.force 0 2 (.force 42 63 (.force 26 58 (.force 40 43 (.force 16 31 (.force 48 32 (.force 60 20 (.force 30 45 (.force 56 52 (.force 8 24 (.force 4 12 (.force 38 55 (.force 14 50 (.fork 46 34 62))))))))))))))),
    (0x8000800000000000, .force 61 1 (.force 22 60 (.force 23 20 (.force 39 55 (.force 51 27 (.force 19 35 (.force 25 28 (.force 9 57 (.force 12 38 (.force 13 14 (.fork 29 17 45))))))))))),
    (0x1000000000000000, .force 1 61 (.force 0 2 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208488_2200400820 : Winning 28 0x208488 0x2200400820 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))),
    (0x7bff59dd7b9e7356, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x80000000, .force 23 43 (.force 55 39 (.force 38 4 (.force 42 0 (.force 46 34 (.force 12 29 (.fork 51 25 59))))))),
    (0x800000000000, .force 42 0 (.force 23 43 (.force 39 55 (.force 27 51 (.force 26 58 (.fork 31 16 19))))))]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_20400800d_40000740002,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_20400800d_40000d40002,
     True.intro⟩

public theorem win_208488_20002000000830 : Winning 28 0x208488 0x20002000000830 :=
  nodePacked 63 0 false
    [(0x400040104010001, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))),
    (0x7bdf7bde7bde7346, .force 31 47 (.force 26 16 (.fork 42 0 58))),
    (0x800080000000, .force 43 23 (.force 42 0 (.force 41 40 (.force 60 22 (.fork 61 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208488_20002000000860 : Winning 28 0x208488 0x20002000000860 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))),
    (0x7bdf7bdf7bde7316, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 43 23 (.force 42 0 (.force 41 40 (.force 60 22 (.fork 61 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208488_20002000400820 : Winning 28 0x208488 0x20002000400820 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))),
    (0x7bdf7bdf7b9e7356, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x80000000, .force 23 43 (.force 55 39 (.force 38 4 (.force 42 0 (.force 46 34 (.force 12 29 (.fork 51 25 59))))))),
    (0x800000000000, .force 42 0 (.force 23 43 (.force 39 55 (.force 27 51 (.force 26 58 (.fork 31 16 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208488_2000002000000860 : Winning 28 0x208488 0x2000002000000860 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))),
    (0x5bff7bdf7bde7316, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 23 43 (.force 39 55 (.force 42 0 (.force 26 58 (.force 22 20 (.force 30 18 (.fork 60 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208488_2000002000400820 : Winning 28 0x208488 0x2000002000400820 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))),
    (0x5bff7bdf7b9e7356, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x80000000, .force 23 43 (.force 55 39 (.force 38 4 (.force 42 0 (.force 46 34 (.force 12 29 (.fork 51 25 59))))))),
    (0x800000000000, .force 42 0 (.force 23 43 (.force 39 55 (.force 27 51 (.force 26 58 (.fork 31 16 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208608_2020000122 : Winning 28 0x208608 0x2020000122 :=
  nodePacked 63 0 false
    [(0x40000000001, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x7bff7bde5bde78d4, .force 31 47 (.force 26 16 (.fork 42 0 58))),
    (0x400800184010000, .force 23 43 (.force 6 12 (.force 2 14 (.force 22 20 (.fork 42 0 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208608_2020000822 : Winning 28 0x208608 0x2020000822 :=
  nodePacked 26 0 false
    [(0x8400840080010001, .force 12 6 (.force 14 13 (.force 38 50 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))))),
    (0x7bff7bdf5bde71d4, .force 31 16 (.force 63 47 (.fork 42 0 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208608_2200000822 : Winning 28 0x208608 0x2200000822 :=
  nodePacked 41 0 false
    [(0xede5ed95ed9d6105, .force 12 6 (.force 25 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))),
    (0x2181040020010d0, .force 22 60 (.force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.fork 42 0 58)))))),
    (0x810400000, .force 25 57 (.force 12 6 (.force 38 51 (.force 4 55 (.force 0 8 (.force 63 42 (.fork 29 17 46))))))),
    (0x1000000000000000, .force 25 57 (.force 17 29 (.force 12 6 (.force 51 38 (.force 0 34 (.force 42 63 (.fork 8 4 59)))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204220009_1550002,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204220009_10550002,
     True.intro⟩

public theorem win_208608_2200020022 : Winning 28 0x208608 0x2200020022 :=
  nodePacked 49 0 false
    [(0xfffdddddffdd7055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 14 13 (.force 38 55 (.force 51 25 (.fork 50 26 48)))))))]
    [8, 11, 41, 45] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_214020009_2000001550000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_214020009_1550002,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_214020009_1750000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_214020009_1d50000,
     True.intro⟩

public theorem win_208608_2200020120 : Winning 28 0x208608 0x2200020120 :=
  nodePacked 41 0 false
    [(0x2000000000000005, .force 25 57 (.force 22 60 (.force 19 28 (.force 12 6 (.fork 51 35 38))))),
    (0x5050, .force 1 61 (.force 22 60 (.force 23 20 (.force 0 2 (.fork 63 42 43))))),
    (0xdffffdddffdd2880, .force 1 61 (.force 6 12 (.fork 2 0 14)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204220009_2000001550000,
     True.intro⟩

public theorem win_208608_22000000122 : Winning 28 0x208608 0x22000000122 :=
  nodePacked 42 0 false
    [(0x8000000000000001, .force 7 11 (.force 26 58 (.force 31 16 (.force 12 6 (.force 14 13 (.force 38 50 (.force 55 4 (.force 39 23 (.fork 51 25 27))))))))),
    (0x7bff59dd7bde78d4, .force 26 58 (.force 31 16 (.fork 63 0 47))),
    (0x400800084010000, .force 6 12 (.force 2 14 (.force 22 62 (.force 23 20 (.fork 63 0 43)))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000229_e0000002c00,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004000229_70000002c00,
     True.intro⟩

public theorem win_208608_22000000822 : Winning 28 0x208608 0x22000000822 :=
  nodePacked 26 0 false
    [(0x400000000000001, .force 12 6 (.force 14 13 (.force 38 50 (.force 25 51 (.force 31 16 (.force 63 47 (.fork 29 17 46))))))),
    (0x7bff59dd7bde71d4, .force 31 16 (.force 63 47 (.fork 42 0 58))),
    (0x8000800080010000, .force 12 6 (.force 14 13 (.force 42 58 (.force 38 50 (.force 4 55 (.force 8 0 (.fork 25 51 59))))))),
    (0x40000000000, .force 12 6 (.force 14 13 (.force 38 50 (.force 25 51 (.force 29 17 (.force 63 46 (.fork 31 16 47)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2298001_8808000088020000,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_2298001_8088000088020000,
     True.intro⟩

public theorem win_208608_22200000022 : Winning 28 0x208608 0x22200000022 :=
  nodePacked 45 0 false
    [(0xfffdddddffdd7055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 13 14 (.force 29 61 (.force 38 55 (.fork 25 17 51))))))),
    (0x900, .force 30 60 (.force 12 6 (.force 13 14 (.force 29 61 (.force 63 46 (.fork 31 28 47))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008068_222020002200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008068_2000222000002200,
     True.intro⟩

public theorem win_208608_22200020020 : Winning 28 0x208608 0x22200020020 :=
  nodePacked 45 0 false
    [(0xfffdddddffdd7055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 13 14 (.force 29 61 (.force 46 63 (.force 60 30 (.fork 44 28 47)))))))),
    (0x900, .force 12 6 (.force 13 14 (.force 29 61 (.force 46 63 (.force 60 30 (.fork 44 28 47))))))]
    [1, 49] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008068_222020002200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008068_2000222020000200,
     True.intro⟩

public theorem win_208608_202200000022 : Winning 28 0x208608 0x202200000022 :=
  nodePacked 41 0 false
    [(0xfffdddddffdd7055, .fork 11 7 8),
    (0x980, .force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204220009_1d50000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204220009_10d50000,
     True.intro⟩

public theorem win_208608_202200020020 : Winning 28 0x208608 0x202200020020 :=
  nodePacked 41 0 false
    [(0xfffdddddffdd7055, .fork 11 7 8),
    (0x2000000000980, .force 1 61 (.force 6 12 (.fork 2 0 14)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204220009_1d50000,
     True.intro⟩

public theorem win_208608_222000000022 : Winning 28 0x208608 0x222000000022 :=
  nodePacked 33 0 false
    [(0xffffddddffdf7055, .fork 11 7 8),
    (0x980, .force 6 12 (.force 2 14 (.force 18 48 (.force 34 50 (.force 35 32 (.force 51 19 (.force 0 17 (.force 27 39 (.force 42 63 (.force 22 62 (.fork 26 30 58)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208608_2002200000022 : Winning 28 0x208608 0x2002200000022 :=
  nodePacked 17 0 false
    [(0xfffdddddfddd5055, .fork 11 7 8),
    (0x2980, .force 25 29 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))]
    [25, 41, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228608_2002202000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228608_2022200000022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228608_2202200000022,
     True.intro⟩

public theorem win_208608_2002200000820 : Winning 28 0x208608 0x2002200000820 :=
  nodePacked 41 0 false
    [(0x6005, .force 25 57 (.force 22 60 (.force 19 28 (.force 12 6 (.fork 51 35 38))))),
    (0xddddfdddfddf0190, .force 1 61 (.force 2 0 (.fork 6 12 14))),
    (0x2220000000001040, .force 22 60 (.force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.force 30 18 (.force 28 29 (.fork 19 25 27))))))))]
    [1, 25] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204220009_10550002,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204220009_12540002,
     True.intro⟩

public theorem win_208608_2002200002020 : Winning 28 0x208608 0x2002200002020 :=
  nodePacked 25 0 false
    [(0xfffdddddfddd5055, .fork 11 7 8),
    (0x2, .force 17 29 (.fork 11 7 8)),
    (0x200000000980, .force 41 57 (.force 6 12 (.force 2 14 (.fork 1 0 61))))]
    [17, 41] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609220_8000c000800050,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609220_8000e000000050,
     True.intro⟩

public theorem win_208608_2002200020020 : Winning 28 0x208608 0x2002200020020 :=
  nodePacked 1 0 false
    [(0xfffdddddfddd5055, .fork 11 7 8),
    (0x200000000980, .force 41 61 (.force 6 12 (.fork 2 0 14)))]
    [13, 25, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20860a_2002200022020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20860a_2002202020020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20860a_2022200020020,
     True.intro⟩

public theorem win_208608_2002202000020 : Winning 28 0x208608 0x2002202000020 :=
  nodePacked 13 0 false
    [(0xfffdddddfddd5055, .fork 11 7 8),
    (0x980, .fork 12 6 14)]
    [1, 17, 41, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2094c0_10003000400030,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2094c0_10003000500020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2094c0_10007000400020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2094c0_1000b000400020,
     True.intro⟩

public theorem win_208608_2022200000020 : Winning 28 0x208608 0x2022200000020 :=
  nodePacked 45 0 false
    [(0xfffdddddfddd5055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 13 14 (.force 29 61 (.force 38 55 (.fork 25 17 51))))))),
    (0x900, .force 12 6 (.force 13 14 (.force 29 61 (.force 30 60 (.force 63 46 (.fork 31 28 47))))))]
    [1, 13, 17, 25] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008068_2000222000002200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008068_2000222000000202,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008068_2000222020000200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008068_2000222000200200,
     True.intro⟩

public theorem win_208608_2202200000020 : Winning 28 0x208608 0x2202200000020 :=
  nodePacked 41 0 false
    [(0xfffdddddfddd5055, .fork 11 7 8),
    (0x20980, .force 1 61 (.force 2 0 (.fork 6 12 14))),
    (0x2000, .force 25 57 (.fork 11 7 8))]
    [1, 25] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204220009_10d50000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204220009_12d40000,
     True.intro⟩

public theorem win_208608_20002000000122 : Winning 28 0x208608 0x20002000000122 :=
  nodePacked 63 0 false
    [(0x400840184010001, .force 7 11 (.force 23 43 (.force 39 55 (.force 12 6 (.force 29 46 (.force 25 17 (.fork 51 27 38))))))),
    (0x7bdf7bde7bde78d4, .force 31 47 (.force 26 16 (.fork 42 0 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208608_20002000000822 : Winning 28 0x208608 0x20002000000822 :=
  nodePacked 26 0 false
    [(0x8400840080010001, .force 12 6 (.force 14 13 (.force 38 50 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))))),
    (0x7bdf7bdf7bde71d4, .force 31 16 (.force 63 47 (.fork 42 0 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208608_2000002000000122 : Winning 28 0x208608 0x2000002000000122 :=
  nodePacked 63 0 false
    [(0x400840184010001, .force 7 11 (.force 23 43 (.force 39 55 (.force 12 6 (.force 29 46 (.force 25 17 (.fork 51 27 38))))))),
    (0x5bff7bde7bde78d4, .force 31 47 (.force 26 16 (.fork 42 0 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208608_2000002000000822 : Winning 28 0x208608 0x2000002000000822 :=
  nodePacked 26 0 false
    [(0x8400840080010001, .force 12 6 (.force 14 13 (.force 38 50 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))))),
    (0x5bff7bdf7bde71d4, .force 31 16 (.force 63 47 (.fork 42 0 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208828_22004001080 : Winning 28 0x208828 0x22004001080 :=
  nodePacked 22 0 false
    [(0x4400040000000407, .force 23 20 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39))))),
    (0x3bffd9ddfb9f6350, .force 0 10 (.force 2 1 (.fork 42 62 63)))]
    [33, 45, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601141_44402008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601141_444002008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601141_1000044002008010,
     True.intro⟩

public theorem win_208a08_20006000082 : Winning 28 0x208a08 0x20006000082 :=
  nodePacked 27 0 false
    [(0x77f7f17771577475, .force 43 59 (.force 23 63 (.force 51 39 (.fork 19 31 35)))),
    (0x40000000100, .force 51 39 (.force 19 35 (.force 23 31 (.fork 43 59 63)))),
    (0x8000880080000, .force 43 59 (.force 63 23 (.force 12 6 (.force 8 10 (.fork 0 4 42))))),
    (0x800000, .force 8 10 (.force 12 6 (.force 4 0 (.force 14 13 (.force 51 39 (.force 55 38 (.fork 59 43 63))))))),
    (0x8000000000, .force 43 59 (.force 12 6 (.force 14 13 (.force 8 10 (.force 4 0 (.force 63 23 (.force 55 38 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))))))),
    (0x8000080000000000, .force 51 39 (.force 35 19 (.force 6 12 (.force 10 8 (.force 2 14 (.force 0 5 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_1401501_40016000810,
     True.intro⟩

public theorem win_209028_1000004010041 : Winning 28 0x209028 0x1000004010041 :=
  nodePacked 32 1 false
    [(0x7bd43b9a59d00b96, .force 37 53 (.force 47 42 (.force 63 31 (.force 29 46 (.force 25 17 (.fork 13 14 49)))))),
    (0xa4044220e6400, .force 37 53 (.force 7 11 (.force 22 52 (.force 23 20 (.force 63 43 (.fork 47 31 42)))))),
    (0x8420842080000000, .force 13 14 (.force 1 9 (.force 41 61 (.force 7 11 (.force 60 22 (.force 30 45 (.force 44 28 (.force 38 35 (.force 55 4 (.force 39 23 (.fork 51 25 27)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_1000104000041 : Winning 28 0x209028 0x1000104000041 :=
  nodePacked 16 1 false
    [(0x2206204200026606, .force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 28 24 (.fork 60 41 44)))))),
    (0x59d8dd9cf9dc0990, .force 13 14 (.force 1 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x2000000, .force 13 14 (.force 1 9 (.force 7 11 (.force 41 61 (.force 37 53 (.fork 22 52 60)))))),
    (0x8420002000000000, .force 7 11 (.force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 30 45 (.force 44 28 (.force 38 35 (.force 55 4 (.force 39 23 (.fork 51 25 27))))))))))),
    (0x20000000000, .force 37 53 (.force 13 14 (.force 25 49 (.force 17 29 (.force 19 18 (.fork 51 35 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8000002020041 : Winning 28 0x209028 0x8000002020041 :=
  nodePacked 34 1 false
    [(0x2202220240006606, .force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))),
    (0xcdd5ddd9bd9d0990, .force 13 14 (.force 1 9 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x1020002000400000, .force 13 14 (.force 1 9 (.force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.force 63 47 (.force 46 29 (.force 43 23 (.fork 42 38 40))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8000402000041 : Winning 28 0x209028 0x8000402000041 :=
  nodePacked 17 1 false
    [(0x2200220200006606, .force 7 11 (.force 37 53 (.force 22 52 (.force 26 48 (.force 16 31 (.fork 18 19 30)))))),
    (0xddd5ddd9fddd0990, .force 13 14 (.force 1 9 (.force 37 53 (.force 41 61 (.fork 33 45 49))))),
    (0x22002000000000, .force 11 7 (.force 13 14 (.force 1 9 (.force 41 61 (.force 26 56 (.force 16 31 (.force 18 19 (.fork 22 30 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8004006004000 : Winning 28 0x209028 0x8004006004000 :=
  nodePacked 50 0 false
    [(0xfef3fdbff0df2507, .force 7 11 (.fork 6 4 9)),
    (0x100020000000ad0, .force 0 10 (.force 2 1 (.force 18 34 (.force 48 33 (.force 42 63 (.force 32 16 (.fork 37 47 53)))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214601000_1002000048808,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214601000_1002000048088,
     True.intro⟩

public theorem win_209028_8004007000000 : Winning 28 0x209028 0x8004007000000 :=
  nodePacked 27 0 false
    [(0xffb3ffbff09f0d95, .force 9 6 (.fork 13 1 14)),
    (0x44000000400002, .force 14 13 (.force 7 11 (.fork 6 4 9))),
    (0x2240, .force 0 10 (.force 11 7 (.force 43 59 (.fork 63 23 42))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1409041_100200e002000,
     True.intro⟩

public theorem win_209028_800400e000000 : Winning 28 0x209028 0x800400e000000 :=
  nodePacked 24 0 false
    [(0xfdf3fdbff0df2507, .force 6 9 (.fork 7 4 11)),
    (0x204020000000ad0, .force 14 13 (.force 0 10 (.force 1 2 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 36)))))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249028_1000020044400800,
     True.intro⟩

public theorem win_209028_88000000020041 : Winning 28 0x209028 0x88000000020041 :=
  nodePacked 34 1 false
    [(0x2000008000806606, .force 37 53 (.force 7 11 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))),
    (0x5656fd5bfb5d0110, .force 11 7 (.force 13 14 (.force 1 9 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x101000004000880, .force 13 14 (.force 1 9 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x20002000000000, .force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 45 30 (.force 44 28 (.force 38 35 (.fork 46 42 47)))))))),
    (0x20000000000, .force 7 11 (.force 14 13 (.force 37 53 (.force 26 48 (.force 50 38 (.force 18 2 (.fork 22 30 52)))))))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_111000000040028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_1011000000040028,
     True.intro⟩

public theorem win_209028_88000400000041 : Winning 28 0x209028 0x88000400000041 :=
  nodePacked 17 1 false
    [(0x2000220022006606, .force 7 11 (.force 37 53 (.force 26 48 (.force 16 31 (.force 18 19 (.fork 22 30 52)))))),
    (0x5777ddfbdddd0990, .force 29 25 (.force 13 14 (.force 61 45 (.fork 1 9 41))))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_888000400000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_8088000400000041,
     True.intro⟩

public theorem win_209028_888000000000041 : Winning 28 0x209028 0x888000000000041 :=
  nodePacked 63 1 false
    [(0x77567fda7bdc6f96, .force 31 47 (.force 26 16 (.fork 37 48 53))),
    (0x21802184010000, .force 13 14 (.force 1 9 (.force 61 41 (.fork 29 45 46))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_200260000a_2020044040800,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_200260000a_40124000002040,
     True.intro⟩

public theorem win_209028_1008000000020041 : Winning 28 0x209028 0x1008000000020041 :=
  nodePacked 34 1 false
    [(0x6882fe9abb880712, .force 7 11 (.force 14 13 (.force 37 53 (.force 26 48 (.force 50 38 (.force 18 2 (.fork 22 30 52))))))),
    (0x8404000100016004, .force 7 11 (.force 37 53 (.force 52 22 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 4 20 55))))))),
    (0x110000044400880, .force 13 14 (.force 1 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 35 32 (.force 38 44 (.force 36 39 (.fork 48 18 24))))))))),
    (0x40000, .force 13 14 (.force 1 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 35 32 (.force 38 44 (.force 36 39 (.fork 48 24 26))))))))),
    (0x20002000000000, .force 11 7 (.force 13 14 (.force 1 9 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 23 43 (.force 29 46 (.force 30 28 (.fork 22 18 20))))))))))),
    (0x1004000000000, .force 7 11 (.force 13 14 (.force 1 9 (.force 37 53 (.force 61 41 (.force 29 45 (.force 63 46 (.force 23 43 (.fork 22 20 52)))))))))]
    [20, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_8001000000840028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_8001080000040028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_8021000000040028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_8401000000040028,
     True.intro⟩

public theorem win_209028_1008000000020201 : Winning 28 0x209028 0x1008000000020201 :=
  nodePacked 34 1 false
    [(0xed07fe1bff0d6006, .force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 37 53 (.fork 22 20 52)))))),
    (0x90000000800dd0, .force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.force 42 46 (.force 33 18 (.fork 32 35 47))))))),
    (0xc000400000, .force 14 13 (.force 37 53 (.force 48 26 (.force 18 33 (.force 2 50 (.force 6 10 (.fork 7 4 11))))))),
    (0x20002000000000, .force 7 11 (.force 4 6 (.force 14 13 (.force 38 55 (.force 26 50 (.force 31 16 (.force 46 42 (.fork 63 29 47))))))))]
    [20, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_8001000000840408,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_8001080000040408,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_8021000000040408,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_8401000000040408,
     True.intro⟩

public theorem win_209028_1008000400000041 : Winning 28 0x209028 0x1008000400000041 :=
  nodePacked 17 1 false
    [(0xed95fedbddcd0f96, .force 25 29 (.force 37 53 (.fork 13 14 49))),
    (0x22006000, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 49 61))))),
    (0x22002000000000, .force 13 14 (.force 1 9 (.force 29 25 (.fork 61 41 45))))]
    [20, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1008000400100041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1008010400000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1048000400000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1208000400000041,
     True.intro⟩

public theorem win_209028_1008000400000201 : Winning 28 0x209028 0x1008000400000201 :=
  nodePacked 17 1 false
    [(0xed95fedbddcd0dd6, .force 13 14 (.force 25 29 (.fork 37 49 53))),
    (0x22006000, .force 37 53 (.force 48 26 (.force 33 18 (.force 1 49 (.fork 41 45 61))))),
    (0x22002000000000, .force 7 11 (.force 4 6 (.force 29 25 (.force 63 46 (.force 23 43 (.fork 55 38 39))))))]
    [20, 40, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1008000400100201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1008010400000201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1048000400000201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229028_1208000400000201,
     True.intro⟩

public theorem win_209028_1048000000000041 : Winning 28 0x209028 0x1048000000000041 :=
  nodePacked 57 1 false
    [(0x2002000000006606, .force 7 11 (.force 37 53 (.force 48 26 (.force 36 24 (.force 52 22 (.force 38 39 (.fork 4 20 55))))))),
    (0xcd95fc9bff8d0990, .force 13 14 (.force 1 9 (.force 61 41 (.fork 53 37 49)))),
    (0x20002000000000, .force 13 14 (.force 9 1 (.force 11 7 (.force 10 8 (.force 41 25 (.force 26 56 (.force 31 16 (.force 63 47 (.force 29 46 (.force 43 23 (.fork 42 40 58))))))))))),
    (0x20000000000, .force 13 14 (.force 1 9 (.force 11 7 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [17, 20, 22, 34, 38, 40] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_842080400004,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_842080400080,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_842080408000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_4000842080400000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_8000842080400000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_10842080400000,
     True.intro⟩

public theorem win_209028_1048000000000201 : Winning 28 0x209028 0x1048000000000201 :=
  nodePacked 57 1 false
    [(0x6507fe0bff8d6006, .force 37 53 (.force 7 11 (.force 52 22 (.force 4 6 (.force 38 55 (.fork 36 20 39)))))),
    (0x8800009000000dd0, .force 13 14 (.force 37 53 (.force 49 25 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 17 61))))))),
    (0x2000400000, .force 7 11 (.force 4 6 (.force 38 55 (.force 14 13 (.force 26 50 (.force 31 16 (.force 63 47 (.force 29 46 (.force 23 43 (.force 27 19 (.fork 25 17 24))))))))))),
    (0x80004000000000, .force 13 14 (.force 11 7 (.force 53 37 (.force 61 49 (.force 29 45 (.force 63 46 (.force 41 1 (.force 26 56 (.fork 31 16 47))))))))),
    (0x10000000000000, .force 13 14 (.force 7 11 (.force 4 6 (.force 53 37 (.force 61 49 (.force 29 45 (.force 63 46 (.force 23 43 (.fork 55 38 39)))))))))]
    [17, 20, 34, 40, 53] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_842000410004,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_842000410080,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_4000842000410000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_10842000410000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_106280008_842800410000,
     True.intro⟩

public theorem win_209028_8000040000400005 : Winning 28 0x209028 0x8000040000400005 :=
  nodePacked 62 1 false
    [(0x3ffffbffff9f6502, .force 6 9 (.fork 7 4 11)),
    (0xad0, .force 37 53 (.force 14 13 (.force 30 46 (.force 48 26 (.force 33 18 (.fork 45 41 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8000040400020001 : Winning 28 0x209028 0x8000040400020001 :=
  nodePacked 51 1 false
    [(0x400000006242, .force 38 25 (.force 39 27 (.fork 37 36 53))),
    (0x7ff7bbbbffdd0d94, .force 13 14 (.fork 9 1 6))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2004601010_d004002004000,
     True.intro⟩

public theorem win_209028_8000042100000001 : Winning 28 0x209028 0x8000042100000001 :=
  nodePacked 47 1 false
    [(0xcee08ce8cce0c94, .force 13 14 (.fork 9 1 6)),
    (0x7310731073106102, .force 7 11 (.fork 6 4 9)),
    (0x200, .force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 35 19 43)))))),
    (0x40, .force 13 14 (.force 1 9 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 44 28 46))))))]
    [16, 48] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104001409_1842080008000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104001409_8001842000008000,
     True.intro⟩

public theorem win_209028_8000044400000001 : Winning 28 0x209028 0x8000044400000001 :=
  nodePacked 46 1 false
    [(0x7ff7bbbbffdd6506, .force 7 11 (.fork 6 4 9)),
    (0xad0, .force 37 53 (.force 14 13 (.force 48 26 (.force 30 62 (.force 33 18 (.fork 45 41 60))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204001409_1222040008000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204001409_1001222000008000,
     True.intro⟩

public theorem win_209028_80000d0000000001 : Winning 28 0x209028 0x80000d0000000001 :=
  nodePacked 41 1 false
    [(0x106242, .force 60 22 (.force 37 53 (.fork 45 30 33))),
    (0x6ffff0ffffcf0d94, .force 13 14 (.fork 9 1 6))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000401029_1001000044048000,
     True.intro⟩

public theorem win_209028_80000e0000000001 : Winning 28 0x209028 0x80000e0000000001 :=
  nodePacked 40 1 false
    [(0x6242, .force 37 53 (.force 48 26 (.force 24 36 (.force 56 8 (.force 52 60 (.fork 7 11 22)))))),
    (0x7ffff0ffffdf0d94, .force 13 14 (.fork 9 1 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8000842000000001 : Winning 28 0x209028 0x8000842000000001 :=
  nodePacked 32 1 false
    [(0xcef08ce8ccf0c94, .force 9 6 (.fork 13 1 14)),
    (0x7310731073106102, .force 6 9 (.fork 7 4 11)),
    (0x40, .force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 44 28 (.force 36 40 (.force 48 24 (.force 33 18 (.fork 35 34 38))))))))),
    (0x200, .force 7 11 (.force 4 6 (.force 38 55 (.force 51 25 (.force 35 19 (.force 33 34 (.force 48 18 (.force 36 24 (.fork 44 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209028_8008000000020041 : Winning 28 0x209028 0x8008000000020041 :=
  nodePacked 34 1 false
    [(0x7100020000006e86, .force 37 53 (.force 48 26 (.force 33 18 (.force 32 35 (.force 36 24 (.force 38 39 (.fork 42 46 47))))))),
    (0x656fddbfbdd0110, .force 11 7 (.force 13 14 (.force 1 9 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x21002004000000, .force 7 11 (.force 13 14 (.force 1 9 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 46 42 (.fork 45 30 47)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_1011000000040028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200409041_1101000000040028,
     True.intro⟩

end TicTacToe.Qubic
