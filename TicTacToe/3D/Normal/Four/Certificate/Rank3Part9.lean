module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_1000000000210 : Winning 30 0x29 0x1000000000210 :=
  nodePacked 63 1 false
    [(0x7000060000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xffef1ffff0ffdc0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 42 21 (.force 37 32 (.force 2 1 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000000410 : Winning 30 0x29 0x1000000000410 :=
  nodePacked 21 1 false
    [(0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))))),
    (0x4aeef0effb0ffbc0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x95100d1004d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 28 (.force 63 42 (.fork 23 20 43))))))))))),
    (0x2000000000000000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 2 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000000412,
     True.intro⟩

public theorem win_29_1000000000810 : Winning 30 0x29 0x1000000000810 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 15 10 (.force 60 22 (.force 45 30 (.force 37 33 (.force 40 20 (.force 21 53 (.fork 42 43 63))))))),
    (0x4eeef1ffff0ff7c0, .force 1 2 (.force 21 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x11100c0000d00000, .force 10 15 (.force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x8000000000200000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000001010 : Winning 30 0x29 0x1000000001010 :=
  nodePacked 21 1 false
    [(0x2222222222022206, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xdddcddcddcddcdc0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001001010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001010,
     True.intro⟩

public theorem win_29_1000000002010 : Winning 30 0x29 0x1000000002010 :=
  nodePacked 12 1 false
    [(0xfffeffffffff0980, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 2, 6, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000092,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000182,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1429_1000000008282),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_10000000000c2,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000482,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000882,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008082,
     True.intro⟩

public theorem win_29_1000000004010 : Winning 30 0x29 0x1000000004010 :=
  nodePacked 12 1 false
    [(0xfffeffffffff8980, .force 1 2 (.fork 9 6 13))]
    [1, 2, 6, 9, 10, 13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000812,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000902,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000a02,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000842,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000c02,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000882,
     True.intro⟩

public theorem win_29_1000000008010 : Winning 30 0x29 0x1000000008010 :=
  nodePacked 21 1 false
    [(0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0xffef1dffb0f7fc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x50000c0004d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))))),
    (0x2000000000000000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 2 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [1, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1002000008010,
     True.intro⟩

public theorem win_29_1000000010010 : Winning 30 0x29 0x1000000010010 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0xffef1ffff0effc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000020002 : Winning 30 0x29 0x1000000020002 :=
  nodePacked 21 2 false
    [(0x7bccf0ddfb0d7354, .force 63 42 (.force 37 53 (.force 15 10 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x80, .force 15 10 (.force 37 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x30002000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x800000, .force 15 10 (.force 37 53 (.force 7 11 (.force 4 6 (.force 38 55 (.force 52 22 (.fork 36 20 39))))))),
    (0x84000f0004000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000200020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_3000000020002,
     True.intro⟩

public theorem win_29_1000000020004 : Winning 30 0x29 0x1000000020004 :=
  nodePacked 21 1 false
    [(0x2e0ef0cfff0d7342, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x40000c0000000010, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x30000000080, .force 37 53 (.force 15 10 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x1170003000100000, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))))))),
    (0x8080000000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000020010 : Winning 30 0x29 0x1000000020010 :=
  nodePacked 63 1 false
    [(0x7000060000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xffef1ffff0dffc0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 37 53 (.force 45 33 (.force 15 10 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000020040 : Winning 30 0x29 0x1000000020040 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x4eeef0ffff0dff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x1000b0000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 63 (.force 22 62 (.fork 37 52 53)))))),
    (0x1010000000400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x40000000000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.force 42 59 (.force 60 22 (.fork 40 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000020200 : Winning 30 0x29 0x1000000020200 :=
  nodePacked 63 1 false
    [(0x7000060000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xffef1ffff0dfdd0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 37 53 (.force 45 33 (.force 15 10 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000020400 : Winning 30 0x29 0x1000000020400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x4aeef0fffb0dfbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x85000d0004100000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x10000000c00000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))),
    (0x1000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000021000 : Winning 30 0x29 0x1000000021000 :=
  nodePacked 21 1 false
    [(0x7000030000100002, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0xc0000000004, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffef0effe8defd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000021000,
     True.intro⟩

public theorem win_29_1000000028000 : Winning 30 0x29 0x1000000028000 :=
  nodePacked 12 1 false
    [(0xfffeffdffbfd6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000028040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000028200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004028000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000028000,
     True.intro⟩

public theorem win_29_1000000040002 : Winning 30 0x29 0x1000000040002 :=
  nodePacked 21 2 false
    [(0x7bcef0dffb0b7354, .force 63 42 (.force 37 53 (.force 15 10 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x80, .force 15 10 (.force 37 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x30002000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))))),
    (0x84000f0004000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000040004 : Winning 30 0x29 0x1000000040004 :=
  nodePacked 63 1 false
    [(0x77727773777b3312, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x808808888004040, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x80, .force 21 42 (.force 37 53 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x8c00, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x80080000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_2022020000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_2220020000000000,
     True.intro⟩

public theorem win_29_1000000040010 : Winning 30 0x29 0x1000000040010 :=
  nodePacked 63 1 false
    [(0x77767777777b7346, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x888888888808c80, .force 1 2 (.force 9 13 (.force 21 42 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 12 6 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000040040 : Winning 30 0x29 0x1000000040040 :=
  nodePacked 21 1 false
    [(0x4400000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2bdef8ffff0bff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x1020030000500000, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0x8000040000800000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000040200 : Winning 30 0x29 0x1000000040200 :=
  nodePacked 63 1 false
    [(0x7000070000600006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0xffef0ffff1bfdd0, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 42 21 (.force 37 32 (.force 2 1 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000040400 : Winning 30 0x29 0x1000000040400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x4aeef0fffb0bfbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x11100d0004d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8400000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000041000 : Winning 30 0x29 0x1000000041000 :=
  nodePacked 21 1 false
    [(0x60040c0400000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffaf1ebfe0befd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x1000020000100000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0x8000000000c00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001041000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000041000,
     True.intro⟩

public theorem win_29_1000000048000 : Winning 30 0x29 0x1000000048000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffeffdffbfb4d90, .force 9 6 (.fork 1 2 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000048040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000048200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000048000,
     True.intro⟩

public theorem win_29_1000000080010 : Winning 30 0x29 0x1000000080010 :=
  nodePacked 21 1 false
    [(0x7000020000500006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xffef1ffff07ffc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000800000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000100010 : Winning 30 0x29 0x1000000100010 :=
  nodePacked 60 1 false
    [(0x6, .force 41 22 (.force 15 10 (.force 45 30 (.force 37 33 (.force 11 7 (.force 26 56 (.force 21 53 (.force 31 16 (.fork 63 42 47))))))))),
    (0x4bceddcdbb0b7bc0, .force 41 22 (.force 15 10 (.force 45 30 (.force 37 33 (.force 21 53 (.fork 1 2 61)))))),
    (0x800400, .force 1 2 (.force 13 9 (.force 41 22 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))),
    (0xa420202244048000, .force 1 2 (.force 9 13 (.force 41 22 (.force 25 57 (.force 12 6 (.force 44 28 (.fork 38 35 51))))))),
    (0x20000200000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 63 62 (.force 23 43 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))))))),
    (0x400000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 21 41 (.fork 63 42 62)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_4b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_470000,
     True.intro⟩

public theorem win_29_1000000200002 : Winning 30 0x29 0x1000000200002 :=
  nodePacked 12 2 false
    [(0xdffefdffffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000200012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000200042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1004000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_81000000200010,
     True.intro⟩

public theorem win_29_1000000200004 : Winning 30 0x29 0x1000000200004 :=
  nodePacked 12 1 false
    [(0xfffeffffffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000200044,
     True.intro⟩

public theorem win_29_1000000200010 : Winning 30 0x29 0x1000000200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7effbfffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000200012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000200042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1004000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_81000000200010,
     True.intro⟩

public theorem win_29_1000000200040 : Winning 30 0x29 0x1000000200040 :=
  nodePacked 41 1 false
    [(0x209ef09ffa0f0090, .force 10 15 (.force 1 2 (.force 60 22 (.force 9 13 (.force 11 8 (.force 26 56 (.force 42 58 (.fork 40 20 43)))))))),
    (0x6004003300, .force 15 10 (.force 22 60 (.force 2 1 (.force 42 62 (.force 43 40 (.force 63 23 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))))))),
    (0x240000000004800, .force 15 10 (.force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 47 31 (.force 35 39 (.force 37 32 (.force 45 33 (.fork 44 38 46))))))))))),
    (0x8000, .force 1 2 (.force 9 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.force 17 34 (.force 33 49 (.force 18 16 (.force 45 37 (.force 26 30 (.force 24 27 (.force 56 11 (.fork 8 4 40))))))))))))))),
    (0xcd200d0001900000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29))))))))))),
    (0x1000000000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 51)))))))))))]
    [1, 2, 10] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000000402,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_201049_1000004000000700),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20020d_8020000000442),
     True.intro⟩

public theorem win_29_1000000200200 : Winning 30 0x29 0x1000000200200 :=
  nodePacked 51 1 false
    [(0x7776f77777577156, .force 15 10 (.force 11 7 (.force 19 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x80, .force 34 17 (.force 35 19 (.force 32 33 (.force 15 10 (.force 39 27 (.force 47 43 (.force 42 37 (.force 38 46 (.force 41 44 (.force 22 60 (.fork 2 1 62))))))))))),
    (0x8080088888880800, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46))))))))),
    (0x800000000000000, .force 35 19 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))]
    [10, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_600201000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000200201000,
     True.intro⟩

public theorem win_29_1000000200400 : Winning 30 0x29 0x1000000200400 :=
  nodePacked 41 1 false
    [(0xeca6edb7ed978990, .force 1 2 (.force 9 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x40000010000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 25 57 (.force 60 22 (.force 45 30 (.force 33 37 (.force 17 49 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 40 20 42))))))))))))))),
    (0x110100800000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 57 25 (.force 60 22 (.force 45 30 (.force 51 54 (.force 17 34 (.fork 33 37 49))))))))))),
    (0x4000000000, .force 1 2 (.force 9 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 24 27 (.force 56 11 (.force 8 40 (.fork 12 4 6)))))))))))))]
    [1, 2, 6, 9, 12, 13, 14, 19, 22, 25, 51, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000000044,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20020d_8020000000442),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000000060,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000008040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000002040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000004040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020100000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8060000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8022000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_9020000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_28020000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8008020000000040,
     True.intro⟩

public theorem win_29_1000000208000 : Winning 30 0x29 0x1000000208000 :=
  nodePacked 12 1 false
    [(0x8cee8ccf88cf2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000208000,
     True.intro⟩

public theorem win_29_1000000400010 : Winning 30 0x29 0x1000000400010 :=
  nodePacked 51 1 false
    [(0x73d6777777377346, .force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0x8000008080, .force 1 2 (.force 34 17 (.force 9 13 (.force 12 6 (.force 38 25 (.force 42 46 (.force 21 63 (.force 41 61 (.fork 35 19 44))))))))),
    (0x400, .force 1 2 (.force 17 34 (.force 13 9 (.force 49 33 (.force 25 37 (.force 21 29 (.force 38 12 (.force 41 61 (.fork 35 19 44))))))))),
    (0x8c20880088880800, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 25 37 (.force 12 38 (.fork 15 10 14))))))),
    (0x800000000, .force 1 2 (.force 34 17 (.force 9 13 (.force 10 15 (.force 11 8 (.force 12 6 (.force 38 25 (.force 42 46 (.force 21 63 (.force 41 61 (.fork 26 56 58)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000800010 : Winning 30 0x29 0x1000000800010 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 63 42 (.force 37 53 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))))),
    (0xfeef0efff0fffc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0100d1000100000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x20000400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 6 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000001000010 : Winning 30 0x29 0x1000001000010 :=
  nodePacked 60 1 false
    [(0xe400000000000006, .force 15 10 (.force 45 30 (.force 7 11 (.force 20 40 (.force 22 41 (.force 37 52 (.fork 21 23 53))))))),
    (0xbdef8effe0fefc0, .force 2 1 (.force 22 41 (.force 42 62 (.force 21 63 (.fork 20 23 40))))),
    (0x20010000d00000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 21 41 (.fork 63 42 62))))))),
    (0x20000200000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 63 62 (.force 23 43 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))))))),
    (0x40000000000, .force 1 2 (.force 13 9 (.force 40 20 (.force 15 10 (.force 45 30 (.force 61 29 (.fork 41 21 22)))))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_12420000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_104a0000,
     True.intro⟩

public theorem win_29_1000002000010 : Winning 30 0x29 0x1000002000010 :=
  nodePacked 63 1 false
    [(0x7000060000700106, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x7fef1fffd0ffec0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x800080000800000, .force 2 1 (.force 42 21 (.force 22 62 (.force 15 10 (.force 47 31 (.force 37 32 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000004000010 : Winning 30 0x29 0x1000004000010 :=
  nodePacked 37 1 false
    [(0x220220022b022006, .force 15 10 (.force 7 11 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xdddcddddd0ddddc0, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61)))))),
    (0x200, .force 15 10 (.force 1 2 (.force 21 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x200000, .force 15 10 (.force 11 7 (.force 1 2 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35))))))))))),
    (0x20000000000, .force 15 10 (.force 11 7 (.force 1 2 (.force 13 9 (.force 21 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))))),
    (0x20000000000000, .force 15 10 (.force 7 11 (.force 2 1 (.force 22 52 (.force 42 62 (.force 47 32 (.fork 63 21 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000004002000 : Winning 30 0x29 0x1000004002000 :=
  nodePacked 37 1 false
    [(0x6, .force 15 10 (.force 21 53 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x400400000d7d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0xfffaff9ffbff0800, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000008000010 : Winning 30 0x29 0x1000008000010 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0x4eeef1fff70fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x91100c0000900000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000010000010 : Winning 30 0x29 0x1000010000010 :=
  nodePacked 63 1 false
    [(0x77f6777707777346, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x8088888e8888c80, .force 1 2 (.force 13 9 (.force 21 42 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000020000010 : Winning 30 0x29 0x1000020000010 :=
  nodePacked 63 1 false
    [(0x77f6777707777346, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x8088888d8888c80, .force 1 2 (.force 13 9 (.force 21 42 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000040000010 : Winning 30 0x29 0x1000040000010 :=
  nodePacked 63 1 false
    [(0x7000060000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xffef1ffbf0fffc0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 1 2 (.force 9 13 (.force 21 42 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 12 6 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000080000010 : Winning 30 0x29 0x1000080000010 :=
  nodePacked 41 1 false
    [(0x6000000000800006, .force 15 10 (.force 60 22 (.force 45 30 (.force 37 33 (.force 40 20 (.force 21 53 (.fork 42 43 63))))))),
    (0xffef1ff7f0fffc0, .force 1 2 (.force 21 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x1000000000500000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 25 57 (.force 42 59 (.fork 21 61 63))))))),
    (0x80000c0000200000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 25 57 (.force 26 56 (.force 27 24 (.force 51 39 (.fork 12 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000100000010 : Winning 30 0x29 0x1000100000010 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0xfeef0eeff8fffc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0100d1000500000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000200000010 : Winning 30 0x29 0x1000200000010 :=
  nodePacked 63 1 false
    [(0x77767775777f7346, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x888888888808c80, .force 1 2 (.force 9 13 (.force 21 42 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 12 6 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000400000010 : Winning 30 0x29 0x1000400000010 :=
  nodePacked 63 1 false
    [(0x7080074000600006, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0xf7ef0bbff1fffc0, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x80000800000, .force 21 42 (.force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000800000010 : Winning 30 0x29 0x1000800000010 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0x4eeef1f7ff0fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x91100c0000900000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 39 55 (.fork 27 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1001000000010 : Winning 30 0x29 0x1001000000010 :=
  nodePacked 60 1 false
    [(0x2000000000000006, .force 20 40 (.force 15 10 (.force 7 11 (.force 22 41 (.force 21 23 (.fork 37 52 53)))))),
    (0xffee8eefe0fefc0, .force 20 40 (.force 2 1 (.force 22 41 (.force 42 62 (.fork 21 23 63))))),
    (0x20000200000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 63 62 (.force 23 43 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))))))),
    (0x400000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 21 41 (.fork 63 42 62))))))),
    (0xc000150100800000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.fork 41 21 22))))))]
    [12, 20, 24] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_24a0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_4b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_104a0000,
     True.intro⟩

public theorem win_29_1002000000010 : Winning 30 0x29 0x1002000000010 :=
  nodePacked 21 1 false
    [(0x2000020000400006, .force 63 42 (.force 15 10 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xffe71defb0f7fc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000100000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x800104800000, .force 15 10 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1002000008010,
     True.intro⟩

public theorem win_29_1004000000010 : Winning 30 0x29 0x1004000000010 :=
  nodePacked 21 1 false
    [(0x60004c0400000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffeb1bbff0fffc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x1000000000d00000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x20000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1008000000010 : Winning 30 0x29 0x1008000000010 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0x4eeef17fff0fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x91100c0000900000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1010000000010 : Winning 30 0x29 0x1010000000010 :=
  nodePacked 21 1 false
    [(0x7000020000500006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xffef0ffff0fffc0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x80000c0000800000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1020000000010 : Winning 30 0x29 0x1020000000010 :=
  nodePacked 63 1 false
    [(0x7776757777777346, .force 43 23 (.force 15 10 (.force 47 31 (.force 11 7 (.force 27 59 (.fork 39 35 51)))))),
    (0x80000000008c80, .force 1 2 (.force 13 9 (.force 21 42 (.force 37 53 (.force 25 49 (.force 17 29 (.force 43 23 (.force 51 34 (.force 35 19 (.force 39 47 (.fork 38 12 36))))))))))),
    (0x808808888080000, .force 21 42 (.force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 7 11 (.force 42 21 (.force 37 32 (.force 22 52 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1040000000010 : Winning 30 0x29 0x1040000000010 :=
  nodePacked 51 1 false
    [(0x73f6737773777346, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))),
    (0x8c0088888c888880, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 21 61 (.fork 17 29 34))))))),
    (0x400, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 25 37 (.force 21 29 (.force 41 61 (.force 22 60 (.fork 19 28 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1080000000010 : Winning 30 0x29 0x1080000000010 :=
  nodePacked 22 1 false
    [(0x6000040000000006, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))),
    (0xffef0ffff0fffc0, .force 2 1 (.force 42 62 (.force 60 41 (.force 20 40 (.fork 21 23 63))))),
    (0x1000030000900000, .force 2 1 (.force 10 15 (.force 14 6 (.force 42 62 (.force 26 58 (.force 50 38 (.fork 18 30 34))))))),
    (0x8000000000200000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1100000000010 : Winning 30 0x29 0x1100000000010 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0xffee1ffff0fffc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1200000000010 : Winning 30 0x29 0x1200000000010 :=
  nodePacked 63 1 false
    [(0x3010071000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x4feed0efff0fffc0, .force 23 43 (.force 1 2 (.force 21 42 (.force 22 20 (.fork 41 60 61))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 7 11 (.force 2 1 (.force 42 21 (.force 37 32 (.fork 22 52 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1400000000010 : Winning 30 0x29 0x1400000000010 :=
  nodePacked 63 1 false
    [(0x7000064400700006, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0xffeb1bbff0fffc0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 7 11 (.force 2 1 (.force 42 21 (.force 37 32 (.fork 22 52 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1800000000010 : Winning 30 0x29 0x1800000000010 :=
  nodePacked 21 1 false
    [(0x6000030000000006, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0xfee70efff8fffc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x90100c1000100000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000000200010 : Winning 30 0x29 0x2000000200010 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0xff70ffb0ffd0ffc0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 6 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4212000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_80212000,
     True.intro⟩

public theorem win_29_2000000200400 : Winning 30 0x29 0x2000000200400 :=
  nodePacked 12 1 false
    [(0xfffdffffffdfe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000000200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000000200600,
     True.intro⟩

public theorem win_29_2000000201000 : Winning 30 0x29 0x2000000201000 :=
  nodePacked 48 1 false
    [(0xc004d020a0006, .force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 33 18 (.fork 41 45 60)))))),
    (0xfff0ffb0fdd0efd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200050000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 9 13 (.force 25 57 (.force 27 24 (.force 51 39 (.fork 19 28 35)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000000208000 : Winning 30 0x29 0x2000000208000 :=
  nodePacked 12 1 false
    [(0xfffdffffffdf6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000000208200,
     True.intro⟩

end TicTacToe.Qubic
