module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_1001000000002 : Winning 30 0x29 0x1001000000002 :=
  nodePacked 21 2 false
    [(0x6a0efccffe0f6054, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xa0000000000080, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))))),
    (0x400000000008f00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1150032000d00000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.fork 37 52 53)))))))))))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001001000002,
     True.intro⟩

public theorem win_29_1001000000004 : Winning 30 0x29 0x1001000000004 :=
  nodePacked 63 1 false
    [(0x77767767767f2312, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x800080000044c0, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))))),
    (0x808800888008800, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x80000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_20024800000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_20120800000000,
     True.intro⟩

public theorem win_29_1001000000040 : Winning 30 0x29 0x1001000000040 :=
  nodePacked 21 1 false
    [(0x1020020000000002, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))))),
    (0x2bdef8effe0fef90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xc400050000d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001001000040,
     True.intro⟩

public theorem win_29_1001000000200 : Winning 30 0x29 0x1001000000200 :=
  nodePacked 21 1 false
    [(0x3000020000400006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0xffef1effe0fedd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x40000c0000900000, .force 1 2 (.force 41 61 (.force 15 10 (.force 37 53 (.force 45 33 (.fork 60 22 30)))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001001000200,
     True.intro⟩

public theorem win_29_1001000000400 : Winning 30 0x29 0x1001000000400 :=
  nodePacked 21 1 false
    [(0x2000000000000002, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))))),
    (0x95100d0004d00010, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x4aeef0effa0febc0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))))]
    [12, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001001000400,
     True.intro⟩

public theorem win_29_1001000001000 : Winning 30 0x29 0x1001000001000 :=
  nodePacked 24 1 false
    []
    [1, 2, 4, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400000081,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400000801,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400000005,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400000401,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400004001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400000003,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400000021,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400000201,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400002001,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_29048_8000400000211),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_29848_8000400000381)),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_280d8_8000400001821)),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400080001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400800001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000408000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000480000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400040001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400400001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000404000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000440000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400200001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000402000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000420000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400010001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000400100001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000401000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000410000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000c00000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8008400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8080400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8800400000001,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_29048_8004400000201),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8040400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8400400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000600000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8002400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8020400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8200400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8000500000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8001400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8010400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8100400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_88000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_808000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_8008000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_c000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_48000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_408000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_4008000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_a000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_28000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_208000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_2008000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_9000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_18000400000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_108000400000001,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_29048_1008000400000201),
     True.intro⟩

public theorem win_29_1001000008000 : Winning 30 0x29 0x1001000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffeffcffbff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000200008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000200008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000204008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1002200008000,
     True.intro⟩

public theorem win_29_1001001000000 : Winning 30 0x29 0x1001001000000 :=
  nodePacked 12 1 false
    [(0xfffeffeffeffec06, .force 6 9 (.fork 4 7 8)),
    (0x1d0, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1002000000800 : Winning 30 0x29 0x1002000000800 :=
  nodePacked 6 1 false
    [(0x4406, .force 4 7 (.fork 12 8 9)),
    (0xfffeffdffbff3390, .force 2 1 (.fork 10 14 15)),
    (0x4000000, .force 15 10 (.force 1 2 (.fork 9 12 13)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_1002000008800,
     True.intro⟩

public theorem win_29_1004000000002 : Winning 30 0x29 0x1004000000002 :=
  nodePacked 63 2 false
    [(0x77767737777f7354, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x880, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.force 23 43 (.force 26 16 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))),
    (0x8400, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 41 45 60))))))))))),
    (0x80000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))))),
    (0x888808888000000, .force 21 42 (.force 37 53 (.force 15 10 (.force 23 43 (.force 22 20 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1004000000004 : Winning 30 0x29 0x1004000000004 :=
  nodePacked 21 1 false
    [(0x6a0efc9fff0f3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x40000000000ccc0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x11f0002000100300, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))))))),
    (0x8000000000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))))),
    (0x30000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1004000000040 : Winning 30 0x29 0x1004000000040 :=
  nodePacked 22 1 false
    [(0x4000000000000006, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x20800b0000800010, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 62 (.force 37 52 (.fork 21 53 63)))))),
    (0xf7ef0bfff1fff80, .force 2 1 (.force 42 62 (.force 63 21 (.force 43 23 (.fork 41 40 60))))),
    (0x200000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.force 47 32 (.force 63 31 (.force 43 23 (.fork 41 40 60))))))))),
    (0x40000000000, .force 60 41 (.force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.fork 20 23 40)))))),
    (0x1000000000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 62 (.force 63 21 (.force 47 31 (.fork 37 32 52))))))),
    (0x8000000000000000, .force 60 41 (.force 15 10 (.force 7 11 (.force 20 40 (.force 37 52 (.fork 21 23 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1004000000200 : Winning 30 0x29 0x1004000000200 :=
  nodePacked 63 1 false
    [(0x7000070000600016, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xf7ef0bfff1ffdc0, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x80080000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 37 53 (.force 45 33 (.force 15 10 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1004000000400 : Winning 30 0x29 0x1004000000400 :=
  nodePacked 21 1 false
    [(0x4046, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))))),
    (0xfbef0bfff8fbb90, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0400d0000500000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1004000001000 : Winning 30 0x29 0x1004000001000 :=
  nodePacked 37 1 false
    [(0xa602200200022006, .force 15 10 (.force 7 11 (.force 22 52 (.force 60 41 (.force 20 40 (.fork 21 23 53)))))),
    (0x59d4dd8dfcddcdd0, .force 1 2 (.force 13 9 (.force 21 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x200, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x200000, .force 15 10 (.force 7 11 (.force 2 1 (.force 22 52 (.force 42 62 (.force 47 32 (.force 63 31 (.force 43 23 (.fork 41 40 60))))))))),
    (0x20020000000000, .force 15 10 (.force 7 11 (.force 2 1 (.force 22 52 (.force 42 62 (.force 47 32 (.fork 63 21 31)))))))]
    [24, 25, 36, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8000400002001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8000004002001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8000000022001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8008000002001000,
     True.intro⟩

public theorem win_29_1004000008000 : Winning 30 0x29 0x1004000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffeff9ffbff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1004000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1004000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1004004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1006000008000,
     True.intro⟩

public theorem win_29_1008000000002 : Winning 30 0x29 0x1008000000002 :=
  nodePacked 60 2 false
    [(0x10105101005bd4, .force 41 22 (.force 15 10 (.force 45 30 (.force 37 33 (.force 21 53 (.force 40 20 (.fork 42 43 63))))))),
    (0x8400, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 28 44 (.force 25 19 (.fork 38 51 55)))))))))),
    (0xefeeec0efeaf2000, .force 20 40 (.force 15 10 (.force 7 11 (.force 4 6 (.force 52 36 (.fork 22 37 41)))))),
    (0x10000100000, .force 41 22 (.force 15 10 (.force 45 30 (.force 11 7 (.force 26 56 (.force 37 33 (.force 21 53 (.force 31 16 (.fork 63 42 47))))))))),
    (0x2000000000, .force 41 22 (.force 40 20 (.force 15 10 (.force 45 30 (.force 7 11 (.force 4 6 (.force 42 43 (.force 21 63 (.force 38 55 (.force 46 34 (.fork 44 35 47))))))))))),
    (0x20000000000, .force 20 40 (.force 15 10 (.force 45 30 (.force 7 11 (.force 4 6 (.force 52 36 (.force 37 22 (.force 21 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 44 46 (.fork 12 8 28)))))))))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_1000800400020,
     True.intro⟩

public theorem win_29_1008000000004 : Winning 30 0x29 0x1008000000004 :=
  nodePacked 21 1 false
    [(0x3bce7057fb0f3312, .force 15 10 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x40000000000ccc0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x8010000000100000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))))))),
    (0x20002000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x40008c0804000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x30000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1008000000040 : Winning 30 0x29 0x1008000000040 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x4eee7077ff0fff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x81108d0800d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x1000020000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1008000000200 : Winning 30 0x29 0x1008000000200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 15 10 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0xffef07fff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x90000500000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))),
    (0x20000000000, .force 10 15 (.force 37 53 (.force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.fork 42 62 63))))))),
    (0x40000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1008000000400 : Winning 30 0x29 0x1008000000400 :=
  nodePacked 21 1 false
    [(0x2, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.force 12 8 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.fork 7 4 52))))))))),
    (0x4aee7077fb0ffbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x95108d0804d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1008000001000 : Winning 30 0x29 0x1008000001000 :=
  nodePacked 37 1 false
    [(0x220a204222022206, .force 15 10 (.force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0xddd4dd0ddcddcdd0, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61)))))),
    (0x200000, .force 15 10 (.force 7 11 (.force 2 1 (.force 22 52 (.force 42 62 (.force 47 32 (.force 63 31 (.force 43 23 (.fork 41 40 60))))))))),
    (0x20020000000000, .force 15 10 (.force 7 11 (.force 2 1 (.force 22 52 (.force 42 62 (.force 47 32 (.fork 63 21 31)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8000400000021000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8000000020021000,
     True.intro⟩

public theorem win_29_1008000008000 : Winning 30 0x29 0x1008000008000 :=
  nodePacked 12 1 false
    [(0xfff6ff5ff3ff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 27, 37, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100a000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9008000008000,
     True.intro⟩

public theorem win_29_1010000000004 : Winning 30 0x29 0x1010000000004 :=
  nodePacked 12 1 false
    [(0xfffefeffffffec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000400000300,
     True.intro⟩

public theorem win_29_1010000000040 : Winning 30 0x29 0x1010000000040 :=
  nodePacked 21 1 false
    [(0x6000020000000002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))),
    (0xffef0ffff0fbb90, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x10000c0000d04000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x8000000000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1010000000044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1010000000440,
     True.intro⟩

public theorem win_29_1010000000200 : Winning 30 0x29 0x1010000000200 :=
  nodePacked 63 1 false
    [(0x7000060000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xffef0ffff0ffdd0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 42 21 (.force 37 32 (.force 2 1 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1010000000400 : Winning 30 0x29 0x1010000000400 :=
  nodePacked 21 1 false
    [(0xbfef0fffb0fbb90, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x50000c0004d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8400000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))]
    [1, 2, 6, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1010000000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1010000000404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1010000000440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1010000004400,
     True.intro⟩

public theorem win_29_1010000001000 : Winning 30 0x29 0x1010000001000 :=
  nodePacked 21 1 false
    [(0x6000020000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))),
    (0xffef0effe0fefd0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x10000c0000d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1010001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1011000001000,
     True.intro⟩

public theorem win_29_1010000008000 : Winning 30 0x29 0x1010000008000 :=
  nodePacked 12 1 false
    [(0xfffefedffbff6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000400008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000400008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000404008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1002400008000,
     True.intro⟩

public theorem win_29_1020000000004 : Winning 30 0x29 0x1020000000004 :=
  nodePacked 12 1 false
    [(0xfffefdffffffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1004000000300,
     True.intro⟩

public theorem win_29_1020000000200 : Winning 30 0x29 0x1020000000200 :=
  nodePacked 21 1 false
    [(0x71767177715f7056, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0x80000000000080, .force 2 1 (.force 10 15 (.force 14 6 (.force 42 63 (.force 22 62 (.force 26 58 (.force 53 37 (.force 18 30 (.fork 50 34 38))))))))),
    (0x80888888c800900, .force 2 1 (.force 10 15 (.force 37 53 (.force 6 14 (.force 7 4 (.force 22 52 (.fork 42 62 63))))))),
    (0x40000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 22 54 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46))))))))))),
    (0x400000000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 22 54 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 42 43))))))))))),
    (0x8000000000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 54 22 (.force 51 25 (.force 57 60 (.force 34 17 (.force 42 46 (.force 50 18 (.fork 58 26 62)))))))))))))]
    [10, 15, 25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1020000000600,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 43 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004218088_1020080400811))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1020002000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_201020000000200,
     True.intro⟩

public theorem win_29_1020000000400 : Winning 30 0x29 0x1020000000400 :=
  nodePacked 4 1 false
    [(0xfffefdffffffe806, .force 6 7 (.fork 12 8 9)),
    (0x80, .force 1 2 (.force 9 13 (.fork 12 6 8))),
    (0x100, .force 1 2 (.force 6 7 (.fork 9 12 13)))]
    [6, 9, 12] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3d_1020000000442),
     moveForcesPacked 7 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_bd_1020000000642)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_1020000001400,
     True.intro⟩

public theorem win_29_1020000001000 : Winning 30 0x29 0x1020000001000 :=
  nodePacked 63 1 false
    [(0x7776756776776356, .force 43 23 (.force 15 10 (.force 47 31 (.force 11 7 (.force 27 59 (.fork 39 35 51)))))),
    (0x8c80, .force 1 2 (.force 13 9 (.force 21 42 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 59 55 (.force 19 35 (.force 22 28 (.fork 23 20 43))))))))))),
    (0x808808888080000, .force 21 42 (.force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0x80080000800000, .force 15 10 (.force 47 31 (.force 7 11 (.force 42 21 (.force 37 32 (.force 22 52 (.fork 2 1 62)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_124000000001,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_24800000001,
     True.intro⟩

public theorem win_29_1020000008000 : Winning 30 0x29 0x1020000008000 :=
  nodePacked 12 1 false
    [(0xfffefddffbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1004000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1004000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1004004008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1006000008000,
     True.intro⟩

public theorem win_29_1040000000200 : Winning 30 0x29 0x1040000000200 :=
  nodePacked 12 1 false
    [(0xf7fefbfffdff6006, .force 4 8 (.force 7 6 (.fork 15 10 11))),
    (0x800000002000800, .force 2 1 (.force 10 15 (.force 6 14 (.fork 4 7 8))))]
    [4, 6, 7, 8, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1040000000042,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_902d_8000000004000642)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1040000000280,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_902d_8000000004004442)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1040000000440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1040000008040,
     True.intro⟩

public theorem win_29_1040000001000 : Winning 30 0x29 0x1040000001000 :=
  nodePacked 51 1 false
    [(0x73f6736772776356, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))),
    (0xc00088088800c80, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 25 37 (.force 21 29 (.force 41 61 (.force 22 60 (.fork 19 28 35))))))))),
    (0x4008000, .force 1 2 (.force 17 34 (.force 35 19 (.force 49 33 (.force 13 9 (.force 37 25 (.force 21 53 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 7 (.force 36 4 (.fork 38 39 44))))))))))))),
    (0x800000080000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 21 53 (.force 41 61 (.force 22 60 (.force 20 23 (.force 15 10 (.fork 7 11 52))))))))))),
    (0x8000000800000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 55 23 (.force 21 38 (.force 53 37 (.force 54 52 (.force 60 57 (.force 41 22 (.fork 1 2 61)))))))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1041000001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1040001001000,
     True.intro⟩

public theorem win_29_1080000000200 : Winning 30 0x29 0x1080000000200 :=
  nodePacked 21 1 false
    [(0x6, .force 15 10 (.force 11 7 (.force 37 53 (.force 63 42 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))))),
    (0xbdef0ffff0ffdd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x4000050000900000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x420000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))),
    (0x3000020000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 42 62 63))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1080000001000 : Winning 30 0x29 0x1080000001000 :=
  nodePacked 21 1 false
    [(0x4000440020000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x2bdeb0efde0fefd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x20000000d00000, .force 1 2 (.force 13 9 (.force 15 10 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62))))))),
    (0x9400030000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1080001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1081000001000,
     True.intro⟩

public theorem win_29_1100000000002 : Winning 30 0x29 0x1100000000002 :=
  nodePacked 21 2 false
    [(0x7bcee0dffb0f7354, .force 63 42 (.force 37 53 (.force 15 10 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x80, .force 63 42 (.force 43 23 (.force 37 53 (.force 15 10 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x400000000008c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x30002000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0xf0004800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1100000000004 : Winning 30 0x29 0x1100000000004 :=
  nodePacked 21 1 false
    [(0x3bcee0dffb0f3312, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 15 10 (.fork 7 11 52)))))),
    (0x40000000000ccc0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x30032000100000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.fork 37 33 53))))))))))),
    (0x8000000000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))))),
    (0x40000c0004000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1100000000040 : Winning 30 0x29 0x1100000000040 :=
  nodePacked 21 1 false
    [(0x6400000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xbdee8ffff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x1020030000500000, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8000040000800000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1100000000200 : Winning 30 0x29 0x1100000000200 :=
  nodePacked 21 1 false
    [(0x3000020000400006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0xffee0ffff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x40000d0000100000, .force 1 2 (.force 41 61 (.force 15 10 (.force 37 53 (.force 45 33 (.fork 60 22 30)))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1100000000400 : Winning 30 0x29 0x1100000000400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xbdee8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x5000050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8420000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1100000001000 : Winning 30 0x29 0x1100000001000 :=
  nodePacked 60 1 false
    [(0xe000000000200006, .force 20 40 (.force 15 10 (.force 7 11 (.force 22 41 (.force 52 37 (.fork 4 6 36)))))),
    (0xffee0effe8fefd0, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0x90000500000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 21 41 (.fork 63 42 62))))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 63 62 (.force 23 43 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))))))),
    (0x40000000000, .force 40 20 (.force 15 10 (.force 45 30 (.force 1 2 (.force 13 9 (.force 61 29 (.fork 41 21 22)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_1a400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_a480000,
     True.intro⟩

public theorem win_29_1100000008000 : Winning 30 0x29 0x1100000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffeefdffbff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000800008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000800008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000804008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1002800008000,
     True.intro⟩

public theorem win_29_1200000000200 : Winning 30 0x29 0x1200000000200 :=
  nodePacked 63 1 false
    [(0x5000070000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x2ffed0ffff0ffdd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 42 21 (.force 37 32 (.force 2 1 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1200000001000 : Winning 30 0x29 0x1200000001000 :=
  nodePacked 21 1 false
    [(0x7000000020502006, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xffed0efde8fcfd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000f0000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1200001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1201000001000,
     True.intro⟩

public theorem win_29_1400000000002 : Winning 30 0x29 0x1400000000002 :=
  nodePacked 21 2 false
    [(0x6a0ebcdfff0f7054, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80000000000080, .force 15 10 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45))))))))),
    (0x400000000008f00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1170002000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x30000800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1400000000004 : Winning 30 0x29 0x1400000000004 :=
  nodePacked 63 1 false
    [(0x77763777777f3312, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x808808888004040, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x80, .force 21 42 (.force 37 53 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x8c00, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x80080000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1400000000040 : Winning 30 0x29 0x1400000000040 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x4eeeb0bbff0fff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x81100d4400d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x1000020000000000, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1400000000200 : Winning 30 0x29 0x1400000000200 :=
  nodePacked 63 1 false
    [(0x5000070000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x2ffeb0ffff0ffdd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 42 21 (.force 37 32 (.force 2 1 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1400000000400 : Winning 30 0x29 0x1400000000400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x4aeeb0bbfb0ffbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x95100d4404d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1400000001000 : Winning 30 0x29 0x1400000001000 :=
  nodePacked 63 1 false
    [(0x5000070000700006, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x2ffeb0effe0fefd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 7 11 (.force 2 1 (.force 42 21 (.force 37 32 (.fork 22 52 62)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_4124000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_4024800000000,
     True.intro⟩

public theorem win_29_1400000008000 : Winning 30 0x29 0x1400000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffebfdffbff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1080000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1080000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1080004008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1082000008000,
     True.intro⟩

public theorem win_29_1800000000200 : Winning 30 0x29 0x1800000000200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 15 10 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0xffe70ffff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000100000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 42 62 63))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1800000001000 : Winning 30 0x29 0x1800000001000 :=
  nodePacked 21 1 false
    [(0x6000030000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))),
    (0xffe70effe8fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x90000c0000500000, .force 1 2 (.force 13 9 (.force 15 10 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1800001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1801000001000,
     True.intro⟩

public theorem win_29_2000000010002 : Winning 30 0x29 0x2000000010002 :=
  nodePacked 21 2 false
    [(0xcf04, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8000c0000000d0, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45)))))))),
    (0x737df03df35c3000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x8c000f000c800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2000000030002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2000200010002,
     True.intro⟩

public theorem win_29_2000000010004 : Winning 30 0x29 0x2000000010004 :=
  nodePacked 21 1 false
    [(0xcd0dfcdfff0e3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000000000004340, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x800080, .force 37 53 (.force 42 63 (.force 47 32 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22))))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x22f0032000100000, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x400000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000000010010 : Winning 30 0x29 0x2000000010010 :=
  nodePacked 21 1 false
    [(0x20000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x2ffdf8fdff0cffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000050200d20000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000000010040 : Winning 30 0x29 0x2000000010040 :=
  nodePacked 21 1 false
    [(0x1000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2ffdf8fdff0cff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x4000050200d20000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.fork 1 2 61)))))),
    (0x20000000000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000000010200 : Winning 30 0x29 0x2000000010200 :=
  nodePacked 41 1 false
    [(0xa2200d0000300006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0x4dddf0ffff8efdd0, .force 1 2 (.force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000000010400 : Winning 30 0x29 0x2000000010400 :=
  nodePacked 21 1 false
    [(0x1000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2ffdf8fdff0cfbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xc000050200120000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0xc00000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 53 37 (.force 29 17 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000000011000 : Winning 30 0x29 0x2000000011000 :=
  nodePacked 41 1 false
    [(0xa0000d0011b00006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0x4ffdf0ffee0eefd0, .force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000000018000 : Winning 30 0x29 0x2000000018000 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x4ffdf0ffee0e7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90000d0011d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x2000020000000000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
