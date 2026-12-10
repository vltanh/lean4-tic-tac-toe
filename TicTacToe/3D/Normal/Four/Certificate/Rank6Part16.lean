module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_182640000_1002004090001 : Winning 27 0x182640000 0x1002004090001 :=
  nodePacked 15 1 false
    [(0xff20f9a09900ffe, .force 29 17 (.force 63 47 (.force 12 46 (.force 13 14 (.force 45 61 (.fork 30 28 60)))))),
    (0xc104400001000, .force 23 20 (.force 63 47 (.force 3 43 (.force 60 41 (.force 45 30 (.force 61 62 (.fork 29 13 17))))))),
    (0x7000000050002000, .force 29 17 (.force 63 47 (.force 12 46 (.force 51 38 (.force 39 27 (.force 55 59 (.fork 23 7 20))))))),
    (0x400020024000, .force 23 20 (.force 63 47 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 59 8 (.force 51 55 (.force 54 57 (.fork 38 6 12)))))))))),
    (0x200000000000, .force 29 17 (.force 28 30 (.force 63 47 (.force 12 46 (.force 44 60 (.force 51 38 (.force 39 27 (.force 55 59 (.fork 23 7 20))))))))),
    (0x800000000000, .force 29 17 (.force 30 28 (.force 60 45 (.force 41 3 (.force 57 9 (.force 51 54 (.force 12 38 (.force 14 13 (.fork 46 62 63))))))))),
    (0x8000000000000000, .force 29 17 (.force 30 28 (.force 60 45 (.force 41 3 (.force 1 61 (.force 57 9 (.force 51 54 (.force 12 38 (.force 14 13 (.force 62 46 (.force 42 2 (.force 20 23 (.force 43 40 (.force 59 8 (.fork 27 11 39)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182640000_1002020090001 : Winning 27 0x182640000 0x1002020090001 :=
  nodePacked 15 1 false
    [(0x700072020000000a, .force 26 30 (.force 27 24 (.force 51 39 (.force 63 47 (.force 55 59 (.fork 38 4 12)))))),
    (0xffe0ddc19927ff4, .force 30 26 (.force 63 47 (.force 60 45 (.force 61 62 (.fork 41 1 3))))),
    (0x44000000, .force 23 20 (.force 63 47 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 59 8 (.force 55 51 (.fork 7 11 39))))))))),
    (0x8000800000000000, .force 23 20 (.force 30 26 (.force 60 45 (.force 41 3 (.force 57 9 (.force 51 54 (.force 39 27 (.force 55 7 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182640000_1002040090001 : Winning 27 0x182640000 0x1002040090001 :=
  nodePacked 15 1 false
    [(0x3776031a1500277e, .force 29 17 (.force 63 47 (.force 12 46 (.force 51 38 (.force 39 27 (.force 55 59 (.fork 23 7 20))))))),
    (0x4880040008000880, .force 23 20 (.force 29 17 (.force 63 47 (.force 3 43 (.force 12 46 (.force 14 13 (.force 6 9 (.fork 38 51 54)))))))),
    (0x504420024000, .force 63 47 (.force 23 20 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 59 8 (.force 7 11 (.fork 55 39 51))))))))),
    (0x80000900000, .force 29 17 (.force 63 47 (.force 12 46 (.force 51 38 (.force 59 55 (.force 42 8 (.force 13 14 (.force 62 2 (.fork 61 45 60))))))))),
    (0x8000000000000, .force 23 20 (.force 63 47 (.force 3 43 (.force 11 7 (.force 60 41 (.force 62 61 (.force 42 2 (.force 8 59 (.force 9 10 (.force 12 6 (.force 14 13 (.fork 29 17 46))))))))))))]
    [12, 39, 45, 47, 63] (by decide +kernel)
    ⟨moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182748000_1002040891001),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182648000_100a040090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182648000_1202040090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182648000_1802040090001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182648000_8001002040090001,
     True.intro⟩

public theorem win_182640000_80010000000b0001 : Winning 27 0x182640000 0x80010000000b0001 :=
  nodePacked 37 1 false
    [(0x7f06f78a7d007b06, .force 53 5 (.force 20 23 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0x40080000008408, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53))))),
    (0x90005000900090, .force 26 30 (.force 42 47 (.force 2 62 (.force 34 50 (.force 33 35 (.force 41 45 (.force 49 13 (.force 57 9 (.fork 61 1 53))))))))),
    (0x60, .force 42 47 (.force 2 62 (.force 7 52 (.force 8 59 (.force 23 20 (.force 34 50 (.force 38 46 (.fork 39 36 55))))))))]
    [34, 51, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182640000_80010004000b0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182640000_80090000000b0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182640000_80210000000b0001,
     True.intro⟩

public theorem win_182640000_8001000004090001 : Winning 27 0x182640000 0x8001000004090001 :=
  nodePacked 37 1 false
    [(0x220262022002b402, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53))))),
    (0x5ddc9ddc59904bdc, .force 53 5 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 61 41 57))))),
    (0x20, .force 42 47 (.force 2 62 (.force 17 29 (.force 34 50 (.force 33 35 (.fork 49 1 13))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182640000_8021000004090001,
     True.intro⟩

public theorem win_182640000_8001000040090001 : Winning 27 0x182640000 0x8001000040090001 :=
  nodePacked 37 1 false
    [(0x220262022002b402, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53))))),
    (0x5ddc9ddc1d904bdc, .force 53 5 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 61 41 57))))),
    (0x20, .force 42 47 (.force 2 62 (.force 17 29 (.force 34 50 (.force 33 35 (.fork 49 1 13))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182640000_8021000040090001,
     True.intro⟩

public theorem win_182640000_8021000000090001 : Winning 27 0x182640000 0x8021000000090001 :=
  nodePacked 58 1 false
    [(0x7bd6fffa0990fffe, .force 29 17 (.fork 30 26 28)),
    (0x8000430020000, .force 26 30 (.force 42 10 (.force 59 8 (.force 56 57 (.force 11 41 (.fork 27 24 43))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_186420020_1000000298401,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_186420020_1000020098401,
     True.intro⟩

public theorem win_182640000_8401000000090001 : Winning 27 0x182640000 0x8401000000090001 :=
  nodePacked 53 1 false
    [(0x7bd6fffa0990fffe, .force 29 17 (.fork 30 26 28)),
    (0x8000474020000, .force 37 5 (.force 52 7 (.force 55 54 (.force 4 38 (.fork 20 23 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184028008_b000400010001 : Winning 27 0x184028008 0xb000400010001 :=
  nodePacked 50 1 false
    [(0xeee0cd920bbc2776, .force 38 14 (.force 11 7 (.force 41 56 (.force 60 22 (.force 44 35 (.force 30 45 (.fork 28 12 29))))))),
    (0x1110022040400880, .force 63 47 (.force 23 43 (.force 27 19 (.force 25 24 (.force 29 21 (.force 12 46 (.fork 14 13 38))))))),
    (0x304830005000, .force 11 7 (.force 41 56 (.force 63 47 (.force 43 23 (.force 27 59 (.force 42 40 (.force 58 10 (.force 60 22 (.fork 62 54 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184028008_d000400010001 : Winning 27 0x184028008 0xd000400010001 :=
  nodePacked 49 1 false
    [(0x1110020200400882, .force 63 47 (.force 23 43 (.force 27 19 (.force 25 24 (.force 13 37 (.force 12 14 (.fork 29 21 46))))))),
    (0xeee0ddd83bb87770, .force 11 7 (.force 41 56 (.force 33 1 (.force 45 37 (.fork 60 22 30))))),
    (0x202040000000, .force 11 7 (.force 41 56 (.force 1 33 (.force 61 21 (.force 63 47 (.fork 60 22 62))))))]
    [2, 18] (by decide +kernel)
    ⟨transportedSparse sym122 (by decide +kernel) (by decide +kernel) win_5008431000_e7200000,
     transportedSparse sym122 (by decide +kernel) (by decide +kernel) win_5008431000_b7200000,
     True.intro⟩

public theorem win_184408008_1000000070401 : Winning 27 0x184408008 0x1000000070401 :=
  nodePacked 19 1 false
    [(0xfff6ff7673307bf6, .force 51 35 (.fork 27 23 39)),
    (0x8808800000, .force 11 7 (.fork 41 56 60))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184488008_9000000070401,
     True.intro⟩

public theorem win_184408008_10000000d0401 : Winning 27 0x184408008 0x10000000d0401 :=
  nodePacked 17 1 false
    [(0xeefefdfe7bb07376, .force 11 7 (.fork 41 56 60)),
    (0x880, .force 60 41 (.force 30 45 (.force 63 47 (.force 62 61 (.force 29 28 (.fork 46 12 14)))))),
    (0x1100020000000000, .force 7 11 (.force 47 63 (.fork 37 42 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_184408008_1000008070001 : Winning 27 0x184408008 0x1000008070001 :=
  nodePacked 19 1 false
    [(0xeef6fdfa73b07776, .force 11 7 (.fork 41 56 60)),
    (0x400000880, .force 51 35 (.force 60 41 (.force 30 45 (.fork 28 25 29)))),
    (0x1100020000000000, .force 7 11 (.force 47 63 (.fork 37 42 52)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184488008_9000008070001,
     True.intro⟩

public theorem win_184408008_10000080d0001 : Winning 27 0x184408008 0x10000080d0001 :=
  nodePacked 17 1 false
    [(0xeefefdfe73b07776, .force 11 7 (.fork 41 56 60)),
    (0x880, .force 60 41 (.force 30 45 (.force 63 47 (.force 62 61 (.force 46 14 (.fork 29 12 28)))))),
    (0x1100020000000000, .force 7 11 (.force 47 63 (.fork 37 42 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_18440a000_2842002000100 : Winning 27 0x18440a000 0x2842002000100 :=
  nodePacked 59 0 false
    [(0xc7fd5bde09bb5eff, .force 30 18 (.force 29 28 (.fork 45 60 61))),
    (0x3000200070040000, .force 14 12 (.force 38 50 (.force 6 54 (.force 21 16 (.force 4 55 (.force 5 7 (.fork 10 0 2)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18440a000_802842002000000 : Winning 27 0x18440a000 0x802842002000000 :=
  nodePacked 8 0 false
    [(0x1000000215011, .force 30 18 (.force 29 28 (.fork 45 60 61))),
    (0xf7fc7bde799e0eee, .force 12 14 (.force 0 4 (.fork 16 21 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_18440c000_1048842000000000 : Winning 27 0x18440c000 0x1048842000000000 :=
  nodePacked 57 0 false
    [(0x2db53bde09bb0fff, .force 30 18 (.force 12 13 (.force 29 28 (.fork 46 62 63)))),
    (0x8000000060041000, .force 38 50 (.force 21 16 (.force 23 20 (.force 19 27 (.force 55 4 (.force 7 39 (.force 11 3 (.force 41 56 (.fork 25 9 28))))))))),
    (0x4000400010002000, .force 18 30 (.force 50 38 (.force 34 2 (.force 16 21 (.force 19 17 (.force 33 35 (.fork 48 0 3))))))),
    (0x2000002000000, .force 30 18 (.force 46 62 (.force 29 28 (.fork 12 13 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18440c000_1208842000000000 : Winning 27 0x18440c000 0x1208842000000000 :=
  nodePacked 54 0 false
    [(0xedb37b9e7bbf3fbf, .fork 38 6 50),
    (0x4004000000040, .force 30 18 (.force 46 62 (.force 29 28 (.fork 12 13 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184600010_1040002010101 : Winning 27 0x184600010 0x1040002010101 :=
  nodePacked 59 1 false
    [(0xf70efb8e790e7a0e, .force 38 55 (.force 6 54 (.force 20 23 (.force 7 5 (.fork 52 36 37))))),
    (0x700070000000e0, .force 18 30 (.force 23 20 (.force 27 19 (.force 43 11 (.force 63 3 (.force 15 47 (.fork 51 39 55))))))),
    (0x80000000000400, .force 30 18 (.force 20 23 (.force 28 29 (.force 36 52 (.force 44 40 (.force 60 12 (.force 15 45 (.force 63 47 (.force 61 62 (.fork 41 1 3)))))))))),
    (0x908000, .force 38 55 (.force 54 6 (.force 50 14 (.force 58 62 (.force 56 57 (.force 41 11 (.force 35 44 (.force 34 33 (.fork 18 2 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184600010_801000002010101 : Winning 27 0x184600010 0x801000002010101 :=
  nodePacked 42 1 false
    [(0xf7ee7bce790efe6e, .force 20 23 (.force 37 47 (.fork 52 7 36))),
    (0x10803000900080, .force 18 30 (.force 2 62 (.force 38 55 (.fork 34 46 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_186400001_8000842000200020 : Winning 27 0x186400001 0x8000842000200020 :=
  nodePacked 53 1 false
    [(0xccf08ce09838cce, .force 28 19 (.fork 30 18 29)),
    (0x7310731060147310, .force 19 28 (.fork 27 24 23)),
    (0x80000, .force 48 16 (.force 24 27 (.force 36 12 (.force 40 44 (.force 56 8 (.fork 60 20 52)))))),
    (0x10000000, .force 48 16 (.force 18 30 (.force 33 3 (.force 34 35 (.force 50 2 (.fork 51 17 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_186400001_8020842000200000 : Winning 27 0x186400001 0x8020842000200000 :=
  nodePacked 5 1 false
    [(0x8ce08ce09838cce, .force 28 19 (.fork 30 18 29)),
    (0x7310731060147310, .force 19 28 (.fork 27 24 23)),
    (0x400000000080000, .force 48 16 (.force 10 15 (.force 24 27 (.force 12 36 (.force 4 8 (.force 6 7 (.fork 38 51 54))))))),
    (0x10000000, .force 48 16 (.force 10 15 (.force 18 30 (.force 3 33 (.force 1 2 (.force 9 13 (.fork 41 60 57)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186400021_8021842000200000,
     True.intro⟩

public theorem win_186400008_842010200001 : Winning 27 0x186400008 0x842010200001 :=
  nodePacked 63 1 false
    [(0x7fdf73de6006ffd6, .force 27 24 (.fork 23 19 43)),
    (0x110000, .force 23 43 (.fork 27 19 24)),
    (0x80009880000, .force 18 30 (.force 48 33 (.force 41 60 (.force 57 9 (.force 56 11 (.fork 58 53 59))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_1000814601000_208124082000000,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_1000814601000_8124082000200,
     True.intro⟩

public theorem win_186400008_842010200020 : Winning 27 0x186400008 0x842010200020 :=
  nodePacked 53 0 false
    [(0x7fde7bdc2000ffd6, .force 18 30 (.force 27 24 (.force 19 23 (.force 16 17 (.fork 48 0 33))))),
    (0x99b0000, .force 18 30 (.force 48 33 (.force 41 60 (.force 57 9 (.force 56 11 (.fork 58 59 63)))))),
    (0x1000240040000, .force 27 24 (.force 19 23 (.force 51 35 (.force 41 60 (.force 9 57 (.fork 12 6 38))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_1000814600200_208124082000000,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_1000814600200_200124082001000,
     True.intro⟩

public theorem win_186400008_20842010200000 : Winning 27 0x186400008 0x20842010200000 :=
  nodePacked 5 0 false
    [(0x7fde7bdc2000ffd6, .force 18 30 (.force 27 24 (.force 19 23 (.force 16 17 (.fork 48 0 33))))),
    (0x10002499f0000, .force 41 60 (.force 9 57 (.force 1 13 (.force 0 2 (.force 15 10 (.fork 11 7 56))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186400028_20842010200001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186400028_8020842010200000,
     True.intro⟩

public theorem win_186400008_8000842010200000 : Winning 27 0x186400008 0x8000842010200000 :=
  nodePacked 0 1 false
    [(0x7fde7bdc299affd6, .force 18 30 (.fork 48 16 33)),
    (0x1000240050000, .force 41 60 (.force 9 57 (.force 12 6 (.force 8 4 (.fork 11 10 56)))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186400009_8000842010200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186400009_8020842010200000,
     True.intro⟩

public theorem win_186400020_1000000098401 : Winning 27 0x186400020 0x1000000098401 :=
  nodePacked 17 1 false
    [(0xfffefffc09907bd6, .force 30 18 (.fork 29 21 28)),
    (0x250040008, .force 21 29 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))]
    [21, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186420020_1000000298401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186420020_1000020098401,
     True.intro⟩

public theorem win_186400020_20842000200001 : Winning 27 0x186400020 0x20842000200001 :=
  nodePacked 63 1 false
    [(0xccf08ce09838cce, .force 30 18 (.fork 28 19 29)),
    (0x7310731060147310, .force 27 24 (.fork 19 28 23)),
    (0x10000000, .force 27 24 (.force 23 19 (.force 3 43 (.force 41 60 (.force 11 56 (.force 15 7 (.force 9 57 (.force 13 1 (.fork 12 6 14))))))))),
    (0x80000, .force 30 18 (.force 29 28 (.force 12 46 (.force 38 51 (.force 14 50 (.force 15 13 (.force 6 54 (.force 7 4 (.fork 3 9 11)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_186400020_8020842000200000 : Winning 27 0x186400020 0x8020842000200000 :=
  nodePacked 0 1 false
    [(0x8ce08ce09838cce, .force 28 19 (.fork 30 18 29)),
    (0x7310731060147310, .force 19 28 (.fork 27 24 23)),
    (0x400000000080000, .force 48 16 (.force 10 15 (.force 24 27 (.force 12 36 (.force 4 8 (.force 6 7 (.fork 38 51 54))))))),
    (0x10000000, .force 48 16 (.force 10 15 (.force 18 30 (.force 3 33 (.force 1 2 (.force 9 13 (.fork 41 60 57)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186400021_8021842000200000,
     True.intro⟩

public theorem win_20004100b_1022000082004 : Winning 27 0x20004100b 0x1022000082004 :=
  nodePacked 25 4 false
    [(0xfff4fd99f9f14ff0, .force 17 49 (.fork 51 34 38)),
    (0xa000000020000, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 59 (.force 26 58 (.force 27 24 (.force 30 22 (.force 63 21 (.force 29 46 (.force 31 28 (.fork 15 5 47))))))))))),
    (0x4400000000, .force 8 4 (.force 17 49 (.force 42 59 (.fork 21 29 63))))]
    [15, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20204100b_102200008a004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20204100b_1022004082004,
     True.intro⟩

public theorem win_20004100b_1022000088004 : Winning 27 0x20004100b 0x1022000088004 :=
  nodePacked 26 4 false
    [(0xedb4dd99b9b14db0, .force 6 9 (.force 17 49 (.force 51 34 (.force 22 30 (.fork 38 25 54))))),
    (0x1240200040400240, .force 8 4 (.force 17 49 (.force 51 34 (.force 25 38 (.force 42 59 (.fork 21 29 63)))))),
    (0x4400002000, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 58 (.force 17 49 (.force 25 59 (.fork 21 29 63))))))),
    (0xa000002020000, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 58 (.force 63 21 (.force 29 46 (.force 30 22 (.force 28 31 (.force 60 44 (.force 61 62 (.fork 13 5 45)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20004100b_1022004080004 : Winning 27 0x20004100b 0x1022004080004 :=
  nodePacked 15 4 false
    [(0xfefefdddfbf30190, .force 9 6 (.fork 5 10 13)),
    (0x660, .force 17 49 (.force 51 34 (.force 25 38 (.force 21 29 (.force 42 63 (.fork 8 4 59)))))),
    (0x100000000006000, .force 11 7 (.force 8 4 (.fork 9 6 10)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20004900b_1022004080804,
     True.intro⟩

public theorem win_20020100b_22002000224 : Winning 27 0x20020100b 0x22002000224 :=
  nodePacked 57 4 false
    [(0x59d8f9d9fdd0edd0, .force 49 17 (.force 53 61 (.force 48 18 (.fork 63 42 58)))),
    (0x4000400090000, .force 49 17 (.force 53 61 (.force 63 42 (.fork 48 18 58)))),
    (0x8000040000020000, .force 8 4 (.force 48 18 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))),
    (0x2421000000040000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 17 49 51)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2000602821_20000000009298,
     True.intro⟩

public theorem win_20020100b_2022002000024 : Winning 27 0x20020100b 0x2022002000024 :=
  nodePacked 13 4 false
    [(0x7cf87998309a0190, .force 15 14 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0x4440, .force 4 8 (.force 18 48 (.force 38 55 (.force 42 63 (.force 34 46 (.force 35 32 (.fork 51 17 19))))))),
    (0x3058000cd458800, .force 9 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 35 19 32))))))),
    (0x500000000, .force 4 8 (.force 15 14 (.force 7 11 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))))),
    (0x4000000000, .force 4 8 (.force 9 6 (.force 48 18 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))),
    (0x8000040000000000, .force 8 4 (.force 14 15 (.force 48 18 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020300b_2022002000224,
     True.intro⟩

public theorem win_2002010a1_1002000048808 : Winning 27 0x2002010a1 0x1002000048808 :=
  nodePacked 26 1 false
    [(0xfffeffddfbdb6606, .fork 4 6 8),
    (0x150, .force 63 42 (.force 29 46 (.force 25 17 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 28 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201821_1002000048088 : Winning 27 0x200201821 0x1002000048088 :=
  nodePacked 26 1 false
    [(0x7beefbddfb9b6046, .force 8 4 (.force 10 9 (.fork 42 58 63))),
    (0x8400040000000710, .force 41 56 (.force 1 61 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204201821_1002000448088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204201821_11002000048088,
     True.intro⟩

public theorem win_200201821_100222004008000 : Winning 27 0x200201821 0x100222004008000 :=
  nodePacked 48 1 false
    [(0x44224e, .force 32 16 (.force 63 42 (.force 29 46 (.force 34 35 (.fork 17 25 51))))),
    (0xeefeddddbb9b4590, .force 3 18 (.force 9 6 (.fork 1 2 13)))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_206203800_11002000048088,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_206203800_1002000448088,
     True.intro⟩

public theorem win_200208209_222004000820 : Winning 27 0x200208209 0x222004000820 :=
  nodePacked 56 1 false
    [(0xfefedc0dba9b6406, .force 48 18 (.force 12 6 (.force 24 36 (.fork 8 4 40)))),
    (0x1d0414011d0, .force 1 2 (.force 17 49 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x1000000040000, .force 1 2 (.force 17 49 (.force 25 29 (.force 12 6 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208209_100222000000820 : Winning 27 0x200208209 0x100222000000820 :=
  nodePacked 26 1 false
    [(0xfefedddc7bda75d6, .force 16 31 (.fork 48 18 32)),
    (0x1000180050000, .force 2 1 (.force 6 12 (.force 10 14 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208809_9020004000082 : Winning 27 0x200208809 0x9020004000082 :=
  nodePacked 12 2 false
    [(0xfff0fdfdfbdf6004, .force 8 4 (.fork 9 6 10)),
    (0x370, .force 63 42 (.force 29 46 (.force 25 17 (.force 31 47 (.force 28 30 (.force 22 19 (.fork 23 20 43))))))),
    (0x400, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209809_b020004000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200209809_d020004000082,
     True.intro⟩

public theorem win_200209401_1000004440028 : Winning 27 0x200209401 0x1000004440028 :=
  nodePacked 30 1 false
    [(0x6ffe0bfd0b9b6bd6, .force 60 45 (.force 28 44 (.force 29 31 (.fork 63 42 46)))),
    (0x8000d40090000000, .force 45 60 (.force 41 37 (.force 61 1 (.fork 13 14 29)))),
    (0x200020000000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240209401_1001000004440028,
     True.intro⟩

public theorem win_200209401_1000044040028 : Winning 27 0x200209401 0x1000044040028 :=
  nodePacked 22 1 false
    [(0x6246, .force 4 8 (.force 38 55 (.force 63 42 (.force 25 51 (.fork 29 17 46))))),
    (0x3bdef3fdbb1b0990, .force 14 13 (.force 42 63 (.fork 2 6 62))),
    (0xc4200c0000800000, .force 4 8 (.force 14 13 (.force 38 55 (.fork 6 2 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020a408_222000000224 : Winning 27 0x20020a408 0x222000000224 :=
  nodePacked 25 0 false
    [(0xfef2dd09b09b01d3, .force 12 14 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x10000d04d405800, .force 17 29 (.force 49 1 (.force 48 18 (.force 51 50 (.force 34 0 (.fork 35 19 32)))))),
    (0xd000400040000, .force 11 7 (.force 12 14 (.force 29 17 (.force 63 46 (.force 43 23 (.force 59 27 (.fork 42 0 8)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020a408_222000000260 : Winning 27 0x20020a408 0x222000000260 :=
  nodePacked 38 0 false
    [(0xfc77dd1df15f0107, .force 7 11 (.force 12 14 (.force 55 4 (.force 39 23 (.fork 51 25 27))))),
    (0x88008008800010, .force 7 11 (.force 14 12 (.force 26 50 (.force 42 58 (.force 31 16 (.fork 63 0 47)))))),
    (0x100000004000880, .force 4 55 (.force 12 14 (.force 0 8 (.force 1 2 (.force 42 63 (.force 34 46 (.fork 17 49 51))))))),
    (0x5000, .force 7 11 (.force 55 4 (.force 23 39 (.force 63 43 (.force 48 18 (.force 58 53 (.fork 42 0 26)))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2002800419_4000700260,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2002800419_40000000700260,
     True.intro⟩

public theorem win_20020a408_2220000002a0 : Winning 27 0x20020a408 0x2220000002a0 :=
  nodePacked 22 0 false
    [(0x84000c0000900001, .force 14 12 (.force 6 2 (.force 18 48 (.force 26 30 (.fork 38 50 54))))),
    (0x79fed1ddb90b5906, .force 23 20 (.force 18 48 (.force 26 30 (.force 42 58 (.fork 63 0 43))))),
    (0x1000044040000, .force 23 20 (.force 63 43 (.force 42 0 (.force 2 62 (.fork 14 6 12)))))]
    [4, 6, 25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20060a408_2220000002b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20060a408_2220000002e0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20060a408_2220020002a0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20060a408_2002220000002a0,
     True.intro⟩

public theorem win_20020a408_222000001220 : Winning 27 0x20020a408 0x222000001220 :=
  nodePacked 42 0 false
    [(0x10001, .force 18 48 (.force 26 58 (.force 22 30 (.force 2 62 (.force 50 34 (.fork 14 6 38)))))),
    (0x79ff59dd79de49d6, .force 26 58 (.force 31 16 (.fork 63 0 47))),
    (0x400800084000000, .force 48 18 (.force 0 63 (.force 1 2 (.force 32 16 (.force 17 49 (.fork 34 35 51)))))),
    (0x8000000000000000, .force 26 58 (.force 16 31 (.force 48 18 (.force 0 32 (.force 2 1 (.force 14 6 (.force 38 50 (.force 46 34 (.fork 62 22 30)))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004800419_4000701060,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004800419_40000000701060,
     True.intro⟩

public theorem win_20020a408_222000004220 : Winning 27 0x20020a408 0x222000004220 :=
  nodePacked 63 0 false
    [(0x421040004040001, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x79ded9ddf9db19d6, .force 42 0 (.force 48 18 (.fork 58 26 53)))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204188009_802e60000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204188009_820e60000,
     True.intro⟩

public theorem win_20020a408_222002000220 : Winning 27 0x20020a408 0x222002000220 :=
  nodePacked 57 0 false
    [(0x12, .force 7 11 (.force 14 12 (.force 2 6 (.force 18 48 (.force 34 50 (.force 35 32 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))))))),
    (0x79f6599c79da0900, .force 48 18 (.force 14 12 (.force 2 6 (.force 0 1 (.force 16 32 (.force 26 31 (.fork 42 58 63))))))),
    (0x8400840084010000, .force 14 12 (.force 2 6 (.force 0 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))))),
    (0x100040000, .force 14 12 (.force 2 6 (.force 0 1 (.force 42 63 (.force 26 58 (.force 38 50 (.force 46 34 (.fork 62 22 30)))))))),
    (0x1000000000000, .force 14 12 (.force 2 6 (.force 0 1 (.force 42 63 (.force 62 22 (.force 46 30 (.force 38 34 (.fork 26 50 58))))))))]
    [0, 2, 6, 7, 12, 14, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_224180009_1000002e60000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_224180009_102e60000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_224180009_402e60000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_224180009_2e60004,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_224180009_8000002e60000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_224180009_802e60000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_224180009_4002e60000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_224180009_2e61000,
     True.intro⟩

public theorem win_20020a408_200222000000220 : Winning 27 0x20020a408 0x200222000000220 :=
  nodePacked 25 0 false
    [(0x2022000020020047, .force 12 14 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0xdddddddddddd0990, .force 17 29 (.force 1 49 (.force 2 0 (.fork 14 6 12)))),
    (0x5000, .force 17 29 (.force 1 49 (.force 0 2 (.force 18 48 (.force 51 34 (.fork 19 16 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020b001_8001000000044108 : Winning 27 0x20020b001 0x8001000000044108 :=
  nodePacked 25 1 false
    [(0x7bd6f7b9dd590ef6, .force 17 29 (.fork 51 34 38)),
    (0x8004420020000, .force 5 10 (.fork 37 49 53))]
    [23, 43, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220b001_8001000000844108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220b001_8001080000044108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220b001_8021000000044108,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220b001_8401000000044108,
     True.intro⟩

public theorem win_20020b001_8001000000844008 : Winning 27 0x20020b001 0x8001000000844008 :=
  nodePacked 43 1 false
    [(0x7000222000000e66, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 35 47 (.fork 34 17 32)))))),
    (0xbded5ddff5b0090, .force 5 10 (.force 1 9 (.force 41 61 (.fork 37 45 53))))]
    [8, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000849011_8001080200004108,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000849011_8021080200000108,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000849011_8401080200000108,
     True.intro⟩

public theorem win_20020b001_8001080000044008 : Winning 27 0x20020b001 0x8001080000044008 :=
  nodePacked 23 1 false
    [(0x7b5af73dfb5b0002, .force 4 8 (.force 5 10 (.force 55 38 (.fork 7 6 39)))),
    (0xf64, .force 20 22 (.force 60 40 (.force 28 44 (.force 30 45 (.force 31 29 (.fork 16 24 26)))))),
    (0x8400c004000090, .force 5 10 (.force 1 9 (.force 49 17 (.fork 37 25 53))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a0b001_8021080000044008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a0b001_8401080000044008,
     True.intro⟩

public theorem win_20020b001_8021000000044008 : Winning 27 0x20020b001 0x8021000000044008 :=
  nodePacked 58 1 false
    [(0x2002222000090a46, .force 4 8 (.force 10 5 (.force 42 26 (.force 38 55 (.force 51 25 (.fork 34 17 46)))))),
    (0x5bdcd5ddfd500090, .force 5 10 (.force 1 9 (.force 49 17 (.force 37 25 (.fork 41 45 61))))),
    (0x420, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 1 49 (.force 39 27 (.force 37 36 (.fork 41 45 61)))))))),
    (0x2020000, .force 8 4 (.force 10 5 (.force 11 9 (.force 26 42 (.force 41 56 (.force 61 1 (.fork 45 29 37)))))))]
    [8, 23, 43] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1002802224000_4124024000020,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1002802224000_104124024000000,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1002802224000_4124024000800,
     True.intro⟩

public theorem win_20020b001_8401000000044008 : Winning 27 0x20020b001 0x8401000000044008 :=
  nodePacked 53 1 false
    [(0x7bdef7ddff5b0bd6, .fork 5 10 37),
    (0x2000000420, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.force 34 17 (.force 35 32 (.force 41 44 (.force 43 47 (.fork 42 40 46)))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2000604828_124024804000000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2000604828_124124004000000,
     True.intro⟩

public theorem win_200218003_10008000e0008 : Winning 27 0x200218003 0x10008000e0008 :=
  nodePacked 51 2 false
    [(0x7ff67bf57bd07ff4, .force 63 42 (.fork 31 26 47)),
    (0x8000840084000000, .force 5 10 (.force 41 61 (.fork 37 45 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200218003_90000000e0008 : Winning 27 0x200218003 0x90000000e0008 :=
  nodePacked 35 2 false
    [(0x7ff07bf57bd07ff4, .force 63 42 (.fork 31 26 47)),
    (0x8000840084000000, .force 5 10 (.force 41 61 (.fork 37 45 53)))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50048100c_d000000070001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_50048100c_b000000070001,
     True.intro⟩

public theorem win_200241009_7200400000004 : Winning 27 0x200241009 0x7200400000004 :=
  nodePacked 51 1 false
    [(0xff70dfb9fddbeee2, .force 4 8 (.fork 38 25 55)),
    (0x80004002000110, .force 6 9 (.force 19 35 (.force 16 17 (.force 63 42 (.force 46 29 (.force 23 43 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200241009_d200400000004 : Winning 27 0x200241009 0xd200400000004 :=
  nodePacked 49 1 false
    [(0x20002, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x7ff09bf9ddd9eff0, .force 17 1 (.force 29 25 (.fork 63 42 46))),
    (0x8000440022000000, .force 8 4 (.force 1 17 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200242009_3002002020002 : Winning 27 0x200242009 0x3002002020002 :=
  nodePacked 51 2 false
    [(0x77747354e1115774, .force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))),
    (0x80000010000880, .force 19 35 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 31 16 27)))))),
    (0x800888008800000, .force 35 19 (.force 34 32 (.force 42 63 (.force 38 46 (.force 2 50 (.force 22 62 (.fork 41 44 60))))))),
    (0x800000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.force 31 16 (.force 27 19 (.fork 15 39 47)))))))]
    [15, 19, 22, 26, 32, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_216280001_1020000470008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_216280001_1000001470008,
     moveForcesPacked 19 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_217280001_1000008471008),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_216280001_1001000000470008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_216280001_1000000c70008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_216280001_8001000000470008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_216280001_1040000470008,
     True.intro⟩

public theorem win_200248009_d020400000004 : Winning 27 0x200248009 0xd020400000004 :=
  nodePacked 49 1 false
    [(0x20002, .force 63 42 (.force 31 47 (.force 26 16 (.force 22 30 (.fork 23 20 43))))),
    (0xffd0fdd9ddd91b90, .force 5 10 (.force 17 1 (.force 25 29 (.fork 37 13 53)))),
    (0x20002022006460, .force 17 1 (.force 16 19 (.force 63 42 (.fork 31 26 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200268001_1222004000800 : Winning 27 0x200268001 0x1222004000800 :=
  nodePacked 56 1 false
    [(0x100600000240200e, .force 19 16 (.force 51 34 (.force 27 39 (.force 31 23 (.fork 63 42 47))))),
    (0xeef0ddd9f99957f0, .force 1 49 (.force 2 3 (.fork 34 50 51))),
    (0x8000400000000, .force 25 29 (.force 10 5 (.force 42 63 (.force 19 16 (.force 22 28 (.force 2 62 (.fork 1 3 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200268001_101222004000000 : Winning 27 0x200268001 0x101222004000000 :=
  nodePacked 11 1 false
    [(0x200000040008e, .force 10 5 (.force 25 29 (.force 42 63 (.fork 8 9 59)))),
    (0xeeecddddfb997770, .force 3 7 (.fork 1 2 49))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200268801_111222004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200268801_1101222004000000,
     True.intro⟩

public theorem win_200283001_b000800040008 : Winning 27 0x200283001 0xb000800040008 :=
  nodePacked 50 1 false
    [(0xff70ff15f3d30666, .force 4 8 (.force 14 15 (.fork 38 26 55))),
    (0x8000c00c000990, .force 15 14 (.force 5 10 (.force 37 53 (.force 41 45 (.fork 1 9 61))))),
    (0x200000c000, .force 63 42 (.force 29 46 (.force 61 45 (.force 25 17 (.force 28 22 (.fork 60 44 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200283001_d000800040008 : Winning 27 0x200283001 0xd000800040008 :=
  nodePacked 49 1 false
    [(0x2c622, .force 8 4 (.force 42 63 (.fork 25 37 59))),
    (0xfff0fff1ffd109d0, .force 1 17 (.force 5 9 (.fork 15 10 14)))]
    [2, 34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200602241_222222002000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200602241_2202222002000000,
     True.intro⟩

end TicTacToe.Qubic
