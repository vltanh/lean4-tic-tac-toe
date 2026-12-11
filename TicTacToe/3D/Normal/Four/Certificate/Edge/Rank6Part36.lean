module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2005600010_10041002100100 : Winning 27 0x2005600010 0x10041002100100 :=
  nodePacked 59 0 false
    [(0xf70ffb8ff88ffe0f, .force 5 53 (.force 6 7 (.fork 38 54 55))),
    (0xe00040000000e0, .force 30 18 (.force 31 16 (.force 15 48 (.force 60 45 (.force 63 47 (.force 61 62 (.fork 41 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600010_800041002108000 : Winning 27 0x2005600010 0x800041002108000 :=
  nodePacked 8 0 false
    [(0xf7cffbcff88f7e0f, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 0 12 (.force 56 40 (.force 41 11 (.force 3 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600010_801041002100000 : Winning 27 0x2005600010 0x801041002100000 :=
  nodePacked 8 0 false
    [(0x73cefbcff88ffe0f, .force 5 53 (.fork 7 6 52)),
    (0x84300000000000e0, .force 0 12 (.force 56 40 (.force 41 11 (.force 1 61 (.fork 3 2 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600010_810041002100000 : Winning 27 0x2005600010 0x810041002100000 :=
  nodePacked 8 0 false
    [(0xf70ffb8ff88ffe0f, .force 5 53 (.force 6 7 (.fork 38 54 55))),
    (0xe00040000000e0, .force 16 31 (.force 48 15 (.fork 0 12 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600010_1011004080000020 : Winning 27 0x2005600010 0x1011004080000020 :=
  nodePacked 56 0 false
    [(0x2000001, .force 20 23 (.force 41 11 (.force 16 28 (.force 33 45 (.force 1 61 (.force 17 49 (.fork 18 19 30))))))),
    (0xeeeeff9e6006ffce, .force 20 23 (.force 28 16 (.fork 25 19 27))),
    (0x100110000, .force 25 27 (.force 8 40 (.force 0 12 (.fork 42 59 63)))),
    (0x18880000, .force 8 40 (.force 11 41 (.force 10 9 (.force 42 58 (.fork 0 12 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600100_810041002100000 : Winning 27 0x2005600100 0x810041002100000 :=
  nodePacked 4 0 false
    [(0xf70ffb8ff88ffe0f, .force 5 53 (.force 6 7 (.fork 38 54 55))),
    (0xe00040000000e0, .force 16 31 (.force 48 15 (.fork 0 12 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601000_805082008000 : Winning 27 0x2005601000 0x805082008000 :=
  nodePacked 63 0 false
    [(0x421040000000421, .force 20 23 (.force 28 16 (.force 60 44 (.force 61 62 (.fork 41 1 3))))),
    (0x7bde7b8f789f6bde, .force 53 5 (.force 58 48 (.fork 42 0 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601000_800500a008000 : Winning 27 0x2005601000 0x800500a008000 :=
  nodePacked 39 0 false
    [(0xff67ff0ff00f6f6f, .force 23 20 (.fork 7 52 55)),
    (0x90000000900090, .force 30 18 (.force 31 16 (.force 29 28 (.force 63 46 (.force 53 5 (.force 58 48 (.fork 42 0 10)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601000_800d002008000 : Winning 27 0x2005601000 0x800d002008000 :=
  nodePacked 27 0 false
    [(0xfff7ff0f70066fff, .force 31 16 (.fork 23 19 20)),
    (0x80010000, .force 18 30 (.force 20 23 (.force 7 52 (.force 5 53 (.force 6 4 (.force 3 9 (.force 33 48 (.fork 41 45 60)))))))),
    (0x980000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601000_b005002000000 : Winning 27 0x2005601000 0xb005002000000 :=
  nodePacked 50 0 false
    [(0xfff0ff8f680eefff, .force 20 23 (.fork 16 28 31)),
    (0x90910000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 42 63 (.force 58 10 (.fork 62 2 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601000_d005002000000 : Winning 27 0x2005601000 0xd005002000000 :=
  nodePacked 49 0 false
    [(0xfff0ff8f680eefff, .force 16 31 (.fork 20 23 28)),
    (0x90910000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 10 15 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601000_1000100210a000 : Winning 27 0x2005601000 0x1000100210a000 :=
  nodePacked 4 0 false
    [(0xff0fff8ff88f4707, .force 5 53 (.force 6 7 (.fork 38 54 55))),
    (0xe00040000008e8, .force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601000_1001005082000000 : Winning 27 0x2005601000 0x1001005082000000 :=
  nodePacked 41 0 false
    [(0x4c00100000009f1, .force 20 23 (.force 16 28 (.force 1 61 (.force 33 45 (.force 17 49 (.fork 18 19 30)))))),
    (0x6a0efc8f789fe60e, .force 56 11 (.force 5 53 (.force 7 52 (.force 4 6 (.fork 8 0 40))))),
    (0x30000000000000, .force 56 11 (.force 8 40 (.force 0 4 (.force 20 23 (.force 1 61 (.force 2 3 (.fork 42 62 63))))))),
    (0x100000000000000, .force 52 7 (.force 20 23 (.force 16 28 (.force 1 61 (.force 33 45 (.force 17 49 (.fork 18 19 30))))))),
    (0x8000000000000000, .force 20 23 (.force 16 28 (.force 56 11 (.force 8 40 (.force 4 0 (.force 7 52 (.fork 5 6 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601000_8000005082008000 : Winning 27 0x2005601000 0x8000005082008000 :=
  nodePacked 47 0 false
    [(0xfff038e20002ff3, .force 30 18 (.force 20 23 (.force 28 16 (.force 44 60 (.force 46 45 (.force 62 14 (.fork 42 2 32))))))),
    (0x4000000140040004, .force 20 23 (.force 28 16 (.force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.fork 60 40 44))))))),
    (0x800008, .force 30 18 (.force 7 52 (.force 42 32 (.force 10 58 (.force 2 62 (.force 6 14 (.fork 5 4 53))))))),
    (0x30006800181b4000, .force 30 18 (.force 52 7 (.force 53 5 (.force 54 55 (.force 42 32 (.force 62 2 (.fork 58 10 50))))))),
    (0x40000000000, .force 52 7 (.force 20 23 (.force 28 16 (.force 60 44 (.force 53 5 (.force 56 48 (.fork 40 0 8))))))),
    (0x100000000000, .force 30 18 (.force 20 23 (.force 16 28 (.force 32 42 (.force 0 48 (.force 40 60 (.fork 8 4 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005604000_500200b000 : Winning 27 0x2005604000 0x500200b000 :=
  nodePacked 51 0 false
    [(0xfff7ff8f680e0fff, .force 20 23 (.fork 16 28 31)),
    (0x90910000, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.force 58 48 (.fork 42 0 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005608000_7000002102000 : Winning 27 0x2005608000 0x7000002102000 :=
  nodePacked 51 0 false
    [(0x8820840180010521, .force 7 52 (.force 3 11 (.force 60 41 (.fork 30 18 45)))),
    (0x77d07bde788e5ade, .force 31 16 (.force 63 47 (.force 0 42 (.fork 5 10 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005608000_b000002102000 : Winning 27 0x2005608000 0xb000002102000 :=
  nodePacked 50 0 false
    [(0xff00ff9ff88f1f0f, .force 38 14 (.force 52 7 (.force 55 4 (.fork 53 5 54)))),
    (0xf00000000040f0, .force 31 16 (.force 18 30 (.force 63 47 (.force 2 34 (.fork 42 0 62)))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym24 (by decide +kernel) (by decide +kernel) win_100200800c009_8001007001004,
     True.intro⟩

public theorem win_2005700000_100010088800100 : Winning 27 0x2005700000 0x100010088800100 :=
  nodePacked 19 0 false
    [(0xfefffedf6006feff, .fork 28 16 25),
    (0x12010000, .force 52 7 (.force 36 4 (.fork 48 12 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005700000_1000000040818001 : Winning 27 0x2005700000 0x1000000040818001 :=
  nodePacked 45 1 false
    [(0xcff4df5e10045bde, .force 25 27 (.force 13 49 (.fork 29 17 61))),
    (0x8000000400, .force 5 53 (.force 41 33 (.force 1 61 (.force 13 9 (.fork 25 27 49))))),
    (0x200a0000aa0a2000, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))]
    [5, 32, 48] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2206220400_a000028008021,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2206220400_e000020008021,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2206220400_b000020008021,
     True.intro⟩

public theorem win_2005700000_1001000040810001 : Winning 27 0x2005700000 0x1001000040810001 :=
  nodePacked 32 1 false
    [(0xef0edf0eba0e7f4e, .force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))),
    (0xe000d0000000b0, .force 25 27 (.force 13 49 (.force 42 47 (.force 8 59 (.force 56 40 (.force 11 41 (.fork 10 9 58)))))))]
    [15, 45, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2105700000_1001000040818001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2105700000_1001200040810001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2105700000_1011000040810001,
     True.intro⟩

public theorem win_2005e00000_800080018110000 : Winning 27 0x2005e00000 0x800080018110000 :=
  nodePacked 11 0 false
    [(0xf70ff71fe20ef70f, .force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))),
    (0xf000c0000000f0, .force 18 30 (.force 41 56 (.force 33 45 (.fork 3 48 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006180002_88e02000 : Winning 27 0x2006180002 0x88e02000 :=
  nodePacked 51 0 false
    [(0x7ff07f9f71070ffd, .force 48 15 (.force 50 49 (.fork 38 12 14))),
    (0x800480400000d000, .force 3 35 (.force 0 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000000000000, .force 3 35 (.force 0 2 (.force 60 40 (.force 57 54 (.force 9 41 (.fork 12 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006180002_88e08000 : Winning 27 0x2006180002 0x88e08000 :=
  nodePacked 63 0 false
    [(0xd00d91d11050db9, .force 49 13 (.force 33 17 (.force 41 45 (.force 57 9 (.force 61 53 (.force 60 62 (.force 51 54 (.force 50 48 (.fork 38 12 14))))))))),
    (0x4070040000000044, .force 49 13 (.force 33 17 (.force 41 45 (.force 57 9 (.force 56 11 (.force 59 58 (.force 51 55 (.force 50 48 (.fork 38 12 14))))))))),
    (0x4000001000, .force 13 49 (.force 9 5 (.force 41 57 (.force 56 11 (.force 45 33 (.force 61 29 (.force 60 62 (.force 48 52 (.force 58 53 (.force 0 40 (.force 3 2 (.force 42 10 (.fork 32 16 47))))))))))))),
    (0x80000040024000, .force 13 49 (.force 9 5 (.force 41 57 (.force 11 56 (.force 10 8 (.force 58 42 (.force 53 48 (.force 45 33 (.force 29 61 (.force 12 46 (.force 3 6 (.fork 51 35 38)))))))))))),
    (0x5000000000000, .force 49 13 (.force 33 17 (.force 41 45 (.force 57 9 (.force 56 11 (.force 59 58 (.force 61 53 (.force 51 55 (.fork 60 54 62)))))))))]
    [9, 13, 29, 33, 39, 41, 45, 49, 51, 57, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_28000010b1,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_22000010b1,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_20000010b3,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_40020000010b1,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_100020000010b1,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_80020000010b1,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_20020000010b1,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_20000410b1,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_20004010b1,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_20000810b1,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_20020010b1,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1000400208148_20000210b1,
     True.intro⟩

public theorem win_2006180002_2000088e00000 : Winning 27 0x2006180002 0x2000088e00000 :=
  nodePacked 51 0 false
    [(0x4000040700070005, .force 12 38 (.force 15 48 (.force 13 14 (.force 9 5 (.fork 3 6 35))))),
    (0x800000008, .force 12 38 (.force 48 15 (.force 24 36 (.force 16 28 (.force 17 18 (.fork 0 32 34)))))),
    (0xbff4fbd071007ff0, .force 3 35 (.force 0 2 (.force 17 34 (.force 18 16 (.fork 48 15 33))))),
    (0x1000000008000, .force 3 35 (.force 0 2 (.force 17 34 (.force 60 40 (.force 57 54 (.force 9 41 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006380000_9800000b : Winning 27 0x2006380000 0x9800000b :=
  nodePacked 2 4 false
    [(0x10, .force 29 17 (.force 49 13 (.force 48 15 (.force 51 50 (.force 12 38 (.force 63 46 (.fork 53 5 58))))))),
    (0x80f0088000c008a0, .force 13 49 (.force 15 48 (.force 14 12 (.force 6 10 (.force 50 38 (.force 18 34 (.fork 17 16 29))))))),
    (0x7f0ff70f01077740, .force 22 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0x5040008000, .force 29 17 (.force 5 53 (.force 22 23 (.force 7 52 (.force 42 62 (.force 10 58 (.fork 6 4 14)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006380004_b800000b,
     True.intro⟩

public theorem win_2006380000_9800000d : Winning 27 0x2006380000 0x9800000d :=
  nodePacked 1 4 false
    [(0xdff5dddb41c5dff0, .force 29 17 (.force 13 49 (.fork 61 41 45))),
    (0x200a220400022000, .force 22 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006380002_b800000d,
     True.intro⟩

public theorem win_2006380000_b8000009 : Winning 27 0x2006380000 0xb8000009 :=
  nodePacked 30 1 false
    [(0xffffffdf0103fff0, .fork 22 18 23),
    (0xc40000, .force 49 13 (.force 48 15 (.force 51 50 (.force 12 38 (.force 36 24 (.force 52 4 (.force 60 56 (.force 54 57 (.fork 53 5 55)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2016a40000_b0000000010b0000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2016a40000_d0000000010b0000,
     True.intro⟩

public theorem win_2006400003_3060000010004 : Winning 27 0x2006400003 0x3060000010004 :=
  nodePacked 51 3 false
    [(0xfff0b09b0990fff8, .force 17 34 (.force 28 19 (.force 29 21 (.fork 30 18 31)))),
    (0x44044e0260000, .force 7 52 (.force 27 24 (.force 15 39 (.force 3 11 (.fork 19 28 35))))),
    (0x10080000, .force 17 34 (.force 21 29 (.force 5 53 (.force 15 10 (.fork 27 24 39)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002408003_70000003014,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002408003_e0000003014,
     True.intro⟩

public theorem win_2006400003_3070000010000 : Winning 27 0x2006400003 0x3070000010000 :=
  nodePacked 43 2 false
    [(0x100004, .force 7 52 (.force 28 19 (.force 27 24 (.force 11 59 (.force 15 3 (.force 5 10 (.force 13 9 (.force 51 39 (.fork 12 14 38))))))))),
    (0x7bd0f0df6026fff0, .force 3 2 (.force 19 28 (.force 23 63 (.fork 27 24 31)))),
    (0x8420000099880000, .force 3 2 (.force 7 52 (.force 15 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))))]
    [3, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400620000c_c0e0000080001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400620000c_e0e0000080000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400620000c_d0e0000080000,
     True.intro⟩

public theorem win_2006400003_30e0000010000 : Winning 27 0x2006400003 0x30e0000010000 :=
  nodePacked 40 2 false
    [(0xeee0f0cf6006effc, .force 20 60 (.force 23 21 (.force 27 24 (.fork 19 28 31)))),
    (0x100001088a01000, .force 3 2 (.force 30 18 (.force 60 20 (.force 15 45 (.fork 7 11 52))))),
    (0x1010000000180000, .force 2 3 (.force 24 27 (.force 18 30 (.force 34 50 (.force 51 17 (.force 12 38 (.fork 8 4 56))))))),
    (0x11000000, .force 3 2 (.force 7 52 (.force 15 11 (.force 30 18 (.fork 60 20 45)))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400011_111444000010000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400011_1011444000010000,
     True.intro⟩

public theorem win_2006400003_7060000010000 : Winning 27 0x2006400003 0x7060000010000 :=
  nodePacked 51 2 false
    [(0xc100c000c, .force 7 52 (.force 38 12 (.force 6 54 (.force 4 5 (.force 39 36 (.force 24 27 (.fork 55 21 23))))))),
    (0xfff0f0d3e9b2fff0, .force 3 2 (.fork 19 28 35))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002408003_70000007010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002408003_e0000007010,
     True.intro⟩

public theorem win_2006400003_b060000010000 : Winning 27 0x2006400003 0xb060000010000 :=
  nodePacked 50 2 false
    [(0x44004000c, .force 38 14 (.force 6 54 (.force 39 36 (.force 7 52 (.force 55 23 (.fork 4 5 21)))))),
    (0xfff0f0dbb9bafff0, .force 18 30 (.fork 2 3 34))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002404003_7000000b010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002404003_e000000b010,
     True.intro⟩

public theorem win_2006400018_10044400018000 : Winning 27 0x2006400018 0x10044400018000 :=
  nodePacked 46 0 false
    [(0x1100200000000001, .force 19 28 (.force 49 13 (.force 51 35 (.force 48 50 (.fork 18 30 33))))),
    (0xeeee9998b9ba7fe6, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0x40040000, .force 13 49 (.force 41 60 (.force 45 33 (.force 9 57 (.force 61 29 (.fork 1 5 21)))))),
    (0x1000300000000, .force 13 49 (.force 28 19 (.force 24 27 (.force 41 60 (.force 56 11 (.force 8 40 (.force 9 57 (.fork 12 0 6)))))))),
    (0x20000000000, .force 18 30 (.force 19 28 (.force 48 33 (.force 49 13 (.fork 51 35 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400018_10444000018000 : Winning 27 0x2006400018 0x10444000018000 :=
  nodePacked 34 0 false
    [(0x100020100000001, .force 18 30 (.force 50 2 (.force 48 33 (.fork 49 13 51)))),
    (0xaeee9998b9ba3fe6, .force 18 30 (.force 33 48 (.fork 41 45 60))),
    (0x5001200240044000, .force 13 49 (.force 19 28 (.force 51 35 (.force 0 17 (.force 1 2 (.force 9 5 (.fork 12 6 8)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400041_1044000200018 : Winning 27 0x2006400041 0x1044000200018 :=
  nodePacked 55 1 false
    [(0xff6ebb090002ef26, .force 19 28 (.force 27 24 (.force 23 31 (.fork 7 39 52)))),
    (0x10008000000080, .force 24 27 (.force 13 49 (.force 28 19 (.force 20 16 (.force 60 40 (.force 12 44 (.force 15 14 (.fork 30 18 45)))))))),
    (0x200011000, .force 18 30 (.force 19 28 (.force 7 52 (.force 23 39 (.fork 27 24 31))))),
    (0x100000, .force 19 28 (.force 18 30 (.force 17 16 (.force 24 27 (.force 34 51 (.force 49 13 (.force 33 1 (.force 52 7 (.force 53 54 (.force 41 45 (.fork 57 9 61))))))))))),
    (0x1008800000, .force 19 28 (.force 18 30 (.force 17 16 (.force 49 13 (.force 33 1 (.force 52 7 (.force 53 54 (.force 41 45 (.fork 57 9 61))))))))),
    (0xf0000000, .force 7 52 (.force 39 23 (.force 27 24 (.force 15 51 (.force 10 5 (.force 14 2 (.fork 13 12 49)))))))]
    [18, 19, 24, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014220008_20002488021,
     moveForcesPacked 13 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000401289088_8008003000420841)),
     moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6092440001_41004291008),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014220008_20002488201,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014220008_200020002488001,
     True.intro⟩

public theorem win_2006400041_1044000240008 : Winning 27 0x2006400041 0x1044000240008 :=
  nodePacked 33 1 false
    [(0x2236000000002022, .force 41 45 (.force 24 27 (.force 28 19 (.force 56 11 (.force 40 8 (.fork 20 16 60)))))),
    (0xdd409999f99bdd04, .force 13 49 (.force 41 45 (.force 9 57 (.force 5 1 (.fork 7 4 52))))),
    (0x80, .force 13 49 (.force 19 28 (.force 41 45 (.force 9 57 (.force 5 1 (.force 10 15 (.fork 11 8 56))))))),
    (0x8000000000200, .force 7 52 (.force 4 5 (.force 8 12 (.force 19 28 (.force 24 27 (.force 41 45 (.fork 56 11 40))))))),
    (0x220000000000, .force 7 52 (.force 4 5 (.force 12 8 (.force 13 49 (.force 15 14 (.force 19 28 (.force 27 24 (.force 23 31 (.fork 39 51 55)))))))))]
    [4, 34, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206400041_1044000240018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206400041_1044400240008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206400041_1444000240008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206400041_81044000240008,
     True.intro⟩

public theorem win_2006400041_1044010200008 : Winning 27 0x2006400041 0x1044010200008 :=
  nodePacked 41 1 false
    [(0xf66eb099e09be606, .force 24 27 (.force 56 11 (.force 7 52 (.force 8 40 (.fork 4 5 12))))),
    (0x810090009001080, .force 13 49 (.force 9 57 (.force 5 1 (.force 10 15 (.fork 11 8 56))))),
    (0x100000000040900, .force 33 45 (.force 13 49 (.force 9 57 (.force 5 1 (.fork 7 4 52))))),
    (0x200000000, .force 18 30 (.force 13 49 (.force 9 57 (.force 7 52 (.fork 5 1 4)))))]
    [4, 5, 34, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200408_8060000418004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200408_8060000418040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200408_80e0000418000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200408_8070000418000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200408_4008060000418000,
     True.intro⟩

public theorem win_2006400041_1044400200008 : Winning 27 0x2006400041 0x1044400200008 :=
  nodePacked 46 1 false
    [(0xae60bb99b99b0e06, .force 13 49 (.force 7 52 (.force 4 5 (.force 12 8 (.force 14 15 (.fork 30 18 62)))))),
    (0x411600000000e1a0, .force 28 19 (.force 24 27 (.force 20 16 (.force 60 40 (.force 12 44 (.force 29 63 (.fork 30 18 31))))))),
    (0x1000, .force 13 49 (.force 7 52 (.force 28 19 (.force 24 27 (.force 20 16 (.force 18 30 (.force 40 60 (.force 56 8 (.force 41 11 (.force 9 57 (.fork 5 1 4))))))))))),
    (0x40000000, .force 7 52 (.force 4 5 (.force 12 8 (.force 28 19 (.force 24 27 (.force 20 16 (.fork 60 40 44))))))),
    (0x8000200000000, .force 18 30 (.force 7 52 (.force 4 5 (.force 12 8 (.force 27 24 (.force 19 28 (.force 31 23 (.force 63 29 (.force 15 47 (.fork 13 14 49)))))))))),
    (0x1000000000000000, .force 13 49 (.force 28 19 (.force 24 27 (.force 20 16 (.force 52 7 (.force 4 36 (.force 12 8 (.force 29 63 (.fork 30 18 31)))))))))]
    [4, 18, 55] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200408_80e0000408004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200408_80e0008408000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200408_40080e0000408000,
     True.intro⟩

public theorem win_2006400041_1444000200008 : Winning 27 0x2006400041 0x1444000200008 :=
  nodePacked 34 1 false
    [(0xbf70bb9ba990bfa6, .force 18 30 (.force 17 51 (.fork 19 16 28))),
    (0x4006000050094000, .force 7 52 (.force 27 24 (.force 51 17 (.force 15 39 (.fork 5 4 10))))),
    (0x8000000020000, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 5 4 (.force 55 39 (.force 10 15 (.force 2 14 (.fork 18 30 50)))))))))]
    [4, 18, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400041_1444000200018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400041_1444000240008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400041_81444000200008,
     True.intro⟩

public theorem win_2006400041_81044000200008 : Winning 27 0x2006400041 0x81044000200008 :=
  nodePacked 4 1 false
    [(0xff6ebb9bb99bff06, .force 18 30 (.fork 7 5 52)),
    (0x100000400000a0, .force 8 12 (.force 24 27 (.force 28 19 (.force 20 16 (.fork 40 56 60)))))]
    [18, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400051_81044000240008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400051_81044400200008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400051_81444000200008,
     True.intro⟩

public theorem win_2006400041_1001044000200008 : Winning 27 0x2006400041 0x1001044000200008 :=
  nodePacked 41 1 false
    [(0xee6ea899e09be606, .force 7 52 (.force 56 11 (.force 4 5 (.force 8 12 (.fork 24 27 40))))),
    (0x100000000000020, .force 52 7 (.force 9 57 (.force 18 30 (.force 19 28 (.force 17 16 (.force 49 13 (.fork 33 1 45))))))),
    (0x80, .force 13 49 (.force 9 57 (.force 5 1 (.force 10 15 (.fork 11 8 56))))),
    (0x110019041900, .force 33 45 (.force 13 49 (.force 9 57 (.force 5 1 (.fork 7 4 52))))),
    (0x200000000, .force 18 30 (.force 13 49 (.force 9 57 (.force 28 19 (.force 7 52 (.force 56 11 (.fork 5 1 4))))))),
    (0x10000000000000, .force 56 11 (.force 13 49 (.force 9 57 (.force 5 1 (.force 4 7 (.force 15 10 (.fork 12 8 14)))))))]
    [4, 34, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200408_9060000408004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200408_90e0000408000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200408_9070000408000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200408_4009060000408000,
     True.intro⟩

public theorem win_2006400042_2000024000200210 : Winning 27 0x2006400042 0x2000024000200210 :=
  nodePacked 55 0 false
    [(0xdf7ccd9599995da5, .force 18 30 (.force 49 13 (.force 33 17 (.fork 48 3 15)))),
    (0x320026006a008, .force 7 52 (.force 19 28 (.force 23 39 (.fork 27 24 31))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014220004_4000040402480100,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014220004_4800040402480000,
     True.intro⟩

public theorem win_2006400042_2000024800200200 : Winning 27 0x2006400042 0x2000024800200200 :=
  nodePacked 44 0 false
    [(0xdf7dcd950990ddad, .force 18 30 (.force 19 28 (.force 49 13 (.fork 17 16 33)))),
    (0x22002f00f2000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.fork 5 4 10)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806400210_80124000200042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806400210_2080124000200040,
     True.intro⟩

public theorem win_2006400042_2000124000200200 : Winning 27 0x2006400042 0x2000124000200200 :=
  nodePacked 35 0 false
    [(0xdf7dcd958990ddad, .force 18 30 (.force 49 13 (.force 17 33 (.fork 19 16 28)))),
    (0x22002700f2000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.fork 5 4 10)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400042_2000124000200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400042_2080124000200200,
     True.intro⟩

public theorem win_2006400042_2080024000200200 : Winning 27 0x2006400042 0x2080024000200200 :=
  nodePacked 4 0 false
    [(0xdf6fed97f99ffd0d, .fork 7 5 52),
    (0x100000000000a0, .force 19 28 (.force 49 13 (.force 17 33 (.fork 18 16 30))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400052_2080024800200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400052_2080124000200200,
     True.intro⟩

public theorem win_2006400048_1025800000800 : Winning 27 0x2006400048 0x1025800000800 :=
  nodePacked 44 0 false
    [(0xeffeed87e9b7e0b7, .force 12 9 (.fork 28 19 60)),
    (0x1000000000001700, .force 24 27 (.force 30 18 (.force 28 19 (.force 31 29 (.fork 16 20 21))))),
    (0x10080000, .force 13 49 (.force 7 52 (.force 9 12 (.force 24 27 (.fork 5 1 4)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400048_1125000000800 : Winning 27 0x2006400048 0x1125000000800 :=
  nodePacked 35 0 false
    [(0xfff6ec86e9b7e0b7, .force 12 9 (.fork 19 28 51)),
    (0x1700, .force 24 27 (.fork 19 28 51)),
    (0x8000010080000, .force 7 52 (.force 4 5 (.force 12 9 (.force 8 0 (.force 42 59 (.force 2 62 (.fork 10 14 58)))))))]
    [32, 40] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400048_1125100000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400048_1135000000800,
     True.intro⟩

public theorem win_2006400050_24000208202 : Winning 27 0x2006400050 0x24000208202 :=
  nodePacked 61 0 false
    [(0xdfefed97f99f5d0d, .fork 7 5 52),
    (0x100000000000a0, .force 13 49 (.force 28 19 (.force 30 18 (.fork 29 31 45)))),
    (0x2000, .force 5 7 (.force 28 19 (.force 24 27 (.force 20 16 (.force 36 52 (.force 12 48 (.force 0 8 (.fork 60 40 44))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_6034200004_4800440002408000,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_6034200004_4000440002408100,
     True.intro⟩

public theorem win_2006400050_24800208200 : Winning 27 0x2006400050 0x24800208200 :=
  nodePacked 44 0 false
    [(0xdfefed97f99f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 24 27 (.force 28 19 (.force 12 60 (.force 0 8 (.force 16 20 (.fork 48 32 36))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806400202_124000208050,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806400202_80124000208040,
     True.intro⟩

public theorem win_2006400050_124000208200 : Winning 27 0x2006400050 0x124000208200 :=
  nodePacked 35 0 false
    [(0xdfefed97f99f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 18 30 (.force 19 28 (.force 3 51 (.force 17 16 (.force 33 48 (.fork 49 1 13))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400050_124000208202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400050_2000124000208200,
     True.intro⟩

public theorem win_2006400050_80024000200202 : Winning 27 0x2006400050 0x80024000200202 :=
  nodePacked 61 0 false
    [(0xdf7dcd950991ddad, .force 13 49 (.force 28 19 (.force 29 45 (.fork 30 18 31)))),
    (0x22002f00e2000, .force 5 7 (.force 15 48 (.force 10 0 (.force 2 14 (.fork 42 58 62)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_6034200004_4800440002480000,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_6034200004_4000440002480100,
     True.intro⟩

public theorem win_2006400050_80024800200200 : Winning 27 0x2006400050 0x80024800200200 :=
  nodePacked 44 0 false
    [(0xdf6fed97f99ffd0d, .fork 7 5 52),
    (0x100000000000a0, .force 13 49 (.force 28 19 (.force 12 60 (.fork 15 14 48))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806400202_2000124000200050,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806400202_2080124000200040,
     True.intro⟩

public theorem win_2006400050_80124000200200 : Winning 27 0x2006400050 0x80124000200200 :=
  nodePacked 35 0 false
    [(0xdf6fed97f99ffd0d, .fork 7 5 52),
    (0x100000000000a0, .force 18 30 (.force 48 15 (.force 3 33 (.fork 19 28 51))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400050_80124000200202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400050_2080124000200200,
     True.intro⟩

public theorem win_2006400050_2000024000208200 : Winning 27 0x2006400050 0x2000024000208200 :=
  nodePacked 1 0 false
    [(0xdfefed97f99f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 19 28 (.force 49 13 (.force 17 33 (.fork 18 16 30))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400052_2000024800208200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400052_2000124000208200,
     True.intro⟩

public theorem win_2006400050_2080024000200200 : Winning 27 0x2006400050 0x2080024000200200 :=
  nodePacked 1 0 false
    [(0xdf6fed97f99ffd0d, .fork 7 5 52),
    (0x100000000000a0, .force 19 28 (.force 49 13 (.force 17 33 (.fork 18 16 30))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400052_2080024800200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400052_2080124000200200,
     True.intro⟩

public theorem win_2006400082_12060080008000 : Winning 27 0x2006400082 0x12060080008000 :=
  nodePacked 38 0 false
    [(0x7f2d700f71077f0d, .force 39 36 (.force 6 54 (.force 55 23 (.fork 4 5 21)))),
    (0xc0009000a00070, .force 14 50 (.force 19 28 (.force 51 12 (.force 3 35 (.force 0 2 (.force 17 34 (.fork 18 16 30))))))),
    (0x8180000, .force 6 54 (.force 4 5 (.force 39 36 (.fork 55 21 23))))]
    [40, 43, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200014_840e0010001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200014_84070010001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200014_84160010001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200014_1084060010001000,
     True.intro⟩

public theorem win_20064000c0_1011004040000008 : Winning 27 0x20064000c0 0x1011004040000008 :=
  nodePacked 56 0 false
    [(0xcc80dd9db9bb5505, .force 13 49 (.force 41 11 (.force 9 57 (.fork 5 1 4)))),
    (0x26e020000002232, .force 24 27 (.force 8 40 (.force 42 59 (.force 2 62 (.fork 10 14 58))))),
    (0x2000000000000800, .force 24 27 (.force 28 19 (.force 20 16 (.force 5 4 (.fork 21 23 53)))))]
    [15, 18, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_61a4200000_8001000002018021,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_61a4200000_8021000002010021,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_61a4200000_8401000002010021,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_61a4200000_8001000002010421,
     True.intro⟩

public theorem win_2006400140_408000100b : Winning 27 0x2006400140 0x408000100b :=
  nodePacked 2 4 false
    [(0xb7fffb9f79bfeeb0, .fork 42 59 62),
    (0x4800040000000000, .force 10 14 (.force 11 9 (.force 24 27 (.fork 56 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400140_408000100d : Winning 27 0x2006400140 0x408000100d :=
  nodePacked 1 4 false
    [(0xeeeefe9f70276630, .force 24 27 (.force 52 7 (.force 56 40 (.fork 48 15 60)))),
    (0x1111010009988880, .force 13 49 (.force 5 9 (.force 21 53 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400208_1024800080040 : Winning 27 0x2006400208 0x1024800080040 :=
  nodePacked 44 0 false
    [(0xe6ee6007f0b76037, .force 7 52 (.force 11 15 (.force 27 24 (.force 59 43 (.fork 8 10 42))))),
    (0x100000000000080, .force 13 49 (.force 5 1 (.force 24 27 (.force 21 53 (.force 23 20 (.force 31 16 (.force 63 43 (.force 47 15 (.fork 42 0 32))))))))),
    (0x8008d9009000500, .force 30 18 (.force 13 49 (.force 7 52 (.force 15 11 (.force 60 45 (.fork 12 14 28)))))),
    (0x1010000000001800, .force 13 49 (.force 1 5 (.force 2 0 (.force 24 27 (.force 42 62 (.force 32 47 (.force 40 36 (.fork 8 56 59)))))))),
    (0x8000, .force 13 49 (.force 5 1 (.force 7 52 (.force 21 53 (.force 23 20 (.force 63 43 (.force 42 0 (.force 8 59 (.fork 10 11 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400208_1124000080040 : Winning 27 0x2006400208 0x1124000080040 :=
  nodePacked 35 0 false
    [(0xe6eee087f0b76037, .force 7 52 (.force 11 15 (.force 27 24 (.force 59 43 (.fork 8 10 42))))),
    (0x800000000000d80, .force 13 49 (.force 5 1 (.force 21 53 (.force 17 29 (.force 23 20 (.force 31 16 (.force 63 43 (.force 47 15 (.fork 42 0 32))))))))),
    (0x1110091009001000, .force 13 49 (.force 1 5 (.force 2 0 (.force 42 62 (.force 8 59 (.fork 10 11 58)))))),
    (0x8000, .force 7 52 (.force 13 49 (.force 5 1 (.force 21 53 (.force 23 20 (.force 55 39 (.force 63 43 (.force 42 0 (.fork 59 8 51))))))))),
    (0x40000000000, .force 7 52 (.force 11 15 (.force 8 10 (.force 27 24 (.force 43 59 (.force 23 63 (.fork 39 47 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400401_9040000210020 : Winning 27 0x2006400401 0x9040000210020 :=
  nodePacked 38 1 false
    [(0x2000000002246, .force 50 14 (.force 7 52 (.force 19 28 (.force 39 36 (.force 23 55 (.fork 27 24 31)))))),
    (0xffb0fb9ff99e9998, .force 14 50 (.force 49 13 (.fork 6 2 54))),
    (0x4000000004000, .force 49 13 (.force 7 52 (.force 19 28 (.force 39 36 (.force 23 55 (.fork 27 24 31)))))),
    (0x40000000000000, .force 7 52 (.force 18 30 (.force 50 14 (.force 2 34 (.force 3 1 (.force 11 15 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400401_9040000240020 : Winning 27 0x2006400401 0x9040000240020 :=
  nodePacked 3 1 false
    [(0xeee0f95ff19b7356, .force 7 52 (.force 11 15 (.fork 41 56 60))),
    (0x110008008008880, .force 1 2 (.force 49 13 (.force 33 17 (.fork 41 45 60)))),
    (0x4020000000000, .force 49 13 (.force 19 28 (.force 27 24 (.force 23 31 (.force 43 63 (.force 7 52 (.fork 11 15 59))))))),
    (0x1000000000000000, .force 2 1 (.force 6 14 (.force 9 12 (.force 11 8 (.fork 7 15 52)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400409_b040000240020,
     True.intro⟩

public theorem win_2006400401_9040000280020 : Winning 27 0x2006400401 0x9040000280020 :=
  nodePacked 3 1 false
    [(0xeee0f95ff1977356, .force 7 52 (.force 11 15 (.fork 41 56 60))),
    (0x114008008008880, .force 49 13 (.force 1 2 (.force 33 17 (.fork 41 45 60)))),
    (0x20000000000, .force 7 52 (.force 11 15 (.force 9 8 (.force 6 12 (.fork 2 1 14))))),
    (0x1000000000000000, .force 18 30 (.force 2 1 (.force 50 34 (.fork 14 6 38))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400409_b040000280020,
     True.intro⟩

end TicTacToe.Qubic
