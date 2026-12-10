module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_80004000400 : Winning 30 0x29 0x80004000400 :=
  nodePacked 42 1 false
    [(0x2, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 35 34 (.force 41 45 (.force 44 38 (.force 40 36 (.fork 60 20 22)))))))))),
    (0x4, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))))),
    (0xffff0fffb0ffbd0, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x5000010000d00000, .force 1 2 (.force 13 9 (.force 21 63 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 22 62 (.force 21 63 (.force 37 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x2000000000000000, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 1 2 (.force 13 9 (.fork 49 17 25))))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_42000800020,
     True.intro⟩

public theorem win_29_80004001000 : Winning 30 0x29 0x80004001000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfffb0ffdb0fefd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000450020d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_c0000000002 : Winning 30 0x29 0xc0000000002 :=
  nodePacked 4 2 false
    [(0xfffff0ffffff7304, .force 7 6 (.fork 15 10 11)),
    (0x8c00, .force 6 7 (.fork 12 8 9))]
    [6, 7, 40, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_c0000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_c0000000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_d0000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_e0000000002,
     True.intro⟩

public theorem win_29_c0000000004 : Winning 30 0x29 0xc0000000004 :=
  nodePacked 12 1 false
    [(0xbffff0ffffbfec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 22, 40, 41, 62] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_440000000302),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_c0000400004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d0000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e0000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800440000000100,
     True.intro⟩

public theorem win_29_c0000000010 : Winning 30 0x29 0xc0000000010 :=
  nodePacked 41 1 false
    [(0xeaeef1ddbbbb7346, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x1511000044048c80, .force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x200400000, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 21 53 (.fork 1 2 61)))))),
    (0x2000000000, .force 22 60 (.force 1 2 (.force 9 13 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_c0000000040 : Winning 30 0x29 0xc0000000040 :=
  nodePacked 48 1 false
    [(0xe0004000b0002, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 38 50 (.force 41 56 (.force 61 21 (.force 45 29 (.fork 60 22 30))))))))))))))),
    (0xfff0f0f8fff0ff90, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0x100000000, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 33 18 (.force 49 17 (.fork 37 25 26)))))))]
    [40, 41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_d0000040000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_e0000040000,
     True.intro⟩

public theorem win_29_c0000000200 : Winning 30 0x29 0xc0000000200 :=
  nodePacked 41 1 false
    [(0xeaeed1ddbbbf7156, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))),
    (0x1510000004008c80, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x200240400000, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 21 53 (.fork 1 2 61)))))),
    (0x1002000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_c0000000400 : Winning 30 0x29 0xc0000000400 :=
  nodePacked 26 1 false
    [(0x20ef0cff28f0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 48 (.force 22 52 (.force 21 53 (.fork 41 60 61))))))))),
    (0xb5f0001001300000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 48 37 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))))]
    [1, 2, 4, 6, 7, 9, 11, 12, 13, 14, 15, 22, 27, 37, 40, 41, 48, 59, 62] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2200000820,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_22000000a0,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2200004020,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208488_2200000860),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2200000024,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2200000220,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2200000022,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2200001020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2200000120,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2200000030,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2200000021,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208488_2200400820),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2200020020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_42200000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_202200000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_22200000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_8000002200000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_2002200000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_208408_10002200000020,
     True.intro⟩

public theorem win_29_c0000001000 : Winning 30 0x29 0xc0000001000 :=
  nodePacked 41 1 false
    [(0x6222200002222206, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x9dddd1ddfd9dcdd0, .force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x200400000, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 21 53 (.fork 1 2 61)))))),
    (0x2000000000, .force 1 2 (.force 13 9 (.force 61 21 (.force 45 29 (.force 15 10 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_c0000008000 : Winning 30 0x29 0xc0000008000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0xfff070d8fff07fd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0x60026000e0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))),
    (0x8800100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61)))))))]
    [1, 40, 41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_80c0000000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_80d0000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_80e0000000000,
     True.intro⟩

public theorem win_29_d0000000000 : Winning 30 0x29 0xd0000000000 :=
  nodePacked 41 1 false
    [(0x206, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0xd5d0, .force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0xfffff0ffffff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_e0000000000 : Winning 30 0x29 0xe0000000000 :=
  nodePacked 40 1 false
    [(0x4000000000402002, .force 15 10 (.force 7 11 (.force 4 6 (.force 20 60 (.force 36 52 (.force 32 44 (.force 48 16 (.fork 12 8 24)))))))),
    (0x10, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.force 12 6 (.force 60 20 (.force 44 28 (.force 36 32 (.fork 24 48 56))))))))),
    (0x40, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.force 12 4 (.force 60 20 (.force 44 28 (.force 36 32 (.fork 24 48 56))))))))),
    (0xbffff0ffffbf4080, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 20 60 (.force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 36 52 (.force 32 44 (.force 48 16 (.fork 12 9 24))))))))),
    (0x200, .force 20 60 (.force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 36 52 (.force 32 44 (.force 48 16 (.fork 12 8 24))))))))),
    (0x8800, .force 60 20 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 44 28 (.force 36 32 (.fork 24 48 56))))))))]
    [2, 10, 12] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21401_22200010,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21401_22200020,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21401_22200008,
     True.intro⟩

public theorem win_29_100000200010 : Winning 30 0x29 0x100000200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fefbfffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800200012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800200042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_20800200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80100000200010,
     True.intro⟩

public theorem win_29_100000200400 : Winning 30 0x29 0x100000200400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffffefffffdf8990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800200600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800200440,
     True.intro⟩

public theorem win_29_100000201000 : Winning 30 0x29 0x100000201000 :=
  nodePacked 48 1 false
    [(0xe004d02030006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xeff0efb0edd8efd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [28, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_111000000200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1101000000200000,
     True.intro⟩

public theorem win_29_100000208000 : Winning 30 0x29 0x100000208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xffffefffffdf4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800208200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800208040,
     True.intro⟩

public theorem win_29_100004000002 : Winning 30 0x29 0x100004000002 :=
  nodePacked 21 2 false
    [(0xea0fe8dffb0f7054, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80000000000080, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 45 41 (.force 39 36 (.fork 51 17 27))))))))))),
    (0x1100000000008b00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x400, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 45 41 (.force 4 55 (.force 12 8 (.fork 51 17 25))))))))))),
    (0x470012000d00000, .force 42 63 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))))),
    (0x20000000000, .force 53 37 (.force 63 42 (.force 43 23 (.force 15 10 (.force 58 48 (.force 47 31 (.force 11 7 (.force 27 59 (.fork 39 35 51)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_140004000002,
     True.intro⟩

public theorem win_29_100004000004 : Winning 30 0x29 0x100004000004 :=
  nodePacked 12 1 false
    [(0xffffeffffbffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1429_804008300),
     True.intro⟩

public theorem win_29_100004000010 : Winning 30 0x29 0x100004000010 :=
  nodePacked 51 1 false
    [(0x7002600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff0efd1fbf07fc0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x800088000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.fork 21 29 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000040 : Winning 30 0x29 0x100004000040 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xfffe8fffb0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000010000900000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30))))))),
    (0x60000400000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000200 : Winning 30 0x29 0x100004000200 :=
  nodePacked 51 1 false
    [(0x5011700070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff2eee0fbf0fdd0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 21 55 (.force 22 54 (.fork 42 62 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100004000400 : Winning 30 0x29 0x100004000400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 45 41 (.force 4 55 (.force 12 8 (.fork 6 7 9))))))))))),
    (0xfffe8fffb0ffbd0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000010000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_140004000400,
     True.intro⟩

public theorem win_29_100004001000 : Winning 30 0x29 0x100004001000 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))),
    (0xfffe0ffab8befd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0000d0040540000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [28, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100014001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000100004001000,
     True.intro⟩

public theorem win_29_100004008000 : Winning 30 0x29 0x100004008000 :=
  nodePacked 21 1 false
    [(0x2202200022022206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xddddcddfd9dd5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_102004008000,
     True.intro⟩

public theorem win_29_200000200002 : Winning 30 0x29 0x200000200002 :=
  nodePacked 41 2 false
    [(0xeefeddddbb9b7354, .force 15 10 (.force 11 7 (.force 26 56 (.force 22 60 (.force 48 37 (.fork 18 30 33)))))),
    (0x101002244040000, .force 15 10 (.force 7 11 (.force 22 60 (.force 6 4 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 33 18 (.force 32 16 (.force 35 34 (.force 38 44 (.force 50 14 (.fork 51 19 49))))))))))]
    [7, 10, 11, 15, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20020000102,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20020000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20020000012,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20020001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_60020000002,
     True.intro⟩

public theorem win_29_200000200004 : Winning 30 0x29 0x200000200004 :=
  nodePacked 12 1 false
    [(0xffffdfffffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000200300,
     True.intro⟩

public theorem win_29_200000200010 : Winning 30 0x29 0x200000200010 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xff70dfb1ffd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 15 10 (.force 1 2 (.force 17 34 (.force 33 49 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.force 19 31 (.fork 18 16 48))))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_200000004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_200000080210000,
     True.intro⟩

public theorem win_29_200000200040 : Winning 30 0x29 0x200000200040 :=
  nodePacked 48 1 false
    [(0xa000d00030002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 38 50 (.force 41 56 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))))))))))),
    (0xfff4dff07bd0ff90, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47))))))),
    (0x84080000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_200000200200 : Winning 30 0x29 0x200000200200 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff0dff1ffd0fdd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_200000200400 : Winning 30 0x29 0x200000200400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffffdfffffdf8990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000200600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000200440,
     True.intro⟩

public theorem win_29_200000201000 : Winning 30 0x29 0x200000201000 :=
  nodePacked 48 1 false
    [(0xe004d02030006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 18 33 (.fork 22 30 60)))))),
    (0xfff0dfb0fdd8efd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_200000208000 : Winning 30 0x29 0x200000208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xefffdfffbfdf4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 30, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000208200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8008208000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8008000208000,
     True.intro⟩

public theorem win_29_200004000002 : Winning 30 0x29 0x200004000002 :=
  nodePacked 12 2 false
    [(0xffffdffffbffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8004000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8004000210,
     True.intro⟩

public theorem win_29_200004000004 : Winning 30 0x29 0x200004000004 :=
  nodePacked 12 1 false
    [(0xffffdffffbffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8004000300,
     True.intro⟩

public theorem win_29_200004000010 : Winning 30 0x29 0x200004000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xffffdffffbffcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8004000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8004000042,
     True.intro⟩

public theorem win_29_200004000040 : Winning 30 0x29 0x200004000040 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xfffd8fffb0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x70000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27))))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_200004000200 : Winning 30 0x29 0x200004000200 :=
  nodePacked 51 1 false
    [(0x5000700070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff2dff0fbf0fdd0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 21 55 (.force 22 54 (.fork 42 62 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_200004000400 : Winning 30 0x29 0x200004000400 :=
  nodePacked 42 1 false
    [(0x20000000004, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 49 1 (.fork 25 13 29))))))))),
    (0xfffd8fffb0ffbd0, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x7000010000d00000, .force 1 2 (.force 13 9 (.force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 49 25 (.fork 33 17 18)))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [1, 21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2040000024,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_42040000020,
     True.intro⟩

public theorem win_29_200004001000 : Winning 30 0x29 0x200004001000 :=
  nodePacked 21 1 false
    [(0xe000400020000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfff98ffdb0fefd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x1000000000500000, .force 63 42 (.force 53 37 (.force 15 10 (.force 58 48 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))))),
    (0x70000800000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 28 (.force 7 52 (.fork 15 10 11)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_200004008000 : Winning 30 0x29 0x200004008000 :=
  nodePacked 60 1 false
    [(0x2000000000000006, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x4ffed0dfbb0b7fd0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x60040440000, .force 40 20 (.force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56)))))))),
    (0x8000090000b00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57)))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_1000020000000808,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_1000020000400800,
     True.intro⟩

public theorem win_29_400000200010 : Winning 30 0x29 0x400000200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fbfbfffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000200012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000200042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_a0000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80400000200010,
     True.intro⟩

public theorem win_29_400000200400 : Winning 30 0x29 0x400000200400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffffbfffffdf8990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000200600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000200440,
     True.intro⟩

public theorem win_29_400000201000 : Winning 30 0x29 0x400000201000 :=
  nodePacked 17 1 false
    [(0x3000302050006, .force 15 10 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0x7ff4bfb0ddd8efd0, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x400000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))),
    (0x8004800000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.force 33 49 (.force 48 18 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))]
    [29, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20029_400020201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20029_8000400000201000,
     True.intro⟩

public theorem win_29_400000208000 : Winning 30 0x29 0x400000208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xffffbfffffdf4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000208200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000208040,
     True.intro⟩

public theorem win_29_400004000010 : Winning 30 0x29 0x400004000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xffffbffffbffcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80004000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80004000042,
     True.intro⟩

public theorem win_29_800000200002 : Winning 30 0x29 0x800000200002 :=
  nodePacked 41 2 false
    [(0xeeee7dddbb9b7354, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x111002244040000, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 32 16 (.force 33 18 (.force 35 34 (.force 38 44 (.force 50 14 (.fork 51 19 49))))))))))]
    [7, 10, 11, 15, 22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20010000102,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20010000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20010000012,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20010001002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_60010000002,
     True.intro⟩

public theorem win_29_800000200004 : Winning 30 0x29 0x800000200004 :=
  nodePacked 12 1 false
    [(0xffff7fffffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000200044,
     True.intro⟩

public theorem win_29_800000200010 : Winning 30 0x29 0x800000200010 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xff707fb1ffd0ffc0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 42 62 (.fork 34 17 46)))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_800000004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_800000080210000,
     True.intro⟩

public theorem win_29_800000200040 : Winning 30 0x29 0x800000200040 :=
  nodePacked 51 1 false
    [(0x2007020722060002, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0xdff07df0ddd1ff90, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 25 37 (.force 12 38 (.fork 15 10 14))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800000200200 : Winning 30 0x29 0x800000200200 :=
  nodePacked 48 1 false
    [(0xe000c00030006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0xfff07ff0ffd8fdd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))),
    (0x100000000, .force 15 10 (.force 37 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800000200400 : Winning 30 0x29 0x800000200400 :=
  nodePacked 12 1 false
    [(0x8cef0cef8ccfe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000200440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800000200440,
     True.intro⟩

public theorem win_29_800000201000 : Winning 30 0x29 0x800000201000 :=
  nodePacked 51 1 false
    [(0x7001601070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff07fe1fed0efd0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800000208000 : Winning 30 0x29 0x800000208000 :=
  nodePacked 12 1 false
    [(0xcef0cef0ccf2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 31, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800080208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000800000208000,
     True.intro⟩

public theorem win_29_800004000002 : Winning 30 0x29 0x800004000002 :=
  nodePacked 12 2 false
    [(0xffff7ffffbffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800004000042,
     True.intro⟩

public theorem win_29_800004000004 : Winning 30 0x29 0x800004000004 :=
  nodePacked 12 1 false
    [(0xffff7ffffbffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800004000044,
     True.intro⟩

public theorem win_29_800004000010 : Winning 30 0x29 0x800004000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xffff7ffffbffcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800004000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800004000042,
     True.intro⟩

public theorem win_29_800004000040 : Winning 30 0x29 0x800004000040 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xfff78ff7b0f7f90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000050080d08000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800004000200 : Winning 30 0x29 0x800004000200 :=
  nodePacked 51 1 false
    [(0x7004700064006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff07fb0fbf1bdd0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 21 55 (.force 22 54 (.fork 42 62 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800004000400 : Winning 30 0x29 0x800004000400 :=
  nodePacked 12 1 false
    [(0x88ef08ef88efe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800004000440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800004000440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_840004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400800004000400,
     True.intro⟩

public theorem win_29_800004001000 : Winning 30 0x29 0x800004001000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfff70ffbb8befd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0040540000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000000014 : Winning 30 0x29 0x1000000000014 :=
  nodePacked 63 1 false
    [(0x77f6777777773302, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x80008000ccc0, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x808088808880000, .force 21 42 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000000050 : Winning 30 0x29 0x1000000000050 :=
  nodePacked 21 1 false
    [(0x1020020000000002, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))))),
    (0x2bdef8ffff0fff80, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xc400050000d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000000090 : Winning 30 0x29 0x1000000000090 :=
  nodePacked 22 1 false
    [(0x6, .force 15 10 (.force 60 41 (.force 30 45 (.force 26 18 (.force 20 40 (.force 21 23 (.force 31 16 (.fork 63 42 47)))))))),
    (0xffef8ffff0fff40, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x3000030000900000, .force 2 1 (.force 10 15 (.force 14 6 (.force 42 62 (.force 26 58 (.force 50 38 (.fork 18 30 34))))))),
    (0xc000040000200000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000000110 : Winning 30 0x29 0x1000000000110 :=
  nodePacked 21 1 false
    [(0x2020020000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x4bdef0ffff8ffec0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x94000d0000500000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
