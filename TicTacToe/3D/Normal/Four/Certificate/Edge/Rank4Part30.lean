module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20000b_8008000020000004 : Winning 29 0x20000b 0x8008000020000004 :=
  nodePacked 12 4 false
    [(0x110, .force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30))))))),
    (0x8ee0, .force 4 8 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))),
    (0x2000, .force 4 8 (.force 6 9 (.force 7 5 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 41 60 61))))))),
    (0x7777ffffdfdf4000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20100b_8088000020000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20100b_8808000020000004,
     True.intro⟩

public theorem win_20000b_8020800000000004 : Winning 29 0x20000b 0x8020800000000004 :=
  nodePacked 48 4 false
    [(0x7fd477707fd07ff0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x100010000, .force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))),
    (0x8088e000e0000, .force 16 32 (.force 41 61 (.force 60 22 (.force 56 52 (.fork 26 11 31))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 19 17 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 41 60 61)))))))]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_8808000020000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_8880000020000004,
     True.intro⟩

public theorem win_20000b_a000000000008004 : Winning 29 0x20000b 0xa000000000008004 :=
  nodePacked 60 4 false
    [(0x4fff7cff7f0f7ff0, .force 20 40 (.fork 22 23 41))]
    [20, 22, 23, 31, 40, 41, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200021_20044000010400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200021_21044000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200021_20044100000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200021_20044400000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200021_20044080000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004200021_20044000008400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200021_200e0000000400,
     True.intro⟩

public theorem win_20000b_a000000000800004 : Winning 29 0x20000b 0xa000000000800004 :=
  nodePacked 5 4 false
    [(0x3b90, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x4440, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 50 51 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))))))),
    (0x8000, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 50 51 (.force 60 22 (.force 56 52 (.fork 26 11 31))))))))))),
    (0xfffffffff5f0000, .force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_b000000000800004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_e000000000800004,
     True.intro⟩

public theorem win_20000b_c000000000800004 : Winning 29 0x20000b 0xc000000000800004 :=
  nodePacked 5 4 false
    [(0x100000000000dcd0, .force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0xffffbffff1f0100, .force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))),
    (0x2200, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))]
    [22, 42, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_c000000000c00004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_c000040000800004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_e000000000800004,
     True.intro⟩

public theorem win_20000d_4110002 : Winning 29 0x20000d 0x4110002 :=
  nodePacked 25 4 false
    [(0x40000000910, .force 17 29 (.force 51 34 (.force 38 12 (.force 35 19 (.force 41 44 (.force 60 22 (.fork 57 9 54))))))),
    (0x2667e9efe886e6e0, .force 42 63 (.force 22 62 (.force 60 41 (.force 8 59 (.force 12 4 (.fork 28 19 44)))))),
    (0x1000, .force 17 29 (.force 51 34 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))),
    (0xd990121000480000, .force 17 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15))))))),
    (0x8000000000000, .force 17 29 (.force 42 63 (.force 22 62 (.force 28 19 (.force 60 41 (.force 12 44 (.fork 8 4 59)))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601101_4070010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601101_40b0010,
     True.intro⟩

public theorem win_20000d_4410002 : Winning 29 0x20000d 0x4410002 :=
  nodePacked 51 4 false
    [(0xfff0ff90bb903ff0, .force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))),
    (0x7002b0008c000, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x4400020000, .force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800d_4000400052,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800d_40004000400012,
     True.intro⟩

public theorem win_20000d_40004010002 : Winning 29 0x20000d 0x40004010002 :=
  nodePacked 10 4 false
    [(0xfffbfbbffbde2010, .force 6 14 (.force 9 12 (.force 15 5 (.fork 11 7 8)))),
    (0x8080, .force 6 14 (.force 12 9 (.force 4 8 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))),
    (0xb00, .force 6 14 (.force 5 15 (.force 37 53 (.force 7 4 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x4004000000000, .force 15 5 (.force 11 7 (.force 9 8 (.fork 6 12 14))))]
    [5, 6, 12, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040d_40004010022,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040d_40004010042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040d_40004011002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040d_40004014002,
     True.intro⟩

public theorem win_20000d_1000000004010002 : Winning 29 0x20000d 0x1000000004010002 :=
  nodePacked 51 4 false
    [(0xeff0ffb0fbd0bff0, .force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48)))),
    (0x7000b000c4000, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x4400020000, .force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 27 31 (.fork 39 7 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000d_4000000004010002 : Winning 29 0x20000d 0x4000000004010002 :=
  nodePacked 51 4 false
    [(0xbbb0ffb0fbd0bff0, .force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48)))),
    (0x447000b000c4000, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x4400020000, .force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000d_8000000004010002 : Winning 29 0x20000d 0x8000000004010002 :=
  nodePacked 12 4 false
    [(0xcee0, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))))),
    (0x100, .force 6 9 (.force 10 14 (.force 5 15 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))),
    (0x7ffffffffbde2000, .force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20100d_8000000004010012,
     True.intro⟩

public theorem win_200013_700020000 : Winning 29 0x200013 0x700020000 :=
  nodePacked 35 2 false
    [(0xdf7fedb0ffddffec, .force 38 55 (.fork 41 44 61)),
    (0x80004000000000, .force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 3 2 22))))),
    (0x2000120000000000, .force 38 55 (.force 3 2 (.force 12 8 (.fork 51 19 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_b00020000 : Winning 29 0x200013 0xb00020000 :=
  nodePacked 34 2 false
    [(0x7f7fbbb0ffddffec, .force 38 55 (.fork 42 46 63)),
    (0x80404000000000, .force 3 2 (.force 41 61 (.force 60 22 (.force 42 63 (.fork 40 20 43))))),
    (0x8000040000000000, .force 3 2 (.force 38 55 (.force 41 61 (.force 12 8 (.force 9 6 (.fork 25 51 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_d00020000 : Winning 29 0x200013 0xd00020000 :=
  nodePacked 33 2 false
    [(0x80040d000054000c, .force 8 12 (.force 41 61 (.force 37 45 (.force 5 53 (.force 10 15 (.fork 9 11 13)))))),
    (0x4ffbf0f0ff89ffe0, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x3000020000000000, .force 3 2 (.force 38 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_2000c00080 : Winning 29 0x200013 0x2000c00080 :=
  nodePacked 52 2 false
    [(0xc000040000000004, .force 20 36 (.force 12 8 (.force 60 40 (.force 56 48 (.force 44 28 (.force 41 61 (.fork 38 35 55))))))),
    (0x30000b1000100008, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0xf6ff04fff0fff60, .force 41 61 (.force 42 63 (.force 40 43 (.force 3 2 (.fork 20 36 60))))),
    (0x8000000000, .force 55 38 (.force 36 20 (.force 12 8 (.force 48 24 (.force 56 60 (.force 63 42 (.fork 53 54 58)))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_210091_b0002000400000,
     True.intro⟩

public theorem win_200013_2002022000000 : Winning 29 0x200013 0x2002022000000 :=
  nodePacked 13 2 false
    [(0x4c, .force 12 8 (.force 15 14 (.fork 5 9 10))),
    (0x1320, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xfffdffdfdddfcc80, .force 9 5 (.force 3 2 (.fork 12 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b080 : Winning 29 0x200019 0xb080 :=
  nodePacked 14 1 false
    [(0x1010030000500006, .force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 42 46 63)))))))),
    (0xfefd0dfdf8f0f60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xe0002c2020000000, .force 2 1 (.force 6 10 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b200 : Winning 29 0x200019 0xb200 :=
  nodePacked 14 1 false
    [(0x4000040000000004, .force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))),
    (0xffff0ffff0f0de0, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x30000b0000d00000, .force 38 55 (.force 26 50 (.force 42 63 (.force 10 58 (.fork 2 1 6))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 38 55 (.force 26 50 (.force 56 11 (.force 60 22 (.force 20 40 (.fork 52 36 48))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201803_80d8,
     True.intro⟩

public theorem win_200019_d080 : Winning 29 0x200019 0xd080 :=
  nodePacked 13 1 false
    [(0x2000000000000446, .force 55 38 (.force 63 42 (.force 23 43 (.force 22 20 (.force 51 59 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))))),
    (0x4ffff0ffff0f0b20, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90000d0000d00000, .force 1 2 (.force 5 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 5 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 34 51 (.force 38 55 (.fork 42 46 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_d200 : Winning 29 0x200019 0xd200 :=
  nodePacked 13 1 false
    [(0x3000300050000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 55 38 (.force 7 39 (.force 37 52 (.fork 5 6 53))))))),
    (0x4fffc0ffaf0f0de0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x80000d0000d00000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 49 33 (.fork 25 29 37)))))))),
    (0x20000000000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 7 5 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_801042 : Winning 29 0x200019 0x801042 :=
  nodePacked 51 2 false
    [(0x7777fbbfff5fefa4, .force 63 42 (.fork 55 38 59)),
    (0x880044000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 28 20 22))))))),
    (0x8000000000000000, .force 17 34 (.force 35 19 (.force 38 55 (.force 41 44 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_801044 : Winning 29 0x200019 0x801044 :=
  nodePacked 48 1 false
    [(0x7fde3bde5b5e2b82, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0x208020a4008020, .force 32 16 (.force 33 18 (.force 34 35 (.force 38 55 (.fork 42 46 63))))),
    (0x400100010000, .force 33 18 (.force 63 42 (.force 53 58 (.force 37 5 (.force 41 45 (.force 61 1 (.fork 60 22 62))))))),
    (0x8000040000000000, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 41 60 (.force 11 56 (.fork 15 7 37)))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_211009_1000400840004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_211009_5000000840004,
     True.intro⟩

public theorem win_200019_801202 : Winning 29 0x200019 0x801202 :=
  nodePacked 5 2 false
    [(0xffffffffff5f6104, .force 7 6 (.fork 15 10 11)),
    (0xc0, .force 63 42 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x8c00, .force 7 6 (.force 37 53 (.force 38 55 (.force 52 22 (.fork 36 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2400082 : Winning 29 0x200019 0x2400082 :=
  nodePacked 37 2 false
    [(0x7bde7bdee9967b44, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x21000004008420, .force 38 55 (.force 39 36 (.force 42 63 (.force 34 46 (.force 51 17 (.force 47 32 (.fork 35 19 43))))))),
    (0x8400800100010000, .force 5 53 (.force 38 55 (.force 15 10 (.force 12 8 (.force 14 13 (.fork 26 48 50)))))),
    (0x40000000000, .force 5 53 (.force 38 55 (.force 39 36 (.force 15 10 (.force 26 48 (.force 14 50 (.fork 12 8 13)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601021_1000000140048,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601021_1000200100048,
     True.intro⟩

public theorem win_200019_2400102 : Winning 29 0x200019 0x2400102 :=
  nodePacked 15 2 false
    [(0xf7fffbffed977004, .force 5 10 (.fork 7 6 11)),
    (0xee0, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 19 35 (.force 39 27 (.force 37 36 (.force 32 47 (.fork 48 16 26))))))))),
    (0x800000000000000, .force 42 63 (.force 5 10 (.fork 7 6 11)))]
    [19, 28, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_2480102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_12400102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_40002400102,
     True.intro⟩

public theorem win_200019_2401002 : Winning 29 0x200019 0x2401002 :=
  nodePacked 19 2 false
    [(0x7737e9b7fd97efa4, .force 51 35 (.force 55 38 (.fork 63 42 59))),
    (0x8840160000000040, .force 51 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 38 55 (.force 50 14 (.fork 48 32 49))))))),
    (0x80004000000000, .force 51 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.fork 48 32 37)))))))),
    (0x8000000000000, .force 38 55 (.force 63 42 (.force 23 43 (.force 31 27 (.force 15 47 (.force 5 10 (.fork 7 6 11)))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210089_1002000400802,
     True.intro⟩

public theorem win_200019_2480002 : Winning 29 0x200019 0x2480002 :=
  nodePacked 28 2 false
    [(0xe7eeeaeeec80eee4, .force 12 8 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x1011100101170000, .force 55 38 (.force 63 42 (.force 23 43 (.force 7 39 (.force 6 5 (.fork 12 8 9)))))),
    (0x800011000000000, .force 12 8 (.force 42 63 (.force 6 9 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 58 (.fork 38 50 55))))))))]
    [8, 12, 42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281003_12400014,
     moveForcesPacked 38 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200608021_1002000140408),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281003_40012400010,
     True.intro⟩

public theorem win_200019_12400002 : Winning 29 0x200019 0x12400002 :=
  nodePacked 19 2 false
    [(0x88004800000004, .force 42 63 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x3777fbb7ed97fee0, .force 51 35 (.force 63 42 (.fork 55 38 59))),
    (0xc800040000000100, .force 51 35 (.force 17 34 (.force 16 18 (.force 38 55 (.force 26 31 (.force 50 14 (.fork 48 32 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_20004000a0 : Winning 29 0x200019 0x20004000a0 :=
  nodePacked 52 1 false
    [(0x70000b1000100006, .force 38 55 (.force 42 63 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0xfeff0cfff8fff40, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 20 36 60))))),
    (0x8000040000000000, .force 2 1 (.force 20 36 (.force 8 12 (.force 60 40 (.force 48 56 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2000801002 : Winning 29 0x200019 0x2000801002 :=
  nodePacked 51 2 false
    [(0x7777fb0fff5fefe4, .force 55 38 (.fork 63 42 59)),
    (0x88004d000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 28 20 22))))))),
    (0x8000000000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 38 55 (.force 26 31 (.force 50 14 (.fork 48 32 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2002802000 : Winning 29 0x200019 0x2002802000 :=
  nodePacked 49 1 false
    [(0x2000220000400006, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 48 50 (.force 32 16 (.fork 33 18 35))))))),
    (0xffdd0dfdd0fdfe0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0020100000, .force 1 2 (.force 17 33 (.force 51 34 (.force 35 19 (.force 38 55 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2100001002 : Winning 29 0x200019 0x2100001002 :=
  nodePacked 22 2 false
    [(0x7fff73deff0fefe4, .force 23 20 (.fork 63 42 43)),
    (0x800000900000, .force 42 63 (.force 60 41 (.force 38 55 (.force 54 6 (.force 51 57 (.fork 34 17 46)))))),
    (0x8000080000000000, .force 20 23 (.fork 60 40 41))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_42100001002,
     True.intro⟩

public theorem win_200019_2800400080 : Winning 29 0x200019 0x2800400080 :=
  nodePacked 52 1 false
    [(0x70008b1000100006, .force 38 55 (.force 42 63 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0xfef7047ff8fff60, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 20 36 60))))),
    (0x8000008000000000, .force 1 2 (.force 36 20 (.force 41 61 (.force 12 8 (.force 9 6 (.force 25 57 (.fork 38 51 55))))))),
    (0x40000000000, .force 20 36 (.force 38 55 (.force 12 8 (.force 9 6 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2800401000 : Winning 29 0x200019 0x2800401000 :=
  nodePacked 7 1 false
    [(0xffffffd7ff9f6306, .force 15 11 (.fork 5 6 10)),
    (0x8c60, .force 63 42 (.force 23 43 (.fork 55 38 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2804008000 : Winning 29 0x200019 0x2804008000 :=
  nodePacked 48 1 false
    [(0xeeeeeec6f08e6e66, .force 32 16 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0x111011110b511180, .force 2 1 (.force 18 33 (.force 34 50 (.force 38 55 (.fork 42 46 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_4004804000 : Winning 29 0x200019 0x4004804000 :=
  nodePacked 50 1 false
    [(0x400006, .force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 51 49 (.force 34 17 (.fork 33 18 35)))))))))),
    (0xffbf0bffb0fbba0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x70000b0000100440, .force 2 1 (.force 34 18 (.force 17 51 (.force 25 29 (.force 42 63 (.fork 8 12 59)))))),
    (0x8000040000000000, .force 1 2 (.force 41 61 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 49 17 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_6000001002 : Winning 29 0x200019 0x6000001002 :=
  nodePacked 15 2 false
    [(0xfff7ff0ffddf6304, .force 5 10 (.fork 7 6 11)),
    (0x460, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x880, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))))]
    [25, 36, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_6002001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_7000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_e000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_8006000001002,
     True.intro⟩

public theorem win_200019_7001000000 : Winning 29 0x200019 0x7001000000 :=
  nodePacked 39 1 false
    [(0x400006, .force 63 42 (.force 23 43 (.force 7 55 (.force 6 5 (.fork 12 8 9))))),
    (0xffef10fee0eefe0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0010e0010910000, .force 12 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_400400000d000,
     True.intro⟩

public theorem win_200019_e001000000 : Winning 29 0x200019 0xe001000000 :=
  nodePacked 36 1 false
    [(0x7fef330afe0fff66, .force 20 52 (.force 63 42 (.fork 23 22 43))),
    (0x80, .force 63 42 (.force 23 43 (.fork 20 22 52))),
    (0x8010cc0500d00000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_12000001002 : Winning 29 0x200019 0x12000001002 :=
  nodePacked 15 2 false
    [(0xfffffedfffdf6304, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 63 42 (.force 47 31 (.force 55 38 (.force 51 59 (.force 35 19 (.fork 39 27 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_22000001002 : Winning 29 0x200019 0x22000001002 :=
  nodePacked 15 2 false
    [(0xffffddddffdf6304, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 63 42 (.force 47 31 (.force 55 38 (.force 51 59 (.force 35 19 (.fork 39 27 43))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_22200001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_222000001002,
     True.intro⟩

public theorem win_200019_22200020000 : Winning 29 0x200019 0x22200020000 :=
  nodePacked 45 1 false
    [(0x4024, .force 38 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0x640, .force 12 8 (.force 63 42 (.force 29 46 (.force 61 13 (.force 60 62 (.force 28 44 (.fork 30 15 31))))))),
    (0x213000006408880, .force 1 2 (.force 12 8 (.force 9 6 (.force 13 5 (.force 29 61 (.fork 63 42 46)))))),
    (0x100, .force 55 38 (.force 1 2 (.force 63 42 (.force 43 23 (.force 59 51 (.force 11 27 (.force 15 7 (.force 5 10 (.force 13 9 (.force 61 29 (.fork 60 30 62))))))))))),
    (0xfdecddddf99d2000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [1, 12] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_104400048_10000000d0001,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_104400048_1004000090001,
     True.intro⟩

public theorem win_200019_40002400002 : Winning 29 0x200019 0x40002400002 :=
  nodePacked 15 2 false
    [(0x20, .force 7 11 (.force 55 38 (.force 23 39 (.force 63 43 (.force 12 8 (.force 59 51 (.force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))))))),
    (0x8c0, .force 38 55 (.force 5 10 (.force 37 53 (.force 26 48 (.force 14 50 (.fork 12 8 13)))))),
    (0xb7fffbffed977200, .force 7 11 (.fork 5 6 10)),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x800000000000000, .force 8 12 (.force 7 11 (.fork 5 6 10)))]
    [2, 8, 19, 28, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_40002400006,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_40002400102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_40002480002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_40012400002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_4000040002400002,
     True.intro⟩

public theorem win_200019_42000001002 : Winning 29 0x200019 0x42000001002 :=
  nodePacked 22 2 false
    [(0xefff78deff0fefe4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 38 55 (.force 54 6 (.force 60 41 (.force 51 57 (.force 17 34 (.force 19 35 (.fork 25 28 29))))))),
    (0x30000000000, .force 38 55 (.force 6 54 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 16 31 (.force 18 30 (.fork 48 32 33))))))))),
    (0x1000000000000000, .force 23 20 (.force 55 38 (.force 39 7 (.force 63 43 (.force 51 59 (.force 19 35 (.fork 27 15 31)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_42100001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_842000001002,
     True.intro⟩

public theorem win_200019_42100004000 : Winning 29 0x200019 0x42100004000 :=
  nodePacked 47 1 false
    [(0x2000020000000446, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 31 15 (.force 26 16 (.force 27 24 (.fork 23 19 43))))))))),
    (0x4537799efddfa8a0, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.fork 1 2 61)))))),
    (0x88004002001100, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 15 31 (.force 7 11 (.fork 5 6 10)))))))),
    (0x9a40000000000200, .force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_42100040000 : Winning 29 0x200019 0x42100040000 :=
  nodePacked 47 1 false
    [(0x86, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x80000000200f760, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.fork 43 35 63))))))),
    (0xf7ff7bdefddb0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_42100800000 : Winning 29 0x200019 0x42100800000 :=
  nodePacked 47 1 false
    [(0x6, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x80000000000e660, .force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 8 25)))))),
    (0x80, .force 1 2 (.force 41 61 (.force 22 60 (.force 12 8 (.force 6 9 (.fork 38 54 55)))))),
    (0x2001100, .force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 39 43 (.force 51 19 (.force 15 27 (.force 31 63 (.force 11 7 (.fork 26 16 56)))))))))),
    (0xf7ff7bdefd5f0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_42101000000 : Winning 29 0x200019 0x42101000000 :=
  nodePacked 47 1 false
    [(0x86, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x90001000200f760, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.fork 43 35 63))))))),
    (0xf6ff7adefcdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_42180000000 : Winning 29 0x200019 0x42180000000 :=
  nodePacked 47 1 false
    [(0x86, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x80000000200f760, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.fork 43 35 63))))))),
    (0xf7ff7bde7ddf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_44020000002 : Winning 29 0x200019 0x44020000002 :=
  nodePacked 48 2 false
    [(0xe6eeaaaadcceeee4, .force 32 16 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0x800000002001100, .force 16 32 (.force 18 33 (.force 26 31 (.force 37 15 (.force 5 53 (.force 7 6 (.fork 22 30 52))))))),
    (0x1110111101110000, .force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 15 10 26)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_211009_20040004000402,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_211009_420040004000002,
     True.intro⟩

public theorem win_200019_44020000004 : Winning 29 0x200019 0x44020000004 :=
  nodePacked 22 1 false
    [(0xefffb8bbdf0fffe2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))),
    (0x1000030000000000, .force 12 8 (.force 6 9 (.force 20 23 (.force 52 36 (.fork 7 5 37)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_44420000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_444020000004,
     True.intro⟩

public theorem win_200019_44420000000 : Winning 29 0x200019 0x44420000000 :=
  nodePacked 46 1 false
    [(0xcee0, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 36 52 (.force 12 8 (.force 48 24 (.force 16 32 (.force 26 31 (.fork 18 30 33)))))))))),
    (0x800000000001100, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 37 7 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))))))),
    (0xf7ffbbbbdddf2000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15))))),
    (0x2000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 37 7 (.force 45 33 (.force 44 47 (.force 5 53 (.force 9 13 (.fork 12 6 8)))))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_104408400_1800040010001,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_104408400_1800000050001,
     True.intro⟩

public theorem win_200019_80000801002 : Winning 29 0x200019 0x80000801002 :=
  nodePacked 15 2 false
    [(0xfffff7ffff5f6304, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 55 38 (.force 63 42 (.force 31 47 (.force 26 16 (.force 51 59 (.force 27 39 (.force 35 19 (.force 25 24 (.fork 17 29 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_82000001002 : Winning 29 0x200019 0x82000001002 :=
  nodePacked 22 2 false
    [(0xeffff4dfff0fefe4, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 38 55 (.force 42 63 (.force 46 34 (.force 54 6 (.force 62 2 (.force 14 30 (.fork 50 26 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_82000001004 : Winning 29 0x200019 0x82000001004 :=
  nodePacked 15 1 false
    [(0xfffff7dfffdf2302, .force 5 10 (.fork 7 6 11)),
    (0x4460, .force 63 42 (.force 7 11 (.force 55 38 (.force 39 23 (.fork 51 27 59))))),
    (0x880, .force 10 5 (.force 38 55 (.force 42 63 (.force 26 58 (.force 16 31 (.force 50 14 (.force 48 32 (.force 51 49 (.fork 34 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_102000400080 : Winning 29 0x200019 0x102000400080 :=
  nodePacked 52 1 false
    [(0x70000b1000100006, .force 38 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0xfefe0cfff8fff60, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 20 36 60))))),
    (0x8000040000000000, .force 2 1 (.force 36 20 (.force 12 8 (.force 48 24 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_102004008000 : Winning 29 0x200019 0x102004008000 :=
  nodePacked 48 1 false
    [(0x7000830080d00006, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0xffe68df7b0f7fe0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_222000020000 : Winning 29 0x200019 0x222000020000 :=
  nodePacked 33 1 false
    [(0x20000000200e7e6, .force 38 55 (.force 42 63 (.force 34 46 (.force 32 35 (.fork 48 16 18))))),
    (0xfdffddddfddd0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x1000, .force 2 1 (.force 18 48 (.force 34 50 (.force 38 55 (.fork 42 46 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_402040004000 : Winning 29 0x200019 0x402040004000 :=
  nodePacked 62 1 false
    [(0x8000040000000006, .force 38 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x3fffbbdfbf9fbfe0, .force 2 1 (.fork 42 22 63)),
    (0x400000, .force 1 2 (.force 61 41 (.fork 63 42 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_444020000000 : Winning 29 0x200019 0x444020000000 :=
  nodePacked 34 1 false
    [(0x2, .force 12 8 (.force 51 17 (.force 35 19 (.force 33 32 (.force 18 48 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 14 50))))))))),
    (0x4, .force 51 17 (.force 35 19 (.force 32 33 (.force 16 48 (.force 26 31 (.force 12 8 (.force 6 9 (.force 7 5 (.force 11 15 (.force 41 56 (.force 22 60 (.force 52 37 (.fork 20 23 36))))))))))))),
    (0x80000000200cfe0, .force 51 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 1 50))))),
    (0xf7ffbbbbdddf2000, .force 12 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210409_421040004000000,
     True.intro⟩

public theorem win_200019_802000001002 : Winning 29 0x200019 0x802000001002 :=
  nodePacked 22 2 false
    [(0x7fff73deff0fefe4, .force 23 20 (.fork 63 42 43)),
    (0x100900000, .force 42 63 (.force 38 55 (.force 54 6 (.force 60 41 (.force 51 57 (.fork 34 17 46)))))),
    (0x8000080000000000, .force 20 23 (.fork 60 40 41))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600019_842000001002,
     True.intro⟩

public theorem win_200019_842000004000 : Winning 29 0x200019 0x842000004000 :=
  nodePacked 32 1 false
    [(0xa088e000e0006, .force 12 8 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfff47350ffd0bfe0, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x1000000010000, .force 38 55 (.force 12 8 (.force 1 2 (.force 6 9 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_842000040000 : Winning 29 0x200019 0x842000040000 :=
  nodePacked 32 1 false
    [(0xe666, .force 48 16 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0x800000002001180, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 34 33 (.fork 51 17 19)))))),
    (0xf7ff7bdefddb0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_842000800000 : Winning 29 0x200019 0x842000800000 :=
  nodePacked 32 1 false
    [(0x6, .force 12 8 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0x80000000200f7e0, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xf7ff7bdefd5f0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
