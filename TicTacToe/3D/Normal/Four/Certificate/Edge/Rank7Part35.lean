module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_26014800004_4000022780000 : Winning 26 0x26014800004 0x4000022780000 :=
  nodePacked 17 0 false
    [(0xeff2ed07c0056ffb, .force 36 39 (.force 48 15 (.force 12 24 (.fork 44 35 60)))),
    (0x8109809001000, .force 33 45 (.force 1 49 (.force 48 15 (.fork 3 0 18)))),
    (0x1001000000008000, .force 33 45 (.force 35 44 (.force 32 34 (.force 39 36 (.fork 47 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26048210000_1048208000408000 : Winning 26 0x26048210000 0x1048208000408000 :=
  nodePacked 57 0 false
    [(0xcd95dd1fb79e7fdd, .force 61 1 (.fork 53 5 49)),
    (0x2022000000000022, .force 25 9 (.fork 26 24 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_26048210000_1048208002008000 : Winning 26 0x26048210000 0x1048208002008000 :=
  nodePacked 57 0 false
    [(0xcd95dd1fb5de7fdd, .force 61 1 (.fork 53 5 49)),
    (0x2022000000000022, .force 31 26 (.force 23 19 (.force 20 22 (.fork 28 24 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000200201409_8000020002048202 : Winning 26 0x1000200201409 0x8000020002048202 :=
  nodePacked 57 2 false
    [(0x6cfe6cec6c8248c4, .force 8 4 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x100, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 4 52 (.force 34 35 (.force 38 55 (.force 37 39 (.fork 42 46 47))))))))),
    (0x100110090000, .force 4 8 (.force 36 24 (.force 20 52 (.force 22 23 (.force 38 55 (.force 54 6 (.fork 60 40 51))))))),
    (0x1100011001500000, .force 4 8 (.force 32 16 (.force 34 35 (.force 38 55 (.force 42 46 (.force 26 58 (.force 50 14 (.fork 51 17 49))))))))]
    [4, 5, 13, 31, 47] (by decide +kernel)
    ⟨moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1000441201109_8008001004450012),
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1000441201009_8008001004470000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1000441201009_80080010044d0000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1000441201009_8088001004450000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1000441201009_8808001004450000,
     True.intro⟩

public theorem win_1000200201409_8000020082048002 : Winning 26 0x1000200201409 0x8000020082048002 :=
  nodePacked 47 2 false
    [(0x7ffe7dfd7ddb60a4, .force 9 6 (.fork 8 4 11)),
    (0x950, .force 32 16 (.force 35 34 (.force 36 24 (.force 39 43 (.fork 37 38 42)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1026808202000_10020700000b,
     True.intro⟩

public theorem win_1000200201409_8000820002048002 : Winning 26 0x1000200201409 0x8000820002048002 :=
  nodePacked 31 2 false
    [(0x7dfe7dfc79da69f4, .fork 16 26 32),
    (0x200000104010000, .force 9 6 (.fork 8 4 11))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000280201409_8000820002048202,
     True.intro⟩

public theorem win_1000200401888_110022000048010 : Winning 26 0x1000200401888 0x110022000048010 :=
  nodePacked 21 0 false
    [(0x14e0000004000641, .force 23 20 (.force 36 24 (.force 63 43 (.force 29 46 (.force 25 17 (.force 51 38 (.fork 19 28 35))))))),
    (0x6a0ef0cdea0a6026, .force 9 6 (.force 23 20 (.force 36 24 (.force 63 43 (.force 58 53 (.force 42 0 (.fork 10 8 26))))))),
    (0x50001010100, .force 6 9 (.force 38 54 (.force 25 51 (.force 19 28 (.force 29 17 (.force 63 46 (.fork 23 20 43))))))),
    (0x10900000, .force 36 24 (.force 6 9 (.force 38 54 (.force 25 51 (.force 17 29 (.force 1 49 (.force 0 2 (.force 42 63 (.force 34 46 (.fork 32 16 35)))))))))),
    (0x8000081000000000, .force 20 23 (.force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 16 24 (.force 0 32 (.fork 60 40 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000200401888_110022000048040 : Winning 26 0x1000200401888 0x110022000048040 :=
  nodePacked 51 0 false
    [(0xfee6ed95edb36737, .force 19 35 (.fork 25 28 38)),
    (0x800080000, .force 49 50 (.force 17 1 (.force 34 0 (.force 38 25 (.force 46 42 (.force 63 29 (.force 43 23 (.fork 59 27 55)))))))),
    (0x104012000000, .force 49 50 (.force 17 1 (.force 34 0 (.fork 35 19 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000200401888_110022000048200 : Winning 26 0x1000200401888 0x110022000048200 :=
  nodePacked 25 0 false
    [(0xfee6fd95edb36577, .force 19 28 (.fork 51 35 38)),
    (0x10080000, .force 24 36 (.force 27 26 (.force 43 59 (.force 23 63 (.force 38 51 (.force 55 39 (.fork 21 4 20))))))),
    (0x8000800000000, .force 19 28 (.force 24 36 (.force 27 26 (.force 43 59 (.fork 23 31 63))))),
    (0x4000000000, .force 19 28 (.force 35 51 (.force 32 34 (.force 0 16 (.force 2 1 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000200408109_62000041082 : Winning 26 0x1000200408109 0x62000041082 :=
  nodePacked 63 2 false
    [(0x5f7e715073106e74, .force 43 23 (.force 32 16 (.force 47 31 (.fork 35 34 39)))),
    (0x500030000, .force 47 31 (.force 43 23 (.force 39 35 (.force 10 5 (.force 53 58 (.force 27 51 (.fork 11 9 59))))))),
    (0xc000000, .force 43 23 (.force 32 16 (.force 35 34 (.fork 47 31 39)))),
    (0x80000080000000, .force 32 16 (.force 35 34 (.force 43 23 (.force 39 47 (.fork 51 19 27))))),
    (0x8000000000, .force 32 16 (.force 35 34 (.force 31 47 (.force 19 51 (.fork 23 27 43)))))]
    [19, 21, 23, 35, 43, 47, 61] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1024006c04000_404000041209008,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1024006c04000_1004000041209008,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1024006c04000_104000041209008,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 47 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_10c4426204000_8004420041029400)),
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1024006c04000_4000041209808,
     moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1024006c04040_44000041209208),
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_1024006c04000_4200041209008,
     True.intro⟩

public theorem win_1000204009011_1000222040000108 : Winning 26 0x1000204009011 0x1000222040000108 :=
  nodePacked 22 1 false
    [(0x6bded9dc3b9e6ac6, .force 10 5 (.force 16 32 (.force 42 58 (.fork 21 31 63)))),
    (0x8420040180210420, .force 14 13 (.force 24 36 (.force 38 50 (.fork 25 27 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400109208_1048010000020041 : Winning 26 0x1000400109208 0x1048010000020041 :=
  nodePacked 57 1 false
    [(0x88a62002f0ad08a6, .force 26 37 (.force 24 36 (.fork 25 27 41))),
    (0x6510dc9909006510, .force 37 26 (.force 33 18 (.fork 41 45 25))),
    (0x2000000, .force 26 37 (.force 18 33 (.force 50 2 (.fork 14 13 38)))),
    (0x20000000000, .force 37 26 (.force 36 24 (.force 52 4 (.fork 7 11 22)))),
    (0x4000000, .force 24 36 (.force 41 25 (.force 33 18 (.force 13 14 (.force 1 5 (.force 45 37 (.fork 61 21 29))))))),
    (0x2000000000, .force 33 18 (.force 25 41 (.force 24 36 (.force 11 7 (.force 8 10 (.force 27 26 (.fork 59 42 43)))))))]
    [22, 38] (by decide +kernel)
    ⟨transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_2060014200880_111002002482000,
     transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_2060014200880_111002002482000,
     True.intro⟩

public theorem win_1000400109208_1208010000020041 : Winning 26 0x1000400109208 0x1208010000020041 :=
  nodePacked 54 1 false
    [(0x88a62242f0ad6026, .force 36 24 (.force 37 26 (.force 52 4 (.fork 7 11 22)))),
    (0x6510dc990b400d90, .force 18 33 (.force 26 37 (.force 50 2 (.fork 14 13 38)))),
    (0x2000000000, .force 18 33 (.force 50 2 (.force 62 58 (.force 14 13 (.force 38 26 (.fork 46 30 42)))))),
    (0x4000000, .force 36 24 (.force 52 4 (.force 55 53 (.force 7 11 (.force 22 37 (.fork 23 39 21))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400201809_64800028010 : Winning 26 0x1000400201809 0x64800028010 :=
  nodePacked 44 1 false
    [(0xfffee0a2fedc67e6, .force 36 24 (.fork 32 16 40)),
    (0x1101010000, .force 2 1 (.fork 18 33 50))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1010800205009_164400108002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1010800205009_564000108002,
     True.intro⟩

public theorem win_1000400201809_74000028010 : Winning 26 0x1000400201809 0x74000028010 :=
  nodePacked 43 1 false
    [(0x6000200040006, .force 27 59 (.force 23 63 (.force 31 19 (.fork 16 26 32)))),
    (0xfff8e0b1ffd967e0, .force 2 1 (.fork 18 33 50))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1026080a02000_8002801020409000,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_1026080a02000_8002c01000409000,
     True.intro⟩

public theorem win_1000400201809_e4000028010 : Winning 26 0x1000400201809 0xe4000028010 :=
  nodePacked 40 1 false
    [(0xfffee0a2fedc67e6, .force 36 24 (.fork 32 16 44)),
    (0x1101010000, .force 2 1 (.fork 18 33 50))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1010400201809_e4800028010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1010400201809_1e4000028010,
     True.intro⟩

public theorem win_1000400201809_164000028010 : Winning 26 0x1000400201809 0x164000028010 :=
  nodePacked 35 1 false
    [(0xfffee0b0ffd967e6, .fork 33 18 32),
    (0x300040000, .force 9 6 (.force 8 10 (.force 24 36 (.force 40 56 (.force 20 60 (.force 22 23 (.force 28 16 (.fork 19 25 51))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000800201c09_108070004010020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000800201c09_1080e0004010020,
     True.intro⟩

public theorem win_1000400204109_4044004020410 : Winning 26 0x1000400204109 0x4044004020410 :=
  nodePacked 58 1 false
    [(0xfbfafbb0fbd0bae6, .force 32 16 (.fork 33 18 35)),
    (0xb000d0000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 43 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400204109_404044004020010 : Winning 26 0x1000400204109 0x404044004020010 :=
  nodePacked 10 1 false
    [(0x46, .force 11 9 (.fork 15 5 7)),
    (0xbbbafbbbfbddbaa0, .fork 2 1 6)]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400204509_444044004020010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400204509_4404044004020010,
     True.intro⟩

public theorem win_1000400208148_20000010b3 : Winning 26 0x1000400208148 0x20000010b3 :=
  nodePacked 22 2 false
    [(0xeffcddd9bb994c04, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x1002220004020000, .force 38 54 (.force 42 46 (.force 2 62 (.fork 18 33 50)))),
    (0x240040000, .force 20 23 (.force 38 54 (.force 42 46 (.force 25 59 (.force 19 28 (.force 35 51 (.fork 41 44 60)))))))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608148_20000012b3,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608148_20000030b3,
     True.intro⟩

public theorem win_1000400208148_20000210b1 : Winning 26 0x1000400208148 0x20000210b1 :=
  nodePacked 22 1 false
    [(0x1002220004000002, .force 38 54 (.force 42 46 (.force 2 62 (.fork 18 33 50)))),
    (0xeffcddd9bb996e04, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x240040000, .force 20 23 (.force 38 54 (.force 42 46 (.force 25 59 (.force 19 28 (.force 35 51 (.fork 41 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400208148_20000410b1 : Winning 26 0x1000400208148 0x20000410b1 :=
  nodePacked 22 1 false
    [(0xfaeb08bff0b6e02, .force 23 20 (.force 38 54 (.force 42 46 (.force 63 43 (.force 62 2 (.fork 60 41 61)))))),
    (0x6010091000900004, .force 38 54 (.force 42 46 (.force 25 59 (.force 19 28 (.force 35 51 (.fork 41 44 60)))))),
    (0x40004000000000, .force 23 20 (.force 43 63 (.force 41 60 (.force 40 42 (.force 56 24 (.force 11 26 (.force 27 59 (.force 19 31 (.fork 51 35 39))))))))),
    (0x1000020000000000, .force 20 23 (.force 38 54 (.force 42 46 (.force 25 59 (.force 28 19 (.force 16 24 (.force 29 17 (.fork 31 26 30)))))))),
    (0x440000000000, .force 23 20 (.force 63 43 (.force 53 58 (.force 54 38 (.force 52 55 (.fork 60 41 56)))))),
    (0x8000000000000000, .force 20 23 (.force 54 38 (.force 60 41 (.force 45 30 (.force 51 57 (.force 56 52 (.force 24 40 (.force 28 16 (.fork 19 25 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400208148_20000810b1 : Winning 26 0x1000400208148 0x20000810b1 :=
  nodePacked 22 1 false
    [(0xeffeddd9bb936e06, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x220200040000, .force 23 20 (.force 38 54 (.force 42 46 (.force 2 62 (.force 63 43 (.force 58 53 (.fork 10 14 26))))))),
    (0x1000000044000000, .force 18 33 (.force 2 50 (.force 38 54 (.fork 42 46 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400208148_20004010b1 : Winning 26 0x1000400208148 0x20004010b1 :=
  nodePacked 52 1 false
    [(0x4006020000000002, .force 33 18 (.force 35 32 (.force 51 19 (.force 39 27 (.force 47 43 (.force 60 56 (.force 54 57 (.force 53 55 (.fork 63 31 58))))))))),
    (0x8880208000802004, .force 33 18 (.force 35 32 (.force 51 19 (.force 49 50 (.force 60 56 (.force 57 54 (.force 61 53 (.fork 1 17 41)))))))),
    (0x2000d959fd194e00, .force 18 33 (.force 50 2 (.force 51 49 (.force 60 56 (.force 54 57 (.force 53 55 (.fork 58 62 63))))))),
    (0x1760000000000000, .force 18 33 (.force 50 2 (.force 51 49 (.force 19 35 (.force 17 16 (.force 27 39 (.force 23 31 (.force 25 29 (.force 26 24 (.force 38 14 (.fork 42 46 59)))))))))))]
    [17, 18, 25, 33, 42, 51] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000880428201_80000042d0048,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000880428201_80000042d0028,
     moveForcesPacked 60 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_1044042220804_100c000424440001),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000880428201_80000042d0408,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000880428201_80200042d0008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000880428201_80000042d1008,
     True.intro⟩

public theorem win_1000400208148_20020010b1 : Winning 26 0x1000400208148 0x20020010b1 :=
  nodePacked 22 1 false
    [(0xeff4dd99b09b4e06, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x240040000, .force 38 54 (.force 23 20 (.force 42 46 (.force 63 43 (.force 62 2 (.fork 60 41 61)))))),
    (0x100822000d000000, .force 38 54 (.force 42 46 (.force 2 62 (.fork 18 33 50))))]
    [13, 38, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608148_20020030b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608148_60020010b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608148_20020020010b1,
     True.intro⟩

public theorem win_1000400208148_22000010b1 : Winning 26 0x1000400208148 0x22000010b1 :=
  nodePacked 22 1 false
    [(0x3bba9999db9b2a02, .force 38 54 (.force 42 46 (.force 2 62 (.force 14 10 (.fork 50 18 26))))),
    (0x4004440024044404, .force 54 38 (.force 23 20 (.force 63 43 (.force 53 58 (.force 52 55 (.fork 60 41 56)))))),
    (0x440004000000000, .force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))),
    (0x200000000000, .force 41 60 (.force 38 54 (.force 42 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x8000000000000000, .force 54 38 (.force 60 41 (.force 45 30 (.force 51 57 (.force 50 49 (.force 2 18 (.fork 62 42 58)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608148_222000010b1,
     True.intro⟩

public theorem win_1000400208148_28000010b1 : Winning 26 0x1000400208148 0x28000010b1 :=
  nodePacked 22 1 false
    [(0xeffeddd1bb9b6e06, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x240040000, .force 23 20 (.force 38 54 (.force 42 46 (.force 63 43 (.force 62 2 (.fork 60 41 61)))))),
    (0x1000220004000000, .force 38 54 (.force 42 46 (.force 2 62 (.fork 18 33 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400208148_20020000010b1 : Winning 26 0x1000400208148 0x20020000010b1 :=
  nodePacked 22 1 false
    [(0x1000220004020002, .force 38 54 (.force 42 46 (.force 2 62 (.fork 18 33 50)))),
    (0xeffcddd9b9994e04, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x240040000, .force 20 23 (.force 38 54 (.force 42 46 (.force 25 59 (.force 19 28 (.force 35 51 (.fork 41 44 60)))))))]
    [13, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608148_20020000030b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608148_20020020010b1,
     True.intro⟩

public theorem win_1000400208148_40020000010b1 : Winning 26 0x1000400208148 0x40020000010b1 :=
  nodePacked 22 1 false
    [(0xeffadd99bb9b2e06, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x1000004000004000, .force 18 33 (.force 26 30 (.force 31 16 (.force 63 47 (.fork 23 20 43))))),
    (0x220244040000, .force 23 20 (.force 38 54 (.force 42 46 (.force 25 59 (.force 19 28 (.force 31 27 (.fork 63 43 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400208148_80020000010b1 : Winning 26 0x1000400208148 0x80020000010b1 :=
  nodePacked 38 1 false
    [(0xedb6dd99bb9b6e06, .force 22 54 (.force 18 33 (.force 30 26 (.fork 60 41 45)))),
    (0x220244040000, .force 42 46 (.force 25 59 (.force 22 54 (.force 19 28 (.force 23 20 (.force 31 27 (.fork 63 43 47))))))),
    (0x1240000000000000, .force 42 46 (.force 25 59 (.force 18 33 (.force 50 2 (.force 26 14 (.force 16 31 (.fork 17 19 29)))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000802428201_80000042d1008,
     True.intro⟩

public theorem win_1000400208148_100020000010b1 : Winning 26 0x1000400208148 0x100020000010b1 :=
  nodePacked 22 1 false
    [(0xefeeddc9bb8b6e06, .force 18 33 (.force 30 26 (.fork 60 41 45))),
    (0x240040000, .force 38 54 (.force 42 46 (.force 25 59 (.force 19 28 (.force 35 51 (.fork 41 44 60)))))),
    (0x1000221004000000, .force 20 23 (.force 38 54 (.force 42 46 (.force 2 62 (.fork 18 33 50)))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000400608148_100020001010b1,
     True.intro⟩

public theorem win_100040200801a_8020000021901 : Winning 26 0x100040200801a 0x8020000021901 :=
  nodePacked 63 2 false
    [(0x7ef67570797060e4, .force 33 18 (.force 43 23 (.force 35 32 (.fork 47 31 39)))),
    (0x100000000050000, .force 26 37 (.force 31 47 (.force 23 43 (.fork 27 19 24)))),
    (0x888880880000, .force 58 53 (.force 18 33 (.force 50 2 (.force 62 54 (.force 60 61 (.force 45 30 (.force 26 37 (.force 38 14 (.fork 42 10 46))))))))),
    (0x300000000, .force 31 47 (.force 23 43 (.force 27 19 (.fork 26 24 37))))]
    [9, 10, 26] (by decide +kernel)
    ⟨transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1024008622000_2002007110001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1024008622000_2002017100001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1024008622000_1002002007100001,
     True.intro⟩

public theorem win_100040200801a_8020004021101 : Winning 26 0x100040200801a 0x8020004021101 :=
  nodePacked 63 2 false
    [(0x7ef67570393066e4, .force 33 18 (.force 43 23 (.force 35 32 (.fork 47 31 39)))),
    (0x300050000, .force 31 47 (.force 23 43 (.force 19 27 (.force 22 28 (.force 20 21 (.force 52 36 (.fork 7 11 37))))))),
    (0x80000, .force 43 23 (.force 11 7 (.force 59 27 (.force 31 47 (.force 58 53 (.force 56 57 (.force 60 52 (.force 45 30 (.force 18 33 (.force 50 2 (.fork 62 54 61))))))))))),
    (0x40400000, .force 43 23 (.force 47 31 (.force 35 39 (.fork 33 18 32)))),
    (0x100008000800000, .force 11 7 (.force 33 18 (.force 47 31 (.force 32 35 (.force 37 42 (.force 13 49 (.force 5 9 (.fork 53 21 58)))))))),
    (0x800800000000, .force 43 23 (.force 11 7 (.force 59 27 (.force 58 53 (.force 56 57 (.force 60 52 (.force 18 33 (.force 50 2 (.fork 62 54 61)))))))))]
    [11, 31, 43] (by decide +kernel)
    ⟨transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1024008622000_1002002007100001,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1024008722000_1042002007800001),
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1024008722000_1002002007800011),
     True.intro⟩

public theorem win_100040200801a_8022000021101 : Winning 26 0x100040200801a 0x8022000021101 :=
  nodePacked 63 2 false
    [(0x7ff675507d706ee4, .force 33 18 (.force 43 23 (.force 35 32 (.fork 47 31 39)))),
    (0x1800d0000, .force 7 11 (.force 6 5 (.force 53 58 (.force 23 43 (.force 55 39 (.force 38 21 (.fork 54 22 52))))))),
    (0x800800000000, .force 43 23 (.force 11 7 (.force 58 53 (.force 27 59 (.force 26 24 (.force 42 10 (.force 38 46 (.force 50 14 (.fork 18 2 33)))))))))]
    [23, 33, 39, 43] (by decide +kernel)
    ⟨transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1024008622000_82002007000009,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1024008622000_200200700000b,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1024008622000_2002007000089,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1024008622000_2002007000019,
     True.intro⟩

public theorem win_1000402103008_1048010000020003 : Winning 26 0x1000402103008 0x1048010000020003 :=
  nodePacked 57 2 false
    [(0xedb4fcdbfdedcdb4, .force 49 37 (.fork 9 6 41)),
    (0x20000000240, .force 15 14 (.fork 37 26 49)),
    (0x2002000000000, .force 33 18 (.fork 9 6 41))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402103008_1208010000020003 : Winning 26 0x1000402103008 0x1208010000020003 :=
  nodePacked 54 2 false
    [(0xedb4fed9f9ed0ff4, .force 15 14 (.fork 37 26 49)),
    (0x20400c000, .force 49 37 (.force 6 9 (.force 22 38 (.force 28 19 (.fork 24 16 36))))),
    (0x2002000000000, .force 33 18 (.force 36 24 (.force 4 52 (.force 6 9 (.force 7 5 (.fork 15 11 14))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402208018_8800040020001101 : Winning 26 0x1000402208018 0x8800040020001101 :=
  nodePacked 46 1 false
    [(0x735abb9bd9df2206, .force 55 38 (.force 37 26 (.force 5 53 (.fork 7 6 11)))),
    (0x424004000004ce0, .force 33 18 (.force 35 32 (.force 51 19 (.force 27 39 (.fork 26 24 37))))),
    (0x2004000000, .force 7 11 (.force 18 33 (.force 50 2 (.force 55 38 (.force 39 23 (.fork 51 27 49))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1044020028108_8880400000201011,
     True.intro⟩

public theorem win_1000402208018_8880040000001101 : Winning 26 0x1000402208018 0x8880040000001101 :=
  nodePacked 51 1 false
    [(0x7776bbf0ddd36ee6, .force 35 19 (.fork 33 18 32)),
    (0x400b000c0000, .force 29 17 (.force 49 50 (.fork 37 13 26)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1004000489201_1048120810000008,
     True.intro⟩

public theorem win_1000402208108_888004000001011 : Winning 26 0x1000402208108 0x888004000001011 :=
  nodePacked 63 1 false
    [(0x7056ff9bf9df6ec6, .force 53 58 (.fork 37 5 26)),
    (0x720002004000020, .force 33 18 (.force 35 32 (.force 47 31 (.fork 43 23 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000402411008_444005080400 : Winning 26 0x1000402411008 0x444005080400 :=
  nodePacked 58 0 false
    [(0xb00040001, .force 41 60 (.fork 9 6 57)),
    (0xfbfabbb0f8b2abf6, .force 33 18 (.fork 32 0 35))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_1004004301082_1000018c0d,
     transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_1004004301082_100001882d,
     True.intro⟩

public theorem win_1000402411008_444005084000 : Winning 26 0x1000402411008 0x444005084000 :=
  nodePacked 50 0 false
    [(0xbbfabbb9b8b2abf3, .fork 18 2 33),
    (0x200040004, .force 41 60 (.fork 9 6 57))]
    [10, 30, 58, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002000405418_404045404000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002000405418_444045004000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002000405418_404445004000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002000405418_4404045004000080,
     True.intro⟩

public theorem win_1000402411008_444015000400 : Winning 26 0x1000402411008 0x444015000400 :=
  nodePacked 58 0 false
    [(0xe9fab9bbe8bea9b7, .force 41 60 (.fork 9 6 57)),
    (0x1200020000000240, .force 33 18 (.fork 32 0 35))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_1004004301082_1018c0d,
     transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_1004004301082_101882d,
     True.intro⟩

public theorem win_1000402411008_444015004000 : Winning 26 0x1000402411008 0x444015004000 :=
  nodePacked 50 0 false
    [(0xbbfabbb9a8baabf3, .fork 18 2 33),
    (0x200040004, .force 51 49 (.fork 0 17 32))]
    [10, 30, 58, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002000405418_414045404000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002000405418_454045004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002000405418_414445004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002000405418_4414045004000000,
     True.intro⟩

public theorem win_1000402411008_4444005080000 : Winning 26 0x1000402411008 0x4444005080000 :=
  nodePacked 14 0 false
    [(0xb00040001, .force 9 6 (.fork 41 57 60)),
    (0xfbfabbb0f8b2abf6, .force 33 18 (.fork 32 0 35))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415008_4444005080400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415008_404444005080000,
     True.intro⟩

public theorem win_1000402411008_4444015000000 : Winning 26 0x1000402411008 0x4444015000000 :=
  nodePacked 14 0 false
    [(0xb00040001, .force 9 6 (.fork 41 57 60)),
    (0xfbfabbb0e8baabf6, .force 33 18 (.fork 32 0 35))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415008_4444015000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402415008_404444015000000,
     True.intro⟩

public theorem win_1000402411008_400444005080000 : Winning 26 0x1000402411008 0x400444005080000 :=
  nodePacked 10 0 false
    [(0xb00040001, .force 9 6 (.fork 41 57 60)),
    (0xfbfabbb0f8b2abf6, .force 33 18 (.fork 32 0 35))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402411408_400444005084000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402411408_404444005080000,
     True.intro⟩

public theorem win_1000402411008_400444015000000 : Winning 26 0x1000402411008 0x400444015000000 :=
  nodePacked 10 0 false
    [(0xb00040001, .force 9 6 (.fork 41 57 60)),
    (0xfbfabbb0e8baabf6, .force 33 18 (.fork 32 0 35))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402411408_400444015004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402411408_404444015000000,
     True.intro⟩

public theorem win_100040420a008_a002200024001 : Winning 26 0x100040420a008 0xa002200024001 :=
  nodePacked 1 2 false
    [(0xccc4fdd9fb9d17f4, .force 41 61 (.force 56 11 (.fork 60 22 52))),
    (0x3330000000400800, .force 9 5 (.force 12 6 (.force 24 36 (.force 27 25 (.force 31 16 (.force 63 47 (.fork 23 19 43)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100040420a00a_a022200024001,
     True.intro⟩

public theorem win_1000804401003_8000013090008 : Winning 26 0x1000804401003 0x8000013090008 :=
  nodePacked 20 2 false
    [(0xe6e6fae7e8a0eee4, .force 4 8 (.force 52 36 (.fork 60 40 56))),
    (0x1910051000020110, .force 18 30 (.force 15 37 (.force 5 10 (.fork 13 9 14))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000804501003_80000130d0008,
     True.intro⟩

public theorem win_1000806421000_80200002c000a : Winning 26 0x1000806421000 0x80200002c000a :=
  nodePacked 61 0 false
    [(0xdff6fde7f091eff0, .fork 24 27 36),
    (0x1009000000, .force 15 37 (.force 14 13 (.force 38 50 (.force 6 54 (.force 2 10 (.force 62 42 (.force 30 46 (.fork 60 45 63))))))))]
    [0, 2] (by decide +kernel)
    ⟨transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_1028040280009_800000e458000,
     transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_1028040280009_800000d458000,
     True.intro⟩

public theorem win_1000806421000_80200012c0008 : Winning 26 0x1000806421000 0x80200012c0008 :=
  nodePacked 0 1 false
    [(0xdff4fd50e0804774, .force 37 15 (.force 49 13 (.force 32 16 (.fork 33 1 34)))),
    (0x8080, .force 8 4 (.force 42 59 (.force 58 10 (.force 63 53 (.force 46 29 (.force 32 16 (.fork 34 33 38))))))),
    (0x200a718110800, .force 8 4 (.force 42 59 (.force 2 62 (.force 10 58 (.force 14 6 (.fork 15 5 13)))))),
    (0x2000, .force 8 4 (.force 42 59 (.force 2 62 (.force 10 58 (.force 14 6 (.fork 15 5 37))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000806421001_80200012c000a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000806421001_20080200012c0008,
     True.intro⟩

public theorem win_1000806421000_80210002c0008 : Winning 26 0x1000806421000 0x80210002c0008 :=
  nodePacked 1 0 false
    [(0xfff4fdc5f9914ff5, .force 49 33 (.fork 37 13 15)),
    (0x2000, .force 33 49 (.force 32 34 (.force 0 16 (.force 8 4 (.force 42 59 (.fork 37 15 47)))))),
    (0x8000, .force 33 49 (.force 32 34 (.force 0 16 (.force 8 4 (.force 42 59 (.force 10 58 (.force 11 9 (.force 37 47 (.force 52 7 (.force 56 60 (.fork 24 27 40))))))))))),
    (0x200000000, .force 27 24 (.force 37 15 (.force 7 52 (.force 13 49 (.force 5 9 (.force 4 6 (.force 8 0 (.force 42 59 (.force 58 10 (.force 63 53 (.force 29 46 (.force 61 45 (.fork 62 2 60))))))))))))),
    (0x2000000000, .force 33 49 (.force 32 34 (.force 0 16 (.force 8 4 (.force 42 59 (.force 10 58 (.force 5 15 (.fork 9 11 13)))))))),
    (0x2000000000000, .force 15 37 (.force 13 14 (.force 5 9 (.force 0 10 (.force 8 4 (.force 16 32 (.force 24 27 (.force 20 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000806421000_20080200002c0008 : Winning 26 0x1000806421000 0x20080200002c0008 :=
  nodePacked 1 0 false
    [(0xdff6fde7f091eff5, .fork 24 27 36),
    (0x1009000000, .force 49 33 (.fork 37 13 15))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000816401000_10080200000d0008 : Winning 26 0x1000816401000 0x10080200000d0008 :=
  nodePacked 17 0 false
    [(0xedb6fde7e0b0eff7, .fork 24 27 36),
    (0x1009000000, .force 29 21 (.force 63 46 (.force 31 30 (.fork 15 37 47))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000816421000_10480200000d0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000816421000_12080200000d0008,
     True.intro⟩

public theorem win_1000816401000_1048020000090008 : Winning 26 0x1000816401000 0x1048020000090008 :=
  nodePacked 57 0 false
    [(0xedb6fde7e0b0eff7, .fork 24 27 36),
    (0x20000, .force 18 30 (.fork 24 27 36)),
    (0x1001000000, .force 37 15 (.force 49 13 (.force 53 61 (.force 63 58 (.force 29 46 (.fork 30 18 31)))))),
    (0x8000000, .force 18 30 (.force 15 37 (.force 14 13 (.force 50 38 (.force 2 34 (.force 10 6 (.fork 42 58 62)))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_1005008203001_2002007118000,
     True.intro⟩

public theorem win_1000816401000_1208020000090008 : Winning 26 0x1000816401000 0x1208020000090008 :=
  nodePacked 54 0 false
    [(0xedb6fde7e0b0eff7, .fork 24 27 36),
    (0x1009020000, .force 18 30 (.force 38 6 (.force 14 50 (.fork 15 13 37))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_1008005203001_a007002100010,
     True.intro⟩

public theorem win_1001804003001_100124101008000 : Winning 26 0x1001804003001 0x100124101008000 :=
  nodePacked 3 1 false
    [(0x10000000266, .force 8 4 (.force 51 19 (.force 49 50 (.force 25 37 (.force 42 59 (.force 21 63 (.fork 17 29 34))))))),
    (0xfefeeca6faff4c90, .force 1 2 (.fork 9 5 6))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1001804003009_100124101008100,
     True.intro⟩

public theorem win_1002002628000_22a00002c000000 : Winning 26 0x1002002628000 0x22a00002c000000 :=
  nodePacked 61 0 false
    [(0xcd94dddd919d7ff5, .force 41 1 (.force 45 33 (.fork 60 3 30))),
    (0x22024000000a, .force 52 7 (.force 20 23 (.force 36 4 (.force 24 12 (.fork 28 16 19)))))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_1002002e08010_41402e8,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_1002002e08010_41410e8,
     True.intro⟩

public theorem win_1002002628000_202a00002c000000 : Winning 26 0x1002002628000 0x202a00002c000000 :=
  nodePacked 57 0 false
    [(0xcdd4dddd919d5df7, .force 41 9 (.force 45 33 (.fork 60 3 30))),
    (0x1000020240000208, .force 52 7 (.force 20 23 (.force 36 4 (.force 24 12 (.fork 28 16 19)))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_1002002e08040_100000041400b8,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_1002002e08040_10041400b8,
     True.intro⟩

public theorem win_1002002e04000_800400810b000 : Winning 26 0x1002002e04000 0x800400810b000 :=
  nodePacked 39 0 false
    [(0xff66ff1ff50f0f7f, .fork 7 52 55),
    (0x90000000000080, .force 53 5 (.force 63 58 (.force 3 43 (.force 33 18 (.fork 41 45 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002e04000_800c00010b000 : Winning 26 0x1002002e04000 0x800c00010b000 :=
  nodePacked 27 0 false
    [(0xfff6ff1f65070fff, .fork 19 28 31),
    (0x90080000, .force 52 7 (.force 60 56 (.force 3 41 (.force 18 33 (.fork 26 24 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002004401810_4002228088 : Winning 26 0x1002004401810 0x4002228088 :=
  nodePacked 29 0 false
    [(0xeeeefd8fc88c6767, .force 36 24 (.force 52 20 (.fork 56 41 60))),
    (0x1110021011110000, .force 63 46 (.force 58 53 (.force 8 0 (.fork 10 9 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002004401810_4022208088 : Winning 26 0x1002004401810 0x4022208088 :=
  nodePacked 17 0 false
    [(0x8000401400d0101, .force 36 24 (.force 56 41 (.fork 52 20 60))),
    (0xf7fefb9e99906666, .force 0 8 (.force 16 32 (.fork 18 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200800c009_8001007001004 : Winning 26 0x100200800c009 0x8001007001004 :=
  nodePacked 38 1 false
    [(0xefe2dd89b0bb2772, .force 33 18 (.force 7 11 (.force 41 45 (.fork 22 52 60)))),
    (0x1014220640440880, .force 32 16 (.force 5 10 (.force 42 47 (.fork 21 53 63))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
