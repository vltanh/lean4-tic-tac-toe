module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_1000000000204 : Winning 30 0x29 0x1000000000204 :=
  nodePacked 63 1 false
    [(0x77767777777f3112, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x808808888004040, .force 23 43 (.force 21 42 (.force 22 20 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x80, .force 21 42 (.force 37 53 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x8c00, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x80080000800000, .force 21 42 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000000240 : Winning 30 0x29 0x1000000000240 :=
  nodePacked 21 1 false
    [(0x6000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xbdef8ffff0ffd90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x1000030000500000, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0x420000000800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 20 23 (.force 33 45 (.force 49 17 (.force 13 25 (.force 15 10 (.force 14 12 (.fork 7 11 52))))))))))),
    (0x8000000000000000, .force 1 2 (.force 10 15 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 53 37 (.force 56 11 (.force 8 24 (.force 12 4 (.force 28 44 (.force 31 16 (.force 29 30 (.fork 25 17 59)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000000280 : Winning 30 0x29 0x1000000000280 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))))),
    (0x4ffef0ffff0ffd50, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xd0000900000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))),
    (0x1000020000000000, .force 2 1 (.force 10 15 (.force 14 6 (.force 42 63 (.force 26 58 (.force 53 37 (.force 38 50 (.force 46 34 (.fork 62 22 30))))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 41 61 (.force 60 22 (.force 20 40 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000000300 : Winning 30 0x29 0x1000000000300 :=
  nodePacked 21 1 false
    [(0x7000030000500006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xffef0ffff8ff0d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000000800, .force 10 15 (.force 2 1 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000000700,
     True.intro⟩

public theorem win_29_1000000000480 : Winning 30 0x29 0x1000000000480 :=
  nodePacked 12 1 false
    [(0xfffeffffffff8910, .force 1 2 (.fork 9 6 13))]
    [1, 2, 6, 9, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000000482,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000000484,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_10000000004c0,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_1000000002442),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000002480,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000002c00,
     True.intro⟩

public theorem win_29_1000000000500 : Winning 30 0x29 0x1000000000500 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x42eef0fff90ff0d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x19100d0004d00000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x8400000002000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000000700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000000d00,
     True.intro⟩

public theorem win_29_1000000000600 : Winning 30 0x29 0x1000000000600 :=
  nodePacked 21 1 false
    [(0x6000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xffef0ffff8fb090, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000004040, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x10000100000, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))))))]
    [8, 11, 22, 41, 42, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000000700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000000e00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000400600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1020000000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1040000000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000000000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8001000000000600,
     True.intro⟩

public theorem win_29_1000000000802 : Winning 30 0x29 0x1000000000802 :=
  nodePacked 12 2 false
    [(0xfffeffffffffe004, .force 4 8 (.fork 6 7 9))]
    [4, 6, 7, 8, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000000812,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000000842,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000000882,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000000902,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000000a02,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000000c02,
     True.intro⟩

public theorem win_29_1000000000804 : Winning 30 0x29 0x1000000000804 :=
  nodePacked 12 1 false
    [(0xfffeffffffffe002, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14)))]
    [6, 9, 10] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1429_1000000008282),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000000a04,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1169_1000000000e14)),
     True.intro⟩

public theorem win_29_1000000000840 : Winning 30 0x29 0x1000000000840 :=
  nodePacked 21 1 false
    [(0x3100020000000002, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 37 53 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))))),
    (0x46eef0fff70ff790, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x88100d0008d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000000880 : Winning 30 0x29 0x1000000000880 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 63 42 (.force 15 10 (.force 47 31 (.force 43 23 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x4bcef0dfff8ff750, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x94300d2000500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000000900 : Winning 30 0x29 0x1000000000900 :=
  nodePacked 21 1 false
    [(0x4000000000000206, .force 10 15 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0xffef0ffff8ff0d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x30000b0000100000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 42 62 63))))))),
    (0x8000040000400000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 15 10 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 29 57)))))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000000d00,
     True.intro⟩

public theorem win_29_1000000000a00 : Winning 30 0x29 0x1000000000a00 :=
  nodePacked 21 1 false
    [(0x6000000000000106, .force 10 15 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0xffef0ffff8ff0d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x1000030000500000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))),
    (0x80000c0000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000000e00,
     True.intro⟩

public theorem win_29_1000000000c00 : Winning 30 0x29 0x1000000000c00 :=
  nodePacked 12 1 false
    [(0xfffeffffffff8190, .force 9 6 (.fork 1 2 13))]
    [1, 2, 6, 9, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000000c02,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1169_1000000000e14)),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_112d_1000000000c52)),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_1000000004442),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000002c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000004c00,
     True.intro⟩

public theorem win_29_1000000001002 : Winning 30 0x29 0x1000000001002 :=
  nodePacked 21 2 false
    [(0x7bcef0cffa0f6354, .force 63 42 (.force 37 53 (.force 15 10 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x80, .force 15 10 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45))))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x30002000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))))),
    (0x84000f0004000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001002,
     True.intro⟩

public theorem win_29_1000000001004 : Winning 30 0x29 0x1000000001004 :=
  nodePacked 63 1 false
    [(0x77767767767f2312, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x808808888004040, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x80, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.force 23 43 (.force 26 16 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))),
    (0x8c00, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x80080000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_20124000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_20024800000000,
     True.intro⟩

public theorem win_29_1000000001040 : Winning 30 0x29 0x1000000001040 :=
  nodePacked 21 1 false
    [(0x3222222262022202, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x4008404, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 17 34 (.force 25 29 (.fork 19 28 35)))))))))),
    (0xcddcddcd98dd4990, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001001040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001040,
     True.intro⟩

public theorem win_29_1000000001080 : Winning 30 0x29 0x1000000001080 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))))),
    (0x4ffef0effe0fef50, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x10000d0000d00000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 14 6 (.force 42 63 (.force 22 62 (.force 26 58 (.force 53 37 (.force 18 30 (.fork 50 34 38))))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001080,
     True.intro⟩

public theorem win_29_1000000001100 : Winning 30 0x29 0x1000000001100 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xffef0effe8feed0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001001100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001100,
     True.intro⟩

public theorem win_29_1000000001200 : Winning 30 0x29 0x1000000001200 :=
  nodePacked 21 1 false
    [(0x3000020000400006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0x4ffef0effe0fedd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xd0000900000, .force 1 2 (.force 15 10 (.force 41 61 (.force 37 53 (.force 45 33 (.fork 60 22 30)))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001001200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001200,
     True.intro⟩

public theorem win_29_1000000001400 : Winning 30 0x29 0x1000000001400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x4aeee0efea0febd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x95101d0014d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 28 (.force 63 42 (.fork 23 20 43)))))))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001400,
     True.intro⟩

public theorem win_29_1000000001800 : Winning 30 0x29 0x1000000001800 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xffef0effe8fe7d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x50000d0000500000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 14 6 (.force 42 63 (.force 22 62 (.force 26 58 (.force 53 37 (.force 18 30 (.fork 50 34 38))))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001001800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001800,
     True.intro⟩

public theorem win_29_1000000002002 : Winning 30 0x29 0x1000000002002 :=
  nodePacked 21 2 false
    [(0x7bcef0dffb0f5354, .force 63 42 (.force 37 53 (.force 15 10 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x80, .force 15 10 (.force 63 42 (.force 47 31 (.force 37 53 (.force 43 23 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x30002000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x800000, .force 15 10 (.force 37 53 (.force 7 11 (.force 4 6 (.force 38 55 (.force 52 22 (.fork 36 20 39))))))),
    (0x84000f0004000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000002004 : Winning 30 0x29 0x1000000002004 :=
  nodePacked 63 1 false
    [(0x77767777777f1312, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x808808888004040, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x80, .force 21 42 (.force 37 53 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x8c00, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x80080000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000002040 : Winning 30 0x29 0x1000000002040 :=
  nodePacked 21 1 false
    [(0x4400000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2bdef8ffff0fdf90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 63 (.force 22 62 (.fork 37 52 53)))))),
    (0x1020000000400000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0x40000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000000000000000, .force 1 2 (.force 10 15 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 53 37 (.force 11 56 (.force 8 9 (.force 12 4 (.force 28 44 (.force 31 16 (.force 29 30 (.fork 25 17 59)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000002080 : Winning 30 0x29 0x1000000002080 :=
  nodePacked 21 1 false
    [(0x6, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 60 41 45)))))))),
    (0x4ffef0ffff0fdf50, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0xd0000900000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))),
    (0x3000020000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 4 8 (.force 38 55 (.force 22 54 (.fork 42 62 63)))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 41 61 (.force 60 22 (.force 20 40 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000002100 : Winning 30 0x29 0x1000000002100 :=
  nodePacked 12 1 false
    [(0xfffeffffffff4006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x890, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [6, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000284,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_10000000000c4,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000484,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008084,
     True.intro⟩

public theorem win_29_1000000002200 : Winning 30 0x29 0x1000000002200 :=
  nodePacked 63 1 false
    [(0x7000070000600006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xffef0ffff1fddd0, .force 2 1 (.force 43 23 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 42 21 (.force 37 32 (.force 2 1 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000002400 : Winning 30 0x29 0x1000000002400 :=
  nodePacked 12 1 false
    [(0xfffeffffffffc006, .force 4 8 (.fork 6 7 9))]
    [4, 6, 7, 8, 9, 11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000482,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_1000000002442),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000002480,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000484,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_10000000004c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000002c00,
     True.intro⟩

public theorem win_29_1000000004002 : Winning 30 0x29 0x1000000004002 :=
  nodePacked 63 2 false
    [(0x808808888080044, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x77f6777777773310, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x80, .force 21 42 (.force 37 53 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x8c00, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x80000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000004004 : Winning 30 0x29 0x1000000004004 :=
  nodePacked 6 1 false
    [(0xfffeffffffffac02, .force 4 7 (.fork 12 8 9)),
    (0x1300, .force 7 4 (.fork 15 10 11))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_1000000004014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_1000000004084,
     True.intro⟩

public theorem win_29_1000000004040 : Winning 30 0x29 0x1000000004040 :=
  nodePacked 63 1 false
    [(0x6, .force 10 15 (.force 43 23 (.force 42 21 (.force 41 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x2ffef0ffff0fbf90, .force 2 1 (.force 43 23 (.force 42 21 (.force 41 40 (.fork 22 60 62))))),
    (0x5000070000700000, .force 15 10 (.force 2 1 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x80000800000, .force 42 21 (.force 2 1 (.force 22 62 (.force 15 10 (.force 47 31 (.force 37 32 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000004200 : Winning 30 0x29 0x1000000004200 :=
  nodePacked 63 1 false
    [(0x5000070000700002, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x4, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2ffef0ffff0fbdd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 21 42 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000004400 : Winning 30 0x29 0x1000000004400 :=
  nodePacked 12 1 false
    [(0xfffeffffffffa006, .force 6 9 (.fork 4 7 8))]
    [4, 6, 7, 8, 9, 11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000000c02,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_1000000004442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000002c00,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1169_1000000000e14)),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_112d_1000000000c52)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000004c00,
     True.intro⟩

public theorem win_29_1000000004800 : Winning 30 0x29 0x1000000004800 :=
  nodePacked 21 1 false
    [(0x2000000000000406, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xffef0ffff8fb390, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0000d0000500040, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x1000020000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000006000 : Winning 30 0x29 0x1000000006000 :=
  nodePacked 37 1 false
    [(0x2000000000000006, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x4ecef0dfff0f0fd0, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))),
    (0x200b0000901000, .force 15 10 (.force 2 1 (.force 7 11 (.force 22 52 (.force 42 62 (.force 47 32 (.fork 63 21 31))))))),
    (0x8000040000200000, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 52 (.force 38 54 (.force 36 39 (.force 60 41 (.force 45 30 (.force 40 20 (.force 44 32 (.fork 12 9 28))))))))))),
    (0x1110000000400000, .force 15 10 (.force 7 11 (.force 21 53 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8000000000000111,
     True.intro⟩

public theorem win_29_1000000008080 : Winning 30 0x29 0x1000000008080 :=
  nodePacked 12 1 false
    [(0xfffeffdffbff4d10, .force 1 2 (.fork 9 6 13))]
    [1, 2, 6, 9, 13, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_10000000080c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100000000a080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000008080,
     True.intro⟩

public theorem win_29_1000000008100 : Winning 30 0x29 0x1000000008100 :=
  nodePacked 37 1 false
    [(0x2002200000000006, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x5bd0dddfdddd50d0, .force 1 2 (.force 13 9 (.force 21 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0xc000022022e00, .force 1 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 21 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0x20000000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 21 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x8400000000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8000002000004001,
     True.intro⟩

public theorem win_29_1000000008200 : Winning 30 0x29 0x1000000008200 :=
  nodePacked 12 1 false
    []
    [1, 2, 4, 6, 7, 8, 10, 11, 13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008050,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008140,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008240,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008280,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008044,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008a00,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_10000000080c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008840,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000018040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000028200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000048200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000088200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000028040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000208040,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102b_1000002008044),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000808200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000048040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000408040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000004008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000008008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000088040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000808040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000008008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000080008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000100008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000200008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000400008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000800008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000200008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1002000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1004000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000400008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1004000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1040000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1080000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000800008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1008000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1080000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1800000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_3000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_5000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_3000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_21000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_41000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_81000000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_5000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_41000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_401000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_801000000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_9000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_81000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_801000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8001000000008040,
     True.intro⟩

public theorem win_29_1000000008800 : Winning 30 0x29 0x1000000008800 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffeffdffbff4590, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000008800,
     True.intro⟩

public theorem win_29_100000000a000 : Winning 30 0x29 0x100000000a000 :=
  nodePacked 12 1 false
    [(0xfffeffdffbff4c06, .force 4 8 (.fork 6 7 9))]
    [4, 6, 7, 8, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008082,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100000000a080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008084,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_10000000080c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000004008080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1002000008080,
     True.intro⟩

public theorem win_29_100000000c000 : Winning 30 0x29 0x100000000c000 :=
  nodePacked 12 1 false
    [(0xfffeffdffbff2c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008a00,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008840,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000004008800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1002000008800,
     True.intro⟩

public theorem win_29_1000000010002 : Winning 30 0x29 0x1000000010002 :=
  nodePacked 21 2 false
    [(0x7bcef0dfea0e7354, .force 63 42 (.force 37 53 (.force 15 10 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x80, .force 15 10 (.force 37 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x400000000008c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x30002011500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0xf0004800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000010004 : Winning 30 0x29 0x1000000010004 :=
  nodePacked 21 1 false
    [(0x6a0efcdfff0e3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x40000000000ccc0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x11f0032000100300, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))))))),
    (0x8000000000800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000010040 : Winning 30 0x29 0x1000000010040 :=
  nodePacked 21 1 false
    [(0x4400000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2bdef8ffff0eff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x1020030000500000, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0x8000040000800000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000010200 : Winning 30 0x29 0x1000000010200 :=
  nodePacked 63 1 false
    [(0x7000060000700006, .force 15 10 (.force 11 7 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0xffef1ffff0efdd0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 37 53 (.force 45 33 (.force 15 10 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000010400 : Winning 30 0x29 0x1000000010400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x4aeef0ffea0efbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x11100d0015d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8400000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000011000 : Winning 30 0x29 0x1000000011000 :=
  nodePacked 21 1 false
    [(0x6000020000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffef1effe0eefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x10000c0000d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000011000,
     True.intro⟩

public theorem win_29_1000000018000 : Winning 30 0x29 0x1000000018000 :=
  nodePacked 12 1 false
    [(0x8cee8ccf88ee2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000018040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000018040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000018000,
     True.intro⟩

public theorem win_29_1000000080200 : Winning 30 0x29 0x1000000080200 :=
  nodePacked 63 1 false
    [(0x7000060000700006, .force 15 10 (.force 11 7 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xffef1ffff07fdd0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 15 10 (.force 11 7 (.force 31 47 (.force 1 2 (.force 21 42 (.force 26 16 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000081000 : Winning 30 0x29 0x1000000081000 :=
  nodePacked 21 1 false
    [(0x7000000000500002, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0xe0000000004, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0xffef1effe07efd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000800000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001081000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000081000,
     True.intro⟩

public theorem win_29_1000000100004 : Winning 30 0x29 0x1000000100004 :=
  nodePacked 12 1 false
    [(0xfffeffffffefec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000020300,
     True.intro⟩

public theorem win_29_1000000100200 : Winning 30 0x29 0x1000000100200 :=
  nodePacked 63 1 false
    [(0x7000070000600006, .force 15 10 (.force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))),
    (0xffef0ffff0ffdd0, .force 43 23 (.force 2 1 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 2 1 (.force 42 21 (.force 22 62 (.force 37 32 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000100400 : Winning 30 0x29 0x1000000100400 :=
  nodePacked 63 1 false
    [(0xffef0ffff0ffbd0, .force 43 23 (.force 2 1 (.force 42 21 (.force 22 62 (.fork 41 40 60))))),
    (0x6000060000600000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))))),
    (0x1000090000800000, .force 21 42 (.force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_10820000000020,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_30820000000000,
     True.intro⟩

public theorem win_29_1000000101000 : Winning 30 0x29 0x1000000101000 :=
  nodePacked 21 1 false
    [(0x2222222222022206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xdddcddcddccdcdd0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001101000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000101000,
     True.intro⟩

public theorem win_29_1000000108000 : Winning 30 0x29 0x1000000108000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffeffdffbef4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000028200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000028040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000004028000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1002000028000,
     True.intro⟩

public theorem win_29_1000000800002 : Winning 30 0x29 0x1000000800002 :=
  nodePacked 12 2 false
    [(0xfffeffffff7fec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000800012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000800042,
     True.intro⟩

public theorem win_29_1000000800004 : Winning 30 0x29 0x1000000800004 :=
  nodePacked 12 1 false
    [(0xfffeffffff7fec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000800044,
     True.intro⟩

public theorem win_29_1000000800040 : Winning 30 0x29 0x1000000800040 :=
  nodePacked 21 1 false
    [(0x2, .force 15 10 (.force 7 11 (.force 37 53 (.force 63 42 (.force 31 47 (.force 26 16 (.force 22 52 (.force 60 41 (.fork 30 18 45))))))))),
    (0xfbef0bfff0fbb90, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x20000b4000104000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x5040040000400000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x8000000000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000800044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000800440,
     True.intro⟩

public theorem win_29_1000000800200 : Winning 30 0x29 0x1000000800200 :=
  nodePacked 21 1 false
    [(0x6, .force 15 10 (.force 11 7 (.force 37 53 (.force 63 42 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))))),
    (0xffef0ffff0ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x40000d0000100000, .force 15 10 (.force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))),
    (0x2000020000000000, .force 10 15 (.force 37 53 (.force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.fork 42 62 63))))))),
    (0x1000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 63 42 (.force 31 47 (.fork 26 16 56))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000000800400 : Winning 30 0x29 0x1000000800400 :=
  nodePacked 21 1 false
    [(0xffef0ffff0fbb90, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))))))),
    (0x2000000000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))))]
    [1, 2, 6, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000800402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000800404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000800440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000804400,
     True.intro⟩

public theorem win_29_1000000801000 : Winning 30 0x29 0x1000000801000 :=
  nodePacked 21 1 false
    [(0x70000f0000000002, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 52 22 (.fork 36 20 39))))))),
    (0x4, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 60 41 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 63 42 47))))))))),
    (0xffef0effe0fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000000000500000, .force 10 15 (.force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000801000,
     True.intro⟩

public theorem win_29_1000000808000 : Winning 30 0x29 0x1000000808000 :=
  nodePacked 12 1 false
    [(0xfffeffdffb7f6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000808040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000808200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000808000,
     True.intro⟩

public theorem win_29_1000001000002 : Winning 30 0x29 0x1000001000002 :=
  nodePacked 21 2 false
    [(0xcf04, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xa00040000000d0, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 19 27 (.force 26 16 (.force 28 25 (.fork 30 18 29))))))))),
    (0xff0eff0fee0e2000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53))))))),
    (0x5000a010d10000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000001001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001001000002,
     True.intro⟩

end TicTacToe.Qubic
