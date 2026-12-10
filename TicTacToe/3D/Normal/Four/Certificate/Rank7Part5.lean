module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_104882808_2842082000100 : Winning 26 0x104882808 0x2842082000100 :=
  nodePacked 59 0 false
    [(0x77fd73de717756f7, .fork 43 27 63),
    (0x8008000, .force 63 43 (.fork 51 35 55)),
    (0x8000080000000000, .force 15 7 (.force 41 56 (.force 35 51 (.force 14 12 (.fork 38 44 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104882808_802842082000000 : Winning 26 0x104882808 0x802842082000000 :=
  nodePacked 8 0 false
    [(0xf7ed7bde79370037, .force 15 7 (.force 9 10 (.fork 12 6 14))),
    (0x56c0, .force 41 56 (.force 22 60 (.force 18 30 (.force 16 17 (.fork 48 0 33))))),
    (0x10000000408000, .force 63 43 (.force 9 10 (.force 12 6 (.force 0 4 (.fork 1 2 5)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10488a008_2842082000100 : Winning 26 0x10488a008 0x2842082000100 :=
  nodePacked 59 0 false
    [(0x7775735679775ef7, .force 51 35 (.fork 63 43 55)),
    (0x8088088800000000, .force 11 7 (.force 41 56 (.force 12 14 (.force 9 6 (.force 22 60 (.force 21 20 (.fork 1 5 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10488a008_802842082000000 : Winning 26 0x10488a008 0x802842082000000 :=
  nodePacked 8 0 false
    [(0xf775735671775677, .force 7 11 (.force 39 55 (.fork 51 27 35))),
    (0x88088808000880, .force 12 14 (.force 0 4 (.force 5 10 (.fork 1 2 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104e08008_842002140100 : Winning 26 0x104e08008 0x842002140100 :=
  nodePacked 59 0 false
    [(0xe6fd79def90b5677, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 31 16 (.force 19 27 (.force 51 35 (.fork 63 43 55))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1002802224001_104124024000020,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1002802224001_4124024000820,
     True.intro⟩

public theorem win_104e08008_842002142000 : Winning 26 0x104e08008 0x842002142000 :=
  nodePacked 49 0 false
    [(0xe6fd79def90b5677, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 31 16 (.force 19 27 (.force 51 35 (.force 50 48 (.force 38 14 (.force 55 4 (.fork 63 43 59)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1002000704801_104024804800020,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1002000704801_104124004800020,
     True.intro⟩

public theorem win_104e08008_2842002140000 : Winning 26 0x104e08008 0x2842002140000 :=
  nodePacked 13 0 false
    [(0xe6fd79def90b5677, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 16 31 (.force 0 48 (.force 5 10 (.fork 1 2 9))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104e0a008_2842002140100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104e0a008_802842002140000,
     True.intro⟩

public theorem win_104e08008_800842002140000 : Winning 26 0x104e08008 0x800842002140000 :=
  nodePacked 8 0 false
    [(0xe6fd79def90b5677, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 16 31 (.force 0 48 (.force 1 2 (.force 5 10 (.force 12 4 (.fork 9 6 13))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104e08108_800842002142000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104e08108_802842002140000,
     True.intro⟩

public theorem win_104e08100_800842002102000 : Winning 26 0x104e08100 0x800842002102000 :=
  nodePacked 49 0 false
    [(0xc9005001001471, .force 18 30 (.force 16 31 (.force 17 19 (.force 1 33 (.force 41 61 (.force 11 56 (.fork 3 7 60))))))),
    (0xf7347b8e780e4a0e, .force 16 31 (.force 0 48 (.force 5 10 (.force 4 12 (.force 6 7 (.fork 38 54 55)))))),
    (0x80010080, .force 30 18 (.force 60 45 (.force 41 3 (.force 56 11 (.force 48 52 (.force 51 50 (.force 57 54 (.fork 61 1 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104e08100_802842002100000 : Winning 26 0x104e08100 0x802842002100000 :=
  nodePacked 13 0 false
    [(0x80010001, .force 30 18 (.force 60 45 (.force 41 3 (.force 1 61 (.force 9 5 (.fork 11 10 56)))))),
    (0xf7fc7bde790e0eee, .force 12 14 (.force 16 31 (.fork 0 4 48))),
    (0x1000000005010, .force 30 18 (.force 31 16 (.force 45 60 (.fork 29 28 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104e0a000_2842002100100 : Winning 26 0x104e0a000 0x2842002100100 :=
  nodePacked 59 0 false
    [(0x2000010001000001, .force 12 14 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 60 44 45))))),
    (0xc7fd5ade08005efe, .force 31 16 (.force 30 18 (.force 45 60 (.fork 29 28 61)))),
    (0x10002000f00f0000, .force 14 12 (.force 38 50 (.force 4 55 (.force 6 54 (.force 5 7 (.fork 10 0 2))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104e0a000_802842002100000 : Winning 26 0x104e0a000 0x802842002100000 :=
  nodePacked 8 0 false
    [(0x80010001, .force 30 18 (.force 60 45 (.force 41 3 (.force 1 61 (.force 9 5 (.fork 11 10 56)))))),
    (0xf7fc7bde790e0eee, .force 12 14 (.force 16 31 (.fork 0 4 48))),
    (0x1000000005010, .force 30 18 (.force 31 16 (.force 45 60 (.fork 29 28 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_105680002_100001005000d : Winning 26 0x105680002 0x100001005000d :=
  nodePacked 33 4 false
    [(0xfffefff06002fff0, .force 34 35 (.force 27 25 (.fork 23 20 31))),
    (0x88a900000, .force 41 61 (.force 37 45 (.force 42 47 (.force 56 11 (.fork 40 8 43)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_305680002_100041005000d,
     True.intro⟩

public theorem win_105680004_100001005000b : Winning 26 0x105680004 0x100001005000b :=
  nodePacked 33 4 false
    [(0xfffefffc6002fff0, .force 27 25 (.fork 23 20 31)),
    (0x8a900000, .force 34 35 (.force 42 62 (.force 10 58 (.force 38 46 (.fork 14 6 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1056c0000_1000058010009 : Winning 26 0x1056c0000 0x1000058010009 :=
  nodePacked 38 1 false
    [(0xbbb2bbba0290bfb0, .force 50 14 (.force 2 34 (.force 62 42 (.fork 54 6 58)))),
    (0x40, .force 4 55 (.force 20 23 (.force 36 52 (.force 44 40 (.force 35 41 (.force 34 33 (.fork 50 2 14))))))),
    (0x440c440400024000, .force 20 23 (.force 6 54 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [1, 2, 29, 31, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_280a630000_80000a108000d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_280a630000_80000a108000b,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_280a630000_80000e1080009,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_280a630000_80000b1080009,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_280a630000_280000a1080009,
     True.intro⟩

public theorem win_10628000c_4000842000410080 : Winning 26 0x10628000c 0x4000842000410080 :=
  nodePacked 52 0 false
    [(0x20020003, .force 51 35 (.force 38 12 (.force 50 14 (.force 48 49 (.fork 18 33 34))))),
    (0xbfe77bd2d994ff70, .force 17 29 (.force 0 1 (.fork 51 34 35))),
    (0x8000c00000000, .force 27 24 (.force 23 31 (.force 1 0 (.force 41 61 (.force 11 56 (.fork 43 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10628000c_4000842080400080 : Winning 26 0x10628000c 0x4000842080400080 :=
  nodePacked 52 0 false
    [(0x1000020070003, .force 51 35 (.force 27 24 (.force 12 38 (.force 6 9 (.force 14 10 (.fork 15 13 39)))))),
    (0x3fee7bde59907f70, .force 0 1 (.force 16 48 (.fork 17 18 29)))]
    [15, 63] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2800605810_1114124004000000,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2800605810_115124004000000,
     True.intro⟩

public theorem win_10628000c_4000842080408000 : Winning 26 0x10628000c 0x4000842080408000 :=
  nodePacked 63 0 false
    [(0x1000020070003, .force 51 35 (.force 55 59 (.fork 38 4 12))),
    (0x3fee7bde59907f70, .force 0 1 (.force 16 48 (.fork 17 18 29)))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_1002000605810_1114124004000000,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_1002000605810_1114024804000000,
     True.intro⟩

public theorem win_10628000c_4010842000410000 : Winning 26 0x10628000c 0x4010842000410000 :=
  nodePacked 7 0 false
    [(0x8000c20020003, .force 11 15 (.force 27 24 (.force 43 59 (.fork 23 31 63)))),
    (0xbfe77bd2d994ff70, .force 0 1 (.force 17 29 (.fork 51 34 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10628000c_4010842080400000 : Winning 26 0x10628000c 0x4010842080400000 :=
  nodePacked 7 0 false
    [(0xbfe77b5670977773, .force 15 11 (.force 27 24 (.fork 51 35 39))),
    (0x8008809000800, .force 0 1 (.force 17 29 (.fork 16 18 48)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10628008c_4010842080408000,
     True.intro⟩

public theorem win_10628000c_c000842080400000 : Winning 26 0x10628000c 0xc000842080400000 :=
  nodePacked 15 0 false
    [(0xfe77b5670977f73, .force 27 24 (.fork 51 35 39)),
    (0x18008809000000, .force 7 11 (.force 0 1 (.force 16 48 (.fork 17 18 29))))]
    [7, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10628800c_c000842080400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10628800c_d000842080400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10628800c_e000842080400000,
     True.intro⟩

public theorem win_106280088_10842000410004 : Winning 26 0x106280088 0x10842000410004 :=
  nodePacked 62 0 false
    [(0xbfe77356f0967773, .force 51 35 (.force 15 11 (.fork 27 24 39))),
    (0x80009008800, .force 35 51 (.force 33 34 (.force 17 29 (.force 1 49 (.force 41 61 (.force 38 44 (.force 4 55 (.force 6 5 (.fork 9 12 57))))))))),
    (0x8008800000000, .force 27 24 (.force 11 15 (.force 43 59 (.fork 23 31 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_106280088_10842080400004 : Winning 26 0x106280088 0x10842080400004 :=
  nodePacked 62 0 false
    [(0xbfe77b5670977773, .force 15 11 (.force 27 24 (.fork 51 35 39))),
    (0x8009000800, .force 35 51 (.force 17 29 (.force 18 16 (.fork 33 34 48)))),
    (0x8000800000000, .force 17 29 (.force 18 16 (.force 48 33 (.force 24 27 (.force 36 12 (.force 40 44 (.force 56 8 (.fork 11 15 41))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_204401400008c_1000200248e000,
     True.intro⟩

public theorem win_106280088_10842080408000 : Winning 26 0x106280088 0x10842080408000 :=
  nodePacked 63 0 false
    [(0x3767735679177f73, .force 51 35 (.force 55 59 (.fork 23 39 43))),
    (0x888088800800000, .force 29 17 (.force 12 46 (.force 6 9 (.force 4 5 (.force 0 8 (.force 48 16 (.fork 24 27 36)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_100280220400a_e124004000800,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_100280220400a_10e124004000000,
     True.intro⟩

public theorem win_106280088_4010842000410000 : Winning 26 0x106280088 0x4010842000410000 :=
  nodePacked 2 0 false
    [(0x8000c20020003, .force 11 15 (.force 27 24 (.force 43 59 (.fork 23 31 63)))),
    (0xbfe77bd2d994ff70, .force 0 1 (.force 17 29 (.fork 51 34 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_106280088_4010842080400000 : Winning 26 0x106280088 0x4010842080400000 :=
  nodePacked 2 0 false
    [(0xbfe77b5670977773, .force 15 11 (.force 27 24 (.fork 51 35 39))),
    (0x8008809000800, .force 0 1 (.force 17 29 (.fork 16 18 48)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10628008c_4010842080408000,
     True.intro⟩

public theorem win_106288008_8000842080400004 : Winning 26 0x106288008 0x8000842080400004 :=
  nodePacked 62 0 false
    [(0x3ff77b5670977773, .force 7 11 (.force 27 24 (.fork 51 35 39))),
    (0x8009000800, .force 17 29 (.force 18 16 (.force 35 51 (.fork 33 34 48)))),
    (0x8000800000000, .force 24 27 (.force 17 29 (.force 18 16 (.force 48 33 (.force 12 36 (.force 9 6 (.force 41 57 (.fork 11 7 56))))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_1028042020009_1208202208008000,
     True.intro⟩

public theorem win_106288008_8000842080400080 : Winning 26 0x106288008 0x8000842080400080 :=
  nodePacked 52 0 false
    [(0x3fe77b5670977f73, .force 27 24 (.fork 51 35 39)),
    (0x8009000000, .force 17 29 (.force 16 18 (.force 0 48 (.fork 51 34 35)))),
    (0x8000800000000, .force 24 27 (.force 17 29 (.force 16 18 (.force 48 0 (.force 12 36 (.force 28 20 (.fork 60 44 56)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006080400811_1110020004210002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006080400811_3110020004210000,
     True.intro⟩

public theorem win_106288008_c000842080400000 : Winning 26 0x106288008 0xc000842080400000 :=
  nodePacked 2 0 false
    [(0xfe77b5670977f73, .force 27 24 (.fork 51 35 39)),
    (0x18008809000000, .force 7 11 (.force 0 1 (.force 16 48 (.fork 17 18 29))))]
    [7, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10628800c_c000842080400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10628800c_d000842080400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10628800c_e000842080400000,
     True.intro⟩

public theorem win_106620008_1002020018021 : Winning 26 0x106620008 0x1002020018021 :=
  nodePacked 10 1 false
    [(0xeca6dcde998c70d6, .force 41 60 (.force 9 57 (.fork 11 8 56))),
    (0x358030000100b00, .force 18 30 (.force 42 58 (.force 2 62 (.force 50 34 (.fork 14 6 38))))),
    (0x1000200040000000, .force 24 27 (.force 42 58 (.force 8 59 (.force 11 9 (.fork 56 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_106620008_1002020018401 : Winning 26 0x106620008 0x1002020018401 :=
  nodePacked 5 1 false
    [(0xe310010040102002, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.fork 38 51 54))))),
    (0xceedcde998c59d4, .force 41 60 (.force 1 61 (.fork 9 13 57))),
    (0x220000000200, .force 19 28 (.force 51 35 (.force 38 12 (.force 4 55 (.fork 6 7 54))))),
    (0x1000000000000000, .force 19 28 (.force 20 23 (.force 51 35 (.force 12 38 (.force 9 6 (.force 1 13 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_106780000_9000011810001 : Winning 26 0x106780000 0x9000011810001 :=
  nodePacked 49 1 false
    [(0x200000000000222, .force 18 30 (.force 37 13 (.force 42 47 (.force 2 62 (.force 10 58 (.force 14 6 (.fork 50 34 38))))))),
    (0xddf4fdcc0800cdd4, .force 17 29 (.force 13 37 (.force 1 33 (.force 41 61 (.fork 9 5 57))))),
    (0x20000202e0040008, .force 37 13 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0x2000, .force 17 29 (.force 1 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 52 7 (.force 42 47 (.force 62 2 (.force 55 54 (.force 60 63 (.fork 4 36 38)))))))))))]
    [12, 17, 36, 37] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_107680004_1001000018110009,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_107680004_1000018150009,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_107680004_1010018110009,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_107680004_1040018110009,
     True.intro⟩

public theorem win_106780000_9000090810001 : Winning 26 0x106780000 0x9000090810001 :=
  nodePacked 38 1 false
    [(0x7720ff0a0804ef0e, .force 4 55 (.force 52 36 (.force 7 37 (.fork 6 5 54)))),
    (0x89200b0010010b0, .force 50 14 (.force 54 6 (.force 62 58 (.force 2 42 (.fork 18 30 34))))),
    (0x400000040, .force 17 29 (.force 30 18 (.force 4 55 (.force 27 24 (.force 36 52 (.force 44 40 (.force 41 35 (.force 1 61 (.force 9 57 (.force 13 5 (.fork 37 39 49))))))))))),
    (0x20000000, .force 30 18 (.force 4 55 (.force 52 36 (.force 7 37 (.fork 6 5 54))))),
    (0x40000000000000, .force 4 55 (.force 27 24 (.force 50 14 (.force 18 30 (.force 29 17 (.force 34 2 (.force 35 33 (.force 44 41 (.fork 36 40 52))))))))),
    (0x8000000000000000, .force 50 14 (.force 55 4 (.force 54 6 (.force 53 52 (.force 62 58 (.force 2 42 (.fork 18 30 34)))))))]
    [17, 30, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2806e10000_90000901c0008,
     moveForcesPacked 29 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2846e10000_90000b01c0008),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2806e10000_b000090180008,
     True.intro⟩

public theorem win_10c008128_800842002002800 : Winning 26 0x10c008128 0x800842002002800 :=
  nodePacked 49 0 false
    [(0x10401, .force 51 39 (.force 48 50 (.force 33 18 (.fork 35 19 34)))),
    (0xf7f07b5ef1fe52d6, .force 0 10 (.force 48 16 (.fork 51 39 50))),
    (0xc008000000000, .force 0 10 (.force 48 16 (.force 33 18 (.fork 1 2 17)))),
    (0x1000000000000, .force 51 39 (.force 35 19 (.force 0 10 (.fork 34 17 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c008128_802842002000800 : Winning 26 0x10c008128 0x802842002000800 :=
  nodePacked 13 0 false
    [(0xf7fd7bdef1ff0495, .force 12 14 (.fork 9 1 6)),
    (0x5242, .force 0 10 (.force 51 39 (.force 35 19 (.fork 34 17 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c041808_9020000430001 : Winning 26 0x10c041808 0x9020000430001 :=
  nodePacked 34 1 false
    [(0xbfe2f99af3b80772, .force 50 2 (.force 15 7 (.fork 14 13 38))),
    (0x401000200000e084, .force 9 6 (.force 25 24 (.force 59 43 (.fork 8 10 42)))),
    (0x44000000000, .force 6 9 (.force 15 7 (.force 14 13 (.fork 2 10 50))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50c041808_d020000430001,
     True.intro⟩

public theorem win_10c041808_9020400410001 : Winning 26 0x10c041808 0x9020400410001 :=
  nodePacked 17 1 false
    [(0x77f0b5fac008e7f6, .force 43 59 (.force 63 23 (.force 25 24 (.fork 29 21 46)))),
    (0x8000400030b00000, .force 9 6 (.force 8 10 (.force 59 43 (.fork 25 24 42)))),
    (0x3000000, .force 9 6 (.force 10 8 (.force 15 7 (.force 42 58 (.force 43 59 (.force 63 23 (.fork 47 31 37))))))),
    (0x800080000000000, .force 9 6 (.force 10 8 (.force 15 7 (.force 13 14 (.force 25 24 (.force 42 58 (.fork 37 47 49)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c061808_b020400410001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c061808_d020400410001,
     True.intro⟩

public theorem win_10c041808_b020000410001 : Winning 26 0x10c041808 0xb020000410001 :=
  nodePacked 50 1 false
    [(0xffe0fd9af3b80776, .force 15 7 (.fork 14 13 38)),
    (0x1000200002a080, .force 34 2 (.force 43 59 (.force 63 23 (.force 46 29 (.fork 38 14 42))))),
    (0x4000004000, .force 24 25 (.force 43 59 (.force 34 2 (.force 35 33 (.force 47 39 (.force 15 7 (.fork 63 23 31)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_20021c0a08_8000044e11000,
     True.intro⟩

public theorem win_10c041808_d020000410001 : Winning 26 0x10c041808 0xd020000410001 :=
  nodePacked 49 1 false
    [(0xffe0fddaf0b80776, .force 15 7 (.force 13 14 (.fork 25 24 37))),
    (0x1000200000e080, .force 9 6 (.force 59 43 (.force 25 24 (.fork 8 10 42)))),
    (0x3000000, .force 15 7 (.force 43 59 (.force 63 23 (.force 47 31 (.force 9 6 (.force 10 8 (.fork 42 37 58)))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_2018425040_10000000a7200008,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_2018425040_1000000027210008,
     True.intro⟩

public theorem win_10c640008_8001000042090001 : Winning 26 0x10c640008 0x8001000042090001 :=
  nodePacked 42 1 false
    [(0xbd2bbbab190abb2, .force 2 62 (.force 50 34 (.force 14 38 (.fork 10 6 58)))),
    (0x400c404400025444, .force 20 23 (.force 41 60 (.force 61 1 (.force 43 40 (.fork 11 56 59))))),
    (0x3020000000000000, .force 58 10 (.force 20 23 (.force 37 47 (.force 52 7 (.force 4 36 (.force 62 2 (.force 50 54 (.fork 38 14 55))))))))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_6002a08120_28000000421091,
     True.intro⟩

public theorem win_10c700008_9001000002810001 : Winning 26 0x10c700008 0x9001000002810001 :=
  nodePacked 62 1 false
    [(0x2a82bbbe9100abf2, .force 30 18 (.force 14 46 (.force 50 38 (.force 42 2 (.fork 58 10 54))))),
    (0x40000000400, .force 30 18 (.force 14 46 (.force 38 50 (.force 4 55 (.force 52 36 (.force 7 37 (.fork 6 5 54))))))),
    (0x4000001000, .force 18 30 (.force 42 2 (.force 58 10 (.force 54 50 (.force 37 47 (.force 52 7 (.fork 53 5 55))))))),
    (0xc4000600e4000, .force 42 2 (.force 37 47 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))),
    (0x40000000000000, .force 30 18 (.force 46 14 (.force 42 2 (.force 37 47 (.force 52 7 (.force 4 36 (.fork 38 34 55)))))))]
    [2, 52, 53, 56, 58] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100080e504000_c000001289008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100080e504000_8000001289808,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100080e504000_8000001289208,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100080e504000_8000001289088,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_100080e504000_8000001289048,
     True.intro⟩

public theorem win_1102c1001_b000e00000008 : Winning 26 0x1102c1001 0xb000e00000008 :=
  nodePacked 50 1 false
    [(0xfff0fff0cd90eff6, .force 17 16 (.fork 25 22 29)),
    (0x10000, .force 25 22 (.force 8 4 (.fork 42 59 63))),
    (0x22400000, .force 60 44 (.force 20 40 (.fork 16 17 24)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_22282c0001_d7410000,
     True.intro⟩

public theorem win_1102c1001_d000e00000008 : Winning 26 0x1102c1001 0xd000e00000008 :=
  nodePacked 49 1 false
    [(0xeff0eef0eec0eff6, .force 16 17 (.force 20 24 (.fork 60 40 44))),
    (0x1000110001130000, .force 8 4 (.force 42 63 (.fork 25 22 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_111c00009_1011111000001000 : Winning 26 0x111c00009 0x1011111000001000 :=
  nodePacked 56 1 false
    [(0xeeeeeeeeee0eeff6, .fork 20 16 21),
    (0x210000, .force 2 1 (.force 62 42 (.force 19 25 (.force 27 31 (.force 51 35 (.force 15 39 (.force 11 7 (.fork 43 59 63))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20822150008_d4e80000,
     True.intro⟩

public theorem win_111c00009_1101111000001000 : Winning 26 0x111c00009 0x1101111000001000 :=
  nodePacked 52 1 false
    [(0xeeeeeeeeee0eeff6, .fork 20 16 21),
    (0x310000, .force 2 1 (.force 42 62 (.fork 37 7 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180400069_8001842000208000 : Winning 26 0x180400069 0x8001842000208000 :=
  nodePacked 26 1 false
    [(0x7bde7bde7b9f6c06, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 2 1 (.force 14 10 (.fork 38 50 54)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184400069_8021842000208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184400069_8401842000208000,
     True.intro⟩

public theorem win_180401409_8001842000008004 : Winning 26 0x180401409 0x8001842000008004 :=
  nodePacked 26 1 false
    [(0x7bde7bde7bbf60a2, .force 8 4 (.fork 9 6 11)),
    (0xb50, .force 21 16 (.force 20 23 (.fork 60 40 41)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184401409_8021842000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184401409_8401842000008004,
     True.intro⟩

public theorem win_180409408_8001000004210201 : Winning 26 0x180409408 0x8001000004210201 :=
  nodePacked 42 1 false
    [(0x7bce7bde7b9e6176, .force 37 47 (.fork 7 11 52)),
    (0x10802000000880, .force 2 62 (.fork 14 6 13))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2812008209_1048124000001400,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_2812008209_1208124000001400,
     True.intro⟩

public theorem win_180600068_8000842004008001 : Winning 26 0x180600068 0x8000842004008001 :=
  nodePacked 48 1 false
    [(0x7b3e7b9e7b9f7b06, .force 4 7 (.fork 38 54 55)),
    (0xc0004000000090, .force 12 9 (.force 36 24 (.force 44 40 (.fork 60 28 41))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_244200099_1011222000408000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_244200099_1101222000408000,
     True.intro⟩

public theorem win_180600448_8000842004008001 : Winning 26 0x180600448 0x8000842004008001 :=
  nodePacked 48 1 false
    [(0x6fb269907b997bb2, .force 33 18 (.force 35 34 (.force 38 54 (.fork 41 44 60)))),
    (0x4c004e00060004, .force 12 9 (.force 36 24 (.force 44 40 (.fork 60 28 41)))),
    (0x1000120000000000, .force 12 9 (.force 20 23 (.force 36 24 (.force 4 52 (.fork 38 54 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182408808_8001000004210081 : Winning 26 0x182408808 0x8001000004210081 :=
  nodePacked 42 1 false
    [(0x6156f9fe799e7076, .force 8 59 (.force 9 10 (.fork 41 57 60))),
    (0x1a80020000000700, .force 19 28 (.force 51 35 (.fork 27 23 39))),
    (0x8000000000000, .force 59 8 (.force 27 43 (.fork 19 23 28)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20814201101_1048000002480018,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20814201101_1208000002480018,
     True.intro⟩

public theorem win_182608400_421842004000000 : Winning 26 0x182608400 0x421842004000000 :=
  nodePacked 63 0 false
    [(0x8ce08ce600708ef, .force 23 20 (.fork 19 27 28)),
    (0x7310731009907310, .force 29 17 (.fork 28 30 19)),
    (0x80000, .force 0 5 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x10000000, .force 0 5 (.force 20 23 (.force 60 40 (.force 41 3 (.fork 61 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182608400_8401842004000000 : Winning 26 0x182608400 0x8401842004000000 :=
  nodePacked 53 0 false
    [(0x8ce08ce089508ef, .force 28 19 (.fork 29 17 30)),
    (0x7310731061027310, .force 19 28 (.fork 23 20 27)),
    (0x10000000, .force 5 0 (.force 23 20 (.force 27 19 (.force 39 51 (.force 55 7 (.force 38 4 (.fork 54 6 52))))))),
    (0x80000, .force 5 0 (.force 29 17 (.force 30 28 (.force 45 60 (.force 61 13 (.force 41 1 (.fork 57 9 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182640008_8021000000890001 : Winning 26 0x182640008 0x8021000000890001 :=
  nodePacked 58 1 false
    [(0x7bd6fffa0910fff6, .force 29 17 (.fork 30 26 28)),
    (0x8000430020000, .force 26 30 (.force 41 60 (.force 56 11 (.fork 57 9 59)))),
    (0x44000000, .force 29 17 (.force 41 60 (.force 61 1 (.force 9 57 (.force 12 6 (.force 13 45 (.force 15 14 (.force 7 11 (.fork 37 49 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182640008_8401000000890001 : Winning 26 0x182640008 0x8401000000890001 :=
  nodePacked 53 1 false
    [(0x7bd6fffa0910fff6, .force 29 17 (.fork 30 26 28)),
    (0x8000474020000, .force 41 60 (.force 61 1 (.fork 57 9 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_182648000_100a040090001 : Winning 26 0x182648000 0x100a040090001 :=
  nodePacked 38 1 false
    [(0x7ff637121d906ffe, .force 29 17 (.force 63 47 (.fork 12 46 51))),
    (0x8000000001000, .force 6 54 (.force 4 55 (.force 7 5 (.force 3 11 (.force 63 47 (.fork 23 20 43)))))),
    (0x8000c80c20020000, .force 6 54 (.force 4 55 (.force 7 5 (.force 3 11 (.fork 12 9 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182648000_1202040090001 : Winning 26 0x182648000 0x1202040090001 :=
  nodePacked 41 1 false
    [(0x6eee04de3d027ff6, .force 3 60 (.force 63 47 (.fork 23 20 43))),
    (0x1000000000000008, .force 9 57 (.force 1 61 (.force 13 5 (.force 12 14 (.force 63 47 (.fork 29 17 46)))))),
    (0x8110990000900000, .force 9 57 (.force 1 61 (.force 13 5 (.force 12 14 (.fork 3 6 60))))),
    (0x400000000000, .force 9 57 (.force 1 61 (.force 13 5 (.force 3 60 (.fork 12 6 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182648000_1802040090001 : Winning 26 0x182648000 0x1802040090001 :=
  nodePacked 38 1 false
    [(0xef767e0e24026e6e, .force 23 20 (.force 51 12 (.force 39 27 (.fork 55 4 7)))),
    (0x80019019900190, .force 6 54 (.force 12 51 (.force 14 13 (.force 2 10 (.fork 50 26 34))))),
    (0x1000, .force 6 54 (.force 4 55 (.force 7 5 (.force 3 11 (.force 20 23 (.force 41 60 (.force 44 35 (.fork 36 40 52)))))))),
    (0x8000000000000, .force 6 54 (.force 4 55 (.force 7 5 (.force 3 11 (.force 9 12 (.fork 41 57 60)))))),
    (0x1000000000000000, .force 6 54 (.force 4 55 (.force 7 5 (.force 3 11 (.fork 12 9 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182648000_8001002040090001 : Winning 26 0x182648000 0x8001002040090001 :=
  nodePacked 41 1 false
    [(0x2400000007062, .force 9 57 (.force 3 60 (.force 11 7 (.force 8 10 (.force 42 59 (.force 40 43 (.fork 56 24 26))))))),
    (0x9dcbdde3d920d94, .force 9 57 (.force 1 61 (.force 13 5 (.force 12 14 (.fork 3 6 60))))),
    (0x208, .force 1 61 (.force 17 29 (.force 23 20 (.force 33 49 (.force 35 34 (.force 38 44 (.force 55 4 (.force 39 7 (.fork 51 12 27))))))))),
    (0x200000000000000, .force 3 60 (.force 29 17 (.force 61 1 (.force 13 45 (.force 12 14 (.force 6 9 (.fork 38 51 54))))))),
    (0x1000000000000000, .force 9 57 (.force 29 17 (.force 61 1 (.force 13 45 (.force 12 14 (.force 3 6 (.force 7 11 (.force 51 38 (.force 39 27 (.fork 23 20 55)))))))))),
    (0x6000000000000000, .force 23 20 (.force 60 3 (.force 57 9 (.force 51 54 (.force 39 27 (.force 55 7 (.fork 38 4 12)))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281c601000_1048004081080008,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281c601000_1208004081080008,
     True.intro⟩

public theorem win_182720000_9000030810001 : Winning 26 0x182720000 0x9000030810001 :=
  nodePacked 37 1 false
    [(0x220022020004200a, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))),
    (0xddd4dddc4d08dfd4, .force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))),
    (0x20, .force 7 52 (.force 47 42 (.force 15 63 (.force 3 11 (.force 49 13 (.force 1 33 (.fork 41 60 61))))))),
    (0x20000000000000, .force 49 13 (.force 1 33 (.force 42 47 (.force 52 7 (.force 36 4 (.force 40 44 (.fork 41 43 61)))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2182720000_b000030810001,
     True.intro⟩

public theorem win_182d80000_1000018250001 : Winning 26 0x182d80000 0x1000018250001 :=
  nodePacked 3 1 false
    [(0x6d76e9b66502eda6, .force 51 35 (.force 12 38 (.force 9 6 (.fork 41 57 60)))),
    (0x80040000000010, .force 63 43 (.force 41 60 (.force 9 57 (.force 12 6 (.fork 51 35 38))))),
    (0x1200120000001240, .force 63 43 (.force 47 15 (.force 51 35 (.force 59 55 (.fork 42 8 37))))),
    (0x4800000000, .force 41 60 (.force 9 57 (.force 12 6 (.force 63 43 (.force 46 29 (.force 47 15 (.force 37 42 (.fork 45 33 44)))))))),
    (0x8000000000000, .force 41 60 (.force 43 63 (.force 42 40 (.force 37 47 (.force 33 45 (.force 34 35 (.force 52 7 (.force 36 4 (.fork 38 39 46)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182d80008_8001000018250001,
     True.intro⟩

public theorem win_182d80000_1010018210001 : Winning 26 0x182d80000 0x1010018210001 :=
  nodePacked 63 1 false
    [(0x64a6e4b66506e5b6, .force 3 43 (.force 41 60 (.force 9 57 (.force 12 6 (.fork 51 35 38))))),
    (0x8, .force 47 15 (.force 37 42 (.force 7 52 (.force 39 55 (.force 38 36 (.force 35 43 (.force 41 44 (.fork 33 34 45)))))))),
    (0x1b48124000001240, .force 43 3 (.force 47 15 (.force 39 35 (.force 37 42 (.fork 7 52 55))))),
    (0x800, .force 47 15 (.force 37 42 (.force 43 3 (.force 7 52 (.fork 39 35 55))))),
    (0x800000000, .force 47 15 (.force 37 42 (.force 49 13 (.force 3 43 (.force 41 60 (.force 45 33 (.force 46 44 (.force 12 29 (.fork 9 6 57))))))))),
    (0x10000000000000, .force 3 43 (.force 47 15 (.force 51 35 (.force 59 55 (.fork 42 8 37)))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_18b488000_1009014810001,
     True.intro⟩

public theorem win_184001029_8021842000008000 : Winning 26 0x184001029 0x8021842000008000 :=
  nodePacked 58 1 false
    [(0x8ce08ce08ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x200, .force 21 16 (.force 4 8 (.force 38 55 (.force 50 14 (.force 54 62 (.fork 6 7 22)))))),
    (0x40, .force 21 16 (.force 1 2 (.force 41 61 (.force 56 11 (.force 57 59 (.fork 9 13 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184001029_8401842000008000 : Winning 26 0x184001029 0x8401842000008000 :=
  nodePacked 53 1 false
    [(0x8ce08ce08ef0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x40, .force 21 16 (.force 8 4 (.force 1 2 (.force 41 61 (.force 11 56 (.fork 9 10 13)))))),
    (0x200, .force 21 16 (.force 2 1 (.force 4 8 (.force 38 55 (.force 14 50 (.fork 6 10 7))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
