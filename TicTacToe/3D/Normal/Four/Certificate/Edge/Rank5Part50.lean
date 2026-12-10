module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004c00200_20000000011048 : Winning 28 0x2004c00200 0x20000000011048 :=
  nodePacked 25 0 false
    [(0xffdeffcf6026edb7, .force 27 24 (.fork 19 28 31)),
    (0x1001099180000, .force 13 49 (.force 1 5 (.force 41 57 (.force 61 21 (.fork 45 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004c00200_20000080001048 : Winning 28 0x2004c00200 0x20000080001048 :=
  nodePacked 25 0 false
    [(0xffdfffdf6006edb7, .force 20 21 (.force 24 27 (.fork 28 16 19))),
    (0x19090000, .force 13 49 (.force 1 5 (.force 21 20 (.fork 41 57 61)))),
    (0x300000, .force 27 24 (.force 41 57 (.force 11 56 (.force 8 10 (.fork 59 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004c00400_40100108020 : Winning 28 0x2004c00400 0x40100108020 :=
  nodePacked 38 0 false
    [(0xffbbfb9efb2f3b9b, .force 6 54 (.fork 14 2 50)),
    (0x44000000004044, .force 7 52 (.fork 39 36 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005400020_21002002200 : Winning 28 0x2005400020 0x21002002200 :=
  nodePacked 57 0 false
    [(0xfddffdcf680edddf, .force 21 53 (.force 20 23 (.fork 16 28 31))),
    (0x20000080210000, .force 30 18 (.force 15 48 (.force 60 45 (.force 54 51 (.force 7 52 (.fork 6 4 38)))))),
    (0x10900000, .force 21 53 (.force 31 16 (.force 15 48 (.force 63 47 (.fork 0 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005400020_200021002002000 : Winning 28 0x2005400020 0x200021002002000 :=
  nodePacked 9 0 false
    [(0xddddfdcf680edddf, .force 21 53 (.force 16 31 (.fork 20 23 28))),
    (0x2022000090b10000, .force 7 52 (.force 4 6 (.force 15 48 (.force 11 3 (.fork 10 0 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_d2000001 : Winning 28 0x2005600000 0xd2000001 :=
  nodePacked 29 1 false
    [(0x2bde1fcf089f2bde, .force 48 15 (.force 12 36 (.force 63 46 (.fork 53 5 58)))),
    (0x20, .force 7 52 (.force 23 20 (.force 39 55 (.force 36 38 (.fork 48 12 15))))),
    (0xd420e00000004400, .force 20 23 (.force 52 7 (.force 36 4 (.fork 48 12 15)))),
    (0x1001000009000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_e2000001 : Winning 28 0x2005600000 0xe2000001 :=
  nodePacked 28 1 false
    [(0xffffffdf080efffe, .fork 20 16 23),
    (0x910000, .force 52 7 (.force 48 15 (.force 60 56 (.fork 12 36 44))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_100200b000 : Winning 28 0x2005600000 0x100200b000 :=
  nodePacked 14 0 false
    [(0xfff7ff8f680e0fff, .force 20 23 (.fork 16 28 31)),
    (0x8000090910000, .force 38 50 (.force 4 55 (.force 5 53 (.fork 6 7 54))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005604000_500200b000,
     True.intro⟩

public theorem win_2005600000_100200e000 : Winning 28 0x2005600000 0x100200e000 :=
  nodePacked 12 0 false
    [(0xffffffcf680e0fff, .force 20 23 (.fork 16 28 31)),
    (0x90010000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x900000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_100210a000 : Winning 28 0x2005600000 0x100210a000 :=
  nodePacked 12 0 false
    [(0x1000100000001, .force 52 7 (.force 30 18 (.force 31 16 (.force 29 28 (.force 46 63 (.force 14 62 (.force 38 50 (.force 54 6 (.fork 53 5 55))))))))),
    (0x620e7bce788e4e0e, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63))))))),
    (0x8ce0840000000170, .force 52 7 (.force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.force 56 48 (.fork 41 3 11))))))),
    (0x1100000000000080, .force 30 18 (.force 31 16 (.force 29 28 (.force 53 5 (.force 63 46 (.force 58 48 (.fork 42 0 10))))))),
    (0x80010000, .force 5 53 (.force 30 18 (.force 7 52 (.force 4 6 (.force 0 8 (.force 42 63 (.force 47 32 (.force 58 10 (.force 62 2 (.force 14 46 (.fork 38 50 55)))))))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005601000_1000100210a000,
     True.intro⟩

public theorem win_2005600000_100280a000 : Winning 28 0x2005600000 0x100280a000 :=
  nodePacked 12 0 false
    [(0x6e6e6c4e60064777, .force 16 31 (.force 28 20 (.force 52 7 (.force 60 44 (.force 56 48 (.fork 41 3 11)))))),
    (0x10000008, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63))))))),
    (0x1190938008100880, .force 30 18 (.force 31 16 (.force 29 28 (.force 53 5 (.force 63 46 (.force 58 48 (.fork 42 0 10))))))),
    (0x80090000, .force 5 53 (.force 7 52 (.force 4 6 (.force 8 0 (.force 56 40 (.force 41 11 (.force 60 3 (.force 44 28 (.fork 38 35 55))))))))),
    (0x1000100000000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 30 18 (.force 31 16 (.force 29 28 (.fork 63 42 46)))))))),
    (0x8000000000000000, .force 30 18 (.force 31 16 (.force 28 29 (.force 52 7 (.force 60 44 (.force 56 48 (.fork 41 3 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_10d2000000 : Winning 28 0x2005600000 0x10d2000000 :=
  nodePacked 29 0 false
    [(0xff0fff0f080fff0f, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x60004000000070, .force 52 7 (.force 48 15 (.force 60 56 (.force 20 23 (.force 0 40 (.force 32 16 (.fork 42 47 63))))))),
    (0x90000000000080, .force 15 48 (.force 20 23 (.force 5 53 (.force 0 10 (.force 60 40 (.force 3 41 (.force 2 1 (.fork 42 62 63)))))))),
    (0x8000900000, .force 5 53 (.force 15 48 (.force 0 10 (.force 63 42 (.force 12 46 (.force 7 52 (.fork 4 6 8)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_10e2000000 : Winning 28 0x2005600000 0x10e2000000 :=
  nodePacked 28 0 false
    [(0xffffffcf080effff, .fork 20 16 23),
    (0x910000, .force 48 15 (.force 52 7 (.force 60 56 (.force 53 5 (.force 63 58 (.force 62 61 (.fork 42 0 2)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_5002009000 : Winning 28 0x2005600000 0x5002009000 :=
  nodePacked 51 0 false
    [(0xfff7ff8f680e0fff, .force 20 23 (.fork 16 28 31)),
    (0x90910000, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.force 58 48 (.fork 42 0 10))))))]
    [13, 14] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_200c601000_b00c002000000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_200c601000_d00c002000000,
     True.intro⟩

public theorem win_2005600000_5002018000 : Winning 28 0x2005600000 0x5002018000 :=
  nodePacked 0 1 false
    [(0xe00086008000000e, .force 5 53 (.force 7 52 (.force 4 6 (.force 20 23 (.force 40 60 (.fork 8 12 56)))))),
    (0xff7788f780e6ff0, .force 42 63 (.force 2 62 (.force 3 1 (.force 20 23 (.fork 60 40 41))))),
    (0x1000010000900000, .force 42 63 (.force 52 7 (.force 62 2 (.force 58 10 (.force 54 50 (.fork 53 5 55))))))]
    [12, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600001_5002019000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600001_8005002018000,
     True.intro⟩

public theorem win_2005600000_5002041000 : Winning 28 0x2005600000 0x5002041000 :=
  nodePacked 51 0 false
    [(0xfff7ff8f680aefff, .force 20 23 (.fork 16 28 31)),
    (0x90910000, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.fork 48 15 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_5002808000 : Winning 28 0x2005600000 0x5002808000 :=
  nodePacked 12 0 false
    [(0x6e6e6c0660066777, .force 16 31 (.force 28 20 (.force 52 7 (.force 60 44 (.force 56 48 (.fork 41 3 11)))))),
    (0x1000100000008, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 30 18 (.force 31 16 (.force 29 28 (.fork 63 42 46)))))))),
    (0x1190938808100880, .force 30 18 (.force 31 16 (.force 29 28 (.force 53 5 (.force 63 46 (.force 58 48 (.fork 42 0 10))))))),
    (0x90090000, .force 5 53 (.force 7 52 (.force 4 6 (.force 8 0 (.force 56 40 (.force 41 11 (.force 45 33 (.force 61 1 (.force 29 13 (.force 63 46 (.fork 60 3 62))))))))))),
    (0x8000000000000000, .force 30 18 (.force 31 16 (.force 28 29 (.force 52 7 (.force 60 44 (.force 56 48 (.fork 41 3 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_5012008000 : Winning 28 0x2005600000 0x5012008000 :=
  nodePacked 51 0 false
    [(0x8ce0040000000571, .force 52 7 (.force 31 16 (.force 23 20 (.force 19 27 (.force 18 30 (.force 3 35 (.force 48 33 (.fork 60 41 56)))))))),
    (0x7306fb8fe89f7206, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.force 58 48 (.fork 42 0 10)))))),
    (0x1000000000880, .force 31 16 (.force 23 20 (.force 19 27 (.force 3 35 (.force 63 43 (.force 59 55 (.force 0 42 (.force 1 2 (.fork 41 60 61)))))))))]
    [3, 52] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_200c601000_100100c002080000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_200c601000_100c002080080,
     True.intro⟩

public theorem win_2005600000_5042001000 : Winning 28 0x2005600000 0x5042001000 :=
  nodePacked 51 0 false
    [(0xfff7ff8f280eefff, .force 20 23 (.fork 16 28 31)),
    (0x90910000, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.fork 48 15 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_5082008000 : Winning 28 0x2005600000 0x5082008000 :=
  nodePacked 12 0 false
    [(0x101010900000801, .force 5 53 (.force 7 52 (.force 6 4 (.force 20 23 (.force 3 9 (.force 28 16 (.fork 60 41 44))))))),
    (0x6e6e6c0660066776, .force 20 23 (.force 28 16 (.force 52 7 (.force 60 44 (.force 56 48 (.fork 41 3 11)))))),
    (0x20000000008, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 20 23 (.force 28 16 (.fork 60 40 44))))))),
    (0x90008000000080, .force 20 23 (.force 28 16 (.force 60 44 (.force 40 0 (.force 56 8 (.fork 41 3 11)))))),
    (0x8990000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 18 30 (.force 42 63 (.force 47 32 (.force 2 62 (.force 3 1 (.force 33 48 (.force 58 10 (.fork 41 45 60)))))))))))),
    (0x1000100010000000, .force 5 53 (.force 7 52 (.force 6 4 (.force 20 23 (.force 9 3 (.force 1 13 (.force 41 61 (.force 56 11 (.force 40 8 (.force 42 43 (.force 63 0 (.force 2 62 (.fork 10 14 58)))))))))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005601000_805082008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005601000_8000005082008000,
     True.intro⟩

public theorem win_2005600000_20082000201 : Winning 28 0x2005600000 0x20082000201 :=
  nodePacked 57 1 false
    [(0xed4ffc0f780ffd0e, .force 5 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x8000d000800050, .force 48 15 (.force 52 7 (.force 56 60 (.force 58 59 (.fork 53 5 63))))),
    (0x20, .force 23 20 (.force 7 52 (.force 39 55 (.force 36 38 (.fork 48 12 15))))),
    (0x1030010000100080, .force 48 15 (.force 30 18 (.force 36 12 (.force 38 39 (.force 14 50 (.force 62 46 (.force 6 54 (.fork 2 10 42))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_41002010100 : Winning 28 0x2005600000 0x41002010100 :=
  nodePacked 59 0 false
    [(0xe6eed9cdb89a7e77, .force 18 30 (.force 52 7 (.force 48 15 (.force 3 33 (.fork 60 41 56))))),
    (0x1101220240048008, .force 23 20 (.force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x10000000000080, .force 53 5 (.force 48 15 (.force 63 58 (.force 18 30 (.force 3 33 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_41002100100 : Winning 28 0x2005600000 0x41002100100 :=
  nodePacked 59 0 false
    [(0xe6eef9cdb88b7677, .force 52 7 (.force 48 15 (.force 60 56 (.force 18 30 (.fork 3 33 41))))),
    (0x1100020240040808, .force 48 15 (.force 53 5 (.force 63 58 (.force 55 51 (.fork 52 7 54))))),
    (0x80, .force 53 5 (.force 48 15 (.force 58 63 (.force 56 57 (.force 18 30 (.force 41 11 (.fork 3 33 60))))))),
    (0x1000000008000, .force 31 16 (.force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.force 23 39 (.force 27 19 (.force 43 11 (.fork 63 3 51)))))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_200c600100_800048002800080,
     True.intro⟩

public theorem win_2005600000_41002108000 : Winning 28 0x2005600000 0x41002108000 :=
  nodePacked 4 0 false
    [(0xf7cffbcff88f7e0f, .force 5 53 (.fork 7 6 52)),
    (0xa0, .force 16 31 (.force 18 30 (.force 17 19 (.force 38 55 (.force 6 54 (.force 50 14 (.force 34 2 (.force 0 51 (.force 48 32 (.force 3 33 (.fork 12 8 9))))))))))),
    (0x40, .force 52 7 (.force 53 5 (.fork 55 38 54))),
    (0x10000000000000, .force 5 53 (.force 6 7 (.fork 38 54 55))),
    (0x20000000000000, .force 7 52 (.force 6 5 (.fork 38 54 55)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600010_41002108100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600010_800041002108000,
     True.intro⟩

public theorem win_2005600000_41012000100 : Winning 28 0x2005600000 0x41012000100 :=
  nodePacked 59 0 false
    [(0xf70ffb0fe80ffe0f, .force 23 20 (.force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf000c0009000f0, .force 31 16 (.force 30 18 (.force 15 48 (.force 63 47 (.force 60 45 (.force 61 62 (.fork 41 1 3)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_41082000100 : Winning 28 0x2005600000 0x41082000100 :=
  nodePacked 59 0 false
    [(0xf70ffb0f780ffe0f, .force 23 20 (.force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xe000c000900070, .force 18 30 (.force 52 7 (.force 48 15 (.force 60 56 (.fork 3 33 41))))),
    (0x10000000000080, .force 53 5 (.force 48 15 (.force 63 58 (.force 18 30 (.force 3 33 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_1005002001000 : Winning 28 0x2005600000 0x1005002001000 :=
  nodePacked 51 0 false
    [(0xfff6ff8f680eefff, .force 20 23 (.fork 16 28 31)),
    (0x90110000, .force 53 5 (.force 52 7 (.force 54 55 (.force 60 57 (.force 30 18 (.force 45 15 (.fork 41 3 33))))))),
    (0x800000, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.force 31 16 (.force 47 15 (.fork 42 0 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_1005002010000 : Winning 28 0x2005600000 0x1005002010000 :=
  nodePacked 0 1 false
    [(0xeff6cc8cb8006ff6, .force 20 23 (.force 30 18 (.force 60 40 (.force 45 15 (.fork 41 3 33))))),
    (0x10003303409e8008, .force 53 5 (.force 42 63 (.force 52 7 (.force 58 10 (.force 62 2 (.fork 54 50 55))))))]
    [12, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600001_1005002011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600001_9005002010000,
     True.intro⟩

public theorem win_2005600000_1005002800000 : Winning 28 0x2005600000 0x1005002800000 :=
  nodePacked 12 0 false
    [(0x1, .force 16 31 (.force 28 20 (.force 30 18 (.force 60 44 (.force 45 15 (.fork 41 3 33)))))),
    (0x620efb8ff81f6a0e, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 10 15 (.fork 42 58 63)))))),
    (0x8df00400000005f0, .force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.force 45 15 (.fork 41 3 33)))))),
    (0x8000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 30 18 (.force 31 16 (.force 29 28 (.fork 63 42 46)))))))),
    (0x1000000000000000, .force 30 18 (.force 31 16 (.force 29 28 (.force 63 46 (.force 47 15 (.fork 42 0 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_1005082000000 : Winning 28 0x2005600000 0x1005082000000 :=
  nodePacked 12 0 false
    [(0x1, .force 5 53 (.force 7 52 (.force 6 4 (.force 20 23 (.force 3 9 (.force 11 15 (.fork 41 56 60))))))),
    (0x620e7b8f789f6a0e, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 10 15 (.fork 42 58 63)))))),
    (0xdf00400000005f0, .force 20 23 (.force 28 16 (.force 30 18 (.force 60 44 (.force 45 15 (.fork 41 3 33)))))),
    (0x800000008000, .force 20 23 (.force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 28 16 (.fork 60 40 44))))))),
    (0x8000000000000000, .force 7 52 (.force 20 23 (.force 28 16 (.force 30 18 (.force 60 44 (.force 15 45 (.fork 3 11 41)))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005601000_1001005082000000,
     True.intro⟩

public theorem win_2005600000_1040010010001 : Winning 28 0x2005600000 0x1040010010001 :=
  nodePacked 32 1 false
    [(0xff0efb0eea0e7b4e, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0xd000d000908490, .force 5 53 (.force 18 30 (.force 25 27 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))))),
    (0x20, .force 7 52 (.force 18 30 (.force 23 20 (.force 27 25 (.force 31 19 (.force 39 55 (.force 15 51 (.force 3 11 (.fork 63 43 47))))))))),
    (0x20000000000000, .force 7 52 (.force 18 30 (.force 23 20 (.force 25 27 (.force 13 49 (.force 29 17 (.force 55 39 (.force 4 38 (.force 5 6 (.force 1 9 (.fork 61 41 45)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_1040080010001 : Winning 28 0x2005600000 0x1040080010001 :=
  nodePacked 32 1 false
    [(0x6a0efa1e7a0eff0e, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x11d001c0009000d0, .force 5 53 (.force 25 27 (.force 19 28 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))))),
    (0x400000000000020, .force 7 52 (.force 23 20 (.force 27 25 (.force 30 18 (.force 39 55 (.force 15 51 (.force 3 11 (.fork 60 41 45)))))))),
    (0x8020000000000000, .force 25 27 (.force 17 29 (.force 19 28 (.force 30 18 (.force 49 13 (.force 33 1 (.force 35 34 (.force 3 51 (.fork 41 45 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_1040110010000 : Winning 28 0x2005600000 0x1040110010000 :=
  nodePacked 0 1 false
    [(0xff0efb8eea0eff0e, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0xf00050009000f0, .force 25 27 (.force 17 29 (.force 30 18 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_1040180000001 : Winning 28 0x2005600000 0x1040180000001 :=
  nodePacked 16 1 false
    [(0xfffefbde0090fffe, .force 18 30 (.force 25 27 (.fork 19 17 28))),
    (0x7a0e0000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_1040180010000 : Winning 28 0x2005600000 0x1040180010000 :=
  nodePacked 0 1 false
    [(0x6a0efb1e7a0eff0e, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x95f000c0009000f0, .force 25 27 (.force 19 28 (.force 17 29 (.force 30 18 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 51 34 35))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_1041002100000 : Winning 28 0x2005600000 0x1041002100000 :=
  nodePacked 4 0 false
    [(0x73cefbcff88ffe0f, .force 5 53 (.fork 7 6 52)),
    (0x20, .force 7 52 (.force 30 18 (.force 31 16 (.force 29 28 (.force 38 55 (.force 14 50 (.force 46 62 (.force 12 63 (.force 15 13 (.force 3 11 (.fork 6 9 54))))))))))),
    (0x100000000000c0, .force 30 18 (.force 31 16 (.force 29 28 (.force 38 55 (.force 14 50 (.force 46 62 (.force 12 63 (.force 13 15 (.force 61 45 (.force 1 41 (.fork 5 9 53))))))))))),
    (0x8420000000000000, .force 7 52 (.force 6 5 (.fork 38 54 55)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600010_1041002100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600010_801041002100000,
     True.intro⟩

public theorem win_2005600000_3000002102000 : Winning 28 0x2005600000 0x3000002102000 :=
  nodePacked 15 0 false
    [(0xeee0ddcfb88b5767, .force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45)))),
    (0x1110221040040898, .force 5 53 (.force 0 10 (.force 31 16 (.fork 63 42 47))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005608000_7000002102000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005608000_b000002102000,
     True.intro⟩

public theorem win_2005600000_3001002100000 : Winning 28 0x2005600000 0x3001002100000 :=
  nodePacked 38 0 false
    [(0xff00ff8ff88fff0f, .force 52 7 (.force 54 6 (.fork 53 5 55))),
    (0xa0000000000030, .force 52 7 (.force 50 14 (.force 18 30 (.force 2 34 (.force 62 42 (.fork 54 6 58)))))),
    (0x40, .force 52 7 (.force 50 14 (.force 18 30 (.force 2 34 (.force 62 42 (.force 54 58 (.fork 53 5 55))))))),
    (0x50000000000080, .force 4 55 (.force 53 5 (.force 16 31 (.force 50 14 (.force 18 30 (.force 34 2 (.force 17 19 (.force 0 51 (.fork 42 46 63))))))))),
    (0x8000000000000, .force 50 14 (.force 52 7 (.force 53 5 (.fork 55 4 54))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2206600000_111020000060000,
     True.intro⟩

public theorem win_2005600000_3001002800000 : Winning 28 0x2005600000 0x3001002800000 :=
  nodePacked 51 0 false
    [(0x8e0040100000561, .force 18 30 (.force 16 31 (.force 19 17 (.force 7 52 (.force 3 35 (.force 11 15 (.fork 41 56 60))))))),
    (0x77047bce781e7206, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.force 31 16 (.force 47 15 (.fork 42 0 32))))))),
    (0x800080000808, .force 53 5 (.force 18 30 (.force 52 7 (.force 55 54 (.force 63 59 (.force 42 0 (.force 2 62 (.force 50 34 (.fork 38 4 14))))))))),
    (0x10000000000090, .force 53 5 (.force 18 30 (.force 16 31 (.force 19 17 (.force 3 35 (.force 41 60 (.force 56 11 (.force 40 8 (.force 42 43 (.force 1 61 (.fork 2 0 62))))))))))),
    (0x8000000000008000, .force 53 5 (.force 52 7 (.force 18 30 (.force 16 31 (.force 28 20 (.force 19 17 (.force 3 35 (.force 60 41 (.fork 54 55 57))))))))),
    (0x10000, .force 53 5 (.force 52 7 (.force 55 54 (.force 30 18 (.force 63 59 (.force 42 0 (.force 32 47 (.force 10 58 (.force 62 2 (.force 46 14 (.fork 38 4 34)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_7000002002000 : Winning 28 0x2005600000 0x7000002002000 :=
  nodePacked 51 0 false
    [(0xfff0ffdf680edfff, .force 20 23 (.fork 16 28 31)),
    (0x90910000, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.force 4 38 (.force 0 42 (.force 8 12 (.force 56 40 (.force 41 11 (.force 1 61 (.fork 3 2 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_7001002000000 : Winning 28 0x2005600000 0x7001002000000 :=
  nodePacked 51 0 false
    [(0xfff0ffcf680effff, .force 20 23 (.fork 16 28 31)),
    (0x90010000, .force 23 20 (.force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x900000, .force 53 5 (.force 52 7 (.force 55 54 (.force 63 59 (.force 31 16 (.force 47 15 (.fork 42 0 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_8005002008000 : Winning 28 0x2005600000 0x8005002008000 :=
  nodePacked 12 0 false
    [(0xfff7ff0f600e6fff, .force 20 23 (.fork 16 28 31)),
    (0x80010000, .force 5 53 (.force 18 30 (.force 7 52 (.force 6 4 (.force 20 23 (.force 3 9 (.force 33 48 (.fork 41 45 60)))))))),
    (0x10900000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005601000_800500a008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005601000_800d002008000,
     True.intro⟩

public theorem win_2005600000_8005002040000 : Winning 28 0x2005600000 0x8005002040000 :=
  nodePacked 12 0 false
    [(0xfff7ff8f680aefff, .force 16 31 (.fork 20 23 28)),
    (0x90910000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.fork 15 10 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_8005042000000 : Winning 28 0x2005600000 0x8005042000000 :=
  nodePacked 12 0 false
    [(0xfff7ff8f280eefff, .force 20 23 (.fork 16 28 31)),
    (0x90910000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.fork 15 10 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_9005002000000 : Winning 28 0x2005600000 0x9005002000000 :=
  nodePacked 12 0 false
    [(0xfff0ff8f680eefff, .force 16 31 (.fork 20 23 28)),
    (0x90910000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 10 15 (.fork 42 58 63))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005601000_b005002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005601000_d005002000000,
     True.intro⟩

public theorem win_2005600000_b000002002000 : Winning 28 0x2005600000 0xb000002002000 :=
  nodePacked 50 0 false
    [(0xfff0ff9f680ecfff, .force 20 23 (.fork 16 28 31)),
    (0x90910000, .force 53 5 (.force 52 7 (.force 38 14 (.fork 55 4 54))))]
    [12, 38] (by decide +kernel)
    ⟨moveForcesPacked 38 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_5006604000_700200000b000),
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_200c604000_200400200b000,
     True.intro⟩

public theorem win_2005600000_b001002000000 : Winning 28 0x2005600000 0xb001002000000 :=
  nodePacked 50 0 false
    [(0xfff0ff8f680eefff, .force 20 23 (.fork 16 28 31)),
    (0x90911000, .force 38 14 (.force 53 5 (.force 52 7 (.fork 55 4 54))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_200c604000_c00200b000,
     True.intro⟩

public theorem win_2005600000_10041002100000 : Winning 28 0x2005600000 0x10041002100000 :=
  nodePacked 4 0 false
    [(0xf70ffb8ff88ffe0f, .force 5 53 (.force 6 7 (.fork 38 54 55))),
    (0xe00040000000e0, .force 15 48 (.force 30 18 (.force 31 16 (.force 60 45 (.force 63 47 (.force 61 62 (.fork 41 1 3)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600010_10041002100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600010_810041002100000,
     True.intro⟩

public theorem win_2005600000_200000082000201 : Winning 28 0x2005600000 0x200000082000201 :=
  nodePacked 41 1 false
    [(0xedfedddd389b7df6, .force 45 33 (.force 30 18 (.fork 60 3 15))),
    (0x1001200240048008, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_200020082000001 : Winning 28 0x2005600000 0x200020082000001 :=
  nodePacked 9 1 false
    [(0x7dfe7dcd389b6996, .force 48 15 (.force 12 36 (.force 3 6 (.fork 18 30 33)))),
    (0x8001801240049408, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x60, .force 7 52 (.force 23 20 (.force 39 55 (.force 36 38 (.fork 48 12 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_800041002010000 : Winning 28 0x2005600000 0x800041002010000 :=
  nodePacked 8 0 false
    [(0xf70ffb0ff80efe0f, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0xf000c0009000f0, .force 18 30 (.force 48 15 (.force 3 33 (.force 56 40 (.fork 41 11 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_800041002100000 : Winning 28 0x2005600000 0x800041002100000 :=
  nodePacked 8 0 false
    [(0xe6eefacff88f7677, .force 52 7 (.force 48 15 (.fork 56 40 60))),
    (0x1100010000000808, .force 15 48 (.force 5 53 (.force 0 10 (.force 4 12 (.fork 7 6 52))))),
    (0x1000000008080, .force 16 31 (.force 18 30 (.force 17 19 (.force 56 40 (.force 41 11 (.force 1 61 (.fork 33 45 49)))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600100_810041002100000,
     True.intro⟩

public theorem win_2005600000_800041012000000 : Winning 28 0x2005600000 0x800041012000000 :=
  nodePacked 8 0 false
    [(0xf70ffb0fe80ffe0f, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0xf000c0009000f0, .force 15 48 (.force 30 18 (.force 56 40 (.force 41 11 (.fork 45 33 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005600000_800041082000000 : Winning 28 0x2005600000 0x800041082000000 :=
  nodePacked 8 0 false
    [(0xf70ffb0f780ffe0f, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0xf000c0009000f0, .force 18 30 (.force 48 15 (.force 3 33 (.force 56 40 (.fork 41 11 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_70000002004 : Winning 28 0x2006400002 0x70000002004 :=
  nodePacked 43 0 false
    [(0xf6eef0dff0bf5671, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 19 28 (.force 18 30 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x9000000, .force 48 15 (.force 18 30 (.force 33 3 (.force 17 49 (.fork 19 16 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_71000002000 : Winning 28 0x2006400002 0x71000002000 :=
  nodePacked 43 0 false
    [(0xf6eee0cef0af4665, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000109998, .force 19 28 (.force 18 30 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x9000000, .force 48 15 (.force 18 30 (.force 33 3 (.force 17 49 (.fork 19 16 28)))))]
    [32, 44] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_700020082000000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_e00020082000000,
     True.intro⟩

public theorem win_2006400002_78000002000 : Winning 28 0x2006400002 0x78000002000 :=
  nodePacked 43 0 false
    [(0xf6eef05ff0bf5675, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 19 28 (.force 18 30 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x9000000, .force 7 52 (.force 15 48 (.force 3 11 (.force 23 63 (.force 21 20 (.force 0 2 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_e0000002004 : Winning 28 0x2006400002 0xe0000002004 :=
  nodePacked 40 0 false
    [(0xe6eef0dff0bf5679, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x9000000, .force 18 30 (.force 48 15 (.force 33 3 (.force 17 49 (.fork 19 16 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_e1000002000 : Winning 28 0x2006400002 0xe1000002000 :=
  nodePacked 40 0 false
    [(0xe6eef0cff0bf567d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x9000000, .force 18 30 (.force 48 15 (.force 33 3 (.force 17 49 (.fork 19 16 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_e8000002000 : Winning 28 0x2006400002 0xe8000002000 :=
  nodePacked 40 0 false
    [(0xe6667057f03f567d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1999000000808980, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.fork 24 20 27))))),
    (0x9000000, .force 7 52 (.force 30 18 (.force 15 48 (.force 60 45 (.force 0 20 (.fork 3 2 11))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_744000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_e44000000080,
     True.intro⟩

public theorem win_2006400002_2060000018000 : Winning 28 0x2006400002 0x2060000018000 :=
  nodePacked 12 0 false
    [(0x4004100000001, .force 24 27 (.force 28 19 (.force 48 36 (.force 52 7 (.fork 60 44 56))))),
    (0xfff0f00ef0be6ffc, .force 24 27 (.force 36 48 (.fork 38 39 51))),
    (0x1001001000000, .force 7 52 (.force 28 19 (.force 18 30 (.force 38 51 (.force 50 14 (.force 2 34 (.force 6 54 (.fork 3 0 9)))))))),
    (0x8008008000000, .force 28 19 (.force 18 30 (.force 52 7 (.force 60 44 (.force 48 56 (.force 3 33 (.force 0 2 (.force 4 8 (.fork 20 36 40)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400018_10044400018000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006400018_10444000018000,
     True.intro⟩

public theorem win_2006400002_2060000088000 : Winning 28 0x2006400002 0x2060000088000 :=
  nodePacked 38 0 false
    [(0x8000200401, .force 7 52 (.force 6 54 (.force 5 4 (.force 9 13 (.fork 12 3 51))))),
    (0xff0df00ff9177b0c, .force 7 52 (.force 6 54 (.force 4 5 (.force 39 36 (.fork 55 21 23))))),
    (0xb0001000800090, .force 6 54 (.force 12 51 (.force 3 9 (.force 2 0 (.fork 14 10 50))))),
    (0x20, .force 36 39 (.force 54 6 (.force 52 7 (.force 4 20 (.fork 55 21 53))))),
    (0x40000000000040, .force 18 30 (.force 50 14 (.force 2 34 (.force 3 0 (.force 48 33 (.force 36 39 (.fork 24 12 27)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6006200004_10e0000004010,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6006200004_1070000004010,
     True.intro⟩

public theorem win_2006400002_2060008008000 : Winning 28 0x2006400002 0x2060008008000 :=
  nodePacked 39 0 false
    [(0x5000000471, .force 7 52 (.force 19 28 (.force 18 30 (.force 16 17 (.force 23 55 (.fork 21 20 31)))))),
    (0xff0df00ff11f7b0c, .force 38 36 (.force 6 54 (.force 7 52 (.force 4 5 (.fork 55 21 23))))),
    (0xf0000000a00080, .force 19 28 (.force 18 30 (.force 17 16 (.force 38 36 (.force 51 12 (.force 3 35 (.fork 0 2 34)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5006200004_40e0001001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_5006200004_4070001001000,
     True.intro⟩

public theorem win_2006400002_2060010008000 : Winning 28 0x2006400002 0x2060010008000 :=
  nodePacked 38 0 false
    [(0x421, .force 7 52 (.force 14 50 (.force 27 24 (.force 39 36 (.force 23 55 (.force 31 19 (.fork 21 16 20))))))),
    (0xff0df00fe91f7b0c, .force 7 52 (.force 6 54 (.force 4 5 (.force 39 36 (.fork 55 21 23))))),
    (0xf00000008000d0, .force 18 30 (.force 24 27 (.force 50 14 (.force 2 34 (.force 3 0 (.force 48 33 (.fork 12 36 51))))))),
    (0x9000200000, .force 7 52 (.force 6 54 (.force 4 5 (.force 14 50 (.force 2 10 (.force 0 3 (.fork 12 8 51)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200004_40e0080001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200004_4070080001000,
     True.intro⟩

end TicTacToe.Qubic
